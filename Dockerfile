# Use the lightweight Alpine Linux based NGINX image
FROM nginx:alpine

# Remove the default NGINX index page
RUN rm -rf /usr/share/nginx/html/*

# Copy your static website files to the NGINX html directory
COPY ./test /usr/share/nginx/html

# Expose port 80 to the outside world
EXPOSE 80

# Start NGINX and keep the process running in the foreground
CMD ["nginx", "-g", "daemon off;"]