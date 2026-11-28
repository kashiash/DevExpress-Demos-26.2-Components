Imports System
Imports System.IO
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class SampleDocuments_LoanAmortizationSchedule
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)

            SpreadsheetDemoUtils.HideFileTab(Spreadsheet)
            If Not IsPostBack Then
                Dim filePath = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "SampleDocuments\\LoanAmortizationSchedule.xlsx")
                Spreadsheet.Open(filePath)
            End If
        End Sub
    End Class
End Namespace
