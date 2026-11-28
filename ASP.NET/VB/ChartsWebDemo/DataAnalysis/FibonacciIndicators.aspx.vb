Imports System
Imports DevExpress.Web
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class FibonacciIndicators
        Inherits ChartBasePage

        Private ReadOnly Property FibonacciIndicator() As FibonacciIndicator
            Get
                Return CType(CType(WebChartControl1.Series(0).View, XYDiagramSeriesViewBase).Indicators(0), FibonacciIndicator)
            End Get
        End Property
        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 420
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                chbLevel0.Checked = False
                chbLevel23_6.Checked = FibonacciIndicator.ShowLevel23_6
                chbLevel76_4.Checked = FibonacciIndicator.ShowLevel76_4
                chbLevel100.Checked = FibonacciIndicator.ShowLevel100
                chbAdditionalLevels.Checked = False
                chbLevel0.ClientEnabled = False
                chbAdditionalLevels.ClientEnabled = False
            End If
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal source As Object, ByVal e As CustomCallbackEventArgs)
            Select Case e.Parameter
                Case "Kind"
                    FibonacciIndicator.Kind = CType(ComboBoxHelper.GetSelectedItem(cmbKind, GetType(FibonacciIndicatorKind)), FibonacciIndicatorKind)
                Case "0"
                    FibonacciIndicator.ShowLevel0 = chbLevel0.Checked
                Case "100"
                    FibonacciIndicator.ShowLevel100 = chbLevel100.Checked
                Case "23.6"
                    FibonacciIndicator.ShowLevel23_6 = chbLevel23_6.Checked
                Case "76.4"
                    FibonacciIndicator.ShowLevel76_4 = chbLevel76_4.Checked
                Case "Additional"
                    FibonacciIndicator.ShowAdditionalLevels = chbAdditionalLevels.Checked
            End Select
        End Sub
        Public Overrides Function ShowPaletteComboBox() As Boolean
            Return False
        End Function
    End Class
End Namespace
