Imports DevExpress.Web.Demos
Imports DevExpress.Web.Office
Imports DevExpress.XtraRichEdit
Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.IO
Imports System.Linq
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class RichEditDemoMailMergeViaDocumentServer
        Inherits OfficeDemoPage

        Private Const documentId As String = "mailMergeDocId"

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            cmbCity.Theme = DemoHelper.Instance.Theme
            If Not IsCallback Then
                Dim documentServer As New RichEditDocumentServer()
                documentServer.LoadDocument(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "MailMergeTemplate.docx"))
                documentServer.Options.MailMerge.DataSource = GetData()

                Using stream As New MemoryStream()
                    documentServer.MailMerge(stream, DocumentFormat.OpenXml)
                    stream.Position = 0
                    DocumentManager.CloseDocument(documentId)
                    DemoRichEdit.Open(documentId, DocumentFormat.OpenXml, Function() stream)
                End Using
            End If
        End Sub
        Private Function GetData() As IEnumerable(Of Employee)
            Return (New NorthwindContext()).Employees.Where(Function(e) e.City = CStr(cmbCity.Value)).ToList()
        End Function
        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
