#!/bin/bash

mkdir --parents /usr/local/share/ca-certificates/Yandex

wget "https://storage.yandexcloud.net/cloud-certs/RootCA.pem" \
    --output-document /usr/local/share/ca-certificates/Yandex/RootCA.crt

wget "https://storage.yandexcloud.net/cloud-certs/IntermediateCA.pem" \
    --output-document /usr/local/share/ca-certificates/Yandex/IntermediateCA.crt

chmod 655 \
    /usr/local/share/ca-certificates/Yandex/RootCA.crt \
    /usr/local/share/ca-certificates/Yandex/IntermediateCA.crt

update-ca-certificates
