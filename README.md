# VLSI | FemtoRV32 y diseño digital

**Diseño RTL · Integración de periféricos · Verificación · FPGA**  
Universidad Nacional de Colombia · Edwin David Vega Tatis

## Presentación

Este repositorio reúne el material de un trabajo académico de diseño digital VLSI: un multiplicador secuencial, el estudio e integración de un sistema basado en **FemtoRV32 (RISC-V)**, interfaces de memoria **SPI**, recursos de verificación y un estudio de comportamiento en **FPGA**. Incluye código Verilog, pruebas, formas de onda, diagramas e informes.

## Desarrollo

### 1. Multiplicador secuencial

Diseño basado en desplazamiento y suma, con separación entre **unidad de control** y **ruta de datos**. Los bloques `control`, `lsr`, `rsr`, `acc` y `comp` se relacionan mediante `top.v`. Este ejercicio es independiente del módulo superior del procesador.

### 2. Sistema FemtoRV32

El material `femto.v` reúne elementos de un sistema basado en el núcleo RISC-V FemtoRV32, acceso a memoria y periféricos. La memoria técnica describe la integración de **UART** y comunicación **SPI** para memorias externas.

### 3. Comunicación SPI y memorias

Se estudian interfaces para **Flash** y **RAM SPI**, incluidas variantes de controladores y una implementación de controlador SPI compartido. El material permite examinar selección de dispositivos, intercambio serial y coordinación de accesos a memoria.

### 4. Verificación y depuración

Se conservan bancos de pruebas Verilog, scripts de prueba, archivos de ensamblador y capturas de señales en formatos **VCD/GTKWave**. El manual de verificación complementa la metodología de pruebas.

### 5. Estudio en FPGA

El informe del gemelo FPGA documenta un estudio de fallas de comunicación SPI, con observaciones sobre comandos y datos de lectura. Los detalles de montaje, resultados y capturas se desarrollan en ese informe.

## Evidencia gráfica

![Representación RTL incluida en el repositorio](RTL.png)

Los diagramas de bloques adicionales se conservan entre los archivos del proyecto.

## Documentación

- [Memoria técnica del semestre](Memoria_Semestral_VLSI_Edwin_Vega.pdf): desarrollo de las actividades y síntesis del aprendizaje.
- [Informe del gemelo FPGA](informe_gemelo_fpga.pdf): estudio específico en FPGA y fallas SPI.
- [Manual de verificación](Manual_Libreria_Verificacion_femto_UN.pdf): metodología y recursos de prueba.

## Conclusiones

El conjunto de actividades conecta fundamentos de diseño secuencial con la integración de procesadores, memorias y periféricos. La combinación de RTL, pruebas, diagramas y estudio en FPGA permite revisar el proceso de diseño y depuración. Los resultados particulares de cada ensayo se consultan en sus evidencias técnicas.


