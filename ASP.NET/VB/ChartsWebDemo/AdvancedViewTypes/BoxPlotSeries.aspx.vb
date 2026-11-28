Imports System
Imports System.Collections.Generic
Imports System.Drawing
Imports System.Linq
Imports DevExpress.Data.Utils
Imports DevExpress.XtraCharts
Imports DevExpress.XtraCharts.Web

Namespace DevExpress.Web.Demos
    Partial Public Class BoxPlotSeries
        Inherits ChartBasePage

        Private Const InitialExperimentCount As Integer = 5
        Private Const RandomValuesPerExperiment As Integer = 300
        Private Const SecondPointSeriesArgumentOffset As Double = 2R
        Private Const StripWidth As Double = 0.5

        Private ReadOnly Property BoxPlotSeries1() As Series
            Get
                Return WebChartControl1.Series(0)
            End Get
        End Property
        Private ReadOnly Property BoxPlotSeries2() As Series
            Get
                Return WebChartControl1.Series(1)
            End Get
        End Property
        Private ReadOnly Property PointSeries1() As Series
            Get
                Return WebChartControl1.Series(2)
            End Get
        End Property
        Private ReadOnly Property PointSeries2() As Series
            Get
                Return WebChartControl1.Series(3)
            End Get
        End Property
        Private ReadOnly Property Strips() As StripCollection
            Get
                Return CType(WebChartControl1.Diagram, XYDiagram).AxisX.Strips
            End Get
        End Property
        Private ReadOnly Property CustomLabel() As CustomAxisLabel
            Get
                Return CType(WebChartControl1.Diagram, XYDiagram).AxisX.CustomLabels(0)
            End Get
        End Property
        Private Property ExperimentResults1() As List(Of BoxPlotPoint)
            Get
                Return DirectCast(Page.Session("ExperimentResults1"), List(Of BoxPlotPoint))
            End Get
            Set(ByVal value As List(Of BoxPlotPoint))
                Page.Session("ExperimentResults1") = value
            End Set
        End Property
        Private Property ExperimentResults2() As List(Of BoxPlotPoint)
            Get
                Return DirectCast(Page.Session("ExperimentResults2"), List(Of BoxPlotPoint))
            End Get
            Set(ByVal value As List(Of BoxPlotPoint))
                Page.Session("ExperimentResults2") = value
            End Set
        End Property
        Private Property CurrentExperimentRandomValues1() As List(Of PointData)
            Get
                Return DirectCast(Page.Session("CurrentExperimentRandomValues1"), List(Of PointData))
            End Get
            Set(ByVal value As List(Of PointData))
                Page.Session("CurrentExperimentRandomValues1") = value
            End Set
        End Property
        Private Property CurrentExperimentRandomValues2() As List(Of PointData)
            Get
                Return DirectCast(Page.Session("CurrentExperimentRandomValues2"), List(Of PointData))
            End Get
            Set(ByVal value As List(Of PointData))
                Page.Session("CurrentExperimentRandomValues2") = value
            End Set
        End Property
        Private ReadOnly Property Random() As NonCryptographicRandom
            Get
                Return NonCryptographicRandom.Default
            End Get
        End Property
        Private Property ExperimentNumber() As Integer
            Get
                Return DirectCast(Page.Session("ExperimentNumber"), Integer)
            End Get
            Set(ByVal value As Integer)
                Page.Session("ExperimentNumber") = value
            End Set
        End Property


        Private Sub ColorizeSeries()
            Dim paletteEntries() As PaletteEntry = WebChartControl1.GetPaletteEntries(2)
            PointSeries1.View.Color = Color.FromArgb(100, paletteEntries(0).Color)
            PointSeries2.View.Color = Color.FromArgb(100, paletteEntries(1).Color)
        End Sub
        Private Sub GenerateInitialResults()
            For i As Integer = InitialExperimentCount - 1 To 1 Step -1
                Dim randomValues1 As List(Of Double) = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment)
                Dim randomValues2 As List(Of Double) = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment)
                ExperimentNumber += 1
                Dim point1 As New BoxPlotPoint(ExperimentNumber, randomValues1)
                Dim point2 As New BoxPlotPoint(ExperimentNumber, randomValues2)
                ExperimentResults1.Add(point1)
                ExperimentResults2.Add(point2)
            Next i
            Dim lastRandomValues1 As List(Of Double) = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment)
            Dim lastRandomValues2 As List(Of Double) = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment)
            For i As Integer = 0 To RandomValuesPerExperiment - 1
                CurrentExperimentRandomValues1.Add(New PointData(lastRandomValues1(i), Random))
                CurrentExperimentRandomValues2.Add(New PointData(lastRandomValues2(i), Random, SecondPointSeriesArgumentOffset))
            Next i
            ExperimentNumber += 1
            ExperimentResults1.Add(New BoxPlotPoint(ExperimentNumber, lastRandomValues1))
            ExperimentResults2.Add(New BoxPlotPoint(ExperimentNumber, lastRandomValues2))
        End Sub
        Private Sub AddNewDataSet()
            ExperimentResults1.RemoveAt(0)
            ExperimentResults2.RemoveAt(0)
            Dim randomValues1 As List(Of Double) = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment)
            Dim randomValues2 As List(Of Double) = RandomSequenceGenerator.GenerateRandomSequence(Random, RandomValuesPerExperiment)
            CurrentExperimentRandomValues1.Clear()
            CurrentExperimentRandomValues2.Clear()
            For i As Integer = 0 To RandomValuesPerExperiment - 1
                CurrentExperimentRandomValues1.Add(New PointData(randomValues1(i), Random))
                CurrentExperimentRandomValues2.Add(New PointData(randomValues2(i), Random, SecondPointSeriesArgumentOffset))
            Next i
            ExperimentNumber += 1
            ExperimentResults1.Add(New BoxPlotPoint(ExperimentNumber, randomValues1))
            ExperimentResults2.Add(New BoxPlotPoint(ExperimentNumber, randomValues2))
        End Sub
        Private Sub BindToData()
            PointSeries1.BindToData(CurrentExperimentRandomValues1, "Argument", "Value")
            PointSeries2.BindToData(CurrentExperimentRandomValues2, "Argument", "Value")
            BoxPlotSeries1.BindToData(ExperimentResults1, "ExperimentNumber", "Min", "Quartile1", "Median", "Quartile3", "Max", "Mean", "Outliers")
            BoxPlotSeries2.BindToData(ExperimentResults2, "ExperimentNumber", "Min", "Quartile1", "Median", "Quartile3", "Max", "Mean", "Outliers")
        End Sub
        Private Sub UpdateStripAndCustomLabel()
            Strips.Clear()
            Dim strip As New Strip()
            strip.ShowInLegend = False
            strip.MaxLimit.AxisValue = ExperimentNumber + StripWidth
            strip.MinLimit.AxisValue = ExperimentNumber - StripWidth
            Strips.Add(strip)
            CustomLabel.AxisValue = ExperimentNumber
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If (Not IsPostBack) AndAlso (Not IsCallback) Then
                ExperimentNumber = 0
                CurrentExperimentRandomValues1 = New List(Of PointData)(RandomValuesPerExperiment)
                CurrentExperimentRandomValues2 = New List(Of PointData)(RandomValuesPerExperiment)
                ExperimentResults1 = New List(Of BoxPlotPoint)(InitialExperimentCount)
                ExperimentResults2 = New List(Of BoxPlotPoint)(InitialExperimentCount)
                GenerateInitialResults()
                ColorizeSeries()
                WebChartControl1.CrosshairOptions.GroupHeaderPattern = "Experiment {A}"
                BoxPlotSeries1.CrosshairLabelPattern = "Minimum: {BP_Min: 0.}" & ControlChars.Lf & "Quartile 1: {BP_Q1: 0.}" & ControlChars.Lf & "Median: {BP_MDN: 0.}" & ControlChars.Lf & "Average: {BP_AVG: 0.}" & ControlChars.Lf & "Quartile 3: {BP_Q3: 0.}" & ControlChars.Lf & "Maximum: {BP_MAX: 0.}"
                BoxPlotSeries2.CrosshairLabelPattern = BoxPlotSeries1.CrosshairLabelPattern
                UpdateStripAndCustomLabel()
            End If
            BindToData()
        End Sub
        Protected Sub WebChartControl1_CustomCallback(ByVal sender As Object, ByVal e As CustomCallbackEventArgs)
            If e.Parameter = "AddNewDataSet" Then
                AddNewDataSet()
                UpdateStripAndCustomLabel()
            End If
        End Sub
        Public Overrides Sub OnPaletteChanged()
            ColorizeSeries()
        End Sub
    End Class


    Public Class PointData
        Private privateArgument As Double
        Public Property Argument() As Double
            Get
                Return privateArgument
            End Get
            Private Set(ByVal value As Double)
                privateArgument = value
            End Set
        End Property
        Private privateValue As Double
        Public Property Value() As Double
            Get
                Return privateValue
            End Get
            Private Set(ByVal value As Double)
                privateValue = value
            End Set
        End Property

        Public Sub New(ByVal val As Double, ByVal rnd As NonCryptographicRandom, Optional ByVal argumentOffset As Double = 0)
            Argument = rnd.NextDouble() + argumentOffset
            Value = val
        End Sub
    End Class


    Public Class BoxPlotPoint
        Private privateExperimentNumber As Integer
        Public Property ExperimentNumber() As Integer
            Get
                Return privateExperimentNumber
            End Get
            Private Set(ByVal value As Integer)
                privateExperimentNumber = value
            End Set
        End Property
        Private privateMin As Double
        Public Property Min() As Double
            Get
                Return privateMin
            End Get
            Private Set(ByVal value As Double)
                privateMin = value
            End Set
        End Property
        Private privateQuartile1 As Double
        Public Property Quartile1() As Double
            Get
                Return privateQuartile1
            End Get
            Private Set(ByVal value As Double)
                privateQuartile1 = value
            End Set
        End Property
        Private privateMedian As Double
        Public Property Median() As Double
            Get
                Return privateMedian
            End Get
            Private Set(ByVal value As Double)
                privateMedian = value
            End Set
        End Property
        Private privateQuartile3 As Double
        Public Property Quartile3() As Double
            Get
                Return privateQuartile3
            End Get
            Private Set(ByVal value As Double)
                privateQuartile3 = value
            End Set
        End Property
        Private privateMax As Double
        Public Property Max() As Double
            Get
                Return privateMax
            End Get
            Private Set(ByVal value As Double)
                privateMax = value
            End Set
        End Property
        Private privateMean As Double
        Public Property Mean() As Double
            Get
                Return privateMean
            End Get
            Private Set(ByVal value As Double)
                privateMean = value
            End Set
        End Property
        Private privateOutliers As List(Of Double)
        Public Property Outliers() As List(Of Double)
            Get
                Return privateOutliers
            End Get
            Private Set(ByVal value As List(Of Double))
                privateOutliers = value
            End Set
        End Property

        Public Sub New(ByVal number As Integer, ByVal randomSequence As List(Of Double))
            ExperimentNumber = number
            Dim quartiles As Tuple(Of Double, Double, Double) = CalculateQuartiles(randomSequence)
            Quartile1 = quartiles.Item1
            Quartile3 = quartiles.Item3
            Median = quartiles.Item2
            Dim averageAndMinMax As Tuple(Of Double, Double, Double) = CalculateAverageAndMinMax(randomSequence)
            Mean = averageAndMinMax.Item1
            Min = Math.Max(averageAndMinMax.Item2, Quartile1 - 1.5 * (Quartile3 - Quartile1))
            Max = Math.Min(averageAndMinMax.Item3, Quartile3 + 1.5 * (Quartile3 - Quartile1))
            Outliers = randomSequence.Where(Function(d) d > Max OrElse d < Min).ToList()
        End Sub

        Private Function CalculateAverageAndMinMax(ByVal randomSequence As List(Of Double)) As Tuple(Of Double, Double, Double)
            Dim average As Double = 0

            Dim min_Renamed As Double = Double.MaxValue

            Dim max_Renamed As Double = Double.MinValue
            For Each d As Double In randomSequence
                average += d
                If d > max_Renamed Then
                    max_Renamed = d
                End If
                If d < min_Renamed Then
                    min_Renamed = d
                End If
            Next d
            average = average / randomSequence.Count
            Return New Tuple(Of Double, Double, Double)(average, min_Renamed, max_Renamed)
        End Function
        Private Function CalculateQuartiles(ByVal randomSequence As List(Of Double)) As Tuple(Of Double, Double, Double)
            randomSequence.Sort()
            Dim middleIndex As Integer = CInt(randomSequence.Count \ 2) 'for correct vb conversion

            Dim quartile1_Renamed As Double = 0
            Dim quartile2 As Double

            Dim quartile3_Renamed As Double = 0
            If randomSequence.Count Mod 2 = 0 Then
                quartile2 = (randomSequence(middleIndex - 1) + randomSequence(middleIndex)) / 2
                Dim middleIndexOfHalf As Integer = middleIndex \ 2
                If middleIndex Mod 2 = 0 Then
                    quartile1_Renamed = (randomSequence(middleIndexOfHalf - 1) + randomSequence(middleIndexOfHalf)) / 2
                    quartile3_Renamed = (randomSequence(middleIndex + middleIndexOfHalf - 1) + randomSequence(middleIndex + middleIndexOfHalf)) / 2
                Else
                    quartile1_Renamed = randomSequence(middleIndexOfHalf)
                    quartile3_Renamed = randomSequence(middleIndexOfHalf + middleIndex)
                End If
            ElseIf randomSequence.Count = 1 Then
                quartile1_Renamed = randomSequence(0)
                quartile2 = randomSequence(0)
                quartile3_Renamed = randomSequence(0)
            Else
                quartile2 = randomSequence(middleIndex)
                If (randomSequence.Count - 1) Mod 4 = 0 Then
                    Dim quarterIndex As Integer = CInt((randomSequence.Count - 1) \ 4) 'for correct vb conversion
                    quartile1_Renamed = (randomSequence(quarterIndex - 1) *.25) + (randomSequence(quarterIndex) *.75)
                    quartile3_Renamed = (randomSequence(3 * quarterIndex) *.75) + (randomSequence(3 * quarterIndex + 1) *.25)
                ElseIf (randomSequence.Count - 3) Mod 4 = 0 Then
                    Dim quarterIndex As Integer = CInt((randomSequence.Count - 3) \ 4) 'for correct vb conversion;
                    quartile1_Renamed = (randomSequence(quarterIndex) *.75) + (randomSequence(quarterIndex + 1) *.25)
                    quartile3_Renamed = (randomSequence(3 * quarterIndex + 1) *.25) + (randomSequence(3 * quarterIndex + 2) *.75)
                End If
            End If
            Return New Tuple(Of Double, Double, Double)(quartile1_Renamed, quartile2, quartile3_Renamed)
        End Function
    End Class

    Friend NotInheritable Class RandomSequenceGenerator

        Private Sub New()
        End Sub

        Public Shared Function GenerateRandomSequence(ByVal random As NonCryptographicRandom, ByVal length As Integer) As List(Of Double)
            Dim selector As Double = random.NextDouble()
            If selector < 0.33 Then
                Return GenerateExponentialDistribution(random, length)
            End If
            If selector < 0.66 Then
                Return GenerateSpecialDistribution(random, length)
            Else
                Return GenerateNormalDistribution(random, length)
            End If
        End Function

        Private Shared Function GenerateNormalDistribution(ByVal random As NonCryptographicRandom, ByVal length As Integer) As List(Of Double)
            Dim list As New List(Of Double)(length)
            'Box-Muller transform
            Dim mean As Double = random.Next(450, 550)
            Dim stdDev As Double = random.Next(50, 70)
            For i As Integer = 0 To length - 1
                Dim u1 As Double = 1.0 - random.NextDouble()
                Dim u2 As Double = 1.0 - random.NextDouble()
                Dim randStdNormal As Double = Math.Sqrt(-2.0 * Math.Log(u1)) * Math.Sin(2.0 * Math.PI * u2)
                list.Add(mean + stdDev * randStdNormal)
            Next i
            Return list
        End Function
        Private Shared Function GenerateExponentialDistribution(ByVal random As NonCryptographicRandom, ByVal length As Integer) As List(Of Double)
            Dim list As New List(Of Double)(length)
            Dim minVal As Double = random.Next(250, 300)
            Dim maxVal As Double = minVal + 300
            Dim generatedCount As Integer = 0
            Dim lambda As Double = random.NextDouble() * 2
            Do While generatedCount < length
                Dim u As Double = random.NextDouble()
                Dim t As Double = -Math.Log(u) / lambda
                Dim increment As Double = (maxVal - minVal) / 6.0
                Dim result As Double = minVal + (t * increment)
                If result < maxVal Then
                    list.Add(result)
                    generatedCount += 1
                End If
            Loop
            Return list
        End Function
        Private Shared Function GenerateSpecialDistribution(ByVal random As NonCryptographicRandom, ByVal length As Integer) As List(Of Double)
            Dim list As New List(Of Double)(length)
            Dim min As Integer = random.Next(100, 250)
            Dim [step] As Integer = random.Next(30, 70)
            For i As Integer = 0 To (CInt((length * 0.05))) - 1
                list.Add(random.Next(min, min + [step]))
            Next i
            For i As Integer = 0 To (CInt((length * 0.025))) - 1
                list.Add(random.Next(min + [step] + 1, min + 2 * [step]))
            Next i
            For i As Integer = 0 To (CInt((length * 0.075))) - 1
                list.Add(random.Next(min + 2 * [step] + 1, min + 3 * [step]))
            Next i
            For i As Integer = 0 To (CInt((length * 0.10))) - 1
                list.Add(random.Next(min + 3 * [step] + 1, min + 4 * [step]))
            Next i
            For i As Integer = 0 To (CInt((length * 0.20))) - 1
                list.Add(random.Next(min + 4 * [step] + 1, min + 5 * [step]))
            Next i
            For i As Integer = 0 To (CInt((length * 0.30))) - 1
                list.Add(random.Next(min + 5 * [step] + 1, min + 6 * [step]))
            Next i
            For i As Integer = 0 To (CInt((length * 0.20))) - 1
                list.Add(random.Next(min + 6 * [step] + 1, min + 7 * [step]))
            Next i
            For i As Integer = 0 To CInt((length * 0.05))
                list.Add(random.Next(min + 7 * [step] + 1, min + 8 * [step]))
            Next i
            Return list
        End Function
    End Class

End Namespace
