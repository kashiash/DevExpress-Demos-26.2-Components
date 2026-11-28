Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ImageZoom_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(460)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 380, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
            zoom.ShowHint = chShowHint.Checked
            zoom.EnableExpandMode = chEnableExpandMode.Checked
            zoom.SettingsZoomMode.ZoomWindowPosition = CType(ddlZoomWindowPosition.Value, ZoomWindowPosition)
            zoom.SettingsZoomMode.MouseBoxOpacityMode = CType(ddlMouseBoxOpacityMode.Value, MouseBoxOpacityMode)
            zoom.LargeImageLoadMode = CType(ddlLargeImageLoadMode.Value, LargeImageLoadMode)
        End Sub
    End Class
End Namespace
