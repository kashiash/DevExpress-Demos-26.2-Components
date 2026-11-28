Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class RatingControl_DataBinding
        Inherits Page

        Protected Function GetRatingValue(ByVal value As Object) As Decimal
            Return If(value IsNot Nothing, Decimal.Parse(DirectCast(value, String)), 0)
        End Function

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
