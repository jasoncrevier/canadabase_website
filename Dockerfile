# Use the official Nginx image as a base
FROM nginx:alpine

# The Nginx default configuration expects static files
# to be in /usr/share/nginx/html.
# We copy all the contents of the current directory (index.html, images folder, etc.)
# into that location inside the container.
COPY . /usr/share/nginx/html

# The default Nginx port is 80, which we expose for clarity.
# Nginx is already configured to listen on this port.
EXPOSE 80

# The default Nginx image already includes the necessary CMD (Command)
# to start the web server, so we don't need to specify one here.
