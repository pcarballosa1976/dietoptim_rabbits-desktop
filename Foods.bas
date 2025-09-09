'==================================================================================
'
'  Foods.bas - Formulario para la entrada de los alimentos para animales.
'  
'  El formulario registra los distintos alimentos para los conejos y sus
'  respectivos contenidos de nutrientes, así como el porciento de materia
'  seca de su composición y el precio de mercado o costo de compra. 
'
'  Copyright (C) 2025 Cuban Solutions
'
'  Este programa está publicado en http://cubansolutions.blogspot.com para
'  su descarga gratuita. 
'
'==================================================================================

DECLARE SUB FDMainFormClose (Action AS INTEGER)
DECLARE SUB FDFirstCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDPreviousCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDNextCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDLastCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDInsertCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDDeleteCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDEditCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDSaveCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDCancelCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDFindCoolBtnClick (Sender AS QCOOLBTN)
DECLARE SUB FDRefreshCoolBtnClick (Sender AS QCOOLBTN)

CREATE FDMainForm AS QFORM
    Caption = "Alimentos"
    Width = 545
    Height = 450
    BorderStyle = bsSingle
    Center
    OnClose = FDMainFormClose
    CREATE FDTopPanel AS QPANEL
        Left = 0
        Top = 0
        Width = 539
        Height = 70
        Align = alTop
        TabOrder = 0
        CREATE FDTopCommentTitleLabel AS QLABEL
            Caption = "Alimentos"
            Left = 15
            Top = 13
            Width = 100
        END CREATE
        CREATE FDTopCommentTextLabel AS QLABEL
            Caption = "La definición de los alimentos para los animales y de sus respectivos contenidos en nutrientes y su precio."
            Left = 15
            Top = 30
            Width = 515
            Height = 62
            Wordwrap = 1
        END CREATE
    END CREATE
    CREATE FDMainPanel AS QPANEL
        Left = 0
        Top = 82
        Width = 539
        Height = 100
        Align = alClient
        TabOrder = 1
        CREATE FDDescriptionLabel AS QLABEL
            Caption = "Descripción:"
            Left = 180
            Top = 20
        END CREATE
        CREATE FDDescriptionEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 18
            Width = 220
            MaxLength = 60
            TabOrder = 0
            ReadOnly = True
        END CREATE
        CREATE FDDryMatterPercentLabel AS QLABEL
            Caption = "Materia seca (%):"
            Left = 158
            Top = 56
        END CREATE
        CREATE FDDryMatterPercentEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 54
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 1
            ReadOnly = True
        END CREATE
        CREATE FDDigestibleEnergyLabel AS QLABEL
            Caption = "Energía Digestible (MJ/Kg):"
            Left = 108
            Top = 92
        END CREATE
        CREATE FDDigestibleEnergyEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 90
            Width = 80
            MaxLength = 5
            InputMask = "##.##!"
            TabOrder = 2
            ReadOnly = True
        END CREATE
        CREATE FDGrossProteinLabel AS QLABEL
            Caption = "Proteína Bruta (g/Kg):"
            Left = 134
            Top = 128
        END CREATE
        CREATE FDGrossProteinEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 126
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 3
            ReadOnly = True
        END CREATE
        CREATE FDGrossFiberLabel AS QLABEL
            Caption = "Fibra Bruta (g/Kg):"
            Left = 152
            Top = 164
        END CREATE
        CREATE FDGrossFiberEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 162
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 4
            ReadOnly = True
        END CREATE
        CREATE FDCalciumLabel AS QLABEL
            Caption = "Calcio (g/Kg):"
            Left = 174
            Top = 200
        END CREATE
        CREATE FDCalciumEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 198
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 5
            ReadOnly = True
        END CREATE
        CREATE FDPhosphorusLabel AS QLABEL
            Caption = "Fósforo (g/Kg):"
            Left = 168
            Top = 236
        END CREATE
        CREATE FDPhosphorusEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 234
            Width = 80
            MaxLength = 6
            InputMask = "###.##!"
            TabOrder = 6
            ReadOnly = True
        END CREATE
        CREATE FDCostLabel AS QLABEL
            Caption = "Costo ($/Kg):"
            Left = 176
            Top = 272
        END CREATE
        CREATE FDCostEdit AS QEDIT
            Text = ""
            Left = 241
            Top = 270
            Width = 80
            MaxLength = 8
            InputMask = "#####.##!"
            TabOrder = 7
            ReadOnly = True
        END CREATE                        
    END CREATE
    CREATE FDToolsPanel AS QPANEL
        Left = 0
        Top = 282
        Width = 539
        Height = 40
        Align = alBottom
        TabOrder = 2
        CREATE FDFirstCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_FIRST
            Left = 240
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Primero"
            NumBMPs = 2
            OnClick = FDFirstCoolBtnClick
        END CREATE
        CREATE FDPreviousCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_PREVIOUS
            Left = 266
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Anterior"
            NumBMPs = 2
            OnClick = FDPreviousCoolBtnClick
        END CREATE
        CREATE FDNextCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_NEXT
            Left = 292
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Siguiente"
            NumBMPs = 2
            OnClick = FDNextCoolBtnClick
        END CREATE
        CREATE FDLastCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_LAST
            Left = 318
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Último"
            NumBMPs = 2
            OnClick = FDLastCoolBtnClick
        END CREATE
        CREATE FDInsertCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_ADD
            Left = 344
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Insertar"
            NumBMPs = 2
            OnClick = FDInsertCoolBtnClick
        END CREATE
        CREATE FDDeleteCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_DELETE
            Left = 370
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Eliminar"
            NumBMPs = 2
            OnClick = FDDeleteCoolBtnClick
        END CREATE
        CREATE FDEditCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_EDIT
            Left = 396
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Editar"
            NumBMPs = 2
            OnClick = FDEditCoolBtnClick
        END CREATE
        CREATE FDSaveCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_SAVE
            Left = 422
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Salvar"
            NumBMPs = 2
            OnClick = FDSaveCoolBtnClick
        END CREATE
        CREATE FDCancelCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_CANCEL
            Left = 448
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Cancelar"
            NumBMPs = 2
            OnClick = FDCancelCoolBtnClick
        END CREATE
        CREATE FDFindCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_FIND
            Left = 474
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Buscar"
            NumBMPs = 2
            OnClick = FDFindCoolBtnClick
        END CREATE
        CREATE FDRefreshCoolBtn AS QCOOLBTN
            BMPHandle = NAVTOOLS_REFRESH
            Left = 500
            Top = 10
            Width = 24
            Height = 22
            ShowHint = 1
            Hint = "Actualizar"
            NumBMPs = 2
            OnClick = FDRefreshCoolBtnClick
        END CREATE
    END CREATE
