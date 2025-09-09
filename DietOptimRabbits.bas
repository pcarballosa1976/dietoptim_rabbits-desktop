'==================================================================================
'
'  DietOptim.bas - Programa para calcular la dieta óptima para los conejos.
'
'  Copyright (C) 2025 Cuban Solutions
'
'  Este programa está publicado en http://cubansolutions.blogspot.com para su
'  descarga y uso gratuitos.
'
'==================================================================================

$APPTYPE GUI
$TYPECHECK ON
$INCLUDE "RAPIDQ.INC"

$RESOURCE NAVTOOLS_FIRST AS "images/First.bmp"
$RESOURCE NAVTOOLS_PREVIOUS AS "images/Previous.bmp"
$RESOURCE NAVTOOLS_NEXT AS "images/Next.bmp"
$RESOURCE NAVTOOLS_LAST AS "images/Last.bmp"
$RESOURCE NAVTOOLS_ADD AS "images/Add.bmp"
$RESOURCE NAVTOOLS_DELETE AS "images/Delete.bmp"
$RESOURCE NAVTOOLS_EDIT AS "images/Edit.bmp"
$RESOURCE NAVTOOLS_SAVE AS "images/Save.bmp"
$RESOURCE NAVTOOLS_CANCEL AS "images/Cancel.bmp"
$RESOURCE NAVTOOLS_FIND AS "images/Find.bmp"
$RESOURCE NAVTOOLS_REFRESH AS "images/Refresh.bmp"

$RESOURCE POINTUP_ICON AS "images/PointUp.bmp"
$RESOURCE POINTDOWN_ICON AS "images/PointDown.bmp"

$RESOURCE RESULTSSAVE_ICON AS "images/SaveResults.bmp"

Const RQ_CLASS_NAME = "TForm"
Const MAIN_FORM_CAPTION = "DietOptim [Rabbits]"

Const SIMPLEX_MIN_VARIABLES = 2
Const SIMPLEX_MAX_VARIABLES = 20
Const SIMPLEX_TABLE_MAX_RESTRICTIONS = 5
Const SIMPLEX_TABLE_RESERVED_COLUMS = 2
Const SIMPLEX_TABLE_M_VALUE = 100000

$INCLUDE "QDBFTable.bas"

Dim MainDBFTable As QDBFTable
Dim MainDBFErr As QDBFErrorDesc
Dim ConsecDBFTable As QDBFTable
Dim SimplexTable(1 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1, 1 To SIMPLEX_TABLE_RESERVED_COLUMS + SIMPLEX_MAX_VARIABLES + 2 * SIMPLEX_TABLE_MAX_RESTRICTIONS + 1) As Double
Dim SimplexTablePrevious(1 To SIMPLEX_TABLE_MAX_RESTRICTIONS + 1, 1 To SIMPLEX_TABLE_RESERVED_COLUMS + SIMPLEX_MAX_VARIABLES + 2 * SIMPLEX_TABLE_MAX_RESTRICTIONS + 1) As Double

$INCLUDE "MathUtils.bas"
$INCLUDE "Simplex.bas"
$INCLUDE "AnimalsGroups.bas"
$INCLUDE "Foods.bas"
$INCLUDE "NewSolution.bas"

DECLARE Function FindWindow LIB "USER32" ALIAS "FindWindowA" (ClassName As String, WindowName As String) As Integer
DECLARE Sub SetForegroundWindow LIB "USER32" ALIAS "SetForegroundWindow" (HWnd As Long)
DECLARE Sub ShowWindow LIB "USER32" ALIAS "ShowWindow" (hWnd As Long, nCmd As Long)

DECLARE SUB AppExitItemClick(Sender AS QMENUITEM)
DECLARE SUB AppAnimalsGroupsItemClick(Sender AS QMENUITEM)
DECLARE SUB AppFoodsItemClick(Sender AS QMENUITEM)
DECLARE SUB AppNewSolutionItemClick(Sender AS QMENUITEM)

DEFINT hWnd = FindWindow(RQ_CLASS_NAME, MAIN_FORM_CAPTION)

If hWnd Then
    MessageDlg("El programa está corriendo y sólo se permite una instancia a la vez.", mtInformation, mbOk, 0)
    SetForegroundWindow(hWnd)
    ShowWindow(hWnd, 1)
    End
