# Use nginx as the base image for serving static files
FROM nginx:alpine

# Copy the website files to nginx's default html directory
COPY . /usr/share/nginx/html/

# Copy custom nginx configuration if needed
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Expose port 80
EXPOSE 80

# Start nginx
CMD ["nginx", "-g", "daemon off;"]
