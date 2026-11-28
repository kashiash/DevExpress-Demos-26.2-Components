Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class CloudControl_Features
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CloudControl.ShowValues = ShowValuesCheckBox.Checked
            CloudControl.RankCount = Byte.Parse(RankCountComboBox.SelectedItem.Value.ToString())
            Select Case ScalesComboBox.SelectedItem.Value.ToString()
                Case "Linear"
                CloudControl.Scale = Scales.Linear
                Case "Logarithmic"
                CloudControl.Scale = Scales.Logarithmic
            End Select
            RankCountComboBox.Theme = DemoHelper.Instance.Theme
            ScalesComboBox.Theme = DemoHelper.Instance.Theme
            ShowValuesCheckBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
