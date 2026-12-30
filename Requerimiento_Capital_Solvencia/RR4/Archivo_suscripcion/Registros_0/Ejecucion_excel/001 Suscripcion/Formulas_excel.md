
Sean los campos:

# Trazabilidad de campos de Excel (A:AX)

Se documenta la correspondencia de los 50 campos, respetando el orden de columnas de Excel, así como las fórmulas proporcionadas para los campos calculados.

## 1. Correspondencia de campos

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
| N | SA_MAX |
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
| AI | Suma_asegurada |
| AJ | Suma_asegurada_CONVERTIDA |
| AK | Tipo reas |
| AL | SA aplicable |
| AM | LMR aplicable |
| AN | Signo No. Asegurados |
| AO | Identificador T_CON_REAS |
| AP | TC Prima |
| AQ | TC LMR de SA MAX |
| AR | TC LMR de SA global |
| AS | Rec PEA |
| AT | Dif. PEA |
| AU | Val Pol Vigor Ini |
| AV | Val Pol Vigor Fin |
| AW | Cong End Neg |
| AX | Cong End Pos |

## 2. Fórmulas y trazabilidad de campos calculados

Las fórmulas se transcriben sin alterar su lógica y corresponden a la fila 2.

| Columna | Campo | Fórmula de Excel | Descripción |
|---|---|---|---|
| AL | SA aplicable | `=SI(AK2="Facultativo",AI2,N2)` | Selecciona `Suma_asegurada` para reaseguro facultativo y `SA_MAX` en otro caso. |
| AM | LMR aplicable | `=SI(AK2="Facultativo",AJ2,AA2)` | Selecciona `Suma_asegurada_CONVERTIDA` para reaseguro facultativo y `LMR` en otro caso. |
| AN | Signo No. Asegurados | `=SI(D2="A",AH2,-AH2)` | Conserva el signo del número de asegurados si el endoso es `A`; lo invierte en otro caso. |
| AO | Identificador T_CON_REAS | `=SI(AK2="Facultativo",0,1)` | Indicador: 0 para facultativo y 1 para los demás tipos. |
| AP | TC Prima | `=REDONDEAR(AA2/N2,4)` | Cociente entre `LMR` y `SA_MAX`, redondeado a cuatro decimales. |
| AQ | TC LMR de SA MAX | `=REDONDEAR(AA2/N2,4)` | Mismo cociente que AP, conforme a la fórmula proporcionada. |
| AR | TC LMR de SA global | `=REDONDEAR(AJ2/AI2,4)` | Cociente entre `Suma_asegurada_CONVERTIDA` y `Suma_asegurada`. |
| AS | Rec PEA | `=(M2/(K2-J2))*365` | Anualiza `Prima_convertida` usando la duración entre `inicio_vig` y `Fin_vig`. |
| AT | Dif. PEA | `=Y2-AS2` | Diferencia entre la prima emitida directa anualizada y la recalculada. |
| AU | Val Pol Vigor Ini | `=SI(J2>FECHA(O2,11,30),1,0)` | Marca 1 si el inicio de vigencia es posterior al 30 de noviembre del año en O. |
| AV | Val Pol Vigor Fin | `=SI(K2<=FECHA(O2,11,30),1,0)` | Marca 1 si el fin de vigencia es anterior o igual al 30 de noviembre del año en O. |
| AW | Cong End Neg | `=SI(Y(D2="D",O(L2>0,AI2>0)),1,0)` | Marca 1 para endoso `D` con prima neta o suma asegurada positiva. |
| AX | Cong End Pos | `=SI(Y(D2<>"D",O(L2<0,AI2<0)),1,0)` | Marca 1 para endoso distinto de `D` con prima neta o suma asegurada negativa. |

## 3. Consideraciones de control y reproducibilidad

1. Se preserva el orden original de las columnas `A:AX`.
2. `Cobertura` aparece tanto en `G` como en `S`; se mantienen ambos campos para conservar la estructura original.
3. Los 13 campos calculados documentados ocupan `AL:AX`.
4. Las columnas `AP` y `AQ` tienen fórmulas idénticas en la información recibida; conviene confirmar si esto es intencional.
5. La fórmula de `AS` usa `Prima_convertida` (`M`), no `Prima_neta` (`L`).
6. Las validaciones `AU` y `AV` emplean una fecha fija de corte al **30 de noviembre** del año indicado en `O`.
7. Las condiciones de `AW` y `AX` usan `O()`: basta que uno de los dos importes cumpla la condición, además del criterio del tipo de endoso.
8. Las divisiones de `AP`, `AQ`, `AR` y `AS` no contemplan explícitamente denominadores iguales a cero.
9. Se recomienda conservar tipos de datos de identificadores, fechas e importes durante la reproducción del proceso.

> **Alcance:** esta documentación describe la estructura y las reglas suministradas; no constituye una validación independiente de su corrección técnica o de los resultados.


\begin{itemize}
    \item \textbf{SA aplicable:}
    \texttt{SI(AK2="Facultativo",AI2,N2)}

    \item \textbf{LMR aplicable:}
    \texttt{SI(AK2="Facultativo",AJ2,AA2)}

    \item \textbf{Signo No. Asegurados:}
    \texttt{SI(D2="A",AH2,-AH2)}

    \item \textbf{Identificador T\_CON\_REAS:}
    \texttt{SI(AK2="Facultativo",0,1)}

    \item \textbf{TC Prima:}
    \texttt{REDONDEAR(AA2/N2,4)}

    \item \textbf{TC LMR de SA MAX:}
    \texttt{REDONDEAR(AA2/N2,4)}

    \item \textbf{TC LMR de SA global:}
    \texttt{REDONDEAR(AJ2/AI2,4)}

    \item \textbf{Rec PEA:}
    \texttt{(M2/(K2-J2))*365}

    \item \textbf{Dif. PEA:}
    \texttt{Y2-AS2}

    \item \textbf{Val Pol Vigor Ini:}
    \texttt{SI(J2>FECHA(O2,11,30),1,0)}

    \item \textbf{Val Pol Vigor Fin:}
    \texttt{SI(K2<=FECHA(O2,11,30),1,0)}

    \item \textbf{Cong End Neg:}
    \texttt{SI(Y(D2="D",O(L2>0,AI2>0)),1,0)}

    \item \textbf{Cong End Pos:}
    \texttt{SI(Y(D2<>"D",O(L2<0,AI2<0)),1,0)}
\end{itemize}