End If

CREATE AppMainForm AS QForm
	Center
	Caption = MAIN_FORM_CAPTION
	WindowState = wsMaximized
	CREATE AppMainMenu AS QMainMenu
		CREATE AppSystemMenu AS QMenuItem
			Caption = "&Sistema"
			CREATE AppExitItem AS QMenuItem
				Caption = "&Salir"
				OnClick = AppExitItemClick
			END CREATE
		END CREATE
		CREATE AppDefinitionsMenu AS QMenuItem
			Caption = "&Definiciones"
			CREATE AppAnimalsGroupsItem AS QMenuItem
				Caption = "&Grupos de animales..."
				OnClick = AppAnimalsGroupsItemClick
			END CREATE
			CREATE AppFoodsGroupsItem AS QMenuItem
				Caption = "&Alimentos..."
				OnClick = AppFoodsItemClick
			END CREATE
		END CREATE
		CREATE AppSolutionsMenu AS QMenuItem
			Caption = "S&olución"
			CREATE AppNewSolutionItem AS QMenuItem
				Caption = "&Nueva solución..."
				OnClick = AppNewSolutionItemClick
			END CREATE
		END CREATE
	END CREATE
END CREATE

AppMainForm.ShowModal

'--------- Subroutines ---------

SUB AppExitItemClick(Sender AS QMENUITEM)
    Application.Terminate
END SUB

