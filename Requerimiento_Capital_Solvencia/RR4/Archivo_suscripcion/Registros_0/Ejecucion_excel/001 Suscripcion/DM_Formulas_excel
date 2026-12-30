# Documentación de Campos y Fórmulas
## Diversos Misceláneos

### 1. Estructura de la tabla

La tabla comprende las columnas **A:AQ**, con un total de **43 campos**.

Las columnas **AJ:AQ** contienen fórmulas calculadas en Excel.

### 2. Diccionario de campos

| Columna | Campo |
|---|---|
| A | idRegistro |
| B | consecutivo |
| C | numEndoso |
| D | tipoEndoso |
| E | poliza |
| F | asegurado |
| G | Cobertura |
| H | Vigencia |
| I | Fecha_emisión |
| J | inicio_vig |
| K | Fin_vig |
| L | Prima_neta |
| M | Prima_convertida |
| N | Suma_asegurada |
| O | Año |
| P | Ramo o Subramo |
| Q | Tipo de Vehículo |
| R | Tipo de Registro |
| S | Cobertura |
| T | Moneda |
| U | Cve Esq 1 |
| V | Cve Esq 2 |
| W | Cve Esq 3 |
| X | Núm Asegurados |
| Y | Prima Emitida Directa Anualizada |
| Z | Duración Remanente Promedio |
| AA | LMR |
| AB | Duración Promedio |
| AC | PEND2 |
| AD | Registro |
| AE | Txt |
| AF | Identificador de Contrato |
| AG | Tipo de poliza |
| AH | No. Asegurados |
| AI | Tipo reas |
| AJ | TC Prima |
| AK | TC LMR |
| AL | Rec PEA |
| AM | Dif. PEA |
| AN | Val Pol Vigor Ini |
| AO | Val Pol Vigor Fin |
| AP | Cong End Neg |
| AQ | Cong End Pos |

### 3. Fórmulas calculadas

Las fórmulas comienzan en la fila 2 y corresponden a las columnas AJ:AQ.

| Columna | Campo | Fórmula Excel |
|---|---|---|
| AJ | TC Prima | `=REDONDEAR(M2/L2,4)` |
| AK | TC LMR | `=REDONDEAR(AA2/N2,4)` |
| AL | Rec PEA | `=(M2/(K2-J2))*365` |
| AM | Dif. PEA | `=Y2-AL2` |
| AN | Val Pol Vigor Ini | `=SI(J2>FECHA(O2,11,30),1,0)` |
| AO | Val Pol Vigor Fin | `=SI(K2<=FECHA(O2,11,30),1,0)` |
| AP | Cong End Neg | `=SI(Y(D2="D",O(L2>0,N2>0)),1,0)` |
| AQ | Cong End Pos | `=SI(Y(D2<>"D",O(L2<0,N2<0)),1,0)` |

### 4. Descripción de las fórmulas

#### 4.1. TC Prima (AJ)

Calcula la relación entre la prima convertida y la prima neta.

**Fórmula:** `=REDONDEAR(M2/L2,4)`

#### 4.2. TC LMR (AK)

Calcula la relación entre el LMR y la suma asegurada.

**Fórmula:** `=REDONDEAR(AA2/N2,4)`

#### 4.3. Rec PEA (AL)

Calcula la prima convertida anualizada considerando los días
comprendidos entre el inicio y el fin de vigencia.

**Fórmula:** `=(M2/(K2-J2))*365`

#### 4.4. Dif. PEA (AM)

Determina la diferencia entre la prima emitida directa anualizada
y la prima anualizada recalculada.

**Fórmula:** `=Y2-AL2`

#### 4.5. Val Pol Vigor Ini (AN)

Identifica los registros cuya fecha de inicio de vigencia
es posterior al 30 de noviembre del año de referencia.

**Fórmula:** `=SI(J2>FECHA(O2,11,30),1,0)`

#### 4.6. Val Pol Vigor Fin (AO)

Identifica los registros cuya fecha de fin de vigencia
es anterior o igual al 30 de noviembre del año de referencia.

**Fórmula:** `=SI(K2<=FECHA(O2,11,30),1,0)`

#### 4.7. Cong End Neg (AP)

Identifica registros con tipo de endoso "D" que presentan
prima neta o suma asegurada positiva.

**Fórmula:** `=SI(Y(D2="D",O(L2>0,N2>0)),1,0)`

#### 4.8. Cong End Pos (AQ)

Identifica registros con tipo de endoso distinto de "D"
que presentan prima neta o suma asegurada negativa.

**Fórmula:** `=SI(Y(D2<>"D",O(L2<0,N2<0)),1,0)`

### 5. Consideraciones técnicas

- **Rango de la tabla:** A:AQ.
- **Total de columnas:** 43.
- **Columnas con fórmulas documentadas:** AJ:AQ.
- **Total de fórmulas:** 8.
- **Fila inicial:** 2.
- **Ramo:** Diversos Misceláneos.
- **Fecha de corte utilizada:** 30 de noviembre del año de referencia.
- **Herramienta de origen:** Microsoft Excel.

### 6. Observaciones

1. Las fórmulas se conservan conforme a su estructura original.
2. Las referencias son relativas y permiten replicar las fórmulas
   en las filas posteriores.
3. Las columnas AJ y AK utilizan redondeo a cuatro decimales.
4. Las columnas AN:AQ generan indicadores binarios (0 o 1).
5. Las columnas AJ, AK y AL pueden presentar errores de división
   entre cero cuando sus respectivos denominadores sean cero.
6. La documentación puede utilizarse como referencia para
   automatizar la generación de columnas mediante VBA.