END CREATE

'--------- Subroutines ---------

SUB FDMainFormClose (Action AS INTEGER)
    MainDBFTable.Close
END SUB

SUB FDFirstCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .First = True Then
            FDDescriptionEdit.Text = .FieldByName("DESC")
            FDDryMatterPercentEdit.Text = .FieldByName("DM")
            FDDigestibleEnergyEdit.Text = .FieldByName("DE")
            FDGrossProteinEdit.Text = .FieldByName("GP")
            FDGrossFiberEdit.Text = .FieldByName("GF")
            FDCalciumEdit.Text = .FieldByName("CA")
            FDPhosphorusEdit.Text = .FieldByName("P")
            FDCostEdit.Text = .FieldByName("COST")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
		    FDDescriptionEdit.Text = ""
                FDDryMatterPercentEdit.Text = "000.00"
                FDDigestibleEnergyEdit.Text = "00.00"
                FDGrossProteinEdit.Text = "000.00"
                FDGrossFiberEdit.Text = "000.00"
                FDCalciumEdit.Text = "000.00"
                FDPhosphorusEdit.Text = "000.00"
                FDCostEdit.Text = "00000.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With
END SUB

SUB FDPreviousCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Prior = True Then
            FDDescriptionEdit.Text = .FieldByName("DESC")
            FDDryMatterPercentEdit.Text = .FieldByName("DM")
            FDDigestibleEnergyEdit.Text = .FieldByName("DE")
            FDGrossProteinEdit.Text = .FieldByName("GP")
            FDGrossFiberEdit.Text = .FieldByName("GF")
            FDCalciumEdit.Text = .FieldByName("CA")
            FDPhosphorusEdit.Text = .FieldByName("P")
            FDCostEdit.Text = .FieldByName("COST")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
				FDDescriptionEdit.Text = ""
                FDDryMatterPercentEdit.Text = "000.00"
                FDDigestibleEnergyEdit.Text = "00.00"
                FDGrossProteinEdit.Text = "000.00"
                FDGrossFiberEdit.Text = "000.00"
                FDCalciumEdit.Text = "000.00"
                FDPhosphorusEdit.Text = "000.00"
                FDCostEdit.Text = "00000.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With
