# Build stage
FROM registry.access.redhat.com/ubi9/openjdk-17:1.20 AS build
WORKDIR /workspace
COPY . .
RUN ./mvnw -q -DskipTests package

# Runtime stage
FROM registry.access.redhat.com/ubi9/openjdk-17-runtime:1.20
WORKDIR /work
COPY --from=build /workspace/target/quarkus-app/ /work/
EXPOSE 8080
ENV JAVA_APP_JAR=/work/quarkus-run.jar
CMD ["java","-jar","/work/quarkus-run.jar"]
