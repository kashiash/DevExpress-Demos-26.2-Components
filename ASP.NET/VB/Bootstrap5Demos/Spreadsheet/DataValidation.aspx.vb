Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_DataValidation
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetDataValidation)
            SpreadsheetDemoUtils.HideFormulasTab(SpreadsheetDataValidation)
            SpreadsheetDemoUtils.HidePageLayoutTab(SpreadsheetDataValidation)

            If Not Page.IsPostBack Then
                SpreadsheetDataValidation.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\DataValidation.xlsx"))
            End If
        End Sub
    End Class
End Namespace