END SUB

SUB FDNextCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Next = True Then
            FDDescriptionEdit.Text = .FieldByName("DESC")
            FDDryMatterPercentEdit.Text = .FieldByName("DM")
            FDDigestibleEnergyEdit.Text = .FieldByName("DE")
            FDGrossProteinEdit.Text = .FieldByName("GP")
            FDGrossFiberEdit.Text = .FieldByName("GF")
            FDCalciumEdit.Text = .FieldByName("CA")
            FDPhosphorusEdit.Text = .FieldByName("P")
            FDCostEdit.Text = .FieldByName("COST")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
				FDDescriptionEdit.Text = ""
                FDDryMatterPercentEdit.Text = "000.00"
                FDDigestibleEnergyEdit.Text = "00.00"
                FDGrossProteinEdit.Text = "000.00"
                FDGrossFiberEdit.Text = "000.00"
                FDCalciumEdit.Text = "000.00"
                FDPhosphorusEdit.Text = "000.00"
                FDCostEdit.Text = "00000.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With

END SUB

SUB FDLastCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Last = True Then
            FDDescriptionEdit.Text = .FieldByName("DESC")
            FDDryMatterPercentEdit.Text = .FieldByName("DM")
            FDDigestibleEnergyEdit.Text = .FieldByName("DE")
            FDGrossProteinEdit.Text = .FieldByName("GP")
            FDGrossFiberEdit.Text = .FieldByName("GF")
            FDCalciumEdit.Text = .FieldByName("CA")
            FDPhosphorusEdit.Text = .FieldByName("P")
            FDCostEdit.Text = .FieldByName("COST")
        Else
            .LastError(MainDBFErr)
            If MainDBFErr.Id = QDBF_ERR_NONE Then
				FDDescriptionEdit.Text = ""
                FDDryMatterPercentEdit.Text = "000.00"
                FDDigestibleEnergyEdit.Text = "00.00"
                FDGrossProteinEdit.Text = "000.00"
                FDGrossFiberEdit.Text = "000.00"
                FDCalciumEdit.Text = "000.00"
                FDPhosphorusEdit.Text = "000.00"
                FDCostEdit.Text = "00000.00"
            Else
                ShowMessage(MainDBFErr.Description)
            End If
        End If
    End With
END SUB

SUB FDInsertCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Append = True Then
            FDFirstCoolBtn.Enabled = False
            FDPreviousCoolBtn.Enabled = False
            FDNextCoolBtn.Enabled = False
            FDLastCoolBtn.Enabled = False
            FDInsertCoolBtn.Enabled = False
            FDDeleteCoolBtn.Enabled = False
            FDEditCoolBtn.Enabled = False
            FDSaveCoolBtn.Enabled = True
            FDCancelCoolBtn.Enabled = True
            FDFindCoolBtn.Enabled = False
            FDRefreshCoolBtn.Enabled = False
            
            FDDescriptionEdit.Text = ""
            FDDescriptionEdit.ReadOnly = False
            FDDryMatterPercentEdit.Text = "000.00"
            FDDryMatterPercentEdit.ReadOnly = False
            FDDigestibleEnergyEdit.Text = "00.00"
            FDDigestibleEnergyEdit.ReadOnly = False
            FDGrossProteinEdit.Text = "000.00"
            FDGrossProteinEdit.ReadOnly = False
            FDGrossFiberEdit.Text = "000.00"
            FDGrossFiberEdit.ReadOnly = False
            FDCalciumEdit.Text = "000.00"
            FDCalciumEdit.ReadOnly = False
            FDPhosphorusEdit.Text = "000.00"
            FDPhosphorusEdit.ReadOnly = False
            FDCostEdit.Text = "00000.00"
            FDCostEdit.ReadOnly = False
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With
END SUB

