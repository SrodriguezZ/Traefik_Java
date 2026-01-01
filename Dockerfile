#IMAGEN MODELO
FROM eclipse-temurin:17.0.12_7-jdk
#FROM openjdk:17-alpine


#INFORMAR EL PUERTO DONDE SE EJECTUA EL CONTENEDOR (INFORMATIVO)
EXPOSE 80

#DEFINIR DIRECTORIO RAIZ DE NUESTRO CONTENEDOR
WORKDIR /root

#COPIAR Y PEGAR ARCHIVOS DENTRO DEL CONTENEDOR
COPY ./pom.xml /root
COPY ./.mvn /root/.mvn
COPY ./mvnw /root

# Asegurar permisos de ejecución
RUN chmod +x /root/mvnw

#DESCARGAR LAS DEPENDENCIAS
RUN ./mvnw dependency:go-offline



#COPIAR EL CODIGO FUENTE DENTRO DEL CONTENEDOR
COPY ./src /root/src

#CONSTRUIR NUESTRA APLICACION
RUN ./mvnw clean install -DskipTests

# COPIAR EL JAR GENERADO A LA UBICACIÓN CORRECTA
COPY ./target/Uteg-Proyecto-Bancario-Externo-0.0.1-SNAPSHOT.jar /root/target/Uteg-Proyecto-Bancario-Externo-0.0.1-SNAPSHOT.jar

#LEVANTAR NUESTRA APLICACION CUANDO EL CONTENEDOR INICIE
ENTRYPOINT ["java", "-jar", "/root/target/Uteg-Proyecto-Bancario-Externo-0.0.1-SNAPSHOT.jar"]