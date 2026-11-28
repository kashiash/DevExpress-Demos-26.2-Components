Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Modules_Standard_Editors
        Inherits Page

        Protected Sub ASPxSpellChecker1_CheckedElementResolve(ByVal sender As Object, ByVal e As ControlResolveEventArgs)
            e.ResolvedControl = TextBox1
        End Sub
        Protected Sub Page_PreInit(ByVal sender As Object, ByVal e As EventArgs)
            checkButton.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
