# Proyecto académico VLSI | FemtoRV32

**Repositorio de evidencias de diseño digital, integración y verificación RTL**  
**Universidad Nacional de Colombia**  
**Compilación y presentación del repositorio:** Edwin David Vega Tatis

> **Alcance de esta entrega:** este repositorio reúne archivos de código, pruebas, trazas, diagramas e informes asociados al trabajo académico. La presencia de un archivo de prueba o una captura **no equivale por sí sola a una validación exitosa**. El objetivo de esta entrega es permitir la revisión del trabajo documentado y de sus evidencias, no declarar que el sistema completo esté funcional o validado.

## 1. Resumen

El repositorio agrupa material de trabajo relacionado con el procesador **FemtoRV32** y con bloques de diseño digital en Verilog. Incluye variantes de módulos de memoria e interfaz SPI, archivos de pruebas, trazas de simulación, configuraciones, documentación y un paquete asociado a un gemelo FPGA. También conserva diseños RTL adicionales, como un multiplicador serial, que se distinguen explícitamente del núcleo del procesador.

**Propósito:** ofrecer al evaluador una ruta clara para consultar el código disponible, los materiales técnicos y las evidencias existentes, indicando las limitaciones de verificación.

## 2. Objetivos documentales

- Centralizar el material académico disponible en un repositorio accesible.
- Identificar los bloques RTL y archivos de prueba incluidos.
- Facilitar la revisión de la arquitectura, las interfaces y el material de simulación.
- Relacionar cada afirmación con archivos consultables.
- Diferenciar **material entregado**, **pruebas preparadas** y **resultados demostrados**.

## 3. Componentes del trabajo

### 3.1 Núcleo FemtoRV32

Los archivos `femto.v` y `femto (1).v` se conservan como versiones disponibles del diseño relacionado con el procesador. Su diferencia funcional, estado de integración y correspondencia con una versión final deben establecerse mediante comparación del código y la memoria técnica; **no se presupone equivalencia ni validación**.

### 3.2 Interfaz SPI y memoria

El material incluye controladores SPI (`Unified_SPI_Controller*.v`), interfaces o modelos de memoria (`MappedSPIRAM*.v`, `MappedSPIFlash.v`, `spiram.v`) y un banco de pruebas identificado para el controlador SPI. La lista permite inspeccionar el diseño y las variantes, pero no implica que todas las versiones deban compilarse juntas.

### 3.3 Pruebas y observación de señales

Se incluyen `tb_Unified_SPI_Controller.v`, `test_integration_isa.py`, archivos de ensamblador `test_ram_load*.S`, así como `captura_boot.vcd` y `captura_boot.gtkw`. Son **insumos de revisión**; la ejecución, los criterios de aceptación y el resultado de cada prueba deben confirmarse con su contenido y registros.

### 3.4 Gemelo FPGA

El paquete `gemelo_fpga.zip` y el documento `informe_gemelo_fpga.pdf` están disponibles para revisar el alcance del trabajo asociado a FPGA. No se afirma implementación física exitosa sin constancia verificable en los informes.

### 3.5 Otros bloques RTL

`top.v` identifica explícitamente un **multiplicador serial por corrimiento y suma (shift-add)**. Los archivos `control.v`, `acc.v`, `comp.v`, `lsr.v` y `rsr.v` se agrupan como material RTL adicional relacionado con ese tipo de diseño. **No debe confundirse `top.v` con el top-level del procesador FemtoRV32.**

## 4. Diagramas y evidencias visuales

Las siguientes imágenes están alojadas en la raíz del repositorio y se muestran como evidencia documental. Sus títulos son descriptivos y no atribuyen resultados de pruebas.

### Vista RTL

![Imagen RTL incluida en el repositorio](RTL.png)

### Diagramas de bloques

![Diagrama de bloques 1](bloques-Page-1.drawio%281%29.png)

![Diagrama de bloques 2](bloques-Page-2.drawio%281%29.png)

![Diagrama de bloques 3](bloques-Page-3.drawio%281%29.png)

