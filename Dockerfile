#Get a Base Image for Java 

FROM eclipse-temurin:21-jdk-jammy

WORKDIR /app

#Copy the JAR file into the container

COPY . . 

#Build the application using Maven

RUN chmod +x mvnw && ./mvnw clean package -DskipTests 

EXPOSE 8080 

ENTRYPOINT [ "sh", "-c",  "java -jar target/*.jar"]