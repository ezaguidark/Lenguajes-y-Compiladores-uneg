# DroneScript (`.dscript`)


**DroneScript** es un Lenguaje de Dominio Específico (DSL) externo, imperativo y fuertemente tipado, diseñado para programar misiones autónomas en **Sistemas Ciberfísicos (CPS) de vuelo y control de drones**.

---

## Propósito Arquitectónico y Problema HMI

Programar directamente un controlador de vuelo en lenguajes de propósito general (como C o C++) expone detalles críticos de bajo nivel —modulación PWM, concurrencia, gestión de memoria y fusión sensorial—, lo que incrementa la carga cognitiva del operador y el riesgo de accidentes en vuelo.

**DroneScript** actúa como una capa intermedia de abstracción determinista entre la **Estación de Control Terrestre (GCS / HMI)** y los *drivers* del *flight controller*, encapsulando cinco subsistemas físicos mediante primitivas seguras y legibles:
* **Propulsión y navegación vectorial:** Control de motores *brushless* (BLDC), despegue, desplazamiento 3D, retorno a base (RTL) y aterrizaje.
* **Unidad inercial y posicionamiento (IMU / GNSS / LiDAR):** Lectura de altitud, coordenadas relativas e integridad sensorial.
* **Telemetría energética (LiPo):** Monitoreo del porcentaje de carga remanente en tiempo real.
* **Proximidad y evasión:** Detección de obstáculos radiales, suspensión de avance (*hover*) y maniobras evasivas.
* **Carga útil y auditoría:** Accionamiento de actuadores de misión y registro de eventos en caja negra HMI.

---

## Arquitectura Formal del Lenguaje

El procesamiento de un archivo `.dscript` se estructura en cuatro niveles formales:

1. **Análisis Léxico (*Scanner* — Tipo 3):**
   * Definido sobre un alfabeto ASCII estándar ($\Sigma = \Sigma_{\text{letras}} \cup \Sigma_{\text{dígitos}} \cup \Sigma_{\text{símbolos}} \cup \Sigma_{\text{espacios}}$).
   * Incorpora operadores lógicos (`&&`, `||`, `!`) y comentarios (`//`, `/* ... */`) estilo JavaScript, identificadores en `snake_case` y magnitudes normalizadas al Sistema Internacional (`m`, `%`, `s`).
   * Aplica *Maximal Munch* y búsqueda prioritaria en tabla de palabras reservadas para evitar ambigüedades.
2. **Análisis Sintáctico (*Parser* — Tipo 2 / EBNF):**
   * Formalizado mediante una Gramática Libre de Contexto $G = (V_N, V_T, S, P)$ en notación EBNF.
   * Emplea delimitadores explícitos de cierre (`fin_si`, `fin_mientras`, `fin_mision`) que eliminan la ambigüedad *dangling-else*.
   * Estratifica las expresiones en 8 niveles de precedencia y elimina la recursividad por la izquierda para permitir un *parser* descendente predictivo **LL** en tiempo lineal $O(n)$.
3. **Análisis Semántico y Tipado Estático:**
   * Respaldado por una Tabla de Símbolos que infiere y verifica cinco tipos: `entero`, `real`, `booleano`, `cadena` y `vacio` (`ERR_SEM_01` – `ERR_SEM_03`).
   * Exige expresiones estrictamente booleanas en estructuras de control e impide usar primitivas de actuación (`vacio`) dentro de cálculos aritméticos.
4. **Invariantes de Seguridad Ciberfísica (*Safety Checks*):**
   * Modela el ciclo de vida del UAV como una máquina de estados finitos (`DESARMADO` $\rightarrow$ `ARMADO_EN_TIERRA` $\rightarrow$ `EN_VUELO` $\rightarrow$ `ATERRIZADO` $\rightarrow$ `DESARMADO`).
   * Bloquea despegues sin armado previo (`ERR_SAF_01`), exige que toda ruta armada finalice aterrizando y ejecutando `desarmar_motores()` antes de `fin_mision` (`ERR_SAF_02`), e impone un *failsafe* prioritario ante batería crítica ($< 10\%$).

---

## Vocabulario y Primitivas del Dominio

| Categoría | Elementos del Lenguaje | Descripción |
| :--- | :--- | :--- |
| **Control Estructural** | `mision`, `fin_mision`, `si`, `entonces`, `sino_si`, `sino`, `fin_si`, `mientras`, `hacer`, `fin_mientras` | Delimitadores explícitos de misión, selección condicional e iteración determinista. |
| **Actuación de Vuelo** | `armar_motores()`, `desarmar_motores()`, `despegar(alt)`, `mover_a(x, y, z)`, `activar_retorno_base()`, `aterrizar_seguro()` | Comandos críticos de propulsión y navegación vectorial (retorno `vacio`). |
| **Telemetría y Sensores** | `leer_altitud()`, `obtener_x()`, `obtener_y()`, `leer_bateria()`, `distancia_obstaculo()`, `lecturas_validas()` | Lecturas sin efectos secundarios que retornan `real` o `booleano`. |
| **Evasión y Misión** | `suspender_avance()`, `evadir_obstaculo(dx, dy, dz)`, `liberar_carga()`, `registrar_evento(msg)` | Maniobras reactivas ante obstáculos, carga útil y bitácora HMI. |

---

## 🚀 Ejemplo Mínimo (`prueba_despegue.dscript`)

```javascript
mision verificacion_inicial
    altitud_prueba = 12.0;
    bateria_minima = 30.0;
    despeje_minimo = 4.0;

    registrar_evento("Iniciando chequeo pre-vuelo en estacion HMI");

    si lecturas_validas() && leer_bateria() >= bateria_minima && distancia_obstaculo() > despeje_minimo entonces
        armar_motores();
        despegar(altitud_prueba);

        si leer_altitud() >= 11.5 entonces
            registrar_evento("Altitud estacionaria alcanzada con exito");
        fin_si

        aterrizar_seguro();
        desarmar_motores();
        registrar_evento("Mision finalizada: aeronave asegurada en tierra");
    sino
        registrar_evento("Despegue abortado: condiciones iniciales inseguras");
    fin_si
fin_mision
