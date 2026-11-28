Imports System
Imports System.Web.UI
Imports System.Threading
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class TabControl_EnableCallBacks
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ' Intentionally pauses server-side processing, 
            ' to demonstrate the Loading Panel functionality.
            If IsCallback Then
                Thread.Sleep(1000)
            End If
        End Sub
    End Class
End Namespace
