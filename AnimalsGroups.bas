'==================================================================================
'
'  AnimalsGroups.bas - Formulario para la entrada de los grupos de animales.
'  
'  El formulario registra las necesidades de distintos grupos de animales,
'  definidos según características tales como edad, estado fisiológico, o la
'  época del año (estación), y también el consumo teórico diario de un individuo
'  del grupo. 
'
'  Copyright (C) 2025 Cuban Solutions
'
'  Este programa está publicado en http://cubansolutions.blogspot.com para su
'  descarga gratuita. 
'
'==================================================================================

DECLARE SUB AGMainFormClose (Action AS INTEGER)
DECLARE SUB AGFirstCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGPreviousCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGNextCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGLastCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGInsertCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGDeleteCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGEditCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGSaveCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGCancelCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGFindCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB AGRefreshCoolBtnClick (Sender AS QCOOLBTN)

CREATE AGMainForm AS QFORM
    Caption = "Grupos de animales"
    Width = 545
    Height = 412
    BorderStyle = bsSingle
    Center
    OnClose = AGMainFormClose
    CREATE AGTopPanel AS QPANEL
        Left = 0
        Top = 0
        Width = 539
        Height = 70
        Align = alTop
        TabOrder = 0
        CREATE AGTopCommentTitleLabel AS QLABEL
            Caption = "Grupos de animales"
            Left = 15
            Top = 13
            Width = 100
        END CREATE
        CREATE AGTopCommentTextLabel AS QLABEL
            Caption = "La definición de los grupos de animales (según edad y estado fisiológico) y de las necesidades de nutrientes fundamentales de un individuo del grupo."
            Left = 15
            Top = 30
            Width = 515
            Height = 62
            Wordwrap = 1
        END CREATE
    END CREATE
    CREATE AGMainPanel AS QPANEL
        Left = 0
        Top = 82
        Width = 539
        Height = 100
        Align = alClient
        TabOrder = 1
        CREATE AGDescriptionLabel AS QLABEL
            Caption = "Descripción:"
            Left = 181
            Top = 20
        END CREATE
        CREATE AGDescriptionEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 18
            Width = 240
            MaxLength = 60
            TabOrder = 0
            ReadOnly = True
        END CREATE
        CREATE AGFoodConsumptionLabel AS QLABEL
            Caption = "Consumo (g/Día):"
            Left = 155
            Top = 56
        END CREATE
        CREATE AGFoodConsumptionEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 54
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 1
            ReadOnly = True
        END CREATE
        CREATE AGDigestibleEnergyLabel AS QLABEL
            Caption = "Energía Digestible (MJ/Día):"
            Left = 104
            Top = 92
        END CREATE
        CREATE AGDigestibleEnergyEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 90
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 2
            ReadOnly = True
        END CREATE
        CREATE AGGrossProteinLabel AS QLABEL
            Caption = "Proteína Bruta (g/Día):"
            Left = 130
            Top = 128
        END CREATE
        CREATE AGGrossProteinEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 126
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 3
            ReadOnly = True
        END CREATE
        CREATE AGGrossFiberLabel AS QLABEL
            Caption = "Fibra Bruta (g/Día):"
            Left = 148
            Top = 164
        END CREATE
        CREATE AGGrossFiberEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 162
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 4
            ReadOnly = True
        END CREATE
        CREATE AGCalciumLabel AS QLABEL
            Caption = "Calcio (g/Día):"
            Left = 170
            Top = 200
        END CREATE
        CREATE AGCalciumEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 198
            Width = 80
            MaxLength = 6
            InputMask = "##.##!"
            TabOrder = 5
            ReadOnly = True
        END CREATE
        CREATE AGPhosphorusLabel AS QLABEL
            Caption = "Fósforo (g/Día):"
            Left = 164
            Top = 236
        END CREATE
        CREATE AGPhosphorusEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 234
            Width = 80
            MaxLength = 6
            InputMask = "##.##!"
            TabOrder = 6
            ReadOnly = True
        END CREATE                
    END CREATE
    CREATE AGToolsPanel AS QPANEL
        Left = 0
        Top = 282
        Width = 539
        Height = 40
        Align = alBottom
        TabOrder = 2
        CREATE AGFirstCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_FIRST
            Left = 240
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Primero"
            NumBMPs = 2
            OnClick = AGFirstCoolBtnClick
        END CREATE
        CREATE AGPreviousCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_PREVIOUS
            Left = 266
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Anterior"
            NumBMPs = 2
            OnClick = AGPreviousCoolBtnClick
        END CREATE
        CREATE AGNextCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_NEXT
            Left = 292
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Siguiente"
            NumBMPs = 2
            OnClick = AGNextCoolBtnClick
        END CREATE
        CREATE AGLastCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_LAST
            Left = 318
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Último"
            NumBMPs = 2
            OnClick = AGLastCoolBtnClick
        END CREATE
        CREATE AGInsertCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_ADD
            Left = 344
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Insertar"
            NumBMPs = 2
            OnClick = AGInsertCoolBtnClick
        END CREATE
        CREATE AGDeleteCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_DELETE
            Left = 370
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Eliminar"
            NumBMPs = 2
            OnClick = AGDeleteCoolBtnClick
        END CREATE
        CREATE AGEditCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_EDIT
            Left = 396
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Editar"
            NumBMPs = 2
            OnClick = AGEditCoolBtnClick
        END CREATE
        CREATE AGSaveCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_SAVE
            Left = 422
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Salvar"
            NumBMPs = 2
            OnClick = AGSaveCoolBtnClick
        END CREATE
        CREATE AGCancelCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_CANCEL
            Left = 448
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Cancelar"
            NumBMPs = 2
            OnClick = AGCancelCoolBtnClick
        END CREATE
        CREATE AGFindCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_FIND
            Left = 474
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Buscar"
            NumBMPs = 2
            OnClick = AGFindCoolBtnClick
        END CREATE
        CREATE AGRefreshCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_REFRESH
            Left = 500
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Actualizar"
            NumBMPs = 2
            OnClick = AGRefreshCoolBtnClick
        END CREATE
    END CREATE
