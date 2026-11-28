Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_ExportToPDF
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditExportToPDF)

            If Not IsPostBack Then
                RichEditExportToPDF.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\pdfExample.docx"))
            End If
        End Sub
    End Class
End Namespace
