FROM tomcat:9.0-jdk17

# जुन्या डिफॉल्ट फाईल्स काढून टाका
RUN rm -rf /usr/local/tomcat/webapps/*

# तुमचे सर्व JSP, HTML, CSS, Images आणि WEB-INF थेट ROOT मध्ये कॉपी करा
COPY src/webapp /usr/local/tomcat/webapps/ROOT

# Java च्या .java फाईल्स तात्पुरत्या /tmp/src मध्ये कॉपी करा
COPY src /tmp/src

# Java फाईल्स कंपाईल करून WEB-INF/classes मध्ये ठेवा आणि तात्पुरते फोल्डर डिलीट करा
RUN mkdir -p /usr/local/tomcat/webapps/ROOT/WEB-INF/classes && \
    find /tmp/src -name "*.java" > /tmp/sources.txt && \
    javac -cp "/usr/local/tomcat/lib/servlet-api.jar:/usr/local/tomcat/webapps/ROOT/WEB-INF/lib/*" \
    -d /usr/local/tomcat/webapps/ROOT/WEB-INF/classes @/tmp/sources.txt && \
    rm -rf /tmp/src /tmp/sources.txt

# जुन्या /KiranEventManagement/css आणि images च्या लिंक्स चालण्यासाठी प्रत तयार करा
RUN cp -r /usr/local/tomcat/webapps/ROOT /usr/local/tomcat/webapps/KiranEventManagement

EXPOSE 8080
CMD ["catalina.sh", "run"]
