import os
from pathlib import Path
from typing import List, Optional

from dotenv import load_dotenv
from slack_sdk import WebClient
from slack_sdk.errors import SlackApiError

# Load .env from project root
load_dotenv(Path(__file__).parent.parent / ".env")


class SlackClient:
    def __init__(self, token: Optional[str] = None):
        token = token or os.environ.get("SLACK_BOT_TOKEN")
        if not token:
            raise ValueError("SLACK_BOT_TOKEN environment variable is required")
        self.client = WebClient(token=token)

    def send_message(self, channel: str, text: str, blocks: Optional[List[dict]] = None) -> dict:
        """Send a message to a channel. `channel` can be a channel ID or user ID (for IM)."""
        try:
            resp = self.client.chat_postMessage(channel=channel, text=text, blocks=blocks)
            return resp.data
        except SlackApiError as e:
            raise RuntimeError(f"Slack send_message failed: {e.response['error']}")

    def read_messages(self, channel: str, limit: int = 50) -> List[dict]:
        """Read recent messages from a channel ID.

        Note: for large workspaces you may need cursor-based paging.
        """
        try:
            resp = self.client.conversations_history(channel=channel, limit=limit)
            return resp.get("messages", [])
        except SlackApiError as e:
            raise RuntimeError(f"Slack read_messages failed: {e.response['error']}")

    def find_channel_id(self, name_or_id: str) -> Optional[str]:
        """Find a channel ID by name; if `name_or_id` looks like an ID, it's returned as-is.
        This checks public and private channels and IM/MPIM where possible.
        """
        # if it already looks like an ID, return it
        if name_or_id.startswith("C") or name_or_id.startswith("G") or name_or_id.startswith("D"):
            return name_or_id

        try:
            cursor = None
            while True:
                # Try to list channels - requires channels:read scope
                resp = self.client.conversations_list(cursor=cursor, exclude_archived=True, types="public_channel,private_channel")
                for ch in resp.get("channels", []):
                    if ch.get("name") == name_or_id:
                        return ch.get("id")
                cursor = resp.get("response_metadata", {}).get("next_cursor")
                if not cursor:
                    break
            return None
        except SlackApiError as e:
            # If we don't have channels:read scope, try to get user's conversations (channels bot is a member of)
            try:
                cursor = None
                while True:
                    resp = self.client.users_conversations(exclude_archived=True, types="public_channel,private_channel")
                    for ch in resp.get("channels", []):
                        if ch.get("name") == name_or_id:
                            return ch.get("id")
                    cursor = resp.get("response_metadata", {}).get("next_cursor")
                    if not cursor:
                        break
                return None
            except SlackApiError:
                return None


if __name__ == "__main__":
    # Simple manual test helper
    import argparse

    parser = argparse.ArgumentParser(description="Simple Slack send/read helper")
    parser.add_argument("action", choices=["send", "read", "channels"], help="Action to perform")
    parser.add_argument("channel", nargs="?", help="Channel ID or name (not needed for 'channels' action)")
    parser.add_argument("--text", help="Text to send (send only)")
    args = parser.parse_args()

    client = SlackClient()
    
    if args.action == "channels":
        # List all available channels
        try:
            resp = client.client.conversations_list(exclude_archived=True, types="public_channel,private_channel")
            print("Available channels:")
            for ch in resp.get("channels", []):
                print(f"  #{ch.get('name')} -> {ch.get('id')} {'(member)' if ch.get('is_member') else '(not a member)'}")
        except Exception as e:
            print(f"Error listing channels: {e}")
        raise SystemExit(0)
    
    if not args.channel:
        raise SystemExit("channel argument is required for send/read actions")
    
    # Try to find channel ID, fallback to treating input as an ID
    cid = client.find_channel_id(args.channel)
    if not cid:
        # Assume it's already a channel ID or we couldn't look it up
        cid = args.channel
        if not (cid.startswith("C") or cid.startswith("G") or cid.startswith("D")):
            print(f"⚠ Warning: Could not find channel '{args.channel}' by name.")
            print(f"  This may be because the bot lacks 'channels:read' scope.")
            print(f"  Try using the channel ID directly instead (starts with C).")
            print(f"  To get the channel ID: right-click channel → View channel details → copy ID")
    
    if args.action == "send":
        if not args.text:
            raise SystemExit("--text is required for send")
        try:
            res = client.send_message(cid, args.text)
            print(f"✓ Message sent successfully to {args.channel}")
            print(res)
        except RuntimeError as e:
            if "not_in_channel" in str(e):
                print(f"✗ Error: Bot is not a member of channel '{args.channel}'")
                print(f"  Invite the bot to the channel in Slack: /invite @wxo")
            else:
                print(f"✗ Error: {e}")
            raise SystemExit(1)
    else:
        try:
            msgs = client.read_messages(cid)
            print(f"Recent messages from {args.channel}:")
            for m in msgs:
                print(m.get("ts"), m.get("user"), m.get("text"))
        except RuntimeError as e:
            if "not_in_channel" in str(e):
                print(f"✗ Error: Bot is not a member of channel '{args.channel}'")
                print(f"  Invite the bot to the channel in Slack: /invite @wxo")
            else:
                print(f"✗ Error: {e}")
            raise SystemExit(1)
