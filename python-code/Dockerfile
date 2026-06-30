FROM alpine:3.17

RUN apk add --no-cache python3 py3-pip git

WORKDIR /source

# sopy the source and testing directories
COPY src/ ./src/
COPY tests/ ./tests/

# install your dependencies (including envelope library from GitHub)
COPY requirements.txt ./
RUN pip3 install --no-cache-dir -r requirements.txt

# discover and run every .py file inside tests/
# if any test fails we dont build the project
RUN python3 -m unittest discover -s tests -p "*.py"


ENTRYPOINT ["python3", "-u", "src/main.py"]
