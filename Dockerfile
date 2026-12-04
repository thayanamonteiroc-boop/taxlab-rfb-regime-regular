FROM eclipse-temurin:25-jdk AS build
RUN apt-get update && apt-get install -y --no-install-recommends git ca-certificates maven && rm -rf /var/lib/apt/lists/*
WORKDIR /src
ARG RFB_COMMIT=f1eebd7ce3157423b1a6aaca7dc1d6c3395452c4
RUN git clone https://github.com/ReceitaFederal/calculadora-rtc-regime-regular.git . \
 && git checkout --detach "$RFB_COMMIT" \
 && test "$(git rev-parse HEAD)" = "$RFB_COMMIT"
RUN mkdir -p ./calculadora/db \
 && mvn flyway:migrate -Dflyway.configFiles=./flyway/flyway-pro.conf --batch-mode --errors \
 && test -s ./calculadora/db/calculadora-pro.db \
 && mvn -B -DskipTests clean package \
 && test -s ./target/api-regime-geral.jar
FROM eclipse-temurin:25-jre
WORKDIR /app
COPY --from=build /src/target/api-regime-geral.jar ./api-regime-geral.jar
COPY --from=build /src/calculadora/db/calculadora-pro.db ./calculadora/db/calculadora-pro.db
ENV SPRING_PROFILES_ACTIVE=offline SERVER_ADDRESS=0.0.0.0 SERVER_PORT=10000 JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=65 -XX:+UseSerialGC"
EXPOSE 10000
USER 10001:10001
ENTRYPOINT ["java","-jar","/app/api-regime-geral.jar"]
