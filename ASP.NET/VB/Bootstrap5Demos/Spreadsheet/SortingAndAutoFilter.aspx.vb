Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_SortingAndAutoFilter
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideFileTab(SpreadsheetSortingAndAutoFilter)
            SpreadsheetDemoUtils.HideFormulasTab(SpreadsheetSortingAndAutoFilter)
            SpreadsheetDemoUtils.HidePageLayoutTab(SpreadsheetSortingAndAutoFilter)

            If Not Page.IsPostBack Then
                SpreadsheetSortingAndAutoFilter.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\AutoFilter.xlsx"))
            End If
        End Sub
    End Class
End Namespace
