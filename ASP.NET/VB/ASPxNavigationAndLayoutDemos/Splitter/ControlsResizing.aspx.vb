Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Splitter_ControlsResizing
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200)

            If ASPxWebControl.GlobalTheme.Contains("Metropolis") Then
                ASPxSplitter1.Styles.Pane.CssClass = "metropolisPane"
            ElseIf ASPxWebControl.GlobalTheme.Contains("Youthful") Then
                ASPxSplitter1.Styles.Pane.CssClass = "youthfulPane"
            Else
                ASPxSplitter1.Styles.Pane.CssClass = String.Empty
            End If
        End Sub
    End Class
End Namespace
