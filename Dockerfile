# FROM maven:3.9.16
# WORKDIR /app
# COPY src ./src
# COPY pom.xml .
# RUN mvn clean package 
# RUN mv target/shipping-1.0.jar shipping.jar 
# EXPOSE 8080
# ENV CART_ENDPOINT="cart:8080" \
#     DB_HOST="mysql"
# CMD ["java", "-jar", "shipping.jar"]

FROM maven:3.9.16-eclipse-temurin-21 AS build
WORKDIR /app
COPY src ./src
COPY pom.xml .
RUN mvn clean package && \
    mv target/shipping-1.0.jar shipping.jar 

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
RUN addgroup -S roboshop && \
    adduser -S roboshop -G roboshop
LABEL com.project="roboshop" \
      component="shipping" \
      created_by="hemanchandra"
EXPOSE 8080
COPY --from=build --chown=roboshop:roboshop /app/shipping.jar .
ENV CART_ENDPOINT="cart:8080" \
    DB_HOST="mysql"
USER roboshop 
CMD ["java", "-jar", "shipping.jar"]