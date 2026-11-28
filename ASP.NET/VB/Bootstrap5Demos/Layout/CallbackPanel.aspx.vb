Imports System
Imports System.Threading

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Layout_CallbackPanel
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If CallbackPanelDefault.IsCallback OrElse CallbackPanelAnimation.IsCallback OrElse CallbackPanelClientSideEvents.IsCallback Then
                Thread.Sleep(1000)
            End If
        End Sub
    End Class
End Namespace
