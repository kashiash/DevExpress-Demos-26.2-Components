Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ImageSlider_SlideShow
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(850)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
            If IsPostBack Then
                ASPxImageSlider1.SettingsSlideShow.Interval = CInt((ddlInterval.SelectedItem.Value))
                ASPxImageSlider1.SettingsSlideShow.AutoPlay = chAutoPlay.Checked
                ASPxImageSlider1.SettingsSlideShow.PausePlayingWhenMouseOver = chPausePlayingWhenMouseOver.Checked
                ASPxImageSlider1.SettingsSlideShow.PlayPauseButtonVisibility = CType(ddlPlayPauseButtonVisibility.Value, ElementVisibilityMode)
                ASPxImageSlider1.SettingsSlideShow.StopPlayingWhenPaging = chStopPlayingWhenPaging.Checked
            End If
        End Sub
    End Class
End Namespace