![Diagrama de bloques 4](bloques-P%C3%A1gina-4.drawio%281%29.png)

> Si alguna imagen no se visualiza, verificar el nombre exacto del archivo en GitHub, incluidos espacios, tildes y paréntesis. Las imágenes no sustituyen los archivos fuente ni los resultados de simulación.

## 5. Inventario de archivos y ruta de revisión

Los enlaces siguientes apuntan a los archivos de la rama `main`. Los nombres con sufijos `(1)`, `(2)` o `(3)` se conservan como fueron cargados; **no se consideran versiones definitivas** por su numeración.

### Núcleo y módulos relacionados

- [femto.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/femto.v)
- [femto (1).v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/femto%20%281%29.v)

### Interfaz SPI y memorias

- [Unified_SPI_Controller.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/Unified_SPI_Controller.v)
- [Unified_SPI_Controller (1).v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/Unified_SPI_Controller%20%281%29.v)
- [Unified_SPI_Controller (2).v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/Unified_SPI_Controller%20%282%29.v)
- [MappedSPIFlash.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/MappedSPIFlash.v)
- [MappedSPIRAM.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/MappedSPIRAM.v)
- [MappedSPIRAM (1).v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/MappedSPIRAM%20%281%29.v)
- [MappedSPIRAM (2).v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/MappedSPIRAM%20%282%29.v)
- [MappedSPIRAM (3).v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/MappedSPIRAM%20%283%29.v)
- [spiram.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/spiram.v)

### Pruebas, trazas y configuración

- [tb_Unified_SPI_Controller.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/tb_Unified_SPI_Controller.v)
- [test_integration_isa.py](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/test_integration_isa.py)
- [test_ram_load.S](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/test_ram_load.S)
- [test_ram_load (1).S](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/test_ram_load%20%281%29.S)
- [captura_boot.vcd](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/captura_boot.vcd)
- [captura_boot.gtkw](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/captura_boot.gtkw)
- [femto_openram.json](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/femto_openram.json)

### Gemelo FPGA y documentación

- [unified_spi_controller_clean.json](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/unified_spi_controller_clean.json)
- [gemelo_fpga.zip](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/gemelo_fpga.zip)
- [informe_gemelo_fpga.pdf](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/informe_gemelo_fpga.pdf)
- [Manual_Libreria_Verificacion_femto_UN.pdf](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/Manual_Libreria_Verificacion_femto_UN.pdf)
- [Memoria_Semestral_VLSI_Edwin_Vega.pdf](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/Memoria_Semestral_VLSI_Edwin_Vega.pdf)

### Ejercicios o diseños RTL adicionales

- [top.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/top.v)
- [control.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/control.v)
- [acc.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/acc.v)
- [comp.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/comp.v)
- [lsr.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/lsr.v)
- [rsr.v](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/rsr.v)

### Diagramas

- [RTL.png](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/RTL.png)
- [bloques-Page-1.drawio(1).png](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/bloques-Page-1.drawio%281%29.png)
- [bloques-Page-2.drawio(1).png](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/bloques-Page-2.drawio%281%29.png)
- [bloques-Page-3.drawio(1).png](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/bloques-Page-3.drawio%281%29.png)

### Material complementario

