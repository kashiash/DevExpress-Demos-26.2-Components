Imports System
Imports System.IO
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class TabControl_Templates
        Inherits Page

        Private Const htmlLocation As String = "~/App_Data/Html"
        Public Function GetHtml(ByVal htmlFileName As String) As String
            Dim resolvedPath As String = MapPath(Path.Combine(htmlLocation, htmlFileName))
            Return File.ReadAllText(resolvedPath)
        End Function
        Public Function GetImageUrl(ByVal name As String) As String
'#pragma warning disable DX0025 ' not a path (and no traversal here)
            Return "../TabControl/Images/" & name & ".jpg"
'#pragma warning restore DX0025
        End Function

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
        End Sub
    End Class
End Namespace
