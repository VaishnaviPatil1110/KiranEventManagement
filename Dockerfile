FROM tomcat:9.0-jdk17

# कंटेनरमध्ये MariaDB (MySQL) इन्स्टॉल करा
RUN apt-get update && apt-get install -y mariadb-server && rm -rf /var/lib/apt/lists/*

# जुन्या डिफॉल्ट फाईल्स काढून टाका
RUN rm -rf /usr/local/tomcat/webapps/*

# तुमचे सर्व JSP, HTML, CSS, Images आणि WEB-INF थेट ROOT मध्ये कॉपी करा
COPY src/webapp /usr/local/tomcat/webapps/ROOT

# Java च्या .java फाईल्स कंपाईल करा
COPY src /tmp/src
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    find /tmp/src -name "*.java" > /tmp/sources.txt && \
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/webapps/ROOT/WEB-INF/lib/*" \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes @/tmp/sources.txt && \
    rm -rf /tmp/src /tmp/sources.txt

# CSS आणि Images साठी KiranEventManagement प्रत तयार करा
RUN cp -r /usr/local/tomcat/webapps/ROOT /usr/local/tomcat/webapps/KiranEventManagement

# तुमची SQL फाईल आणि स्टार्टअप स्क्रिप्ट कॉपी करा
COPY *.sql /tmp/db.sql
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 8080
CMD ["/start.sh"]
