#!/bin/sh

echo $INFO check ssl certificate $NORMAL

pushd ./local-setting/certificate/

if ! [ -f localhost.pem ]; then
  mkcert -cert-file localhost.pem -key-file localhost-key.pem localhost

  echo $SUCCESS ssl certificate created $NORMAL
else
  echo $INFO ssl certificate already exist $NORMAL
fi

popd
