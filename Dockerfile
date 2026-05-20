# Use the official Tomcat image with Java 11 or 17 depending on your NetBeans setup
FROM tomcat:9.0-jdk11-openjdk-slim

# Remove the default Tomcat webapps to keep it clean
RUN rm -rf /usr/local/tomcat/webapps/*

# Copy your local WAR file into the Tomcat webapps directory as ROOT.war
# Naming it ROOT.war ensures your app loads at the root URL (e.g., mysite.onrender.com/) 
# instead of (mysite.onrender.com/your-app-name/)
COPY StoreProductsMVC-1.0.war /usr/local/tomcat/webapps/ROOT.war

# Expose port 8080 inside the container
EXPOSE 8080

# Modify Tomcat's server.xml on the fly so it listens to Render's dynamic $PORT variable
CMD ["sh", "-c", "sed -i 's/port=\"8080\"/port=\"'\"$PORT\"'\"/g' /usr/local/tomcat/conf/server.xml && catalina.sh run"]