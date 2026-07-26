FROM php:8.3.30RC1-apache-trixie

RUN docker-php-ext-install mysqli pdo pdo_mysql

# Habilitar mod_rewrite y permitir que .htaccess funcione (AllowOverride All)
RUN a2enmod rewrite && \
    sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf

