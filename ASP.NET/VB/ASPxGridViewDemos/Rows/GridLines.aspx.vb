Imports System
Imports System.Linq
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Rows_GridLines
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)
            infoPanel.Visible = Not CanChangeGridLinesVisibility
            ddlGridLines.Theme = DemoHelper.Instance.Theme
        End Sub
        Protected Sub ddlGridLines_SelectedIndexChanged(ByVal sender As Object, ByVal e As EventArgs)
            grid.Settings.GridLines = DirectCast(System.Enum.Parse(GetType(GridLines), ddlGridLines.Text, True), GridLines)
        End Sub

        Private Shared PredefinedGridLinesThemes() As String = { "iOS", "Material", "MaterialCompact" }
        Private ReadOnly Property CanChangeGridLinesVisibility() As Boolean
            Get
                Return Not PredefinedGridLinesThemes.Contains(ASPxWebControl.GlobalTheme)
            End Get
        End Property
    End Class
End Namespace
