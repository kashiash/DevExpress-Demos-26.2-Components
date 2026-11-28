Imports System
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class PagingAndScrolling_PagerSettings
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1216)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})

            VerticalGrid.SettingsPager.Position = DirectCast(System.Enum.Parse(GetType(PagerPosition), Position.Text), PagerPosition)
            VerticalGrid.SettingsPager.ShowDisabledButtons = ShowDisabledButtons.Checked
            VerticalGrid.SettingsPager.ShowNumericButtons = ShowNumericButtons.Checked
            VerticalGrid.SettingsPager.ShowSeparators = ShowSeparators.Checked
            VerticalGrid.SettingsPager.Summary.Visible = ShowSummary.Checked
            VerticalGrid.SettingsPager.PageSizeItemSettings.Visible = ShowPageSizeItems.Checked
            VerticalGrid.SettingsPager.PageSizeItemSettings.Position = DirectCast(System.Enum.Parse(GetType(PagerPageSizePosition), PageSizePosition.Text), PagerPageSizePosition)
        End Sub
    End Class
End Namespace
