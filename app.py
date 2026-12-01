def add(a, b):
    return a + b


def subtract(a, b):
    return a - b


def multiply(a, b):
    return a * b


def health_check():
    return {"status": "healthy"}


if __name__ == "__main__":
    print("Application started successfully")
    print(health_check())
