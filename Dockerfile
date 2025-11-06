# Use a lightweight Nginx image as the base
FROM nginx:alpine

# Copy the static website files from your local 'html' directory
# to Nginx's default web server root directory inside the container.
# Make sure your index.html and other static assets are in a folder named 'html'
# in the same directory as your Dockerfile.
COPY .  /usr/share/nginx/html/

# Expose port 80, the default HTTP port for Nginx
EXPOSE 80

# Start Nginx in the foreground when the container launches
CMD ["nginx", "-g", "daemon off;"]