# Use OpenJDK 17 Alpine as base image
FROM openjdk:17-jdk-alpine

# Copy dependencies and application jar
COPY target/dependency/* /function/
COPY target/spring_boot_docker.jar /function

# Set working directory
WORKDIR /function

# Update entrypoint to use Java 17
ENTRYPOINT [ "java", "-cp", "/function/*", "com.amazonaws.services.lambda.runtime.api.client.AWSLambda" ]

# Command to invoke Lambda handler
CMD ["com.accenture.ltt.StreamLambdaHandler::handleRequest"]
