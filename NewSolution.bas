'==================================================================================
'
'  NewSolution.bas - Formulario para la entrada de los datos de formulación de
'  un Problema de la Dieta para encontrar la solución.
'  
'  El formulario recorre las distintas fases para la conformación de un problema:
'
'  1-Especificación del grupo de animales y la descripción de la presente solución.
'  2-Especificación de los alimentos a tener en cuenta en la optimización.
'  3-Obtención de la solución óptima y reporte de los resultados en forma de texto.
'
'  Copyright (C) 2025 Cuban Solutions
'
'  Este programa está publicado en http://cubansolutions.blogspot.com para su
'  descarga y uso gratuitos. 
'
'==================================================================================

DECLARE SUB NSMainFormShow()
DECLARE SUB NSMainFormClose (Action AS INTEGER)
DECLARE SUB NSPreviousButtonClick (Sender AS QBUTTON)
DECLARE SUB NSNextButtonClick (Sender AS QBUTTON)
DECLARE SUB NSFinishButtonClick (Sender AS QBUTTON)
DECLARE SUB NSAddFoodsToSelectionCoolBtnClick(Sender AS QCOOLBTN)
DECLARE SUB NSDeleteFoodsFromSelectionCoolBtnClick(Sender AS QCOOLBTN)

Dim NSStep As Integer
Dim NSRow As Integer

