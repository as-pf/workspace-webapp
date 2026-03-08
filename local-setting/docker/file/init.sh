#!/bin/sh

mkdir /run/php-fpm/
php-fpm

mkdir /etc/httpd/conf.d/project/
envsubst '${PROJECT_ROOT}' < /tmp/localhost.conf.template > /etc/httpd/conf.d/project/localhost.conf
httpd -D FOREGROUND
