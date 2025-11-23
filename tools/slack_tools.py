"""Slack tools for sending and reading messages in Slack channels."""

from pathlib import Path
from typing import List

from dotenv import load_dotenv
from ibm_watsonx_orchestrate.agent_builder.tools import tool
from ibm_watsonx_orchestrate.agent_builder.connections import ConnectionType
from ibm_watsonx_orchestrate.run import connections
from slack_sdk import WebClient
from slack_sdk.errors import SlackApiError

# Load .env from project root (for local testing)
load_dotenv(Path(__file__).parent.parent / ".env")


# App ID for Slack connection (must match connections/slack.yaml)
SLACK_APP_ID = 'slack'

def _get_slack_client() -> WebClient:
    """Get initialized Slack client with token from connection."""
    conn = connections.key_value(SLACK_APP_ID)
    token = conn.get('SLACK_BOT_TOKEN')
    if not token:
        raise ValueError("SLACK_BOT_TOKEN not found in connection credentials")
    return WebClient(token=token)


def _find_channel_id(client: WebClient, name_or_id: str) -> str:
    """Find a channel ID by name or return the ID if already provided."""
    # If it already looks like an ID, return it
    if name_or_id.startswith("C") or name_or_id.startswith("G") or name_or_id.startswith("D"):
        return name_or_id

    try:
        # Try to list user's conversations (channels bot is a member of)
        cursor = None
        while True:
            resp = client.users_conversations(exclude_archived=True, types="public_channel,private_channel")
            for ch in resp.get("channels", []):
                if ch.get("name") == name_or_id:
                    return ch.get("id")
            cursor = resp.get("response_metadata", {}).get("next_cursor")
            if not cursor:
                break
    except SlackApiError:
        pass

    # If we couldn't find it by name, assume it's an ID or return as-is
    return name_or_id


@tool(
    name="slack_send_message",
    display_name="Send Slack Message",
    description="Sends a message to a Slack channel. The bot must be a member of the channel.",
    expected_credentials=[{"app_id": SLACK_APP_ID, "type": ConnectionType.KEY_VALUE}]
)
def slack_send_message(channel: str, text: str) -> dict:
    """Send a message to a Slack channel.

    Args:
        channel (str): The channel name (e.g., 'general') or channel ID (e.g., 'C12345678').
                      The bot must be invited to the channel first.
        text (str): The message text to send.

    Returns:
        dict: Response from Slack API including the message timestamp and channel ID.
              Example: {'ok': True, 'channel': 'C12345678', 'ts': '1234567890.123456'}
    
    Raises:
        RuntimeError: If the message fails to send (e.g., bot not in channel, invalid channel).
    """
    client = _get_slack_client()
    channel_id = _find_channel_id(client, channel)
    
    try:
        resp = client.chat_postMessage(channel=channel_id, text=text)
        return {
            "ok": resp.get("ok"),
            "channel": resp.get("channel"),
            "ts": resp.get("ts"),
            "message": text
        }
    except SlackApiError as e:
        error = e.response.get("error", "unknown_error")
        if error == "not_in_channel":
            raise RuntimeError(
                f"Bot is not a member of channel '{channel}'. "
                f"Invite the bot using: /invite @bot-name in Slack"
            )
        raise RuntimeError(f"Failed to send Slack message: {error}")


@tool(
    name="slack_read_messages",
    display_name="Read Slack Messages",
    description="Reads recent messages from a Slack channel. The bot must be a member of the channel.",
    expected_credentials=[{"app_id": SLACK_APP_ID, "type": ConnectionType.KEY_VALUE}]
)
def slack_read_messages(channel: str, limit: int = 10) -> List[dict]:
    """Read recent messages from a Slack channel.

    Args:
        channel (str): The channel name (e.g., 'general') or channel ID (e.g., 'C12345678').
                      The bot must be invited to the channel first.
        limit (int, optional): Maximum number of messages to retrieve. Defaults to 10.

    Returns:
        List[dict]: List of messages with timestamps, users, and text.
                   Example: [{'ts': '1234567890.123456', 'user': 'U123', 'text': 'Hello'}]
    
    Raises:
        RuntimeError: If reading messages fails (e.g., bot not in channel, invalid channel).
    """
    client = _get_slack_client()
    channel_id = _find_channel_id(client, channel)
    
    try:
        resp = client.conversations_history(channel=channel_id, limit=limit)
        messages = resp.get("messages", [])
        
        # Format messages for better readability
        formatted_messages = []
        for msg in messages:
            formatted_messages.append({
                "timestamp": msg.get("ts"),
                "user": msg.get("user"),
                "text": msg.get("text"),
                "type": msg.get("type")
            })
        
        return formatted_messages
    except SlackApiError as e:
        error = e.response.get("error", "unknown_error")
        if error == "not_in_channel":
            raise RuntimeError(
                f"Bot is not a member of channel '{channel}'. "
                f"Invite the bot using: /invite @bot-name in Slack"
            )
        if error == "channel_not_found":
            raise RuntimeError(
                f"Channel '{channel}' not found. Use the channel ID (e.g., C12345678) instead."
            )
        raise RuntimeError(f"Failed to read Slack messages: {error}")