CREATE NSMainForm AS QFORM
    Caption = "Nueva Solución"
    Width = 545
    Height = 412
    BorderStyle = bsSingle
    Center
	OnShow = NSMainFormShow
    OnClose = NSMainFormClose
    CREATE NSTopPanel AS QPANEL
        Left = 0
        Top = 0
        Width = 539
        Height = 70
        Align = alTop
        TabOrder = 0
        CREATE NSTopCommentTitleLabel AS QLABEL
            Caption = "Nueva Solución"
            Left = 15
            Top = 13
            Width = 100
        END CREATE
        CREATE NSTopCommentTextLabel AS QLABEL
            Caption = "La definición de un problema y su resolución según las necesidades de un grupo de animales y los alimentos a tener en cuenta para su alimentación.
            Left = 15
            Top = 30
            Width = 515
            Height = 62
            Wordwrap = 1
        END CREATE
    END CREATE
    CREATE NSMainPanel_1 AS QPANEL
        Left = 0
        Top = 82
        Width = 539
        Height = 100
        Align = alClient
        TabOrder = 1
		Visible = True
		CREATE NSStepDescription_1 AS QLABEL
            Caption = "Paso 1: Introduzca una descripción y seleccione un grupo de animales para utilizar las necesidades definidas."
            Left = 10
            Top = 10
        END CREATE
        CREATE NSDescriptionLabel AS QLABEL
            Caption = "Descripción:"
            Left = 160
            Top = 40
        END CREATE
        CREATE NSDescriptionEdit AS QEDIT
            Text = ""
            Left = 221
            Top = 38
            Width = 250
            MaxLength = 100
            TabOrder = 1
            ReadOnly = False
        END CREATE
        CREATE NSAnimalGroupsLabel AS QLABEL
            Caption = "Grupo de animales:"
            Left = 128
            Top = 76
        END CREATE
        CREATE NSAnimalGroupsCombobox AS QCOMBOBOX
            Left = 221
            Top = 74
            Width = 210
			DropDownCount = 6
			Style = csDropDownList '2
			Sorted = True
            TabOrder = 2
        END CREATE               
    END CREATE
	CREATE NSMainPanel_2 AS QPANEL
        Left = 0
        Top = 82
        Width = 539
        Height = 100
        Align = alClient
        TabOrder = 1
		Visible = False
		CREATE NSStepDescription_2 AS QLABEL
            Caption = "Paso 2: La lista superior muestra los alimentos disponibles, seleccione los alimentos a tener en cuenta."
            Left = 10
            Top = 10
        END CREATE
        CREATE NSFoodsStringGrid AS QSTRINGGRID
            AddOptions(goRowSelect)
			Left = 6
            Top = 26
			DefaultRowHeight = 18
			DefaultColWidth = 80
			FixedRows = 1
			RowCount = 1
			FixedCols = 0
            ColCount = 9
			Height = 100
			Width = 526
			ColWidths(0) = 0
			ColWidths(1) = 210
			ColWidths(2) = 50
			ColWidths(3) = 70
			ColWidths(4) = 60
			ColWidths(5) = 60
			ColWidths(6) = 60
			ColWidths(7) = 60
			ColWidths(8) = 70
			Cell(1,0) = " Descripción"
			Cell(2,0) = " MS (%)"
			Cell(3,0) = " ED (MJ/Kg)"
			Cell(4,0) = " PB (g/Kg)"
			Cell(5,0) = " FB (g/Kg)"
			Cell(6,0) = " Ca (g/Kg)"
			Cell(7,0) = " P (g/Kg)"
			Cell(8,0) = " Costo ($/Kg)"
        END CREATE
		CREATE NSAddFoodCoolBtn AS QCOOLBTN
            BMPHandle = POINTDOWN_ICON
            Left = 228
            Top = 132
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Agregar alimento a selección."
            NumBMPs = 1
            OnClick = NSAddFoodsToSelectionCoolBtnClick
        END CREATE
        CREATE NSDeleteFoodCoolBtn AS QCOOLBTN
            BMPHandle = POINTUP_ICON
            Left = 288
            Top = 132
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Eliminar alimento de selección."
            NumBMPs = 1
            OnClick = NSDeleteFoodsFromSelectionCoolBtnClick
        END CREATE
		CREATE NSSelectedFoodsStringGrid AS QSTRINGGRID
            AddOptions(goRowSelect)
			Left = 6
            Top = 164
			DefaultRowHeight = 18
			DefaultColWidth = 80
			FixedRows = 1
			RowCount = 1
			FixedCols = 0
            ColCount = 9
			Height = 100
			Width = 526
			ColWidths(0) = 0
			ColWidths(1) = 210
			ColWidths(2) = 50
			ColWidths(3) = 70
			ColWidths(4) = 60
			ColWidths(5) = 60
			ColWidths(6) = 60
			ColWidths(7) = 60
			ColWidths(8) = 70
			Cell(1,0) = " Descripción"
			Cell(2,0) = " MS (%)"
			Cell(3,0) = " ED (MJ/Kg)"
			Cell(4,0) = " PB (g/Kg)"
			Cell(5,0) = " FB (g/Kg)"
			Cell(6,0) = " Ca (g/Kg)"
			Cell(7,0) = " P (g/Kg)"
			Cell(8,0) = " Costo ($/Kg)"
        END CREATE
    END CREATE
	CREATE NSMainPanel_3 AS QPANEL
        Left = 0
        Top = 82
        Width = 539
        Height = 100
        Align = alClient
        TabOrder = 1
		Visible = False
        CREATE NSStepDescription_3 AS QLABEL
            Caption = "Paso 3: Todos los datos han sido recolectados, presione el botón Finalizar para calcular resultados."
            Left = 10
            Top = 10
        END CREATE
		CREATE NSResultsRichedit AS QRichedit
			Left = 6
            Top = 26
			Height = 200
			Width = 526
			ScrollBars = ssBoth '3
			Wordwrap = False
			ReadOnly = True
        END CREATE
		CREATE NSSaveResultsCoolBtn AS QCOOLBTN
            BMPHandle = RESULTSSAVE_ICON
            Left = 500
            Top = 232
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Guardar texto de resultados..."
            NumBMPs = 1
            'OnClick = FDPreviousCoolBtnClick
        END CREATE
    END CREATE
    CREATE NSToolsPanel AS QPANEL
        Left = 0
        Top = 282
        Width = 539
        Height = 40
        Align = alBottom
        TabOrder = 2
        CREATE NSPreviousButton AS QBUTTON
			Caption = "<- &Anterior"
            Left = 240
            Top = 10
            Width = 80
            Height = 22
            ShowHint = 1
            Hint = "Anterior"
			TabOrder = 3
            OnClick = NSPreviousButtonClick
        END CREATE
        CREATE NSNextButton AS QBUTTON
            Caption = "&Siguiente ->"
            Left = 330
            Top = 10
            Width = 80
            Height = 22
            ShowHint = 1
            Hint = "Siguiente"
            TabOrder = 4
            OnClick = NSNextButtonClick
        END CREATE
        CREATE NSFinishButton AS QBUTTON
            Caption = "&Finalizar"
            Left = 420
            Top = 10
            Width = 80
            Height = 22
            ShowHint = 1
            Hint = "Finalizar"
            TabOrder = 5
            OnClick = NSFinishButtonClick
        END CREATE
    END CREATE
