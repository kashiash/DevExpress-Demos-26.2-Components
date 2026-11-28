Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_WorksheetFreezePanes
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideAllTabsExceptHomeAndView(SpreadsheetFreezePanes)

            If Not Page.IsPostBack Then
                SpreadsheetFreezePanes.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\EmployeeInformation.xlsx"))
            End If
        End Sub
    End Class
End Namespace
