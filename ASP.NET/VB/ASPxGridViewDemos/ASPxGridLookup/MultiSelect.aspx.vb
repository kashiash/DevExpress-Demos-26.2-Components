Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxGridLookup_MultiSelect
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMinHeight = Unit.Pixel(230)
            GridLookup.GridView.Width = GridLookup.Width
        End Sub
    End Class
End Namespace
