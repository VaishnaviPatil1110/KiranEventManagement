# Stage 1: Compile Java files and package into a WAR
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app

# Copy project files
COPY . .

# Find Tomcat servlet-api from a tomcat image or compile against it
FROM tomcat:9.0-jdk17-temurin AS tomcat_base

FROM eclipse-temurin:17-jdk AS compiler
WORKDIR /app
COPY --from=tomcat_base /usr/local/tomcat/lib/servlet-api.jar /tmp/servlet-api.jar
COPY . .

# Compile all .java files from src into WEB-INF/classes
RUN mkdir -p /app/war/WEB-INF/classes && \
    find src -name "*.java" > sources.txt && \
    javac -cp "/tmp/servlet-api.jar:WebContent/WEB-INF/lib/*:src/main/webapp/WEB-INF/lib/*" -d /app/war/WEB-INF/classes @sources.txt

# Copy web resources (handles both Eclipse WebContent and src/main/webapp)
RUN if [ -d "WebContent" ]; then cp -r WebContent/* /app/war/; fi && \
    if [ -d "src/main/webapp" ]; then cp -r src/main/webapp/* /app/war/; fi

# Stage 2: Run on Tomcat
FROM tomcat:9.0-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=compiler /app/war /usr/local/tomcat/webapps/ROOT
EXPOSE 8080
CMD ["catalina.sh", "run"]
