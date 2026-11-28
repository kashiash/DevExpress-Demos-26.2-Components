Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_SpellChecking
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditSpellChecking)

            If Not IsPostBack Then
                RichEditSpellChecking.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\SpellChecking.docx"))
            End If
        End Sub
    End Class
End Namespace
