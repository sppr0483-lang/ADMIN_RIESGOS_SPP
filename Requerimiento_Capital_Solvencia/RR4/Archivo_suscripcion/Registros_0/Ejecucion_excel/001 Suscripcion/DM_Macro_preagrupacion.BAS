Option Explicit

Sub ReconstruirColumnas()
    Dim tbl As ListObject
    Dim col As ListColumn
    Set tbl = ActiveSheet.ListObjects(1)

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("SA aplicable")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "SA aplicable"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(AK2=""Facultativo"",AI2,N2)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("LMR aplicable")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "LMR aplicable"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(AK2=""Facultativo"",AJ2,AA2)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Signo No. Asegurados")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Signo No. Asegurados"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(D2=""A"",AH2,-AH2)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Identificador T_CON_REAS")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Identificador T_CON_REAS"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(AK2=""Facultativo"",0,1)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("TC Prima")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "TC Prima"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=ROUND(M2/L2,4)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("TC LMR de SA MAX")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "TC LMR de SA MAX"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=ROUND(AA2/N2,4)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("TC LMR de SA global")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "TC LMR de SA global"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=ROUND(AJ2/AI2,4)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Rec PEA")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Rec PEA"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=(M2/(K2-J2))*365"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Dif. PEA")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Dif. PEA"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=Y2-AW2"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Val Pol Vigor Ini")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Val Pol Vigor Ini"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(J2>DATE(O2,11,30),1,0)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Val Pol Vigor Fin")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Val Pol Vigor Fin"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(K2<=DATE(O2,11,30),1,0)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Cong End Neg")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Cong End Neg"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(AND(D2=""D"",OR(L2>0,AI2>0)),1,0)"
    End If

    Set col = Nothing
    On Error Resume Next
    Set col = tbl.ListColumns("Cong End Pos")
    On Error GoTo 0
    If col Is Nothing Then
        Set col = tbl.ListColumns.Add
        col.Name = "Cong End Pos"
    End If
    If Not col.DataBodyRange Is Nothing Then
        col.DataBodyRange.Formula2 = "=IF(AND(D2<>""D"",OR(L2<0,AI2<0)),1,0)"
    End If

End Sub

