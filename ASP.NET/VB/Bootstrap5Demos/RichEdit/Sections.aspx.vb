Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_Sections
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditSections)

            If Not IsPostBack Then
                RichEditSections.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\Sections.rtf"))
            End If
        End Sub
    End Class
End Namespace
