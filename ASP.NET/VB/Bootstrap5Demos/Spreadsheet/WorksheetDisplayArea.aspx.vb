Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_WorksheetDisplayArea
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideAllTabsExceptHomeAndFormulas(SpreadsheetDisplayArea)

            If Not Page.IsPostBack Then
                SpreadsheetDisplayArea.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\WorksheetDisplayArea.xlsx"))
            End If
        End Sub
    End Class
End Namespace
