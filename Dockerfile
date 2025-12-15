FROM maven:3.8.3-openjdk-17
WORKDIR /app
COPY . /app
RUN mvn clean install -DskipTests=true
EXPOSE 8080
ENTRYPOINT ["sh", "-c", "java -jar target/*.jar"]
