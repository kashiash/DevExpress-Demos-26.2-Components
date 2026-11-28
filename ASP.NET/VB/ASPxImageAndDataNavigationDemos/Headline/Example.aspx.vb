Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Headline_Example
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(560)
        End Sub
        Protected Function ConvertToDate(ByVal dateObject As Object) As Date
            Return Date.Parse(dateObject.ToString().Replace(" PST", ""))
        End Function
    End Class
End Namespace