END CREATE

'--------- Subroutines ---------

SUB AGMainFormClose (Action AS INTEGER)
    MainDBFTable.Close
END SUB

SUB AGFirstCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .First = True Then
            AGDescriptionEdit.Text = .FieldByName("DESC")
            AGFoodConsumptionEdit.Text = .FieldByName("FC")
            AGDigestibleEnergyEdit.Text = .FieldByName("DE")
            AGGrossProteinEdit.Text = .FieldByName("GP")
            AGGrossFiberEdit.Text = .FieldByName("GF")
            AGCalciumEdit.Text = .FieldByName("CA")
            AGPhosphorusEdit.Text = .FieldByName("P")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
		    AGDescriptionEdit.Text = ""
                AGFoodConsumptionEdit.Text = "000.00"
                AGDigestibleEnergyEdit.Text = "000.00"
                AGGrossProteinEdit.Text = "000.00"
                AGGrossFiberEdit.Text = "000.00"
                AGCalciumEdit.Text = "00.00"
                AGPhosphorusEdit.Text = "00.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With
END SUB

SUB AGPreviousCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Prior = True Then
            AGDescriptionEdit.Text = .FieldByName("DESC")
            AGFoodConsumptionEdit.Text = .FieldByName("FC")
            AGDigestibleEnergyEdit.Text = .FieldByName("DE")
            AGGrossProteinEdit.Text = .FieldByName("GP")
            AGGrossFiberEdit.Text = .FieldByName("GF")
            AGCalciumEdit.Text = .FieldByName("CA")
            AGPhosphorusEdit.Text = .FieldByName("P")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
		    AGDescriptionEdit.Text = ""
                AGFoodConsumptionEdit.Text = "000.00"
                AGDigestibleEnergyEdit.Text = "000.00"
                AGGrossProteinEdit.Text = "000.00"
                AGGrossFiberEdit.Text = "000.00"
                AGCalciumEdit.Text = "00.00"
                AGPhosphorusEdit.Text = "00.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With
END SUB

SUB AGNextCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Next = True Then
            AGDescriptionEdit.Text = .FieldByName("DESC")
            AGFoodConsumptionEdit.Text = .FieldByName("FC")
            AGDigestibleEnergyEdit.Text = .FieldByName("DE")
            AGGrossProteinEdit.Text = .FieldByName("GP")
            AGGrossFiberEdit.Text = .FieldByName("GF")
            AGCalciumEdit.Text = .FieldByName("CA")
            AGPhosphorusEdit.Text = .FieldByName("P")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
		    AGDescriptionEdit.Text = ""
                AGFoodConsumptionEdit.Text = "000.00"
                AGDigestibleEnergyEdit.Text = "000.00"
                AGGrossProteinEdit.Text = "000.00"
                AGGrossFiberEdit.Text = "000.00"
                AGCalciumEdit.Text = "00.00"
                AGPhosphorusEdit.Text = "00.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With

END SUB

