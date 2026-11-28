Imports DevExpress.Web.Demos
Imports DevExpress.XtraGauges.Core.Model
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class DigitalGaugePage
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = 500
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings() With {.ColumnMinWidth = 300, .RightBlockWidth = 400})

            dGauge1.DigitCount = CInt((digitCount.Number))
            dGauge1.DisplayMode = CType(displayMode.Value, DigitalGaugeDisplayMode)
        End Sub
    End Class
End Namespace
