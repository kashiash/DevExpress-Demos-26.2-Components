Imports System.Web.UI
Imports System.Web.UI.HtmlControls
Imports DevExpress.Utils
Imports DevExpress.Web
Imports DevExpress.Web.Internal

Namespace DevExpress.Web.Demos
    Public Class GridViewFeaturesHelper
        Public Shared Sub SetupGlobalGridViewBehavior(ByVal gridView As ASPxGridView)
            If gridView Is Nothing Then
                Return
            End If
            gridView.EnablePagingGestures = AutoBoolean.False
            gridView.SettingsPager.EnableAdaptivity = True
            gridView.Styles.Header.Wrap = DefaultBoolean.True
            If InjectGridNoWrapGroupPanelCssStyle(gridView.Page) Then
                gridView.Styles.GroupPanel.CssClass = "GridNoWrapGroupPanel"
            End If
        End Sub
        Private Shared Function InjectGridNoWrapGroupPanelCssStyle(ByVal page As Page) As Boolean
            Dim header As HtmlHead = If(page IsNot Nothing AndAlso page.Header IsNot Nothing, page.Header, RenderUtils.FindHead(page))
            If header IsNot Nothing Then
                header.Controls.Add(New LiteralControl() With {.Text = ControlChars.CrLf & "<style>.GridNoWrapGroupPanel td.dx-wrap { white-space: nowrap !important; }</style>" & ControlChars.CrLf})
                Return True
            End If
            Return False
        End Function
    End Class
End Namespace