SUB AGLastCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Last = True Then
            AGDescriptionEdit.Text = .FieldByName("DESC")
            AGFoodConsumptionEdit.Text = .FieldByName("FC")
            AGDigestibleEnergyEdit.Text = .FieldByName("DE")
            AGGrossProteinEdit.Text = .FieldByName("GP")
            AGGrossFiberEdit.Text = .FieldByName("GF")
            AGCalciumEdit.Text = .FieldByName("CA")
            AGPhosphorusEdit.Text = .FieldByName("P")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
		    AGDescriptionEdit.Text = ""
                AGFoodConsumptionEdit.Text = "000.00"
                AGDigestibleEnergyEdit.Text = "000.00"
                AGGrossProteinEdit.Text = "000.00"
                AGGrossFiberEdit.Text = "000.00"
                AGCalciumEdit.Text = "00.00"
                AGPhosphorusEdit.Text = "00.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With
END SUB

SUB AGInsertCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Append = True Then
            AGFirstCoolBtn.Enabled = False
            AGPreviousCoolBtn.Enabled = False
            AGNextCoolBtn.Enabled = False
            AGLastCoolBtn.Enabled = False
            AGInsertCoolBtn.Enabled = False
            AGDeleteCoolBtn.Enabled = False
            AGEditCoolBtn.Enabled = False
            AGSaveCoolBtn.Enabled = True
            AGCancelCoolBtn.Enabled = True
            AGFindCoolBtn.Enabled = False
            AGRefreshCoolBtn.Enabled = False
            
            AGDescriptionEdit.Text = ""
            AGDescriptionEdit.ReadOnly = False
            AGFoodConsumptionEdit.Text = "000.00"
            AGFoodConsumptionEdit.ReadOnly = False
            AGDigestibleEnergyEdit.Text = "000.00"
            AGDigestibleEnergyEdit.ReadOnly = False
            AGGrossProteinEdit.Text = "000.00"
            AGGrossProteinEdit.ReadOnly = False
            AGGrossFiberEdit.Text = "000.00"
            AGGrossFiberEdit.ReadOnly = False
            AGCalciumEdit.Text = "00.00"
            AGCalciumEdit.ReadOnly = False
            AGPhosphorusEdit.Text = "00.00"
            AGPhosphorusEdit.ReadOnly = False
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With
END SUB

SUB AGDeleteCoolBtnClick (Sender AS QCOOLBTN)
    If MessageDlg("¿Está seguro de eliminar el registro?" + Chr$(13) + Chr$(10) + Chr$(13) + Chr$(10) + "Esta acción eliminará el registro actual y en adición eliminará los registros relacionados en otras tablas del sistema." , mtConfirmation, mbYes Or mbNo, 0) = mrYes Then
        'TODO: Poner código para eliminar los registros en otras tablas del sistema
        With MainDBFTable
            If .Delete = True Then
                MessageDlg("El registro se ha eliminado con éxito.", mtInformation, mbOk, 0)    
                If .Next = True Then
                    AGDescriptionEdit.Text = .FieldByName("DESC")
                    AGFoodConsumptionEdit.Text = .FieldByName("FC")
                    AGDigestibleEnergyEdit.Text = .FieldByName("DE")
                    AGGrossProteinEdit.Text = .FieldByName("GP")
                    AGGrossFiberEdit.Text = .FieldByName("GF")
                    AGCalciumEdit.Text = .FieldByName("CA")
                    AGPhosphorusEdit.Text = .FieldByName("P") 
				Else
                    .LastError(MainDBFErr)
                    If MainDBFErr.Id = QDBF_ERR_NONE Then
                        AGDescriptionEdit.Text = ""
                        AGFoodConsumptionEdit.Text = "000.00"
                        AGDigestibleEnergyEdit.Text = "000.00"
                        AGGrossProteinEdit.Text = "000.00"
                        AGGrossFiberEdit.Text = "000.00"
                        AGCalciumEdit.Text = "00.00"
                        AGPhosphorusEdit.Text = "00.00"
					Else
						ShowMessage(MainDBFErr.Description)
					End If
				End If
            Else
                .LastError(MainDBFErr)
                ShowMessage(MainDBFErr.Description)
            End If
        End With
    End If   
END SUB

SUB AGEditCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Edit = True Then
            AGFirstCoolBtn.Enabled = False
            AGPreviousCoolBtn.Enabled = False
            AGNextCoolBtn.Enabled = False
            AGLastCoolBtn.Enabled = False
            AGInsertCoolBtn.Enabled = False
            AGDeleteCoolBtn.Enabled = False
            AGEditCoolBtn.Enabled = False
            AGSaveCoolBtn.Enabled = True
            AGCancelCoolBtn.Enabled = True
            AGFindCoolBtn.Enabled = False
            AGRefreshCoolBtn.Enabled = False
            
            AGDescriptionEdit.ReadOnly = False
            AGFoodConsumptionEdit.ReadOnly = False
            AGDigestibleEnergyEdit.ReadOnly = False
            AGGrossProteinEdit.ReadOnly = False
            AGGrossFiberEdit.ReadOnly = False
            AGCalciumEdit.ReadOnly = False
            AGPhosphorusEdit.ReadOnly = False
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With

