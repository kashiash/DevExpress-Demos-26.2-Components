Imports System
Imports System.Drawing
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports DevExpress.XtraCharts

Namespace DevExpress.Web.Demos
    Partial Public Class Miscellaneous_ChartTitles
        Inherits ChartBasePage

        Private Const selectedTitleIndexKey As String = "SelectedTitleIndex"

        Protected Overrides ReadOnly Property SupportsTopOptions() As Boolean
            Get
                Return True
            End Get
        End Property
        Protected Overrides ReadOnly Property OptionsRightBlockWidth() As Integer
            Get
                Return 500
            End Get
        End Property

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Dim random = DevExpress.Data.Utils.NonCryptographicRandom.Default
                For i As Integer = 0 To 39
                    WebChartControl1.Series(0).Points.Add(New SeriesPoint(i, New Double() { random.NextDouble() + 1}))
                Next i
                Dim selectedTitleIndex As Integer = 0
                Page.Session(selectedTitleIndexKey) = selectedTitleIndex
                cmbAlignment.SelectedIndex = CInt((WebChartControl1.Titles(selectedTitleIndex).Alignment))
                cmbDock.SelectedIndex = CInt((WebChartControl1.Titles(selectedTitleIndex).Dock))
                mmoText.Text = WebChartControl1.Titles(selectedTitleIndex).Text
                chbWordWrap.Checked = WebChartControl1.Titles(selectedTitleIndex).WordWrap
                WebChartControl1.SetObjectSelection(WebChartControl1.Titles(selectedTitleIndex))
                btnOk.ClientEnabled = False
                btnCancel.ClientEnabled = False
            End If
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As DevExpress.XtraCharts.Web.CustomCallbackEventArgs)
            Dim parameters() As String = e.Parameter.Split("|"c)
            Dim selectedTitleIndex As Integer
            If parameters.Length > 0 AndAlso parameters(0) = "ChartTitle" Then
                selectedTitleIndex = Integer.Parse(parameters(1))
                Page.Session(selectedTitleIndexKey) = selectedTitleIndex
                WebChartControl1.Titles(selectedTitleIndex).Alignment = CType(Integer.Parse(parameters(2)), StringAlignment)
                WebChartControl1.Titles(selectedTitleIndex).Dock = CType(Integer.Parse(parameters(3)), ChartTitleDockStyle)
                WebChartControl1.Titles(selectedTitleIndex).Lines = parameters(4).Split(New String() { ControlChars.CrLf }, StringSplitOptions.None)
                WebChartControl1.Titles(selectedTitleIndex).WordWrap = Boolean.Parse(parameters(5))
            End If
            selectedTitleIndex = DirectCast(Page.Session(selectedTitleIndexKey), Integer)
            If selectedTitleIndex > -1 Then
                WebChartControl1.SetObjectSelection(WebChartControl1.Titles(selectedTitleIndex))
            End If
        End Sub
        Protected Sub WebChartControl1_ObjectSelected(ByVal sender As Object, ByVal e As HotTrackEventArgs)
            Dim selectedTitle As ChartTitle = TryCast(e.Object, ChartTitle)
            If selectedTitle Is Nothing Then
                e.Cancel = True
            End If
            For i As Integer = 0 To WebChartControl1.Titles.Count - 1
                If selectedTitle Is WebChartControl1.Titles(i) Then
                    Page.Session(selectedTitleIndexKey) = i
                    Exit For
                End If
            Next i
        End Sub
        Protected Sub WebChartControl1_CustomJSProperties(ByVal sender As Object, ByVal e As CustomJSPropertiesEventArgs)
            Dim selectedTitleIndexValue As Object = Page.Session(selectedTitleIndexKey)
            If selectedTitleIndexValue IsNot Nothing Then
                Dim selectedTitleIndex As Integer = DirectCast(selectedTitleIndexValue, Integer)
                If selectedTitleIndex > -1 Then
                    e.Properties.Add("cp_wordwrap", WebChartControl1.Titles(selectedTitleIndex).WordWrap)
                End If
            End If
        End Sub
    End Class
End Namespace
