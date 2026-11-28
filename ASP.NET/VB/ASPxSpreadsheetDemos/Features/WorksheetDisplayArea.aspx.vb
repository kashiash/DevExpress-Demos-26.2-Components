Imports System
Imports System.IO
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Features_WorksheetDisplayArea
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not Page.IsPostBack Then
                SpreadsheetDemoUtils.HideAllTabsExceptHomeAndFormulas(Spreadsheet)
                Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "WorksheetDisplayArea.xlsx")
                Spreadsheet.Open(filePath)
                Spreadsheet.WorksheetDisplayArea.SetSize(0, 6, 20)
            End If
        End Sub
    End Class
End Namespace