END CREATE

'--------- Subroutines ---------

SUB NSMainFormShow()
	NSStep = 1
END SUB

SUB NSMainFormClose (Action AS INTEGER)
    
END SUB

SUB NSPreviousButtonClick (Sender AS QBUTTON)
    If NSStep > 1 Then
		NSStep = NSStep - 1
		Select Case NSStep
			Case 1
				NSMainPanel_1.Visible = True
				NSMainPanel_2.Visible = False
				NSMainPanel_3.Visible = False
				NSPreviousButton.Enabled = False
			Case 2
				NSMainPanel_1.Visible = False
				NSMainPanel_2.Visible = True
				NSMainPanel_3.Visible = False
				NSNextButton.Enabled = True
				NSFinishButton.Enabled = False
		End Select
	End If
END SUB

SUB NSNextButtonClick (Sender AS QBUTTON)
    If NSStep < 3 Then
		NSStep = NSStep + 1
		Select Case NSStep
			Case 2
				If NSDescriptionEdit.Text = "" Then
					MessageDlg("La descripción para la solución no puede estar vacía.", mtInformation, mbOk, 0)
					NSStep = NSStep - 1
					Exit Sub
				Else
					If MainDBFTable.Connect(CurDir$ + "\data\" + "SOLTIONS.DBF") = False Then
						MessageDlg("La tabla 'SOLTIONS.DBF' no se encuentra en la carpeta 'data' del programa o no es válida.", mtInformation, mbOk, 0)
						NSStep = NSStep - 1
						Exit Sub
					End If
	
					With MainDBFTable
						If .Locate("DESC", NSDescriptionEdit.Text, False) = True Then
							MessageDlg("La descripción especificada para la solución existe, debe especificar otra descripción no utilizada previamente.", mtInformation, mbOk, 0)
							.Close
							NSStep = NSStep - 1
							Exit Sub
						End If
						.Close
					End With
				End If
				
				If NSAnimalGroupsCombobox.Text = "" Then
					MessageDlg("Es necesario escoger un grupo de animales de la lista.", mtInformation, mbOk, 0)
					NSStep = NSStep - 1
					Exit Sub
				End If
				
				NSMainPanel_1.Visible = False
				NSMainPanel_2.Visible = True
				NSMainPanel_3.Visible = False
				NSPreviousButton.Enabled = True
			Case 3
				If NSSelectedFoodsStringGrid.RowCount < SIMPLEX_MIN_VARIABLES + 1 Then 
					MessageDlg("Es necesario seleccionar por lo menos " + STR$(SIMPLEX_MIN_VARIABLES) + " alimentos para la solución.", mtInformation, mbOk, 0)
					NSStep = NSStep - 1
					Exit Sub			
				End If
				
				If NSSelectedFoodsStringGrid.RowCount > SIMPLEX_MAX_VARIABLES + 1 Then 
					MessageDlg("Es necesario seleccionar no más de " + STR$(SIMPLEX_MAX_VARIABLES) + " alimentos para la solución.", mtInformation, mbOk, 0)
					NSStep = NSStep - 1
					Exit Sub			
				End If
				
				NSMainPanel_1.Visible = False
				NSMainPanel_2.Visible = False
				NSMainPanel_3.Visible = True
				NSNextButton.Enabled = False
				NSFinishButton.Enabled = True
		End Select
	End If
END SUB

SUB NSFinishButtonClick (Sender AS QBUTTON)  
	Dim i As Integer, j As Integer
	Dim NumbersOfFoodsSelected As Integer
	Dim OutputLines As String
	Dim Steps As Integer
	
	Dim IndependentTerms(1 To SIMPLEX_TABLE_MAX_RESTRICTIONS) As Double
	
	NumbersOfFoodsSelected = NSSelectedFoodsStringGrid.RowCount - 1
	
    ReDim SimplexTable(1 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1, 1 To SIMPLEX_TABLE_RESERVED_COLUMS + NumbersOfFoodsSelected + 2 * SIMPLEX_TABLE_MAX_RESTRICTIONS + 1) As Double
	ReDim SimplexTablePrevious(1 To UBound(SimplexTable), 1 To UBound(SimplexTable, 2)) As Double
	
	If MainDBFTable.Connect(CurDir$ + "\data\" + "ANGROUPS.DBF") = False Then
        MessageDlg("La tabla 'ANGROUPS.DBF' no se encuentra en la carpeta 'data' del programa o no es válida.", mtInformation, mbOk, 0)
        Exit Sub
    End If
	
	'Obteniendo las necesidades de nutrientes de un individuo del grupo de animales seleccionado.
	With MainDBFTable
		If .Locate("DESC", NSAnimalGroupsCombobox.Text, False) = True Then
			For i = 1 To UBound(IndependentTerms)
				Select Case i
					Case 1
						IndependentTerms(1) = Val(.FieldByName("DE"))
					Case 2
						IndependentTerms(2) = Val(.FieldByName("GP"))
					Case 3
						IndependentTerms(3) = Val(.FieldByName("GF"))
					Case 4
						IndependentTerms(4) = Val(.FieldByName("Ca"))
					Case 5
						IndependentTerms(5) = Val(.FieldByName("P"))
				End Select
			Next i
		Else
			MessageDlg("El grupo de animales no ha sido encontrado, no se continuará con la operación en curso.", mtInformation, mbOk, 0)
			.Close
			Exit Sub
		End If
		.Close
	End With
	
	NSResultsRichedit.Clear
	
	NSResultsRichedit.AddStrings("Definición de variables de decisión:")
	NSResultsRichedit.AddStrings("")
	
	For i = 1 To NumbersOfFoodsSelected
		NSResultsRichedit.AddStrings("X-" + STR$(i) + ": " + "Cantidad de kilogramos de " + NSSelectedFoodsStringGrid.Cell(1, i) + " a consumir diariamente.")
	Next i
	
	NSResultsRichedit.AddStrings("")
	
	'Rellenando la tabla del método simplex con los datos del modelo matemático.
	For j = 1 To UBound(SimplexTable, 2)
		For i = 1 To UBound(SimplexTable)
			If j = 1 Then
				If j = i Then
					SimplexTable(i, j) = 0
				Else
					SimplexTable(i, j) = UBound(SimplexTable, 2) - UBound(SimplexTable) - 1 + i
				End If
			ElseIf j = 2 Then
				If i = 1 Then
					SimplexTable(i, j) = 1
				Else
					SimplexTable(i, j) = 0
				End If
			ElseIf (j > 2) And (j < NSSelectedFoodsStringGrid.RowCount + SIMPLEX_TABLE_RESERVED_COLUMS) Then
				If i = 1 Then
					SimplexTable(i, j) = Val(NSSelectedFoodsStringGrid.Cell(NSSelectedFoodsStringGrid.ColCount - 1, j - SIMPLEX_TABLE_RESERVED_COLUMS))
				Else
					SimplexTable(i, j) = Val(NSSelectedFoodsStringGrid.Cell(i + 1 , j - SIMPLEX_TABLE_RESERVED_COLUMS))
				End If
			ElseIf (j >= NSSelectedFoodsStringGrid.RowCount + SIMPLEX_TABLE_RESERVED_COLUMS) And (j < UBound(SimplexTable, 2)) Then
				If j < NSSelectedFoodsStringGrid.RowCount + SIMPLEX_TABLE_RESERVED_COLUMS + SIMPLEX_TABLE_MAX_RESTRICTIONS Then
					If i = 1 Then
						SimplexTable(i, j) = 0
					Else
						If i = (j - NSSelectedFoodsStringGrid.RowCount) Then
							SimplexTable(i, j) = -1
						Else
							SimplexTable(i, j) = 0
						End If
					End If
				Else
					If i = 1 Then
						SimplexTable(i, j) = SIMPLEX_TABLE_M_VALUE
					Else
						If i = (j - NSSelectedFoodsStringGrid.RowCount - SIMPLEX_TABLE_MAX_RESTRICTIONS) Then
							SimplexTable(i, j) = 1
						Else
							SimplexTable(i, j) = 0
						End If
					End If
				End If
			Else
				If i = 1 Then
					SimplexTable(i, j) = 0
				Else
					SimplexTable(i, j) = IndependentTerms(i - 1)
				End If
			End If
		Next i
	Next j
	
	'Escribir función objetivo
	NSResultsRichedit.AddStrings("Función objetivo:")
	NSResultsRichedit.AddStrings("")
	OutputLines = ""
	For j = SIMPLEX_TABLE_RESERVED_COLUMS + 1 To SIMPLEX_TABLE_RESERVED_COLUMS + NumbersOfFoodsSelected
		OutputLines = OutputLines + STR$(RoundX(SimplexTable(1, j), 2)) + "*" + "X-" + STR$(j - SIMPLEX_TABLE_RESERVED_COLUMS)
		If j < SIMPLEX_TABLE_RESERVED_COLUMS + NumbersOfFoodsSelected Then
			OutputLines = OutputLines + " + "
		End If 
	Next J
	NSResultsRichedit.AddStrings("Min Z = " + OutputLines)
	NSResultsRichedit.AddStrings("")
	
	'Escribir restricciones
	NSResultsRichedit.AddStrings("Sujeto a las restricciones:")
	NSResultsRichedit.AddStrings("")
	For i = 2 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1
		OutputLines = ""
		For j = SIMPLEX_TABLE_RESERVED_COLUMS + 1 To SIMPLEX_TABLE_RESERVED_COLUMS + NumbersOfFoodsSelected
			OutputLines = OutputLines + STR$(RoundX(SimplexTable(i, j), 2)) + "*" + "X-" + STR$(j - SIMPLEX_TABLE_RESERVED_COLUMS)
			If j < SIMPLEX_TABLE_RESERVED_COLUMS + NumbersOfFoodsSelected Then
				OutputLines = OutputLines + " + "
			End If 
		Next j
		OutputLines += "  >=  " + STR$(IndependentTerms(i - 1))
		NSResultsRichedit.AddStrings(OutputLines)
	Next i
	NSResultsRichedit.AddStrings("")
	
	'Preparando la tabla simplex para iniciar la resolución del modelo matemático.
	For i = 2 To UBound(SimplexTable)
		For j = 3 To UBound(SimplexTable, 2)
			SimplexTable(1, j) = SimplexTable(1, j) - SIMPLEX_TABLE_M_VALUE * SimplexTable(i, j)	
		Next j
	Next i
	
	Dim IngoingVariableCol As Integer
	Dim OutgoingVariableRow As Integer
	
	'Iniciando resolución del problema usando el método simplex.
	IngoingVariableCol = LookUpIngoingVariableCol(SimplexTable)
	'OutgoingVariableRow = LookUpOutgoingVariableRow(SimplexTable, IngoingVariableCol)
	
	If IngoingVariableCol = 0 Then
		MessageDlg("El problema de programación lineal definido con los parámetros indicados no puede ser solucionado.", mtInformation, mbOk, 0)
        NSResultsRichedit.AddStrings("El problema no tiene solución.")
		Exit Sub
	End If
	
	Steps = 0
	
	'Realizando iteraciones para resolver el problema.
	While IngoingVariableCol <> 0
		Steps++
		OutgoingVariableRow = LookUpOutgoingVariableRow(SimplexTable, IngoingVariableCol)
		UpdateOutgoingVariableRow(SimplexTable, OutgoingVariableRow, IngoingVariableCol)
		UpdateSimplexTable(SimplexTable, SimplexTablePrevious, OutgoingVariableRow, IngoingVariableCol) 
		IngoingVariableCol = LookUpIngoingVariableCol(SimplexTable)	
	Wend
	
	'Buscando variables artificiales en la base, en caso de existir con un valor positivo no hay solución factible.
	For i = 2 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1
		If (SimplexTable(i, 1) > SIMPLEX_TABLE_RESERVED_COLUMS + NumbersOfFoodsSelected + SIMPLEX_TABLE_MAX_RESTRICTIONS) And (SimplexTable(i, 1) < UBound(SimplexTable, 2)) And (SimplexTable(i, UBound(SimplexTable, 2)) > 0) Then 
			MessageDlg("El problema de programación lineal definido con los parámetros indicados no puede ser solucionado.", mtInformation, mbOk, 0)
			NSResultsRichedit.AddStrings("El problema no tiene solución factible, en la base existe una o más variables artificiales con valor positivo.")
			Exit Sub
		End if
	Next i
	
	NSResultsRichedit.AddStrings("El problema de programación lineal definido con los parámetros indicados pudo ser solucionado en " + STR$(Steps) + " iteraciones.")
    NSResultsRichedit.AddStrings("")
	NSResultsRichedit.AddStrings("La solución encontrada es:")
	NSResultsRichedit.AddStrings("")
	
	NSResultsRichedit.AddStrings("Min Z = " + STR$(ABS(SimplexTable(1, UBound(SimplexTable, 2)))))
	NSResultsRichedit.AddStrings("")
	NSResultsRichedit.AddStrings("Con los valores de las variables de decisión:")
	NSResultsRichedit.AddStrings("")
	
	Dim Found As Integer
	For i = 1 To NumbersOfFoodsSelected
		Found = False
		For j = 2 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1 
			If i = SimplexTable(j, 1) - SIMPLEX_TABLE_RESERVED_COLUMS Then 
				NSResultsRichedit.AddStrings("X-" + STR$(i) + " = " + STRF$(RoundX(SimplexTable(j, UBound(SimplexTable, 2)), 3), ffFixed, 3, 3))
				Found = True
			End if
		Next j
		If Found = False Then ' If Not Found Then no funciona en RapidQ
			NSResultsRichedit.AddStrings("X-" + STR$(i) + " = 0.000")
		End If
	Next i
	
	NSResultsRichedit.AddStrings("")
	NSResultsRichedit.AddStrings("Y con los valores de las variables de superavit:")
	NSResultsRichedit.AddStrings("")
	
	For i = 1 To SIMPLEX_TABLE_MAX_RESTRICTIONS
		Found = False
		For j = 2 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1 
			If i = SimplexTable(j, 1) - SIMPLEX_TABLE_RESERVED_COLUMS - NumbersOfFoodsSelected Then 
				NSResultsRichedit.AddStrings("S-" + STR$(i) + " = " + STRF$(RoundX(SimplexTable(j, UBound(SimplexTable, 2)), 3), ffFixed, 3, 3))
				Found = True
			End if
		Next j
		If Found = False Then ' If Not Found Then no funciona en RapidQ
			NSResultsRichedit.AddStrings("S-" + STR$(i) + " = 0.000")
		End If
	Next i
	
	Dim sLines As String
	NSResultsRichedit.AddStrings("")
	For i = 1 To Ubound(SimplexTable)
		For j = 1 To Ubound(SimplexTable, 2)
			sLines = sLines + STRF$(RoundX(SimplexTable(i, j), 3), ffFixed, 3, 3) + Chr$(9)
		Next j
		NSResultsRichedit.AddStrings(sLines)
		sLines = ""
	Next i
	NSResultsRichedit.AddStrings("")
	
		
END SUB

SUB NSAddFoodsToSelectionCoolBtnClick(Sender AS QCOOLBTN)
    If NSFoodsStringGrid.RowCount <= 1 Then
		MessageDlg("El listado de alimentos disponibles está vacío, primero es necesario especificar los alimentos disponibles.", mtInformation, mbOk, 0)
		Exit Sub
	End If
	
	If NSFoodsStringGrid.Row < 1 Then
		MessageDlg("Es necesario seleccionar uno de los alimentos disponibles en la lista.", mtInformation, mbOk, 0)
		Exit Sub
	End If
	
	DIM i As INTEGER
	
	If NSSelectedFoodsStringGrid.RowCount > 1 Then 
		For i = 1 To NSSelectedFoodsStringGrid.RowCount
			If NSFoodsStringGrid.Cell(0, NSFoodsStringGrid.Row) = NSSelectedFoodsStringGrid.Cell(0, i) Then
				MessageDlg("El alimento ha sido previamente seleccionado.", mtInformation, mbOk, 0)
				Exit Sub	
			End If
		Next i
	End If
	
	NSRow = NSSelectedFoodsStringGrid.RowCount
	
	With NSSelectedFoodsStringGrid
		.InsertRow(NSRow)
		.Cell(0, NSRow) = NSFoodsStringGrid.Cell(0, NSFoodsStringGrid.Row)
		.Cell(1, NSRow) = NSFoodsStringGrid.Cell(1, NSFoodsStringGrid.Row)
		.Cell(2, NSRow) = NSFoodsStringGrid.Cell(2, NSFoodsStringGrid.Row)
		.Cell(3, NSRow) = NSFoodsStringGrid.Cell(3, NSFoodsStringGrid.Row)
		.Cell(4, NSRow) = NSFoodsStringGrid.Cell(4, NSFoodsStringGrid.Row)
		.Cell(5, NSRow) = NSFoodsStringGrid.Cell(5, NSFoodsStringGrid.Row)
		.Cell(6, NSRow) = NSFoodsStringGrid.Cell(6, NSFoodsStringGrid.Row)
		.Cell(7, NSRow) = NSFoodsStringGrid.Cell(7, NSFoodsStringGrid.Row)
		.Cell(8, NSRow) = NSFoodsStringGrid.Cell(8, NSFoodsStringGrid.Row)
	End With

	If NSSelectedFoodsStringGrid.RowCount > 1 Then
		NSSelectedFoodsStringGrid.FixedRows = 1	
	End If
	
END SUB

SUB NSDeleteFoodsFromSelectionCoolBtnClick(Sender AS QCOOLBTN)
	If NSSelectedFoodsStringGrid.Row = 0 Then Exit Sub
	If MessageDlg("¿Está seguro de eliminar de la lista de selección el alimento seleccionado en ella?", mtConfirmation, mbYes Or mbNo, 0) = mrYes Then
		NSSelectedFoodsStringGrid.DeleteRow(NSSelectedFoodsStringGrid.Row)
	End If   
END SUB


