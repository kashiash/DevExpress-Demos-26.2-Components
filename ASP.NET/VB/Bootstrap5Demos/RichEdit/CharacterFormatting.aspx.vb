Imports System
Imports System.IO
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class RichEdit_CharacterFormatting
        Inherits OfficeDemoPage

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            RichEditDemoUtils.HideFileTab(RichEditCharacterFormatting)

            If Not IsPostBack Then
                RichEditCharacterFormatting.Open(Path.Combine(DirectoryManagmentUtils.CurrentDataDirectory, "RichEdit\\CharacterFormatting.rtf"))
            End If
        End Sub
    End Class
End Namespace
