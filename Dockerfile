FROM php:8.2-apache

# Instala a extensão pdo_mysql para conexão com o banco de dados
RUN docker-php-ext-install pdo pdo_mysql

# Habilita o mod_rewrite do Apache (caso necessário para roteamento futuro)
RUN a2enmod rewrite

# Define o diretório de trabalho padrão do Apache
WORKDIR /var/www/html

# Copia os arquivos da aplicação PHP para o container
COPY ./app /var/www/html

# Define permissões apropriadas para o servidor web Apache
RUN chown -R www-data:www-data /var/www/html
