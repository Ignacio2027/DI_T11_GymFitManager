# GymFit Manager — Distribución e instalación

**Alumno:** Ignacio Sedano Fiñana  
**Módulo:** Desarrollo de Interfaces · 2.º DAM  
**Versión de la aplicación:** 1.0  
**Tecnologías principales:** Java 17, JavaFX 21.0.6, FXML, CSS y Maven  
**Repositorio configurado en los archivos del instalador:** [DI_T6_7_GymFitManager](https://github.com/Ignacio2027/DI_T6_7_GymFitManager)

> **Estado de la entrega:** este repositorio contiene el código fuente, el proyecto Maven, el script de Inno Setup, la configuración de Launch4j y las capturas del proceso de generación. No se han incluido en el ZIP recibido el JAR firmado, el ejecutable EXE, el instalador compilado ni un paquete DEB. Tampoco aparece una captura del asistente de instalación ejecutándose, de una instalación completada o de una desinstalación. Por tanto, no se proporciona un enlace de descarga como si el instalador estuviera publicado: esos elementos deben añadirse después de generar y probar los artefactos en el equipo de trabajo.

---

## 1. Descripción de la aplicación

GymFit Manager es una aplicación de escritorio desarrollada con JavaFX para gestionar los socios de un gimnasio desde una interfaz gráfica. La pantalla principal reúne un formulario de alta y una tabla con los socios registrados.

Entre las operaciones implementadas se encuentran:

- Dar de alta socios y validar los datos obligatorios.
- Consultar los socios registrados en una tabla.
- Buscar socios por nombre o apellidos.
- Editar los datos de un socio seleccionado.
- Duplicar un registro.
- Dar de baja a un socio mediante una confirmación.
- Limpiar o cancelar el formulario.
- Seleccionar provincia, sexo, tipo de cuota y actividades.
- Utilizar menús, barra de herramientas y atajos de teclado.

**Importante sobre los datos:** en el código entregado, los socios se mantienen en una `ObservableList` en memoria y se cargan algunos registros de ejemplo al iniciar. No se observa una conexión a base de datos ni un mecanismo de persistencia en disco; por ello, no debe considerarse que los cambios se guardan permanentemente entre ejecuciones.

## 2. Tecnologías y requisitos

| Elemento | Versión o configuración |
|---|---|
| Java | 17 |
| JavaFX | 21.0.6 |
| JavaFX Controls | 21.0.6 |
| JavaFX FXML | 21.0.6 |
| Maven | Wrapper incluido (`mvnw` y `mvnw.cmd`) |
| Compilación | Maven Compiler Plugin 3.13.0 |
| Empaquetado JAR | Maven Shade Plugin 3.6.0 |
| Ejecutable Windows | Launch4j |
| Instalador Windows | Inno Setup |
| Sistema de destino del instalador | Windows x64 compatible |
| Java mínimo configurado en Launch4j | 17 |

Para compilar el proyecto se necesita un JDK 17 o superior y conexión a Internet la primera vez que Maven descargue las dependencias.

## 3. Estructura del proyecto

```text
DI_T11_GymFitManager-master/
├── .mvn/wrapper/                 # Maven Wrapper
├── capturas/
│   └── Distribucion/             # Evidencias del empaquetado
├── docs/                         # Documentación HTML generada
├── entrega/                      # Manual de usuario en PDF
├── ayuda/                        # Proyecto fuente de HelpNDoc
├── instalador/
│   ├── GymFitManager_Setup.iss   # Script de Inno Setup
│   ├── LICENCIA.txt              # Licencia mostrada por el asistente
│   ├── gymfit.ico                # Icono de la aplicación
│   └── gymfit.xml                # Configuración de Launch4j
├── markdown/                     # Manual de usuario en Markdown
├── src/
│   └── main/
│       ├── java/com/example/gymfit/
│       │   ├── HelloApplication.java
│       │   ├── HelloController.java
│       │   └── Launcher.java
│       ├── resources/com/example/gymfit/
│       │   ├── hello-view.fxml
│       │   └── style.css
│       └── java/module-info.java
├── pom.xml
├── mvnw
├── mvnw.cmd
├── DOCUMENTACION.md
└── README.md
```

### Clases principales

- `HelloApplication`: inicia JavaFX, carga `hello-view.fxml`, aplica `style.css` y muestra la ventana principal.
- `HelloController`: controla el formulario, la tabla, la búsqueda, la edición, la duplicación, la baja y las validaciones.
- `Launcher`: contiene el método `main` utilizado como punto de entrada para lanzar la aplicación JavaFX.
- `module-info.java`: declara los módulos `javafx.controls` y `javafx.fxml`, abre el paquete a FXML y exporta el paquete principal.

El FXML y la hoja de estilos se encuentran en `src/main/resources/com/example/gymfit/`.

## 4. Compilación y generación del JAR ejecutable

El `pom.xml` configura Maven para compilar con Java 17 y utiliza Maven Shade Plugin para crear un JAR con las dependencias. El nombre final configurado es `GymFitManager.jar` y la clase principal indicada en el manifiesto es `com.example.gymfit.Launcher`.

Desde la carpeta raíz del proyecto, en Windows:

```powershell
.\mvnw.cmd clean package
```

En Linux o macOS:

```bash
./mvnw clean package
```

El resultado de Maven se genera en:

```text
target/GymFitManager.jar
```

Para probar el JAR desde una terminal:

```bash
java -jar target/GymFitManager.jar
```

La clase `Launcher` llama a `Application.launch(HelloApplication.class, args)`, que inicia el ciclo de vida de JavaFX. El recurso FXML se carga desde el paquete de la aplicación, por lo que debe estar incluido en el JAR junto con los recursos y dependencias que necesita.

**Evidencias disponibles:**

![Compilación Maven correcta](capturas/Distribucion/01_jar_build_success.png)

*Figura 1. Finalización correcta de la construcción Maven.*

![Ejecución del JAR con java -jar](capturas/Distribucion/02_jar_java_jar_arranca.png)

*Figura 2. Prueba de arranque del JAR desde la terminal.*

![Contenido del JAR](capturas/Distribucion/03_jar_contenido_fxml_javafx.png)

*Figura 3. Inspección del contenido empaquetado.*

![Ejecución mediante doble clic](capturas/Distribucion/04_jar_doble_clic.png)

*Figura 4. Evidencia de apertura de la aplicación desde el explorador.*

## 5. Firma digital del JAR con jarsigner

La firma se realiza con las herramientas `keytool` y `jarsigner`, incluidas en el JDK.

### 5.1. Conceptos

- **Keystore:** almacén protegido que contiene las claves y los certificados utilizados para firmar. En este proyecto se utiliza un almacén propio. El fichero del keystore es privado y no debe subirse al repositorio.
- **Alias:** nombre que identifica una entrada concreta dentro del keystore. Permite indicar qué identidad/clave se utilizará al firmar.
- **Fichero `.SF`:** archivo de firma que contiene información y resúmenes (*digests*) de las entradas del JAR.
- **Fichero `.DSA`:** bloque de firma asociado al algoritmo DSA que contiene la firma criptográfica y los datos del certificado. El nombre de la extensión depende del algoritmo o tipo de clave utilizado; en esta práctica la evidencia muestra un `.DSA`.

La firma permite comprobar la integridad del contenido firmado y verificar qué certificado se utilizó. En un certificado autofirmado, el sistema puede mostrar que la identidad no está respaldada por una autoridad certificadora de confianza.

### 5.2. Crear el keystore

Ejemplo de comando (se solicita la contraseña de forma interactiva; no se debe escribir una contraseña real en el README):

```bash
keytool -genkeypair -alias gymfit -keyalg DSA -keysize 2048 -validity 3650 -keystore gymfit.jks
```

Durante el proceso, `keytool` solicita la contraseña y los datos del titular del certificado. El alias empleado en las capturas es `gymfit`.

### 5.3. Firmar y verificar

Suponiendo que el JAR generado está en `target/GymFitManager.jar`:

```bash
jarsigner -keystore gymfit.jks target/GymFitManager.jar gymfit
jarsigner -verify -verbose -certs target/GymFitManager.jar
```

La primera orden firma el JAR con la clave identificada por el alias. La segunda comprueba la firma. La salida de verificación debe indicar que el JAR está verificado.

> Si se vuelve a modificar el contenido del JAR después de firmarlo, la firma deja de ser válida. Primero se debe generar el JAR definitivo y después firmarlo.

**Seguridad:** no se deben subir `gymfit.jks`, copias del keystore, contraseñas ni claves privadas. El `.gitignore` del proyecto excluye `*.jks` y `*.keystore`. No se deben incluir contraseñas en comandos guardados, capturas ni archivos de configuración públicos.

**Evidencias disponibles:**

![Creación del keystore y alias](capturas/Distribucion/05_keytool_keystore_alias.png)

*Figura 5. Creación del almacén de claves y del alias.*

![Firma del JAR](capturas/Distribucion/06_jarsigner_firma.png)

*Figura 6. Ejecución de jarsigner para firmar el JAR.*

![Verificación de la firma](capturas/Distribucion/07_jarsigner_verify.png)

*Figura 7. Verificación del JAR firmado.*

![Ficheros de firma SF y DSA](capturas/Distribucion/08_jar_firmado_sf_dsa.png)

*Figura 8. Ficheros de metadatos de firma incluidos en META-INF.*

## 6. Creación del ejecutable EXE con Launch4j

Launch4j permite crear un ejecutable de Windows que inicia la aplicación Java a partir del JAR.

La configuración guardada en `instalador/gymfit.xml` contiene los siguientes valores:

| Opción | Valor configurado |
|---|---|
| JAR de entrada | `dist/GymFitManager.jar` |
| EXE de salida | `instalador/salida/GymFitManager.exe` |
| Tipo de cabecera | `gui` |
| Icono | `instalador/gymfit.ico` |
| Versión mínima de Java | 17 |
| Arquitectura obligatoria | No se fuerza 64 bits |
| Descarga de Java | `https://adoptium.net` |
| Nombre de error | GymFit Manager |

En Launch4j se debe:

1. Seleccionar el JAR de entrada.
2. Elegir la ruta y el nombre del EXE de salida.
3. Seleccionar `gymfit.ico`.
4. En **Header**, elegir `GUI`.
5. En **JRE**, establecer la versión mínima `17`.
6. Comprobar la configuración y pulsar el botón de construcción (*Build wrapper*).

El tipo `GUI` evita abrir una consola de terminal al iniciar la aplicación gráfica.

**Evidencias disponibles:**

![Configuración básica de Launch4j](capturas/Distribucion/09_launch4j_basic.png)

*Figura 9. Configuración básica del wrapper.*

![Cabecera GUI en Launch4j](capturas/Distribucion/10_launch4j_header_gui.png)

*Figura 10. Selección de la cabecera GUI.*

![Versión mínima de Java en Launch4j](capturas/Distribucion/11_launch4j_jre.png)

*Figura 11. Configuración de la versión mínima de Java.*

![Construcción del EXE](capturas/Distribucion/12_launch4j_build.png)

*Figura 12. Construcción del ejecutable.*

![Arranque del EXE](capturas/Distribucion/13_exe_arranca.png)

*Figura 13. Evidencia de ejecución del EXE.*

## 7. Asistente de instalación con Inno Setup

El instalador se define en `instalador/GymFitManager_Setup.iss`.

### 7.1. Datos y opciones configuradas

| Propiedad | Valor |
|---|---|
| Nombre | GymFit Manager |
| Versión | 1.0 |
| Publicador | GymFit |
| Ejecutable | `GymFitManager.exe` |
| Directorio predeterminado | `{autopf}\GymFit Manager` |
| Idioma | Español |
| Estilo | Moderno |
| Licencia | `LICENCIA.txt` |
| Icono del instalador | `gymfit.ico` |
| Nombre de salida | `GymFitManager_Setup.exe` |
| Acceso directo de escritorio | Tarea opcional, desmarcada por defecto |
| Ejecución al finalizar | Opción de ejecutar la aplicación al terminar |

El script permite cambiar el directorio de instalación (`DisableDirPage=no`), muestra la licencia indicada mediante `LicenseFile` y utiliza el asistente moderno de Inno Setup. La sección `[Files]` copia el EXE, el JAR y la licencia a la carpeta de instalación. La sección `[Icons]` crea accesos directos en el menú de programas y, si se selecciona la tarea, en el escritorio. La sección `[Run]` ofrece iniciar la aplicación al finalizar.

### 7.2. Preparar los archivos

El script espera encontrar estos archivos dentro de `instalador`:

```text
instalador/
├── GymFitManager_Setup.iss
├── LICENCIA.txt
├── gymfit.ico
└── salida/
    ├── GymFitManager.exe
    └── GymFitManager.jar
```

Antes de compilar el instalador, se debe copiar el JAR definitivo y firmado y el EXE generado por Launch4j a `instalador/salida/`. Si la distribución requiere librerías externas adicionales, también deben incorporarse y configurarse en `[Files]`; el script incluido actualmente copia el EXE, el JAR y la licencia, no una carpeta independiente de librerías.

### 7.3. Compilar

Abrir `GymFitManager_Setup.iss` con Inno Setup, revisar las rutas de los archivos y pulsar **Compile**. El script configura la salida en `instalador/Output` con el nombre:

```text
GymFitManager_Setup.exe
```

**Evidencias disponibles:**

![Script de Inno Setup](capturas/Distribucion/14_innosetup_script.png)

*Figura 14. Configuración del asistente de instalación.*

![Compilación de Inno Setup](capturas/Distribucion/15_innosetup_compilacion.png)

*Figura 15. Compilación del script de Inno Setup.*

**Evidencias que faltan para cerrar esta parte de la entrega:** capturas del asistente abierto, selección de directorio, pantalla de licencia, progreso, finalización de la instalación y desinstalación desde Windows. La captura de compilación del script no demuestra por sí sola que la instalación y la desinstalación se hayan probado.

## 8. Paquete Linux (DEB)

En el material recibido no hay un paquete `.deb` generado ni capturas de una ejecución de `checkinstall`. Por ello, se documenta el procedimiento como alternativa para realizarlo en un sistema Linux.

Una vez preparada la aplicación y sus archivos de ejecución, se puede instalar `checkinstall` y crear un paquete a partir del proceso de instalación:

```bash
sudo apt update
sudo apt install checkinstall
```

Ejemplo orientativo para registrar la instalación en un paquete DEB (adaptar la ruta y el comando de instalación a la estructura real del paquete):

```bash
sudo checkinstall
```

Durante el asistente se deben indicar el nombre del paquete, versión, descripción y demás metadatos. El resultado será un paquete `.deb` que podrá instalarse con `dpkg`.

### Comandos de gestión del paquete

Sustituye `gymfitmanager.deb` por el nombre real del paquete generado y `gymfitmanager` por el nombre real registrado en el sistema.

| Acción | Comando | Efecto |
|---|---|---|
| Instalar | `sudo dpkg -i ./gymfitmanager.deb` | Instala el paquete DEB local. Si faltan dependencias, se deben resolver con `sudo apt-get install -f`. |
| Desinstalar | `sudo apt-get remove gymfitmanager` | Elimina el paquete, conservando normalmente los archivos de configuración del sistema. |
| Limpiar caché | `sudo apt-get clean` | Borra los archivos `.deb` descargados de la caché local de APT; no desinstala GymFit Manager. |
| Purgar | `sudo apt-get purge gymfitmanager` | Desinstala el paquete y elimina también los archivos de configuración gestionados por el paquete. |

La generación de un DEB funcional requiere definir correctamente los archivos que se instalan, sus permisos, el lanzador y las dependencias necesarias para ejecutar JavaFX en la distribución Linux de destino.

## 9. Distribución y pruebas

### Enlace de descarga

**Instalador de Windows:** pendiente de publicar en GitHub Releases.  
**URL de descarga:** se añadirá aquí cuando el instalador compilado esté publicado y se haya comprobado que el enlace funciona.

No se incluye un enlace ficticio: el ZIP de proyecto recibido no contiene `GymFitManager_Setup.exe`.

### Pruebas que deben documentarse

La rúbrica solicita realizar la prueba en un equipo limpio o máquina virtual. Para completar la evidencia:

1. Crear una máquina virtual o utilizar un equipo Windows limpio.
2. Descargar el instalador desde la publicación de GitHub Releases.
3. Ejecutar el instalador y aceptar la licencia.
4. Elegir una ruta de instalación.
5. Completar el asistente y comprobar que la aplicación se inicia.
6. Cerrar la aplicación y desinstalar GymFit Manager desde **Configuración > Aplicaciones** o desde su acceso de desinstalación.
7. Comprobar que la aplicación ya no aparece instalada.
8. Añadir capturas de cada etapa a `capturas/Distribucion/` y enlazarlas en este README.

| Evidencia | Estado en el ZIP recibido |
|---|---|
| Construcción del JAR | Incluida |
| Ejecución del JAR | Incluida |
| Contenido del JAR | Incluida |
| Creación del keystore | Incluida |
| Firma y verificación | Incluida |
| Configuración y construcción de EXE | Incluida |
| Configuración y compilación del script Inno Setup | Incluida |
| Asistente de instalación en ejecución | No incluida |
| Instalación completada en equipo limpio/VM | No incluida |
| Aplicación instalada arrancando en equipo limpio/VM | No incluida |
| Desinstalación comprobada | No incluida |
| Instalador publicado y enlace probado | No incluido |

## 10. Uso de IA

Se ha utilizado ChatGPT como apoyo para analizar los requisitos de la actividad, revisar la estructura del proyecto y ayudar a redactar y organizar la documentación del README. La generación y configuración de los artefactos de distribución (JAR, firma digital, EXE e instalador) deben corresponder al trabajo realizado por el alumno y se documentan mediante las evidencias disponibles.

## 11. Documentación adicional

- [Manual de usuario en PDF](entrega/Manual%20GymFit%20Manager.pdf)
- [Manual de usuario en Markdown](markdown/Manual%20GymFit%20Manager.md)
- [Documentación del mini test con usuarios](DOCUMENTACION.md)
- [Proyecto HelpNDoc](ayuda/Ayuda_IgnacioSedano.hnd)
