Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxTrackBar_Items
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
'#pragma warning disable DX0025 ' not a path (and no travesal here)
        Protected Function GetImageUrl(ByVal day As Object) As String
            Return String.Format("Images/TimeLapse{0}.jpg", day)
        End Function
'#pragma warning restore DX0025
    End Class
End Namespace
