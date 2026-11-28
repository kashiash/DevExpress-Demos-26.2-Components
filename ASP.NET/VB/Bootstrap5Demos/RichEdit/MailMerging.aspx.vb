Imports System
Imports System.Collections.Generic
Imports System.IO
Imports System.Linq
Imports DevExpress.Web.Demos
Imports DevExpress.Web.Office
Imports DevExpress.XtraRichEdit

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_MailMerging
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                RichEditMailMerging.WorkDirectory = Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\MailMergeResults")
                RichEditMailMerging.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\MailMergeTemplate.docx"))
            End If
        End Sub
    End Class
End Namespace
