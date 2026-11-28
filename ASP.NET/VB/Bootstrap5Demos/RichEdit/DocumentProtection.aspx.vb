Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_DocumentProtection
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditProtection)

            If Not IsPostBack Then
                RichEditProtection.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\DocumentProtection.docx"))
            End If
        End Sub
    End Class
End Namespace
