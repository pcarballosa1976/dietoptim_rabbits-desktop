'==================================================================================
'
'  Simplex.bas - Código de implementación del Método Simplex para solucionar un
'  Problema de la Dieta.
'
'  Copyright (C) 2025 Cuban Solutions
'
'  El código forma parte del programa DietOptimRabbits para calcular la dieta
'  óptima para conejos disponible en mi blog personal en:
'  http://cubansolutions.blogspot.com
'
'  En mi blog también puede encontrar otros software gratis, además de info sobre
'  matemáticas y programación en diferentes lenguajes de cómputo, y artículos y
'  otros escritos de temática variada.
'
'==================================================================================

DECLARE Function LookUpIngoingVariableCol(SimplexTable() As Double) As Integer
DECLARE Function LookUpOutgoingVariableRow(SimplexTable() As Double, IngoingVariableCol As Integer) As Integer
DECLARE Sub UpdateOutgoingVariableRow(SimplexTable() As Double, OutgoingVariableRow As Integer, IngoingVariableCol As Integer)
DECLARE Sub UpdateSimplexTable(SimplexTable() As Double, SimplexTablePrevious() As Double, OutgoingVariableRow As Integer, IngoingVariableCol As Integer)

Function LookUpIngoingVariableCol(SimplexTable() As Double) As Integer
    Dim Value As Double
    Dim i As Integer
    LookUpIngoingVariableCol = 0
    Value = 0
	
    For i = 3 To Ubound(SimplexTable, 2) - 1
        If SimplexTable(1, i) < Value Then
            LookUpIngoingVariableCol = i
            Value = SimplexTable(1, i) 
        End If
    Next i
End Function

Function LookUpOutgoingVariableRow(SimplexTable() As Double, IngoingVariableCol As Integer) As Integer
    Dim Value As Double
    Dim Temp As Double
    Dim i As Integer
    LookUpOutgoingVariableRow = 0
    Value = -1
	ShowMessage(STR$(Ubound(SimplexTable, 2) - 1))
    For i = 2 To UBound(SimplexTable)
        If SimplexTable(i, IngoingVariableCol) > 0 Then
            If Value <= 0 Then
                LookUpOutgoingVariableRow = i
                Value = SimplexTable(i, UBound(SimplexTable,2)) / SimplexTable(i, IngoingVariableCol) 
            Else
                Temp = SimplexTable(i, UBound(SimplexTable,2)) / SimplexTable(i, IngoingVariableCol)
                If Temp < Value Then
                    LookUpOutgoingVariableRow = i
                    Value = Temp
                End If    
            End If    
        End If 
    Next i    
End Function

Sub UpdateOutgoingVariableRow(SimplexTable() As Double, OutgoingVariableRow As Integer, IngoingVariableCol As Integer)
    Dim i As Integer
    Dim Pivot As Double
    Pivot = SimplexTable(OutgoingVariableRow, IngoingVariableCol)
    For i = 3 To UBound(SimplexTable, 2)
        SimplexTable(OutgoingVariableRow, i) = SimplexTable(OutgoingVariableRow, i) / Pivot
    Next i
    SimplexTable(OutgoingVariableRow, 1) = IngoingVariableCol
End Sub

Sub UpdateSimplexTable(SimplexTable() As Double, SimplexTablePrevious() As Double, OutgoingVariableRow As Integer, IngoingVariableCol As Integer)
	Dim i As Integer
    Dim j As Integer
	
    For i = 1 To UBound(SimplexTable)
        For j = 1 To UBound(SimplexTable, 2)
            SimplexTablePrevious(i, j) = SimplexTable(i, j)
        Next j             
    Next i

    For i = 1 To UBound(SimplexTable)
        If OutgoingVariableRow <> i Then
            For j = 3 To UBound(SimplexTable, 2)
                SimplexTable(i, j) = SimplexTablePrevious(i, j) - ((SimplexTablePrevious(OutgoingVariableRow, j) * SimplexTablePrevious(i, IngoingVariableCol)) / SimplexTablePrevious(OutgoingVariableRow, IngoingVariableCol))
            Next j
        End If             
    Next i
End Sub