SUB FDDeleteCoolBtnClick (Sender AS QCOOLBTN)
    If MessageDlg("¿Está seguro de eliminar el registro?" + Chr$(13) + Chr$(10) + Chr$(13) + Chr$(10) + "Esta acción eliminará el registro actual y en adición eliminará los registros relacionados en otras tablas del sistema." , mtConfirmation, mbYes Or mbNo, 0) = mrYes Then
        'TODO: Poner código para eliminar los registros en otras tablas del sistema
        With MainDBFTable
            If .Delete = True Then
                MessageDlg("El registro se ha eliminado con éxito.", mtInformation, mbOk, 0)    
                If .Next = True Then
                    FDDescriptionEdit.Text = .FieldByName("DESC")
                    FDDryMatterPercentEdit.Text = .FieldByName("DM")
                    FDDigestibleEnergyEdit.Text = .FieldByName("DE")
                    FDGrossProteinEdit.Text = .FieldByName("GP")
                    FDGrossFiberEdit.Text = .FieldByName("GF")
                    FDCalciumEdit.Text = .FieldByName("CA")
                    FDPhosphorusEdit.Text = .FieldByName("P")
                    FDCostEdit.Text = .FieldByName("COST") 
				Else
                    .LastError(MainDBFErr)
                    If MainDBFErr.Id = QDBF_ERR_NONE Then
                        FDDescriptionEdit.Text = ""
                        FDDryMatterPercentEdit.Text = "000.00"
						FDDigestibleEnergyEdit.Text = "00.00"
						FDGrossProteinEdit.Text = "000.00"
						FDGrossFiberEdit.Text = "000.00"
						FDCalciumEdit.Text = "000.00"
						FDPhosphorusEdit.Text = "000.00"
						FDCostEdit.Text = "00000.00"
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

SUB FDEditCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Edit = True Then
            FDFirstCoolBtn.Enabled = False
            FDPreviousCoolBtn.Enabled = False
            FDNextCoolBtn.Enabled = False
            FDLastCoolBtn.Enabled = False
            FDInsertCoolBtn.Enabled = False
            FDDeleteCoolBtn.Enabled = False
            FDEditCoolBtn.Enabled = False
            FDSaveCoolBtn.Enabled = True
            FDCancelCoolBtn.Enabled = True
            FDFindCoolBtn.Enabled = False
            FDRefreshCoolBtn.Enabled = False
            
            FDDescriptionEdit.ReadOnly = False
            FDDryMatterPercentEdit.ReadOnly = False
            FDDigestibleEnergyEdit.ReadOnly = False
            FDGrossProteinEdit.ReadOnly = False
            FDGrossFiberEdit.ReadOnly = False
            FDCalciumEdit.ReadOnly = False
            FDPhosphorusEdit.ReadOnly = False
            FDCostEdit.ReadOnly = False
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With

END SUB

