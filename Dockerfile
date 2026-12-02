# Imagen con Apache y PHP ya instalados
FROM php:8.3-apache

#Configuracion de PHP para producción ( noenseña errores a los atacantes)
RUN mv $PHP_INI_DIR/php.ini-production $PHP_INI_DIR/php.ini

#Copiamos nuestra Configuracion de Apache y el codigo dentro de la imagen
COPY apache.conf /etc/apache2/sites-available/000-default.conf
COPY honeypot /var/www/honeypot