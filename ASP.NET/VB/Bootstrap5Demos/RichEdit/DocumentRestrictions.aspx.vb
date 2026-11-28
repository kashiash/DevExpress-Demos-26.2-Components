Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_DocumentRestrictions
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditRestrictions)

            If Not IsPostBack Then
                RichEditRestrictions.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\AlbertEinstein.docx"))
            End If
        End Sub
    End Class
End Namespace
