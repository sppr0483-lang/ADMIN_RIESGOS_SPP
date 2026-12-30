Option Explicit

Sub ExportarCodigoColumnasCalculadas()

    Dim tbl As ListObject
    Dim col As ListColumn
    Dim celda As Range
    Dim formula As String
    Dim codigo As String
    Dim ruta As Variant
    Dim archivo As Integer
    Dim nombreColumna As String

    ' Seleccionar la tabla existente
    If ActiveSheet.ListObjects.Count = 0 Then
        MsgBox "La hoja activa no contiene tablas de Excel.", vbExclamation
        Exit Sub
    End If

    Set tbl = ActiveSheet.ListObjects(1)

    codigo = "Option Explicit" & vbCrLf & vbCrLf
    codigo = codigo & "Sub ReconstruirColumnas()" & vbCrLf
    codigo = codigo & "    Dim tbl As ListObject" & vbCrLf
    codigo = codigo & "    Dim col As ListColumn" & vbCrLf
    codigo = codigo & "    Set tbl = ActiveSheet.ListObjects(1)" & vbCrLf & vbCrLf

    For Each col In tbl.ListColumns

        If Not col.DataBodyRange Is Nothing Then

            Set celda = col.DataBodyRange.Cells(1, 1)

            If celda.HasFormula Then

                nombreColumna = Replace(col.Name, """", """""")
                formula = Replace(celda.Formula2, """", """""")

                codigo = codigo & _
                    "    Set col = Nothing" & vbCrLf

                codigo = codigo & _
                    "    On Error Resume Next" & vbCrLf

                codigo = codigo & _
                    "    Set col = tbl.ListColumns(""" & _
                    nombreColumna & """)" & vbCrLf

                codigo = codigo & _
                    "    On Error GoTo 0" & vbCrLf

                codigo = codigo & _
                    "    If col Is Nothing Then" & vbCrLf

                codigo = codigo & _
                    "        Set col = tbl.ListColumns.Add" & vbCrLf

                codigo = codigo & _
                    "        col.Name = """ & nombreColumna & """" & vbCrLf

                codigo = codigo & _
                    "    End If" & vbCrLf

                codigo = codigo & _
                    "    If Not col.DataBodyRange Is Nothing Then" & vbCrLf

                codigo = codigo & _
                    "        col.DataBodyRange.Formula2 = """ & _
                    formula & """" & vbCrLf

                codigo = codigo & _
                    "    End If" & vbCrLf & vbCrLf

            End If

        End If

    Next col

    codigo = codigo & "End Sub" & vbCrLf

    ' Solicitar ubicación del archivo
    ruta = Application.GetSaveAsFilename( _
        InitialFileName:="ColumnasCalculadas.bas", _
        FileFilter:="Modulos VBA (*.bas), *.bas")

    If VarType(ruta) = vbBoolean Then Exit Sub

    archivo = FreeFile

    Open CStr(ruta) For Output As #archivo
    Print #archivo, codigo
    Close #archivo

    MsgBox "Codigo VBA generado correctamente:" & vbCrLf & _
           CStr(ruta), vbInformation

End Sub

