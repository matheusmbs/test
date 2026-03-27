FROM maven:3.9-eclipse-temurin-21

WORKDIR /workspace

# Copia pom.xml para cache das dependências
COPY pom.xml .

# Download das dependências
RUN mvn dependency:resolve dependency:resolve-plugins

# Copia todo o código
COPY . .

# Executa em modo desenvolvimento com hot-reload
CMD ["mvn", "spring-boot:run"]
