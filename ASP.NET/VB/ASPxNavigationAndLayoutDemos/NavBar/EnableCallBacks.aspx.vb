Imports System
Imports DevExpress.Web
Imports System.Threading
Imports System.Web.UI
Imports System.Xml
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class NavBar_EnableCallBacks
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(560)
            If IsCallback Then
                ' Intentionally pauses server-side processing, 
                ' to demonstrate the Loading Panel functionality.
                Thread.Sleep(1000)
            End If
            If Not IsPostBack Then
                ASPxNavBar1.DataBind()
                ASPxNavBar1.Groups.CollapseAll()
                ASPxNavBar1.Groups(0).Expanded = True
            End If
        End Sub
    End Class
End Namespace
