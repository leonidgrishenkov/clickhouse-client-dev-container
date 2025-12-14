Clickhouse binary in docker with Yandex Cloud certificates installed.

```sh
docker run -it --rm ghcr.io/leonidgrishenkov/clickhouse-client-dev-container:debian-slim-ch-yc-25.10.3 \
    ch client \
    --host rc1a-*****.mdb.yandexcloud.net \
    --secure \
    --user ***** \
    --database ***** \
    --port 9440 \
    --ask-password
```
