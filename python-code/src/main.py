from python_envelope import Float



if __name__ == "__main__":
    envelope = Float.from_cli()

    while True:
        value = envelope.receive()
        print(f"received: {value}")

