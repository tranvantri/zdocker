FROM bitnami/php-fpm:7.4.13

RUN install_packages autoconf build-essential pkg-config \
    libmemcached-dev libmemcached11 libmemcachedutil2 libhashkit2 zlib1g-dev libzip-dev

RUN pecl channel-update pear.php.net
RUN pecl install memcached redis

RUN echo 'debconf debconf/frontend select Noninteractive' | debconf-set-selections
RUN apt-get update -y && apt-get upgrade -y && apt-get install apt-utils -y

# Install zip unzip, vim, dialog, Zend OPcache, MySQL Client, GDB, rsync, ffmpeg, openssh client.
RUN apt-get install zip unzip vim dialog \
 php-opcache mariadb-client git gdb rsync ffmpeg openssh-client php-redis php-pgsql -y

RUN apt-get install libsodium-dev -y

RUN pecl install -f libsodium
RUN pecl install pcov

# Install composer
RUN curl -sS https://getcomposer.org/installer -o composer-setup.php
RUN php composer-setup.php --install-dir=/usr/local/bin --filename=composer
RUN mv /usr/local/bin/composer /opt/bitnami/php/bin/composer

COPY ./auth.json /root/.composer/auth.json
COPY ./php/php.ini /opt/bitnami/php/etc/php.ini

# XDebug
#RUN pecl install xdebug
#RUN cd /opt/bitnami/php/etc/conf.d && echo "zend_extension=/opt/bitnami/php/lib/php/extensions/xdebug.so" > 04-xdebug.ini

RUN cd /opt/bitnami/php/etc/conf.d && echo "extension=/opt/bitnami/php/lib/php/extensions/pcov.so" > 05-pcov.ini
RUN cd /opt/bitnami/php/etc/conf.d && echo "extension=memcached.so" > 02-memcached.ini
RUN cd /opt/bitnami/php/etc/conf.d && echo "extension=redis.so" > 01-redis.ini
RUN cd /opt/bitnami/php/etc/conf.d && echo "extension=pdo_pgsql.so" > 04-postgres.ini
RUN cd /opt/bitnami/php/etc/conf.d && echo "extension=sodium.so" > 05-sodium.ini
RUN cd /opt/bitnami/php/etc/conf.d && echo "extension=apcu.so" > 06-apcu.ini
