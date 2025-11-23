"""Calculator tool for performing basic mathematical operations."""

from ibm_watsonx_orchestrate.agent_builder.tools import tool


@tool(
    name="add",
    display_name="Add Numbers",
    description="Adds two numbers together and returns the result"
)
def add(a: float, b: float) -> float:
    """Adds two numbers together.

    Args:
        a (float): The first number to add.
        b (float): The second number to add.

    Returns:
        float: The sum of a and b.
    """
    return a + b


@tool(
    name="subtract",
    display_name="Subtract Numbers",
    description="Subtracts the second number from the first number and returns the result"
)
def subtract(a: float, b: float) -> float:
    """Subtracts the second number from the first number.

    Args:
        a (float): The number to subtract from.
        b (float): The number to subtract.

    Returns:
        float: The difference between a and b (a - b).
    """
    return a - b


@tool(
    name="multiply",
    display_name="Multiply Numbers",
    description="Multiplies two numbers together and returns the result"
)
def multiply(a: float, b: float) -> float:
    """Multiplies two numbers together.

    Args:
        a (float): The first number to multiply.
        b (float): The second number to multiply.

    Returns:
        float: The product of a and b.
    """
    return a * b


@tool(
    name="divide",
    display_name="Divide Numbers",
    description="Divides the first number by the second number and returns the result"
)
def divide(a: float, b: float) -> float:
    """Divides the first number by the second number.

    Args:
        a (float): The dividend (number to be divided).
        b (float): The divisor (number to divide by).

    Returns:
        float: The quotient of a divided by b.

    Raises:
        ValueError: If b is zero (division by zero is not allowed).
    """
    if b == 0:
        raise ValueError("Cannot divide by zero")
    return a / b


@tool(
    name="power",
    display_name="Power/Exponentiation",
    description="Raises the first number to the power of the second number"
)
def power(base: float, exponent: float) -> float:
    """Raises a number to a given power.

    Args:
        base (float): The base number.
        exponent (float): The exponent to raise the base to.

    Returns:
        float: The result of base raised to the power of exponent.
    """
    return base ** exponent


@tool(
    name="square_root",
    display_name="Square Root",
    description="Calculates the square root of a number"
)
def square_root(number: float) -> float:
    """Calculates the square root of a number.

    Args:
        number (float): The number to calculate the square root of.

    Returns:
        float: The square root of the number.

    Raises:
        ValueError: If the number is negative.
    """
    if number < 0:
        raise ValueError("Cannot calculate square root of a negative number")
    return number ** 0.5


@tool(
    name="percentage",
    display_name="Calculate Percentage",
    description="Calculates what percentage the first number is of the second number"
)
def percentage(part: float, whole: float) -> float:
    """Calculates what percentage the part is of the whole.

    Args:
        part (float): The part value.
        whole (float): The whole value.

    Returns:
        float: The percentage that part represents of whole.

    Raises:
        ValueError: If whole is zero.
    """
    if whole == 0:
        raise ValueError("Cannot calculate percentage with zero as the whole")
    return (part / whole) * 100
