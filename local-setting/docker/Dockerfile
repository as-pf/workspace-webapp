FROM amazonlinux:2023

RUN dnf update -y && dnf upgrade -y && \
  dnf install -y vim unzip gettext httpd mod_ssl php composer && \
  ln -fs /usr/share/zoneinfo/Asia/Tokyo /etc/localtime && \
  mv /etc/httpd/conf/httpd.conf /etc/httpd/conf/httpd.conf_org && \
  mv /etc/httpd/conf.d/welcome.conf /etc/httpd/conf.d/welcome.conf_org && \
  mv /etc/httpd/conf.d/ssl.conf /etc/httpd/conf.d/ssl.conf_org && \
  mv /etc/php.ini /etc/php.ini_org

COPY ./local-setting/docker/apache/httpd.conf /etc/httpd/conf/httpd.conf
COPY ./local-setting/docker/apache/ssl.conf /etc/httpd/conf.d/ssl.conf
COPY ./local-setting/docker/apache/restrict.conf /etc/httpd/conf.d/restrict.conf
COPY ./local-setting/docker/apache/project.conf /etc/httpd/conf.d/project.conf
COPY ./local-setting/docker/apache/localhost.conf /tmp/localhost.conf.template
COPY ./local-setting/docker/php/php.ini /etc/php.ini
COPY ./local-setting/docker/file/init.sh /tmp/init.sh
COPY ./local-setting/certificate/ /etc/certificate/

CMD [ "/tmp/init.sh" ]
