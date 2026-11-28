Imports System
Imports System.IO
Imports DevExpress.Spreadsheet
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_WorksheetProtection
        Inherits OfficeDemoPage

        Protected Password As String = System.Configuration.ConfigurationManager.AppSettings("WorksheetPassword") ' "123";

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 210, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            If Not IsPostBack Then
                SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
                Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Protection.xlsx")
                Spreadsheet.Open(filePath)
            End If
        End Sub

        Protected Sub CallbackPanel_Callback(ByVal sender As Object, ByVal e As EventArgs)
            Dim selectedPermissions As WorksheetProtectionPermissions = WorksheetProtectionPermissions.SelectLockedCells Or WorksheetProtectionPermissions.SelectUnlockedCells

            If CheckBoxFormatcells.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.FormatCells
            End If
            If CheckBoxFormatColumns.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.FormatColumns
            End If
            If CheckBoxFormatRows.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.FormatRows
            End If
            If CheckBoxInsertColumns.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.InsertColumns
            End If
            If CheckBoxInsertRows.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.InsertRows
            End If
            If CheckBoxInsertHyperlinks.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.InsertHyperlinks
            End If
            If CheckBoxDeleteColumns.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.DeleteColumns
            End If
            If CheckBoxDeleteRows.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.DeleteRows
            End If
            If CheckBoxSort.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.Sort
            End If
            If CheckBoxAutoFilters.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.AutoFilters
            End If
            If CheckBoxObjects.Checked Then
                selectedPermissions = selectedPermissions Or WorksheetProtectionPermissions.Objects
            End If

            UnProtectAllWorksheets(Password)
            ProtectAllWorksheets(Password, selectedPermissions)
        End Sub

        Protected Sub ProtectAllWorksheets(ByVal password As String, ByVal permissions As WorksheetProtectionPermissions)
            For Each worksheet As Worksheet In Spreadsheet.Document.Worksheets
                worksheet.Protect(password, permissions)
            Next worksheet
        End Sub

        Protected Sub UnProtectAllWorksheets(ByVal password As String)
            For Each worksheet As Worksheet In Spreadsheet.Document.Worksheets
                If worksheet.IsProtected Then
                    worksheet.Unprotect(password)
                End If
            Next worksheet
        End Sub
    End Class
End Namespace
