Imports System
Imports System.Web.UI
Imports System.Threading
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class PopupControl_LoadOnDemand
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ShowButton.Theme = DemoHelper.Instance.Theme

            If PopupControl.IsCallback Then
                ' Intentionally pauses server-side processing, 
                ' to demonstrate the Loading Panel functionality.
                Thread.Sleep(1000)
            End If
        End Sub
    End Class
End Namespace