SUB AppAnimalsGroupsItemClick(Sender AS QMENUITEM)
    If MainDBFTable.Connect(CurDir$ + "\data\" + "ANGROUPS.DBF") = False Then
        ShowMessage("La tabla 'ANGROUPS.DBF' no se encuentra en la carpeta 'data' del programa o no es válida.")
        Exit Sub
    End If
    
    If MainDBFTable.First = True Then
        AGFirstCoolBtn.Enabled = True
        AGPreviousCoolBtn.Enabled = True
        AGNextCoolBtn.Enabled = True
        AGLastCoolBtn.Enabled = True
        AGInsertCoolBtn.Enabled = True
        AGDeleteCoolBtn.Enabled = True
        AGEditCoolBtn.Enabled = True
        AGSaveCoolBtn.Enabled = False
        AGCancelCoolBtn.Enabled = False
        AGFindCoolBtn.Enabled = True
        AGRefreshCoolBtn.Enabled = True
        
        AGDescriptionEdit.Text = MainDBFTable.FieldByName("DESC")
        AGFoodConsumptionEdit.Text = MainDBFTable.FieldByName("FC")
        AGDigestibleEnergyEdit.Text = MainDBFTable.FieldByName("DE")
        AGGrossProteinEdit.Text = MainDBFTable.FieldByName("GP")
        AGGrossFiberEdit.Text = MainDBFTable.FieldByName("GF")
        AGCalciumEdit.Text = MainDBFTable.FieldByName("CA")
        AGPhosphorusEdit.Text = MainDBFTable.FieldByName("P")
    Else
        AGFirstCoolBtn.Enabled = False
        AGPreviousCoolBtn.Enabled = False
        AGNextCoolBtn.Enabled = False
        AGLastCoolBtn.Enabled = False
        AGInsertCoolBtn.Enabled = True
        AGDeleteCoolBtn.Enabled = False
        AGEditCoolBtn.Enabled = False
        AGSaveCoolBtn.Enabled = False
        AGCancelCoolBtn.Enabled = False
        AGFindCoolBtn.Enabled = False
        AGRefreshCoolBtn.Enabled = False 
    End If
    
    AGMainForm.Parent = AppMainForm 
    AGMainForm.ShowModal

END SUB

SUB AppFoodsItemClick(Sender AS QMENUITEM)
    If MainDBFTable.Connect(CurDir$ + "\data\" + "Foods.DBF") = False Then
        ShowMessage("La tabla 'FOODS.DBF' no se encuentra en la carpeta 'data' del programa o no es válida.")
        Exit Sub
    End If
    
    If MainDBFTable.First = True Then
        FDFirstCoolBtn.Enabled = True
        FDPreviousCoolBtn.Enabled = True
        FDNextCoolBtn.Enabled = True
        FDLastCoolBtn.Enabled = True
        FDInsertCoolBtn.Enabled = True
        FDDeleteCoolBtn.Enabled = True
        FDEditCoolBtn.Enabled = True
        FDSaveCoolBtn.Enabled = False
        FDCancelCoolBtn.Enabled = False
        FDFindCoolBtn.Enabled = True
        FDRefreshCoolBtn.Enabled = True
        
        FDDescriptionEdit.Text = MainDBFTable.FieldByName("DESC")
        FDDryMatterPercentEdit.Text = MainDBFTable.FieldByName("DM")
        FDDigestibleEnergyEdit.Text = MainDBFTable.FieldByName("DE")
        FDGrossProteinEdit.Text = MainDBFTable.FieldByName("GP")
        FDGrossFiberEdit.Text = MainDBFTable.FieldByName("GF")
        FDCalciumEdit.Text = MainDBFTable.FieldByName("CA")
        FDPhosphorusEdit.Text = MainDBFTable.FieldByName("P")
        FDCostEdit.Text = MainDBFTable.FieldByName("COST")
    Else
        FDFirstCoolBtn.Enabled = False
        FDPreviousCoolBtn.Enabled = False
        FDNextCoolBtn.Enabled = False
        FDLastCoolBtn.Enabled = False
        FDInsertCoolBtn.Enabled = True
        FDDeleteCoolBtn.Enabled = False
        FDEditCoolBtn.Enabled = False
        FDSaveCoolBtn.Enabled = False
        FDCancelCoolBtn.Enabled = False
        FDFindCoolBtn.Enabled = False
        FDRefreshCoolBtn.Enabled = False 
    End If
    
    FDMainForm.Parent = AppMainForm 
    FDMainForm.ShowModal

END SUB

SUB AppNewSolutionItemClick(Sender AS QMENUITEM)
    If MainDBFTable.Connect(CurDir$ + "\data\" + "ANGROUPS.DBF") = False Then
        MessageDlg("La tabla 'ANGROUPS.DBF' no se encuentra en la carpeta 'data' del programa o no es válida.", mtInformation, mbOk, 0)
        Exit Sub
    End If
	
	NSDescriptionEdit.Text = ""
    
	NSAnimalGroupsCombobox.Clear
	While MainDBFTable.Fetch
		NSAnimalGroupsCombobox.AddItems(MainDBFTable.FieldByName("DESC"))
		DoEvents
    Wend
	
	MainDBFTable.Close
	
	If MainDBFTable.Connect(CurDir$ + "\data\" + "FOODS.DBF") = False Then
        MessageDlg("La tabla 'FOODS.DBF' no se encuentra en la carpeta 'data' del programa o no es válida.", mtInformation, mbOk, 0)
        Exit Sub
    End If
	
	NSRow = 1
	
	NSFoodsStringGrid.RowCount = 1
	While MainDBFTable.Fetch
		With NSFoodsStringGrid
			.InsertRow(NSRow)
			.Cell(0, NSRow) = MainDBFTable.FieldByName("ID")
			.Cell(1, NSRow) = MainDBFTable.FieldByName("DESC")
			.Cell(2, NSRow) = MainDBFTable.FieldByName("DM")
			.Cell(3, NSRow) = MainDBFTable.FieldByName("DE")
			.Cell(4, NSRow) = MainDBFTable.FieldByName("GP")
			.Cell(5, NSRow) = MainDBFTable.FieldByName("GF")
			.Cell(6, NSRow) = MainDBFTable.FieldByName("CA")
			.Cell(7, NSRow) = MainDBFTable.FieldByName("P")
			.Cell(8, NSRow) = MainDBFTable.FieldByName("COST")
		End With
		NSRow += 1
		DoEvents
    Wend
	
	If NSFoodsStringGrid.RowCount > 1 Then
		NSFoodsStringGrid.FixedRows = 1	
	End If
	
	MainDBFTable.Close
	
	NSSelectedFoodsStringGrid.RowCount = 1
	
	NSMainPanel_1.Visible = True
	NSMainPanel_2.Visible = False
	NSMainPanel_3.Visible = False
		
	NSPreviousButton.Enabled = False
	NSNextButton.Enabled = True
	NSFinishButton.Enabled = False
	
    NSMainForm.Parent = AppMainForm 
    NSMainForm.ShowModal

END SUB

