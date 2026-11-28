Imports System
Imports System.IO
Imports DevExpress.Web.Internal
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class RichEditDemoExportToPDF
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ExportButton.Theme = DemoHelper.Instance.Theme
            If Not IsPostBack Then
                DemoRichEdit.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "pdfExample.docx"))
            End If
        End Sub
        Protected Sub ExportButton_Click(ByVal sender As Object, ByVal e As EventArgs)
            Using stream As New MemoryStream()
                DemoRichEdit.ExportToPdf(stream)
                HttpUtils.WriteFileToResponse(Page, stream, "ExportedDocument", True, "pdf")
            End Using
        End Sub
        Protected Sub DemoRichEdit_PreRender(ByVal sender As Object, ByVal e As EventArgs)
            DemoRichEdit.Focus()
        End Sub
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(DemoRichEdit)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
