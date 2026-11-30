# 🦟 Dashboard Epidemiológico de Dengue

### Análisis y visualización de datos epidemiológicos mediante R y Shiny

---

## 📌 Descripción del proyecto

Este proyecto presenta un dashboard interactivo para explorar y analizar datos epidemiológicos relacionados con casos de dengue. Mediante filtros dinámicos y visualizaciones gráficas, permite observar la distribución de los casos según diferentes características.

## 🎯 Objetivo

Facilitar la exploración de los datos epidemiológicos mediante herramientas de visualización interactiva, permitiendo identificar patrones y comparar la distribución de los casos.

## 🛠️ Tecnologías utilizadas

- **R** — Análisis y procesamiento de datos.
- **Shiny** — Desarrollo de la aplicación interactiva.
- **ggplot2** — Elaboración de visualizaciones gráficas.

## 🎛️ Filtros interactivos

El dashboard permite filtrar la información utilizando:

| Filtro | Descripción |
|---|---|
| 🧪 Resultado | Dengue positivo o dengue negativo |
| 👤 Género | Femenino o masculino |

Los filtros permiten explorar diferentes grupos de datos y observar cómo cambian las visualizaciones.

## 📊 Visualizaciones

El dashboard incluye gráficos para explorar:

- Distribución de casos según zona geográfica.
- Distribución de los datos por edad.
- Comparación de resultados según los filtros seleccionados.

## 🔬 Exploración epidemiológica

La herramienta permite realizar una exploración descriptiva de los datos, facilitando la identificación de diferencias entre grupos y la observación de patrones en la distribución de los casos.

## 💻 Estructura del proyecto

```text
Dashboard-Epidemiologico-Dengue/
│
├── Dashboard_Dengue.R
└── README.md
```

## ▶️ Ejecución

Para ejecutar el dashboard localmente:

1. Abrir el archivo `Dashboard_Dengue.R` en RStudio.
2. Instalar las librerías necesarias si aún no están instaladas.
3. Ejecutar la aplicación.
4. Interactuar con los filtros disponibles.

## 👩‍🔬 Proyecto académico

Dashboard desarrollado como proyecto académico de análisis y visualización de datos epidemiológicos utilizando herramientas estadísticas y programación en R.

---## 🔬 Flujo de análisis epidemiológico

```mermaid
flowchart TD
    A["🦟 Base de datos de dengue"] --> B["📊 Procesamiento de datos en R"]
    B --> C["🔍 Análisis epidemiológico"]
    C --> D["👥 Distribución por género"]
    C --> E["📍 Análisis por zona geográfica"]
    C --> F["🧪 Resultados de diagnóstico"]
    D --> G["📈 Visualización en Dashboard"]
    E --> G
    F --> G
    G --> H["🧠 Interpretación de resultados"]

📈 **Análisis de datos | Epidemiología | R | Shiny**

