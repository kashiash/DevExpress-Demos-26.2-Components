Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxComboBox_Features
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            GrayedCustomImageCheckBox.CssPostfix = "CustomImage"
            CustomImageCheckBox.CssPostfix = GrayedCustomImageCheckBox.CssPostfix
            ToggleCheckBox.ToggleSwitchDisplayMode = DirectCast(System.Enum.Parse(GetType(ToggleSwitchDisplayMode), ToggleSwitchDisplayModeComboBox.Text), ToggleSwitchDisplayMode)
            GrayedToggleCheckBox.ToggleSwitchDisplayMode = DirectCast(System.Enum.Parse(GetType(ToggleSwitchDisplayMode), GrayedToggleSwitchDisplayModeComboBox.Text), ToggleSwitchDisplayMode)
        End Sub
    End Class
End Namespace
