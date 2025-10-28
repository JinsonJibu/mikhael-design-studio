# Use the official Nginx image as a base
FROM nginx:stable-alpine

# Copy your static HTML file (index.html) into the Nginx default public folder
# /usr/share/nginx/html is the default directory where Nginx looks for static files
COPY index.html /usr/share/nginx/html/

# Expose port 80 (the default Nginx web port)
EXPOSE 80

# Start Nginx in the foreground (default command in base image)
CMD ["nginx", "-g", "daemon off;"]