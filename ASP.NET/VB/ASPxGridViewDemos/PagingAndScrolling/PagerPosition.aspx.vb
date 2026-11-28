Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_PagerPosition
        Inherits Page

        Private ReadOnly Property CurrentPagerPosition() As PagerPosition
            Get
                Return DirectCast(System.Enum.Parse(GetType(PagerPosition), cbPagerPosition.SelectedItem.Value.ToString()), PagerPosition)
            End Get
        End Property
        Private ReadOnly Property CurrentPageSizePosition() As PagerPageSizePosition
            Get
                Return DirectCast(System.Enum.Parse(GetType(PagerPageSizePosition), cbPageSizeItemPosition.SelectedItem.Value.ToString()), PagerPageSizePosition)
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid)

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 480, .RightBlockWidth = 500, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})

            grid.SettingsPager.Position = CurrentPagerPosition
            grid.SettingsPager.ShowDisabledButtons = cbShowDisabledButtons.Checked
            grid.SettingsPager.ShowNumericButtons = cbShowNumericButtons.Checked
            grid.SettingsPager.ShowSeparators = cbShowSeparators.Checked
            grid.SettingsPager.Summary.Visible = cbShowSummary.Checked
            grid.SettingsPager.PageSizeItemSettings.Visible = cbShowPageSizeItem.Checked
            grid.SettingsPager.PageSizeItemSettings.Position = CurrentPageSizePosition
        End Sub
    End Class
End Namespace
