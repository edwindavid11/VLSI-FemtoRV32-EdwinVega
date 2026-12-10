# VLSI | Diseño digital con FemtoRV32

### Desarrollo, integración y documentación de módulos RTL

**Universidad Nacional de Colombia**  
**Repositorio académico presentado por:** Edwin David Vega Tatis

Este repositorio reúne el trabajo académico desarrollado alrededor del procesador **FemtoRV32**, un núcleo de la arquitectura **RISC-V**, y de módulos de diseño digital descritos en **Verilog**. Se conservan fuentes RTL, interfaces de memoria y comunicación SPI, bancos de prueba, trazas de simulación, diagramas y documentos técnicos.

El propósito de esta entrega es **mostrar el proceso de diseño y las evidencias disponibles**, sin presentar como comprobado el funcionamiento integral del sistema cuando no se cuenta con un resultado verificable.

## 1. Objetivo del proyecto

Explorar y documentar el diseño digital basado en FemtoRV32, considerando:

- El estudio y la revisión de módulos RTL del procesador.
- La comunicación con memorias mediante interfaces SPI.
- La preparación y revisión de pruebas de simulación.
- La representación de la arquitectura y los bloques mediante diagramas.
- La recopilación de avances y limitaciones en informes técnicos.

## 2. Arquitectura y componentes

### Núcleo FemtoRV32

El repositorio incluye el archivo [`femto.v`](femto.v) y una [variante conservada](femto%20%281%29.v). Estos archivos permiten examinar el RTL relacionado con el procesador. Su diferencia exacta y su papel en una integración final deben comprobarse antes de seleccionar una versión definitiva.

### Interfaz SPI y memorias

Se incluyen módulos asociados a comunicación y acceso a memoria:

| Componente | Función dentro del material de diseño |
|---|---|
| [`Unified_SPI_Controller.v`](Unified_SPI_Controller.v) | Controlador de interfaz SPI. |
| [`MappedSPIRAM.v`](MappedSPIRAM.v) | Módulo asociado al acceso a RAM mediante SPI. |
| [`MappedSPIFlash.v`](MappedSPIFlash.v) | Módulo asociado al acceso a memoria Flash mediante SPI. |
| [`spiram.v`](spiram.v) | Material RTL relacionado con memoria SPI RAM. |

También se conservan variantes de algunos archivos para revisión y comparación; no se supone que todas deban compilarse simultáneamente.

### Otros ejercicios de diseño digital

El repositorio contiene un diseño de **multiplicador serial** y sus bloques RTL relacionados, entre ellos `top.v`, `control.v`, `acc.v`, `comp.v`, `lsr.v` y `rsr.v`. Este ejercicio se presenta **separado del núcleo FemtoRV32**: `top.v` no debe interpretarse automáticamente como el módulo superior del procesador.

## 3. Diagramas del trabajo

La siguiente imagen forma parte del material gráfico incluido en el repositorio:

![Representación RTL del trabajo académico](RTL.png)

Se conservan, además, diagramas de bloques en archivos `bloques-Page-*.png` y `bloques-Página-4*.png`. Su interpretación debe contrastarse con los módulos correspondientes y con la memoria técnica; no se les asigna aquí una arquitectura específica sin esa verificación.

## 4. Simulación y verificación

Durante el trabajo se reunieron recursos para observar y comprobar comportamientos de los diseños:

- **Banco de pruebas SPI:** [`tb_Unified_SPI_Controller.v`](tb_Unified_SPI_Controller.v).
- **Prueba de integración/ISA:** [`test_integration_isa.py`](test_integration_isa.py).
- **Pruebas de carga de RAM:** [`test_ram_load.S`](test_ram_load.S).
- **Trazas de señales:** [`captura_boot.vcd`](captura_boot.vcd) y [`captura_boot.gtkw`](captura_boot.gtkw), para revisión con un visor compatible.

**Alcance de la evidencia:** estos archivos muestran que existen recursos de prueba y observación. El resultado de cada simulación, su configuración y sus criterios de aceptación deben confirmarse mediante ejecución o registros técnicos; este README no los declara aprobados.

## 5. Trabajo asociado a FPGA

Se dispone de un [paquete de archivos del gemelo FPGA](gemelo_fpga.zip) y del [informe del gemelo FPGA](informe_gemelo_fpga.pdf). Estos materiales permiten consultar esa línea de trabajo. La validación en simulación y una eventual implementación física deben distinguirse según lo documentado en el informe.

## 6. Documentación principal

Para una revisión académica se recomienda consultar los documentos en este orden:

1. **[Memoria semestral del proyecto](Memoria_Semestral_VLSI_Edwin_Vega.pdf):** contexto general y registro académico del trabajo.
2. **[Informe del gemelo FPGA](informe_gemelo_fpga.pdf):** documentación específica del desarrollo relacionado con FPGA.
3. **[Manual de librería y verificación Femto](Manual_Libreria_Verificacion_femto_UN.pdf):** material de referencia para revisar el entorno de verificación.

Los archivos fuente, imágenes y pruebas permanecen disponibles en la raíz del repositorio y en la carpeta `assets`.

## 7. Resultados y estado de la entrega

**Material disponible para revisión:**

- Fuentes RTL del procesador y módulos asociados.
- Variantes de controladores SPI y memorias.
- Bancos de prueba, programas de prueba y trazas de señales.
- Diagramas y documentos técnicos.
- Material del gemelo FPGA.

**Aspectos que requieren comprobación adicional:**

- Identificar qué variantes corresponden a la integración que se desea evaluar.
- Asociar cada prueba con su resultado observable y criterio de aprobación.
- Verificar la correspondencia entre diagramas y código.
- Precisar, a partir de los informes, qué resultados se obtuvieron en FPGA.

Por ello, esta entrega **documenta el trabajo realizado y sus evidencias**, pero no afirma una validación completa del procesador o de todos los módulos.

## 8. Conclusiones

El trabajo reúne elementos fundamentales de un flujo de diseño digital: descripción RTL, componentes de comunicación y memoria, preparación de pruebas, observación de señales y documentación técnica. La recopilación permite seguir el proceso de desarrollo, comparar variantes y reconocer qué aspectos están respaldados por archivos disponibles y cuáles necesitan una validación adicional.

El repositorio se presenta como **soporte de revisión académica del proceso y sus avances**, no como certificación de funcionamiento de un sistema completo.

---

**Nota:** los archivos se presentan como evidencias del trabajo académico. La autoría y las contribuciones individuales de cada componente deben verificarse con la documentación correspondiente.


---

**Nota para el evaluador:** el contenido de este README es una guía de navegación del repositorio, no un acta de aceptación técnica ni una certificación de funcionamiento.

