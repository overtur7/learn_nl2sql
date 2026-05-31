FROM xprobe/xinference:latest-cpu

RUN pip install --no-cache-dir peft==0.19.1

COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
