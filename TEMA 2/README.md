# Estudio Morfológico, Sintáctico y Benchmarking en Procesamiento Intensivo (R, Python, Rust y Mojo)

Repositorio de códigos fuente y protocolo experimental correspondiente a la **Asignación II – Actividad II** de la asignatura *Lenguajes y Compiladores (2026-II)*, Universidad Nacional Experimental de Guayana (UNEG).

---

## 1. Estructura del Repositorio

```text
.
├── README.md
├── r/
│   └── sieve.R
├── python/
│   └── sieve.py
├── rust/
│   └── sieve.rs
└── mojo/
    └── sieve.mojo
```

Cada carpeta independiente contiene la implementación equivalente de la **Criba de Eratóstenes hasta $N = 10{,}000{,}000$** (`664,579` números primos), ejecutando automáticamente **3 iteraciones de calentamiento (*warm-up*)** y **10 iteraciones medidas** para obtener el tiempo promedio de ejecución del algoritmo en milisegundos (`ms`).

---

## 2. Especificaciones del Entorno de Prueba (Completar antes de entregar)

Para garantizar la validez empírica del *benchmarking*, todas las pruebas deben ejecutarse en la misma máquina física:

- **CPU:** `<Indicar modelo exacto, número de núcleos/hilos y frecuencia base/turbo>`
- **Memoria RAM:** `<Indicar capacidad total, tipo DDR4/DDR5 y frecuencia>`
- **Sistema Operativo:** `<Indicar distribución Linux / versión de Windows y arquitectura>`
- **Versiones de Entornos:**
  - `Rscript --version`
  - `python3 --version`
  - `rustc --version`
  - `mojo --version`

---

## 3. Instalación y Configuración de los Entornos

### 3.1. R (GNU R)
- **Linux (Ubuntu/Debian):**
  ```bash
  sudo apt update && sudo apt install -y r-base
  ```
- **Windows:** Descargar e instalar desde [CRAN](https://cran.r-project.org/) y añadir `Rscript.exe` al `PATH`.

### 3.2. Python 3
- **Linux (Ubuntu/Debian):**
  ```bash
  sudo apt update && sudo apt install -y python3
  ```
- **Windows:** Instalar Python 3.11+ desde [python.org](https://www.python.org/) marcando *Add Python to PATH*. No requiere bibliotecas externas (solo `math`, `statistics`, `sys`, `time`).

### 3.3. Rust
- **Linux / macOS / Windows (vía `rustup`):**
  ```bash
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  source "$HOME/.cargo/env"
  ```

### 3.4. Mojo (Modular)
- **Linux / macOS (o WSL2 en Windows):** Instalar mediante el gestor `magic` o `modular` oficial de [Modular](https://docs.modular.com/mojo/manual/get-started):
  ```bash
  curl -ssL https://magic.modular.com | bash
  magic init mojo-bench --format mojoproject
  ```

---

## 4. Compilación y Ejecución

### 4.1. Lenguajes Interpretados / VM (Ejecución Directa)
```bash
# R (N = 10,000,000, 10 corridas medidas)
Rscript r/sieve.R 10000000 10

# Python (N = 10,000,000, 10 corridas medidas)
python3 python/sieve.py 10000000 10
```

### 4.2. Lenguajes Compilados (Compilación Nativa + Ejecución)
```bash
mkdir -p build

# Rust (optimización nivel 3 / -O)
rustc -O rust/sieve.rs -o build/sieve_rs
./build/sieve_rs 10000000 10

# Mojo (compilación nativa vía MLIR + LLVM)
mojo build mojo/sieve.mojo -o build/sieve_mojo
./build/sieve_mojo 10000000 10
```

---

## 5. Reproducción del Escenario de Pruebas Empíricas (Tiempo y Memoria Pico)

### 5.1. Condiciones Controladas
1. Cerrar navegadores, IDEs pesados y servicios en segundo plano.
2. Mantener el equipo conectado a la corriente eléctrica en perfil de **Alto Rendimiento**.
3. Ejecutar cada comando secuencialmente para evitar contención de caché L3 y ancho de banda de memoria.

### 5.2. Medición en Linux (`/usr/bin/time -v`)
El comando `/usr/bin/time -v` reporta el tiempo total y el parámetro **`Maximum resident set size (kbytes)`** (dividir entre `1024` para obtener **MB**):

```bash
/usr/bin/time -v Rscript r/sieve.R 10000000 10
/usr/bin/time -v python3 python/sieve.py 10000000 10
/usr/bin/time -v ./build/sieve_rs 10000000 10
/usr/bin/time -v ./build/sieve_mojo 10000000 10
```

### 5.3. Medición en Windows (PowerShell)
Para capturar el pico máximo de memoria física (`PeakWorkingSet64` en MB) en PowerShell:

```powershell
$p = Start-Process -FilePath "python" -ArgumentList "python/sieve.py 10000000 10" -NoNewWindow -PassThru -Wait
"Memoria Pico (MB): " + [math]::Round($p.PeakWorkingSet64 / 1MB, 2)
```

---

## 6. Tabla Comparativa de Resultados

| Lenguaje de Programación | Paradigma Dominante | Mecanismo de Ejecución y Compilación | Tiempo de Ejecución Promedio (ms) | Consumo de Memoria Pico (MB) |
| :--- | :--- | :--- | :---: | :---: |
| **R** | Funcional, Vectorizado, Imperativo / OO | Interpretado / Bytecode VM (GNU R) | `<Completar>` | `<Completar>` |
| **Python** | Multiparadigma (OO, Imperativo, Funcional) | Interpretado (CPython / VM) | `<Completar>` | `<Completar>` |
| **Rust** | Multiparadigma (Funcional, Imperativo) | Compilación Nativa (`rustc -O` / LLVM) | `<Completar>` | `<Completar>` |
| **Mojo** | Multiparadigma (Sistemas, Imperativo, Estructurado) | Compilación Nativa / MLIR + LLVM (CPU / GPU) | `<Completar>` | `<Completar>` |


## Video Defensa:

- https://drive.google.com/file/d/1F9S8LgOOJEw5u8KOz0fHx1W2ndIY3-dx/view?usp=sharing