SUB FDSaveCoolBtnClick (Sender AS QCOOLBTN)
    If FDDescriptionEdit.Text = "" Then
        ShowMessage("La descripción no puede estar vacía.")
        Exit Sub
    End If 
    
    Dim FDConsecutive As Word

    With MainDBFTable
        If .Mode = QDBF_APPEND_MODE Then
            If ConsecDBFTable.Connect(CurDir$ + "\data\" + "CONSEC.DBF") = False Then
                ShowMessage("La tabla 'CONSEC.DBF' no se encuentra en la carpeta 'data' del programa o no es válida, no se continuará con la operación en curso.")
                Exit Sub
            End If
            FDConsecutive = Int(ConsecDBFTable.FieldByName("FD"))
            .SetField(1, Str$(FDConsecutive))
            If ConsecDBFTable.Edit = False Then
                ShowMessage("La tabla 'CONSEC.DBF' no pudo ponerse en modo de edición para actualizar el consecutivo, no se continuará con la operación en curso.")
                ConsecDBFTable.Close
				Exit Sub    
            End If
            ConsecDBFTable.SetField(2, Str$(FDConsecutive + 1))
            If ConsecDBFTable.Save = False Then
                ShowMessage("El consecutivo no pudo guardarse en la tabla 'CONSEC.DBF', no se continuará con la operación en curso.")
				ConsecDBFTable.Close
                Exit Sub    
            End If
            ConsecDBFTable.Close
        End If
        .SetField(2, FDDescriptionEdit.Text)
        .SetField(3, FDDryMatterPercentEdit.Text)
        .SetField(4, FDDigestibleEnergyEdit.Text)
        .SetField(5, FDGrossProteinEdit.Text)
        .SetField(6, FDGrossFiberEdit.Text)
        .SetField(7, FDCalciumEdit.Text)
        .SetField(8, FDPhosphorusEdit.Text)
        .SetField(9, FDCostEdit.Text)
        
        If .Save = True Then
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
            
            FDDescriptionEdit.ReadOnly = True
            FDDryMatterPercentEdit.ReadOnly = True
            FDDigestibleEnergyEdit.ReadOnly = True
            FDGrossProteinEdit.ReadOnly = True
            FDGrossFiberEdit.ReadOnly = True
            FDCalciumEdit.ReadOnly = True
            FDPhosphorusEdit.ReadOnly = True
            FDCostEdit.ReadOnly = True
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With

END SUB

SUB FDCancelCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .Cancel = True Then      
            FDDescriptionEdit.Text = .FieldByName("DESC")
            FDDryMatterPercentEdit.Text = .FieldByName("FC")
            FDDigestibleEnergyEdit.Text = .FieldByName("DE")
            FDGrossProteinEdit.Text = .FieldByName("GP")
            FDGrossFiberEdit.Text = .FieldByName("GF")
            FDCalciumEdit.Text = .FieldByName("CA")
            FDPhosphorusEdit.Text = .FieldByName("P")
            FDCostEdit.Text = .FieldByName("COST") 
                        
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
            
            FDDescriptionEdit.ReadOnly = True
            FDDryMatterPercentEdit.ReadOnly = True
            FDDigestibleEnergyEdit.ReadOnly = True
            FDGrossProteinEdit.ReadOnly = True
            FDGrossFiberEdit.ReadOnly = True
            FDCalciumEdit.ReadOnly = True
            FDPhosphorusEdit.ReadOnly = True
            FDCostEdit.ReadOnly = True
        Else
            .LastError(MainDBFErr)
            ShowMessage(MainDBFErr.Description)
        End If
    End With
END SUB

SUB FDFindCoolBtnClick (Sender AS QCOOLBTN)
    ShowMessage("Esta funcionalidad no se ha implementado en esta versión del sistema.")
END SUB

SUB FDRefreshCoolBtnClick (Sender AS QCOOLBTN)
    With MainDBFTable
        If .BOF = False Or .EOF = False Then
	      FDDescriptionEdit.Text = .FieldByName("DESC")
            FDDryMatterPercentEdit.Text = .FieldByName("FC")
            FDDigestibleEnergyEdit.Text = .FieldByName("DE")
            FDGrossProteinEdit.Text = .FieldByName("GP")
            FDGrossFiberEdit.Text = .FieldByName("GF")
            FDCalciumEdit.Text = .FieldByName("CA")
            FDPhosphorusEdit.Text = .FieldByName("P")
            FDCostEdit.Text = .FieldByName("COST")
        Else
            FDDescriptionEdit.Text = ""
            FDDryMatterPercentEdit.Text = "000.00"
                FDDigestibleEnergyEdit.Text = "00.00"
                FDGrossProteinEdit.Text = "000.00"
                FDGrossFiberEdit.Text = "000.00"
                FDCalciumEdit.Text = "000.00"
                FDPhosphorusEdit.Text = "000.00"
                FDCostEdit.Text = "00000.00"
        End If
    End With
END SUB

