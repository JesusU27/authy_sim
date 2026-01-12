# DOCUMENTACIÓN APLICACIÓN MÓVIL PARA AUTENTICACIÓN TOTP - AUTHYSIM

Esta solución es un sistema de autenticación segura y gestión de sesiones para aplicaciones móviles, con soporte para:

- Login con email y contraseña

- Tokens JWT (access + refresh)

- Rotación de refresh tokens

- Revocación de sesiones

- Auditoría de acciones

- Rate limiting

- Preparación para 2FA (TOTP)


El objetivo es proveer autenticación robusta, escalable y segura para una app móvil.

### ARQUITECTURA DE LA SOLUCÍÓN

<div align="center">
<img src="./public/assets/c4-authy.png">
</div>


<br>

El usuario puede acceder a la aplicación móvil desde dispositivos Android y iOs gracias a Flutter. La aplicación se conecta con los servicios mediante protocolos HTTPS separados por contextos.

Estos servicios estan en una sola aplicación hecha en Express. Para el almacenamiento de datos se utilizó Bases de datos no relacionales debido a la baja complejidad entre las relaciones de las entidades. Dicha base de datos esta en MongoDb.

Un servicio compartido se encarga de auditar acciones específicas y críticas de los demás contextos. El servicio de auditoría no interactua directamente con el usuario mediante la aplicación móvil.

--- 

**Cliente (Flutter):**

- Interfaz de usuario

- Almacena access token (memoria) y refresh token (secure storage)

- Nunca maneja lógica de seguridad crítica

**Backend (Express / Node.js):**

- Autenticación y autorización

- Emisión y validación de tokens

- Gestión de sesiones

- Auditoría

- Rate limiting

**Base de datos (MongoDB):**

- Usuarios

- Refresh tokens

- Auditoría

- Tokens TOTP

---

### DIAGRAMA DE DESPLIEGUE:

<div align="center">
<img src="./public/assets/c4-deployment-authy.png">
</div>

<br>

La aplicación móvil estará disponible para descargar en Firebase Distribution y el servicio Web estara desplegado en Render. Para la Base de Datos, MongoDB permite desplegar un cluster con MongoDb Atlas.

--- 
### 🔐 Threat Model – App Authenticator

Objetivo: identificar qué puede salir mal, quién ataca, y cómo la arquitectura lo mitiga.

### 1. **Activos críticos (qué estamos protegiendo)**

**Ordenados por prioridad:**

- Secretos TOTP

- PIN / clave maestra del usuario

- Tokens de sesión (JWT)

- Base de datos cifrada

- Integridad de la app móvil

### 2. **Actores de amenaza**

**A. Atacante remoto**

- No tiene acceso físico

 - Intenta:

    a. robar tokens

    b. forzar login

    c. explotar la API

**B. Atacante con acceso al backend**

- Si accede a MongoDB Puede:

    a. robar dumps

    b. leer logs

    c. ver tráfico interno


**C. Atacante con acceso al dispositivo**

- Robo o pérdida del teléfono

- Acceso al almacenamiento local

<br>
    
**D. Usuario malicioso**

- Intenta explotar la app

- Ingenieria Inversa 

- Modificación del APK

<br>

### 3.  **Amenazas principales + mitigaciones**



#### Amenaza 1: Robo de secretos desde la base de datos
    
**Ataque:**

- DB comprometida

- Tokens TOTP robados

- Mitigación

<br>

**Soluciones:**
✔️ Secretos siempre cifrados
✔️ Clave no existe en el backend
✔️ Zero-knowledge encryption

<br>

**Resultado:**

- El atacante obtiene datos inútiles

<br>

#### Amenaza 2: Compromiso del backend
    
**Ataque:**

- Acceso a Node.js

- Logs / memory dump

<br>

**Mitigación:**
    
✔️ Backend nunca descifra secretos
✔️ No se generan códigos en servidor
✔️ Tokens JWT de corta vida

<br>

**Resultado:**
    
Incluso con acceso total al server → no puede generar OTP

#### Amenaza 3: Robo del dispositivo

**Ataque:**

- Teléfono robado
- Acceso físico

**Mitigación:**
    ✔️ PIN obligatorio
    ✔️ Biometría
    ✔️ Secure Enclave / Keystore
    ✔️ Auto-lock por inactividad

**Resultado**
Sin el PIN → no hay clave


#### Amenaza 4: Ataque MITM (Man-in-the-Middle)

**Ataque:**

- Intercepción de tráfico

**Mitigación:**

✔️ HTTPS obligatorio
✔️ JWT firmado
✔️ Secrets cifrados antes de enviar

**Resultado:**

Incluso capturando tráfico → datos cifrados

#### Amenaza 5: Fuerza bruta de PIN

**Ataque:**

- Intentos infinitos de PIN

**Mitigación:**

✔️ PBKDF2 con alto costo
✔️ Intentos limitados
✔️ Lock temporal

**Resultado:**

📌 PIN ≠ clave directa
📌 PIN → clave derivada

#### Amenaza 6: Reversing / App modificada
**Ataque:**

- APK modificado

- Hooking

**Mitigación:**

✔️ Ofuscación
✔️ Root / jailbreak detection
✔️ Validación de integridad

**Resultado:**
📌 No elimina el riesgo, lo eleva mucho

#### Amenaza 7: Replay de tokens

**Ataque:**

- Robo de JWT

- Reuso

**Mitigación:**

✔️ Expiración corta
✔️ Refresh tokens rotativos
✔️ Device binding


# DOCUMENTACIÓN DEL SERVICIO WEB (NODE.JS - EXPRESS)

