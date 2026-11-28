Imports System
Imports DevExpress.Web
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_PagerSettings
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CardView.SettingsPager.Position = DirectCast(System.Enum.Parse(GetType(PagerPosition), Position.Text), PagerPosition)
            CardView.SettingsPager.ShowDisabledButtons = ShowDisabledButtons.Checked
            CardView.SettingsPager.ShowNumericButtons = ShowNumericButtons.Checked
            CardView.SettingsPager.ShowSeparators = ShowSeparators.Checked
            CardView.SettingsPager.Summary.Visible = ShowSummary.Checked
            CardView.SettingsPager.PageSizeItemSettings.Visible = ShowPageSizeItems.Checked
            CardView.SettingsPager.PageSizeItemSettings.Position = DirectCast(System.Enum.Parse(GetType(PagerPageSizePosition), PageSizePosition.Text), PagerPageSizePosition)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Percentage(100)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 480, .RightBlockWidth = 500, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
    End Class
End Namespace
