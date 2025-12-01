# مرحله ۱: build کردن پروژه
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

# فقط pom.xml رو کپی می‌کنیم اول برای cache بهتر
COPY pom.xml .
RUN mvn dependency:go-offline -B

# حالا سورس‌کد رو کپی می‌کنیم
COPY src ./src

# build پروژه
RUN mvn clean package -DskipTests

# مرحله ۲: ران‌کردن jar ساخته شده
FROM eclipse-temurin:17-jre-jammy

WORKDIR /app

# کپی کردن jar ساخته شده از مرحله build
COPY --from=build /app/target/*.jar app.jar

# (اختیاری) اگر دوست داری:
EXPOSE 18888

# اجرای برنامه
ENTRYPOINT ["java", "-jar", "app.jar"]