### RESPONSABILIDADES:

1. Autenticación y autorización (JWT)
2. Gestión de usuarios
3. Rate limiting
4. Sincronización de tokens cifrados
5. Auditoria

### SEGURIDAD:

- JWT short-lived (accessToken)
- Refresh tokens (encargados de la rotación de tokens de acceso y refresco)
- Rate Limiting (limite de solicitudes por IP y usuario)
- Logs de Auditoria


### DIAGRAMA DE BASE DE DATOS NO RELACIONAL:

<div align="center">
<img src="./public/assets/diagram-authySim.png">
</div>

Cada colección tiene estos atributos por defecto:

- _id: identificador único
- __v: version number
- createdAt: fecha de creación del documento

La solución posee 4 colecciones:

#### 1.- USERS:
- firstName: nombre del usuario
- lastName: apellido del usuario
- dateOfBirth: fecha de nacimiento
- email: correo electrónico
- passwordHash: contraseña encriptada con el algoritmo SHA256
- gender: género del usuario (MALE | FEMALE | OTHER)
- phoneNumber: número telefónico del usuario

#### 2.- REFRESHTOKENS:

- expiresAt: fecha de expiración (7 días por defecto)
- revoked: Atributo que confirma si fue reemplazado
- tokenHash: refreshToken encriptado
- updatedAt: Fecha de cuando fue reemplazado (si lo está)
- userId: referencia al Id de objeto "User"

#### 3.- TOKENS:

- account: cuenta a ser verificada (correo electrónico)
- algorithm: algoritmo de encriptación usado (SHA1 | SHA256 | SHA512).
- deletedAt: Fecha de eliminación del token (Soft Delete)
- digits: digitos del código de autenticación
- issuer: entidad que solicita la autenticación
- period: intervalo de tiempo válido para usar el token
- secretEncrypted: codigo de autenticación encriptado
- updatedAt: Fecha de actualización del documento
- userId: referencia al Id de objeto "User"

#### 4.- AUDITS:

- action: acción realizada
- ip: Dirección IP del solicitante
- metadata -> method: método (GET | POST | PUT | DELETE | PATCH)
- metadata -> path: ruta
- updatedAt: Fecha de actualización del documento
- userAgent: Emisor
- userId: referencia al Id de objeto "User" (este puede contener un dato o no dependiendo de la acción realizada)


# 📘  AuthySim – Mobile App

Aplicación de autenticación y gestión de sesiones basado en TOTP.

---

## 🧭 Objetivo de la aplicación móvil

Esta aplicación es responsable de:

- Mantener la sesión del usuario al reabrir la app

- Usar Access Token + Refresh Token

- Renovar tokens automáticamente

- Decidir rutas según:

    - Usuario logueado

    - Tipo de usuario

- No usar navegación manual para login / logout

- Centralizar todo en un bootstrap de sesión

---

## 🏗️ Stack tecnológico

- Flutter
- Dio
- Riverpod

---

## 📂 Estructura del proyecto

```
structure
```
---

## 🔐 Flujo completo de autenticación

🟢 App se abre

```
App start
   ↓
appBootstrapProvider
   ↓
SessionService.hasSession()
   ↓
SessionService.isLogged()
   ↓
logged = true / false
   ↓
Router decide ruta

```

Si el token está válido → home
Si no → login

---

🟢 Login

Usuario toca “Iniciar sesión”

```
LoginPage
   ↓
LoginController
   ↓
LoginUser
   ↓
AuthRepository
   ↓
AuthApi (Dio)
   ↓
Backend
   ↓
accessToken + refreshToken
   ↓
SessionService.saveTokens()
   ↓
invalidate(appBootstrapProvider)
   ↓
Router se re-evalúa
   ↓
Usuario entra a /user/home

```

No hay context.go()
El estado manda.

--- 

🟢 Logout

Usuario toca “Salir”

```
SessionService.logout()
   ↓
invalidate(appBootstrapProvider)
   ↓
Router ve logged = false
   ↓
Envía a /login
```

Cero navegación manual.


## 🌐 Capas de red (Dio)

El stack utilizado para la aplicación es:

```
UI
  ↓
Controller
  ↓
UseCase
  ↓
Repository
  ↓
API
  ↓
Dio
  ↓
Interceptor
  ↓
Backend

```

## 🧩 Interceptor: el guardián

El Dio interceptor hace esto:

- Agrega el accessToken a cada request

- Si recibe 401: Usa refreshToken

- Llama /refresh

- Guarda nuevos tokens

- Reintenta request original

Esto significa:

La app puede vivir horas sin que el usuario note que el token expiró.

Y si el refresh también falla:

```
session.logout();
invalidate(appBootstrapProvider);
```

vuelve a /login automáticamente.

## Diagrama Global - App + Auth State

```
 ┌───────────────────────┐
 │       APP START       │
 └───────────┬───────────┘
             │
             ▼
 ┌───────────────────────┐
 │   appBootstrapProvider │   (Riverpod)
 │  ───────────────────  │
 │  • hasSession()        │
 │  • isLogged()          │
 └───────────┬───────────┘
             │
             ▼
     ┌────────────────┐
     │  BootstrapResult│
     │  logged = true? │
     └───────┬────────┘
             │
     ┌───────┴───────────┐
     │                   │
     ▼                   ▼
┌─────────────┐     ┌─────────────┐
│   /login    │     │ /user/home  │
│ (LoginPage) │     │  Dashboard  │
└─────────────┘     └─────────────┘
          ▲                    │
          │                    │
          └──── logout ────────┘


```