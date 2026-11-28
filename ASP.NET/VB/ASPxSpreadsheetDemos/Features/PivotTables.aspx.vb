Imports System
Imports System.IO
Imports System.Web.UI
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_PivotTables
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not Page.IsPostBack Then
                OpenDocument()
                UpdatePivotTable()
            End If

            SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
        End Sub

        Protected Sub OpenDocument()
            Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "PivotTableDemoTemplate.xlsx")
            Spreadsheet.Open(filePath)
        End Sub

        Protected Sub UpdatePivotTable()
            Spreadsheet.Document.PivotCaches.RefreshAll()
        End Sub
    End Class
End Namespace