END SUB

SUB AGSaveCoolBtnClick (Sender AS QCOOLBTN)
    If AGDescriptionEdit.Text = "" Then
        ShowMessage("La descripción no puede estar vacía.")
        Exit Sub
    End If 
    
    Dim AGConsecutive As Word

    With MainDBFTable
        If .Mode = QDBF_APPEND_MODE Then
            If ConsecDBFTable.Connect(CurDir$ + "\data\" + "CONSEC.DBF") = False Then
                ShowMessage("La tabla 'CONSEC.DBF' no se encuentra en la carpeta 'data' del programa, o no es válida, no se continuará con la operación en curso.")
                Exit Sub
            End If
            AGConsecutive = Int(ConsecDBFTable.FieldByName("AG"))
            .SetField(1, Str$(AGConsecutive))
            If ConsecDBFTable.Edit = False Then
                ShowMessage("La tabla 'CONSEC.DBF' no pudo ponerse en modo de edición para actualizar el consecutivo, no se continuará con la operación en curso.")
				ConsecDBFTable.Close
                Exit Sub    
            End If
            ConsecDBFTable.SetField(1, Str$(AGConsecutive + 1))
            If ConsecDBFTable.Save = False Then
                ShowMessage("El consecutivo no pudo guardarse en la tabla 'CONSEC.DBF', no se continuará con la operación en curso.")
				ConsecDBFTable.Close
                Exit Sub    
            End If
            ConsecDBFTable.Close
        End If
        .SetField(2, AGDescriptionEdit.Text)
        .SetField(3, AGFoodConsumptionEdit.Text)
        .SetField(4, AGDigestibleEnergyEdit.Text)
        .SetField(5, AGGrossProteinEdit.Text)
        .SetField(6, AGGrossFiberEdit.Text)
        .SetField(7, AGCalciumEdit.Text)
        .SetField(8, AGPhosphorusEdit.Text)
        
        If .Save = True Then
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
            
            AGDescriptionEdit.ReadOnly = True
            AGFoodConsumptionEdit.ReadOnly = True
            AGDigestibleEnergyEdit.ReadOnly = True
            AGGrossProteinEdit.ReadOnly = True
            AGGrossFiberEdit.ReadOnly = True
            AGCalciumEdit.ReadOnly = True
            AGPhosphorusEdit.ReadOnly = True
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With

END SUB

SUB AGCancelCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Cancel = True Then      
            AGDescriptionEdit.Text = .FieldByName("DESC")
            AGFoodConsumptionEdit.Text = .FieldByName("FC")
            AGDigestibleEnergyEdit.Text = .FieldByName("DE")
            AGGrossProteinEdit.Text = .FieldByName("GP")
            AGGrossFiberEdit.Text = .FieldByName("GF")
            AGCalciumEdit.Text = .FieldByName("CA")
            AGPhosphorusEdit.Text = .FieldByName("P") 
                        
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
            
            AGDescriptionEdit.ReadOnly = True
            AGFoodConsumptionEdit.ReadOnly = True
            AGDigestibleEnergyEdit.ReadOnly = True
            AGGrossProteinEdit.ReadOnly = True
            AGGrossFiberEdit.ReadOnly = True
            AGCalciumEdit.ReadOnly = True
            AGPhosphorusEdit.ReadOnly = True
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With
END SUB

SUB AGFindCoolBtnClick (Sender AS QCOOLBTN)
    ShowMessage("Esta funcionalidad no se ha implementado en esta versión del sistema.")
END SUB

SUB AGRefreshCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .BOF = False Or .EOF = False Then
			AGDescriptionEdit.Text = .FieldByName("DESC")
            AGFoodConsumptionEdit.Text = .FieldByName("FC")
            AGDigestibleEnergyEdit.Text = .FieldByName("DE")
            AGGrossProteinEdit.Text = .FieldByName("GP")
            AGGrossFiberEdit.Text = .FieldByName("GF")
            AGCalciumEdit.Text = .FieldByName("CA")
            AGPhosphorusEdit.Text = .FieldByName("P")
        Else
            AGDescriptionEdit.Text = ""
            AGFoodConsumptionEdit.Text = "000.00"
            AGDigestibleEnergyEdit.Text = "000.00"
            AGGrossProteinEdit.Text = "000.00"
            AGGrossFiberEdit.Text = "000.00"
            AGCalciumEdit.Text = "00.00"
            AGPhosphorusEdit.Text = "00.00"
        End If
    End With
END SUB

