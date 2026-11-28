Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class RoundPanel_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = System.Web.UI.WebControls.Unit.Pixel(360)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            UpdateSettings()
        End Sub
        Protected Sub UpdateSettings()
            Dim collapsingEnabled As Boolean = IsCollapsingEnabled
            rpShowCollapseButton.Enabled = collapsingEnabled
            rpEnableAnimation.Enabled = collapsingEnabled
            rpAllowCollapsingByHeaderClick.Enabled = IsCollapsingEnabled

            OptionsFormLayout.FindItemOrGroupByName("CollapsingSettingsGroup").Visible = View.Equals(View.Standard)

            ASPxRoundPanel1.ShowHeader = rpShowHeader.Checked
            ASPxRoundPanel1.ShowCollapseButton = rpShowCollapseButton.Checked
            ASPxRoundPanel1.View = View
            ASPxRoundPanel1.EnableAnimation = rpEnableAnimation.Checked
            ASPxRoundPanel1.AllowCollapsingByHeaderClick = rpAllowCollapsingByHeaderClick.Checked
        End Sub
        Protected ReadOnly Property IsCollapsingEnabled() As Boolean
            Get
                Return View.Equals(View.Standard) AndAlso rpShowHeader.Checked
            End Get
        End Property
        Protected ReadOnly Property View() As View
            Get
                Return CType(rpView.Value, View)
            End Get
        End Property
    End Class
End Namespace
