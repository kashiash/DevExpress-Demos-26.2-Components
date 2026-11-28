Imports System
Imports System.Threading
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxLoadingPanel_Example
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            ASPxCheckBox1.Theme = DemoHelper.Instance.Theme
            If IsCallback Then
                ' Intentionally pauses server-side processing, 
                ' to demonstrate the Loading Panel functionality.
                Thread.Sleep(500)
            End If
            LoadingPanel.ContainerElementID = If(ASPxCheckBox1.Checked, "Panel", "")
        End Sub
    End Class
End Namespace