- [bloques-Página-4.drawio(1).png](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/bloques-P%C3%A1gina-4.drawio%281%29.png)
- [test.7z](https://github.com/edwindavid11/VLSI-FemtoRV32-EdwinVega/blob/main/test.7z)

### Otros recursos

- Carpeta [`assets`](assets/) con material complementario. Se recomienda inspeccionar su contenido antes de citar imágenes o resultados específicos.
- Documento de memoria semestral: referencia principal para contextualizar objetivos, actividades y conclusiones, sujeto a revisión de su contenido.

## 6. Estado de las evidencias

| Elemento | Evidencia disponible | Qué puede concluirse |
|---|---|---|
| Archivos RTL | Fuentes `.v` | Existe material de diseño para inspección; no prueba compilación ni operación correcta. |
| Banco de pruebas SPI | `tb_Unified_SPI_Controller.v` | Existe un banco de pruebas; no se ha acreditado aquí su resultado. |
| Pruebas ISA/carga de RAM | `test_integration_isa.py`, `test_ram_load*.S` | Existen insumos de prueba; faltan resultados reproducibles y criterios de aprobación. |
| Trazas de arranque | `captura_boot.vcd`, `captura_boot.gtkw` | Hay archivos de visualización de señales; su interpretación requiere abrirlos. |
| Diagramas | `RTL.png`, `bloques-*.png` | Existen representaciones gráficas; deben contrastarse con el código. |
| Gemelo FPGA | ZIP e informe PDF | Existe documentación/paquete; el estado funcional debe verificarse en el informe. |
| Síntesis/configuración | Archivos JSON | Hay artefactos de configuración; no se reportan métricas de área, potencia ni temporización como verificadas. |

**Estado global de validación:** no determinado en este README. Se requiere contrastar cada evidencia con su resultado real antes de calificarla como satisfactoria.

## 7. Cómo revisar el material

1. Leer primero la memoria semestral y el informe del gemelo FPGA para identificar el alcance declarado.
2. Inspeccionar `femto.v` y sus variantes, diferenciando el núcleo de los módulos periféricos.
3. Revisar el controlador SPI y el banco de pruebas correspondiente.
4. Abrir las trazas `.vcd` con un visor compatible y utilizar `.gtkw` si corresponde a la misma captura.
5. Contrastar los diagramas con los módulos y conexiones del código.
6. Revisar los resultados y limitaciones consignados en los informes antes de emitir una conclusión técnica.

### Reproducción de simulaciones

**No se proporciona un comando universal de compilación o simulación** porque el repositorio contiene variantes de archivos y distintos diseños, y no se ha identificado una configuración única validada. Antes de ejecutar:

- Seleccionar el módulo superior correcto para **cada** diseño.
- Identificar dependencias y evitar compilar simultáneamente variantes con nombres de módulo duplicados.
- Revisar parámetros, memorias de inicialización, rutas de archivos y herramientas requeridas.
- Ejecutar los bancos de pruebas pertinentes y conservar consola, trazas y criterios de aprobación.

Esto evita presentar instrucciones no comprobadas como si fueran reproducibles.

## 8. Alcance y limitaciones

- Este repositorio funciona como **entrega documental y de evidencias del trabajo académico**.
- No se declara funcionamiento integral del FemtoRV32, cumplimiento completo de ISA, éxito de simulación, síntesis cerrada ni implementación física sin soporte verificable.
- No se atribuye la autoría individual de todos los módulos o imágenes a una sola persona. Los archivos se presentan como material del trabajo académico reunido para revisión.
- Los duplicados y variantes se conservan por trazabilidad; conviene depurarlos únicamente después de identificar sus diferencias.
- Los informes y el código son las fuentes para precisar logros, dificultades y trabajo pendiente.

## 9. Aspectos por verificar durante la evaluación

- [ ] Confirmar la versión del núcleo y el módulo superior usado en integración.
- [ ] Relacionar cada prueba con un resultado, fecha, herramienta y criterio de aprobación.
- [ ] Identificar diferencias entre variantes SPI y RAM.
- [ ] Verificar que los diagramas correspondan a la implementación documentada.
- [ ] Confirmar alcance y evidencias del gemelo FPGA.
- [ ] Documentar herramientas/versiones y comandos reproducibles cuando estén disponibles.
- [ ] Confirmar autores y contribuciones del equipo según la documentación académica.

## 10. Conclusión

La entrega permite revisar de forma centralizada el material RTL, los recursos de simulación, los diagramas y los informes relacionados con el proyecto académico FemtoRV32 y otros ejercicios de diseño digital. Su principal valor es la **trazabilidad de lo trabajado**. Cualquier afirmación adicional sobre funcionamiento, rendimiento o cumplimiento deberá respaldarse con resultados verificables.

---

**Nota para el evaluador:** el contenido de este README es una guía de navegación del repositorio, no un acta de aceptación técnica ni una certificación de funcionamiento.

