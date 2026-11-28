Imports System
Imports System.IO
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Spreadsheet
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Features_FreezePanes
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            If Not Page.IsPostBack Then
                Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "EmployeeInformation.xlsx")
                Spreadsheet.Open(filePath)
            End If
            SpreadsheetDemoUtils.HideAllTabsExceptHomeAndView(Spreadsheet)
        End Sub
    End Class
End Namespace
