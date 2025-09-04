# Use an official Nginx base image
FROM nginx:alpine

# Set the working directory inside the container
WORKDIR /usr/share/nginx/html

# Remove the default Nginx index.html
RUN rm -rf ./*

# Copy your HTML files from the host to the container's working directory
# In a real scenario, you would replace 'your_html_files/' with the path
# to your actual HTML content on your local machine.
# For this base image, we'll just create a placeholder index.html.
COPY . .

# Expose port 80, which is the default port Nginx listens on
EXPOSE 80

# Command to run Nginx when the container starts
# This command keeps Nginx running in the foreground
CMD ["nginx", "-g", "daemon off;"]
