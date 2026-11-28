Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class TrendIndicators
        Inherits ChartBasePage

        Public Overrides Function ShowPaletteComboBox() As Boolean
            Return False
        End Function
        Public Overrides Function FindWebChartControl() As WebChartControl
            Return WebChartControl1
        End Function
    End Class
End Namespace
