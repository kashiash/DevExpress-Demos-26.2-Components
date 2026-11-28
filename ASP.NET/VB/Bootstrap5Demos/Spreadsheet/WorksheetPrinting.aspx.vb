Imports System
Imports System.IO

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Spreadsheet_WorksheetPrinting
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            SpreadsheetDemoUtils.HideAllTabsExceptFileAndPageLayout(SpreadsheetPrinting)

            If Not Page.IsPostBack Then
                SpreadsheetPrinting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "Spreadsheet\\TrendlineAnalysis_template.xlsx"))
            End If
        End Sub
    End Class
End Namespace
