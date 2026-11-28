Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Common_RightToLeft
        Inherits Page

        Protected Function GetRatingValue(ByVal value As Object) As Decimal
            Return If(value IsNot Nothing, Decimal.Parse(DirectCast(value, String)), 0)
        End Function

    End Class
End Namespace
