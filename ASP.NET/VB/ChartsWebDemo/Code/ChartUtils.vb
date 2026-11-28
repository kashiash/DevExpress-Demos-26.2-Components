Imports System
Imports System.Collections
Imports System.Collections.Generic
Imports System.Data
Imports System.Drawing
Imports System.Globalization
Imports System.IO
Imports System.Linq
Imports System.Web
Imports DevExpress.Web
Imports DevExpress.XtraCharts

Namespace DevExpress.Web.Demos
    Public NotInheritable Class XMLUtils

        Private Sub New()
        End Sub

        Public Shared Function LoadDataTableFromXml(ByVal fileName As String, ByVal tableName As String) As DataTable
            Dim xmlDataSet As New DataSet()
            Using xmlStream As Stream = File.OpenRead(HttpContext.Current.Server.MapPath("~/App_Data/" & fileName))
                xmlDataSet.ReadXml(xmlStream)
                xmlStream.Close()
            End Using
            Return xmlDataSet.Tables(tableName)
        End Function
    End Class

    Public NotInheritable Class CsvReader

        Private Sub New()
        End Sub

        Public Shared Function ReadFinancialData(ByVal fileName As String) As List(Of FinancialPoint)
            Dim longFileName As String = String.Empty
            Dim reader As StreamReader
            Dim dataSource = New List(Of FinancialPoint)()
            Using stream As Stream = File.OpenRead(HttpContext.Current.Server.MapPath("~/App_Data/" & fileName))
                Try
                    reader = New StreamReader(stream)
                    Do While Not reader.EndOfStream
                        Dim line As String = reader.ReadLine()
                        Dim values = line.Split(","c)
                        Dim point = New FinancialPoint()
                        point.DateTimeArgument = Date.ParseExact(values(0), "yyyy.MM.dd", Nothing)
                        point.OpenValue = Double.Parse(values(1), CultureInfo.InvariantCulture)
                        point.HighValue = Double.Parse(values(2), CultureInfo.InvariantCulture)
                        point.LowValue = Double.Parse(values(3), CultureInfo.InvariantCulture)
                        point.CloseValue = Double.Parse(values(4), CultureInfo.InvariantCulture)
                        dataSource.Add(point)
                    Loop
                Catch
                    Throw New Exception("It's impossible to load " & fileName)
                End Try
            End Using
            Return dataSource
        End Function
    End Class

    Public NotInheritable Class ComboBoxHelper

        Private Sub New()
        End Sub

        Private Const defaultMarker As String = "Default"
        Private Const percentMarker As String = "%"
        Private Const defaultDoughnutHole As Integer = 60
        Private Const defaultNestedDoughnutHole As Integer = 40
        Private Shared ReadOnly markerKinds As MarkerKindItemCollection = MarkerKindItemCollection.CreateCollection()

        Private Shared Function AppendPercentMarker(ByVal items() As String) As String()
            Return AppendPercentMarker(items, 0)
        End Function
        Private Shared Function AppendPercentMarker(ByVal items() As String, ByVal startIndex As Integer) As String()
            Dim result(items.Length - 1) As String
            For i As Integer = 0 To startIndex - 1
                result(i) = items(i)
            Next i
            For i As Integer = startIndex To items.Length - 1
                result(i) = items(i) & percentMarker
            Next i
            Return result
        End Function
        Private Shared Function DeletePercentMarker(ByVal item As String) As String
            Return item.TrimEnd(New Char() { percentMarker.Chars(0) })
        End Function
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal items As ICollection, ByVal defaultItem As Object)
            comboBox.Items.AddRange(items)
            comboBox.SelectedIndex = If(defaultItem IsNot Nothing, comboBox.Items.IndexOfValue(defaultItem.ToString()), 0)
        End Sub
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal items() As String)
            PrepareComboBox(comboBox, items, Nothing)
        End Sub
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal items() As String, ByVal defaultItem As Object)
            comboBox.Items.AddRange(items)
            comboBox.SelectedIndex = If(defaultItem IsNot Nothing, comboBox.Items.IndexOfText(defaultItem.ToString()), 0)
        End Sub
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal items() As Double, ByVal defaultItem As Double)
            comboBox.Items.AddRange(items)
            comboBox.SelectedIndex = comboBox.Items.IndexOfText(defaultItem.ToString())
        End Sub
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultValue As System.Enum)
            PrepareComboBox(comboBox, System.Enum.GetNames(defaultValue.GetType()), defaultValue)
        End Sub
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal dictionary As IDictionary)
            PrepareComboBox(comboBox, dictionary, 0)
        End Sub
        Public Shared Sub PrepareComboBox(ByVal comboBox As ASPxComboBox, ByVal dictionary As IDictionary, ByVal selectedIndex As Integer)
            For Each entry As DictionaryEntry In dictionary
                comboBox.Items.Add(DirectCast(entry.Key, String), entry.Value)
            Next entry
            comboBox.SelectedIndex = selectedIndex
        End Sub
        Public Shared Sub PrepareLabelAngleComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultAngle As Integer)
            Dim items() As String = { "0", "45", "90", "135", "180", "225", "270", "315" }
            PrepareComboBox(comboBox, items, defaultAngle)
        End Sub
        Public Shared Sub PrepareTransparencyComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultTransparency As Integer)
            Dim items() As String = { "0", "45", "90", "135", "180", "225", "255" }
            PrepareComboBox(comboBox, items, defaultTransparency)
        End Sub
        Public Shared Sub PrepareZoomPercentComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultZoomPercent As Integer)
            Dim items() As String = { "50", "75", "100", "120", "140", "170", "200", "250", "300" }
            PrepareComboBox(comboBox, items, defaultZoomPercent)
        End Sub
        Public Shared Sub PreparePerspectiveAngleComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { defaultMarker, "0", "30", "45", "60", "90", "120", "135", "150" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareBar3DModelComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { "Box", "Cylinder", "Cone", "Pyramid" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareNestedDoughnutHolePercentComboBox(ByVal comboBox As ASPxComboBox)
            Dim defaultHoleString As String = defaultMarker & " (" & defaultNestedDoughnutHole.ToString() & "%)"
            Dim items() As String = AppendPercentMarker(New String() { defaultHoleString, "30", "35", "45", "50", "55", "60", "65" }, 1)
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareNestedDoughnutSeriesArgumentComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { "Age", "Gender" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareInnerIndentComboBox(ByVal comboBox As ASPxComboBox)
            Const itemsCount As Integer = 11
            Const defaultInnerIndent As Integer = 5
            Dim items As New List(Of Double)()
            For itemIndex As Integer = 0 To itemsCount - 1
                items.Add(itemIndex)
            Next itemIndex
            PrepareComboBox(comboBox, items.ToArray(), defaultInnerIndent)
        End Sub
        Public Shared Sub PrepareRegressionLineColorComboBox(ByVal comboBox As ASPxComboBox)
            comboBox.Items.Add("Default")
            Dim colors() As Color = { Color.Black, Color.Red, Color.Green, Color.Blue, Color.Yellow }
            For Each color As Color In colors
                comboBox.Items.Add(color.Name)
            Next color
            comboBox.SelectedIndex = 0
        End Sub
        Public Shared Sub PrepareDashStyleCombobox(ByVal comboBox As ASPxComboBox, ByVal defaultDashStyle As DashStyle)
            For Each dashStyle As DashStyle In System.Enum.GetValues(defaultDashStyle.GetType())
                If Not dashStyle.Equals(DevExpress.XtraCharts.DashStyle.Empty) Then
                    comboBox.Items.Add(dashStyle.ToString())
                End If
            Next dashStyle
            comboBox.SelectedIndex = comboBox.Items.IndexOfText(defaultDashStyle.ToString())
        End Sub
        Public Shared Sub PrepareLogarithmicBaseComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultLogarithmicBase As Double)
            Dim items() As String = { "2", "5", "10", "20", "50", "100" }
            PrepareComboBox(comboBox, items, defaultLogarithmicBase)
        End Sub
        Public Shared Sub PrepareFunctionTypeComboBox(ByVal comboBox As ASPxComboBox)
            Const lemniscate As String = "Lemniscate"
            Dim items() As String = { "Circles", "Cardioid", lemniscate }
            PrepareComboBox(comboBox, items, lemniscate)
        End Sub
        Public Shared Sub PrepareFunctionTypeScatterLineComboBox(ByVal comboBox As ASPxComboBox)
            Const archimedeanSpiral As String = "Archimedean Spiral"
            Dim items() As String = { archimedeanSpiral, "Cardioid", "Cartesian Folium"}
            PrepareComboBox(comboBox, items, archimedeanSpiral)
        End Sub
        Public Shared Sub PrepareChartTypeComboBox(ByVal comboBox As ASPxComboBox)
            Const line As String = "Line"
            Dim items() As String = { line, "Bar" }
            PrepareComboBox(comboBox, items, line)
        End Sub
        Public Shared Sub PrepareSeriesAxisXComboBox(ByVal comboBox As ASPxComboBox)
            Const primaryAxis As String = "Primary Axis X"
            Dim items() As String = { primaryAxis, "Secondary Axis X" }
            PrepareComboBox(comboBox, items, primaryAxis)
        End Sub
        Public Shared Sub PrepareSeriesAxisYComboBox(ByVal comboBox As ASPxComboBox)
            Const secondaryAxisY As String = "Secondary Axis Y"
            Dim items() As String = { "Primary Axis Y", secondaryAxisY }
            PrepareComboBox(comboBox, items, secondaryAxisY)
        End Sub
        Public Shared Sub PreparePieViewTypeComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { "Pie", "Pie 3D", "Doughnut", "Doughnut 3D" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareMarkerKindComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultKind As MarkerKind, ByVal defaultStarPointCount As Integer)
            PrepareComboBox(comboBox, markerKinds.GetNames(), markerKinds.FindName(defaultKind, defaultStarPointCount))
        End Sub
        Public Shared Sub PrepareMarkerSizeComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultSize As Integer)
            PrepareComboBox(comboBox, MarkerKindItemCollection.GetSizeArray(), defaultSize)
        End Sub
        Public Shared Sub PrepareLegendPercentComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultPercent As Double)
            Dim items() As String = AppendPercentMarker(New String() { "25", "50", "75", "100" })
            PrepareComboBox(comboBox, items, defaultPercent.ToString() & percentMarker)
        End Sub
        Public Shared Sub PrepareLineTensionComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultLineTension As Integer)
            Dim items() As String = AppendPercentMarker(New String() { "0", "10", "20", "30", "40", "50", "60", "70", "80", "90", "100" })
            PrepareComboBox(comboBox, items, defaultLineTension.ToString() & percentMarker)
        End Sub
        Public Shared Sub PreparePieLabelsComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { "Inside", "Outside", "TwoColumns", "Radial" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareDoughnutHolePercentComboBox(ByVal comboBox As ASPxComboBox)
            Dim defaultHoleString As String = defaultMarker & " (" & defaultDoughnutHole.ToString() & "%)"
            Dim items() As String = AppendPercentMarker(New String() { defaultHoleString, "0", "15", "30", "50", "75", "90", "100" }, 1)
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareExplodedPointsComboBox(ByVal comboBox As ASPxComboBox, ByVal points As SeriesPointCollection, ByVal supportCustom As Boolean)
            Dim items() As String = PieExplodingHelper.GetNames(points, supportCustom)
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareSummaryFunctionsComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { "SUM", "MIN", "MAX", "AVERAGE", "COUNT", "STDDEV (Custom)" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareFunctionTypeScatterRadarLineComboBox(ByVal comboBox As ASPxComboBox)
            Const archimedeanSpiral As String = "Archimedean Spiral"
            Dim items() As String = { archimedeanSpiral, "Polar Rose", "Polar Folium"}
            PrepareComboBox(comboBox, items, archimedeanSpiral)
        End Sub
        Public Shared Sub PrepareResolveOverlappingModeComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultMode As ResolveOverlappingMode)
            PrepareComboBox(comboBox, defaultMode)
        End Sub
        Public Shared Function GetSelectedItem(ByVal comboBox As ASPxComboBox, ByVal enumType As Type) As System.Enum
            If Not enumType.IsEnum Then
                Throw New ArgumentException()
            End If
            Try
                Return DirectCast(System.Enum.Parse(enumType, comboBox.SelectedItem.Text), System.Enum)
            Catch
            End Try
            Return DirectCast(System.Enum.Parse(enumType, CStr(comboBox.SelectedItem.Value)), System.Enum)
        End Function
        Public Shared Function GetSelectedResolveOverlappingMode(ByVal comboBox As ASPxComboBox) As ResolveOverlappingMode
            Return CType(GetSelectedItem(comboBox, GetType(ResolveOverlappingMode)), ResolveOverlappingMode)
        End Function
        Public Shared Function GetSelectedPerspectiveAngle(ByVal comboBox As ASPxComboBox) As Integer
            Return If(comboBox.SelectedItem.Text = defaultMarker, 50, Int32.Parse(comboBox.SelectedItem.Text))
        End Function
        Public Shared Function GetSelectedMarkerKindItem(ByVal comboBox As ASPxComboBox) As MarkerKindItem
            Return markerKinds.Find(comboBox.SelectedItem.Text)
        End Function
        Public Shared Function GetSelectedLegendPercent(ByVal comboBox As ASPxComboBox) As Double
            Return Double.Parse(DeletePercentMarker(comboBox.SelectedItem.Text))
        End Function
        Public Shared Function GetSelectedLineTension(ByVal comboBox As ASPxComboBox) As Integer
            Return Convert.ToInt32(DeletePercentMarker(comboBox.SelectedItem.Text))
        End Function
        Public Shared Function GetSelectedDoughnutHolePercent(ByVal comboBox As ASPxComboBox) As Integer
            Dim selectedText As String = comboBox.SelectedItem.Text
            Return If(selectedText.StartsWith(defaultMarker), defaultDoughnutHole, Convert.ToInt32(DeletePercentMarker(selectedText)))
        End Function
        Public Shared Function GetSelectedNestedDoughnutHolePercent(ByVal comboBox As ASPxComboBox) As Integer
            Dim selectedText As String = comboBox.SelectedItem.Text
            Return If(selectedText.StartsWith(defaultMarker), defaultNestedDoughnutHole, Convert.ToInt32(DeletePercentMarker(selectedText)))
        End Function
        Public Shared Function GetSelectedInnerIndent(ByVal comboBox As ASPxComboBox) As Integer
            Return Convert.ToInt32(comboBox.SelectedItem.Text)
        End Function
        Public Shared Sub ApplySelectedExplodingMode(ByVal comboBox As ASPxComboBox, ByVal view As PieSeriesViewBase)
            PieExplodingHelper.ApplyMode(view, comboBox.SelectedItem.Text)
        End Sub
        Public Shared Function GetSelectedRegressionLineColor(ByVal comboBox As ASPxComboBox) As Color
            Return If(comboBox.SelectedItem.Text = "Default", Color.Empty, Color.FromName(comboBox.SelectedItem.Text))
        End Function
        Public Shared Sub PrepareSegmentColorizerComboBox(ByVal comboBox As ASPxComboBox)
            Dim items() As String = { "Range Colorizer", "Trend Colorizer", "Point Based" }
            PrepareComboBox(comboBox, items)
        End Sub
        Public Shared Sub PrepareDivisionModeComboBox(ByVal comboBox As ASPxComboBox, ByVal defaultDivisionMode As IntervalDivisionMode)
            For Each dashStyle As IntervalDivisionMode In System.Enum.GetValues(defaultDivisionMode.GetType())
                comboBox.Items.Add(dashStyle.ToString())
            Next dashStyle
            comboBox.SelectedIndex = comboBox.Items.IndexOfText(defaultDivisionMode.ToString())
        End Sub
    End Class

    Public NotInheritable Class DataHelper

        Private Sub New()
        End Sub

        Private Shared Function StringToDateTime(ByVal str As String) As Date
            Return Date.Parse(str, CultureInfo.InvariantCulture)
        End Function
        Public Shared Sub AddPoint(ByVal series As Series, ByVal argument As String, ByVal value As Double)
            Dim argumentDT As Date = StringToDateTime(argument)
            series.Points.Add(New SeriesPoint(argumentDT, New Double() { value }))
        End Sub
        Public Shared Sub AddPoint(ByVal series As Series, ByVal argument As String, ByVal value1 As Double, ByVal value2 As Double)
            Dim argumentDT As Date = StringToDateTime(argument)
            series.Points.Add(New SeriesPoint(argumentDT, New Double() { value1, value2 }))
        End Sub
    End Class

    Public NotInheritable Class PieExplodingHelper

        Private Sub New()
        End Sub

        Public Const None As String = "None"
        Public Const All As String = "All"
        Public Const MinValue As String = "Min Value"
        Public Const MaxValue As String = "Max Value"
        Public Const Custom As String = "Custom"
        Public Shared Sub ApplyMode(ByVal view As PieSeriesViewBase, ByVal mode As String)
            Select Case mode
                Case Custom
                    view.ExplodeMode = PieExplodeMode.UsePoints
                Case None
                    view.ExplodeMode = PieExplodeMode.None
                Case All
                    view.ExplodeMode = PieExplodeMode.All
                Case MinValue
                    view.ExplodeMode = PieExplodeMode.MinValue
                Case MaxValue
                    view.ExplodeMode = PieExplodeMode.MaxValue
                Case Else
                    view.ExplodedPointsFilters.Clear()
                    view.ExplodedPointsFilters.Add(New SeriesPointFilter(SeriesPointKey.Argument, DataFilterCondition.Equal, mode))
                    view.ExplodeMode = PieExplodeMode.UseFilters
            End Select
        End Sub
        Public Shared Function GetNames(ByVal points As SeriesPointCollection, ByVal supportCustom As Boolean) As String()
            Dim itemsCount As Integer = points.Count + 4
            If supportCustom Then
                itemsCount += 1
            End If
            Dim items(itemsCount - 1) As String
            items(0) = None
            items(1) = All
            items(2) = MinValue
            items(3) = MaxValue
            For i As Integer = 0 To points.Count - 1
                items(i + 4) = points(i).Argument
            Next i
            If supportCustom Then
                items(points.Count + 4) = Custom
            End If
            Return items
        End Function
    End Class

    Public NotInheritable Class PolarFunctionCalculator

        Private Sub New()
        End Sub

        Private Shared Function GetLineFactor(ByVal index As Integer) As Double
            Select Case index
                Case 0
                    Return 1
                Case 1
                    Return 0.5
                Case 2
                    Return 2
                Case Else
                    Return 2
            End Select
        End Function
        Private Shared Function ToRadian(ByVal angle As Double) As Double
            Return angle * Math.PI / 180.0
        End Function
        Private Shared Function [Function](ByVal m As Double, ByVal angle As Double) As Double
            Dim cos As Double = Math.Cos(m * ToRadian(90.0 + angle))
            Return Math.Pow(Math.Abs(cos), m)
        End Function
        Public Shared Function GenerateFunctionPoints(ByVal index As Integer, ByVal pointCount As Integer, Optional ByVal seriesViewValuesCount As Integer = 1) As SeriesPoint()
            Dim m As Double = GetLineFactor(index)
            Dim [step] As Integer = 360 \ pointCount
            Dim points(pointCount - 1) As SeriesPoint
            For i As Integer = 0 To pointCount - 1
                points(i) = GenerateSeriesPoint(m, i * [step], seriesViewValuesCount)
            Next i
            Return points
        End Function
        Private Shared Function GenerateSeriesPoint(ByVal m As Double, ByVal value As Double, ByVal seriesViewValuesCount As Integer) As SeriesPoint
            Dim values(seriesViewValuesCount - 1) As Double
            For i As Integer = 0 To seriesViewValuesCount - 1
                Dim factor As Double = If(i = 0, m, 0)
                values(i) = [Function](factor, value)
            Next i
            Return New SeriesPoint(value, values)
        End Function
        Private Shared Function GenerateScatterFunctionPoints(ByVal calculator As ScatterFunctionCalculatorBase, ByVal functionIndex As Integer) As SeriesPoint()
            Return calculator.GenerateScatterFunctionPoints(functionIndex)
        End Function
        Public Shared Function GenerateDegreeScatterFunctionPoints(ByVal functionIndex As Integer) As SeriesPoint()
            Return GenerateScatterFunctionPoints(New DegreesScatterFunctionCalculator(), functionIndex)

        End Function
        Public Shared Function GenerateRadianScatterFunctionPoints(ByVal functionIndex As Integer) As SeriesPoint()
            Return GenerateScatterFunctionPoints(New RadianScatterFunctionCalculator(), functionIndex)
        End Function
    End Class

    Public MustInherit Class ScatterFunctionCalculatorBase
        Private Const archimedeanSpiralIndex As Integer = 0
        Private Const polarRoseIndex As Integer = 1
        Private Const polarFoliumIndex As Integer = 2
        Private Const spiralIntervalsCount As Integer = 72
        Private Const roseIntervalsCount As Integer = 288
        Private Const foliumSegmentIntervalsCount As Integer = 30

        Private Const roseParameter As Double = 7.0 \ 4.0
        Private Const foliumDistanceLimit As Double = 3.0

        Protected MustOverride Function NormalizeAngle(ByVal angle As Double) As Double
        Protected MustOverride Function ToRadian(ByVal angle As Double) As Double
        Protected MustOverride Function FromDegrees(ByVal angle As Double) As Double

        Private Function FilterPointsByRange(ByVal points As List(Of SeriesPoint), ByVal min As Double, ByVal max As Double) As List(Of SeriesPoint)
            Dim resultPoints As New List(Of SeriesPoint)()
            For Each point As SeriesPoint In points
                Dim pointValue As Double = point.Values(0)
                If pointValue <= max AndAlso pointValue >= min Then
                    resultPoints.Add(point)
                End If
            Next point
            Return resultPoints
        End Function
        Private Sub CreatePolarFunctionPoints(ByVal minAngleDegree As Double, ByVal maxAngleDegree As Double, ByVal intervalsCount As Integer, ByVal [function] As Func(Of Double, Double), ByVal points As List(Of SeriesPoint))
            Dim minAngle As Double = FromDegrees(minAngleDegree)
            Dim maxAngle As Double = FromDegrees(maxAngleDegree)
            Dim angleStep As Double = (maxAngle - minAngle) / CDbl(intervalsCount)
            For pointIndex As Integer = 0 To intervalsCount
                Dim angle As Double = minAngle + pointIndex * angleStep
                Dim angleRadians As Double = ToRadian(angle)
                Dim distance As Double = [function](angleRadians)
                Dim normalAngle As Double = NormalizeAngle(angle)
                points.Add(New SeriesPoint(normalAngle, distance))
            Next pointIndex
        End Sub
        Private Function ArchimedeanSpiralFunction(ByVal angleRadians As Double) As Double
            Return angleRadians
        End Function
        Private Function PolarRoseFunction(ByVal angleRadians As Double) As Double
            Return Math.Max(0.0, Math.Sin(roseParameter * angleRadians))
        End Function
        Private Function PolarFoliumFunction(ByVal angleRadians As Double) As Double
            Dim sin As Double = Math.Sin(angleRadians)
            Dim cos As Double = Math.Cos(angleRadians)
            Return (3.0 * sin * cos) / (Math.Pow(sin, 3.0) + Math.Pow(cos, 3.0))
        End Function

        Public Function GenerateScatterFunctionPoints(ByVal index As Integer) As SeriesPoint()
            Dim points As New List(Of SeriesPoint)()
            Select Case index
                Case archimedeanSpiralIndex
                    CreatePolarFunctionPoints(0.0, 720.0, spiralIntervalsCount, AddressOf ArchimedeanSpiralFunction, points)
                Case polarRoseIndex
                    CreatePolarFunctionPoints(0.0, 1440.0, roseIntervalsCount, AddressOf PolarRoseFunction, points)
                Case polarFoliumIndex
                    CreatePolarFunctionPoints(120.0, 180.0, foliumSegmentIntervalsCount, AddressOf PolarFoliumFunction, points)
                    CreatePolarFunctionPoints(0.0, 90.0, foliumSegmentIntervalsCount, AddressOf PolarFoliumFunction, points)
                    CreatePolarFunctionPoints(270.0, 330.0, foliumSegmentIntervalsCount, AddressOf PolarFoliumFunction, points)
                    points = FilterPointsByRange(points, 0.0, foliumDistanceLimit)
            End Select
            Return points.ToArray()
        End Function
    End Class

    Public Class RadianScatterFunctionCalculator
        Inherits ScatterFunctionCalculatorBase

        Protected Overrides Function NormalizeAngle(ByVal angle As Double) As Double
            Return angle Mod (Math.PI * 2.0)
        End Function
        Protected Overrides Function ToRadian(ByVal angle As Double) As Double
            Return angle
        End Function
        Protected Overrides Function FromDegrees(ByVal angle As Double) As Double
            Return angle * Math.PI / 180.0
        End Function
    End Class

    Public Class DegreesScatterFunctionCalculator
        Inherits ScatterFunctionCalculatorBase

        Protected Overrides Function NormalizeAngle(ByVal angle As Double) As Double
            Return angle Mod 360
        End Function
        Protected Overrides Function ToRadian(ByVal angle As Double) As Double
            Return angle * Math.PI / 180.0
        End Function
        Protected Overrides Function FromDegrees(ByVal angle As Double) As Double
            Return angle
        End Function
    End Class


    Public Class BubbleDataItem

        Private year_Renamed As Date

        Private budget_Renamed As Double

        Private grosses_Renamed As Double

        Private title_Renamed As String

        Public ReadOnly Property Year() As Date
            Get
                Return year_Renamed
            End Get
        End Property
        Public ReadOnly Property Budget() As Double
            Get
                Return budget_Renamed
            End Get
        End Property
        Public ReadOnly Property Grosses() As Double
            Get
                Return grosses_Renamed
            End Get
        End Property
        Public ReadOnly Property Title() As String
            Get
                Return title_Renamed
            End Get
        End Property

        Public Sub New(ByVal year As Date, ByVal budget As Double, ByVal grosses As Double, ByVal title As String)
            Me.year_Renamed = year
            Me.budget_Renamed = budget
            Me.grosses_Renamed = grosses
            Me.title_Renamed = title
        End Sub
    End Class

    Public NotInheritable Class BubbleData

        Private Sub New()
        End Sub

        Public Shared Function GetData() As List(Of BubbleDataItem)
            Return New List(Of BubbleDataItem)() From {
                New BubbleDataItem(New Date(2007, 1, 1), 300, 0.963, "Pirates of the Caribbean: At World's End"),
                New BubbleDataItem(New Date(2008, 1, 1), 185, 1.004, "The Dark Knight"),
                New BubbleDataItem(New Date(2009, 1, 1), 237, 2.788, "Avatar"),
                New BubbleDataItem(New Date(2010, 1, 1), 200, 1.067, "Toy Story 3"),
                New BubbleDataItem(New Date(2011, 1, 1), 250, 1.341, "Harry Potter and the Deathly Hallows Part 2"),
                New BubbleDataItem(New Date(2012, 1, 1), 220, 1.519, "Marvel's The Avengers"),
                New BubbleDataItem(New Date(2013, 1, 1), 150, 1.276, "Frozen"),
                New BubbleDataItem(New Date(2014, 1, 1), 210, 1.104, "Transformers: Age of Extinction"),
                New BubbleDataItem(New Date(2015, 1, 1), 245, 2.068, "Star Wars: The Force Awakens"),
                New BubbleDataItem(New Date(2016, 1, 1), 250, 1.153, "Captain America: Civil War")
            }
        End Function
    End Class

    Public Class GDPofG7
        Public Shared Function GetData() As IList
            Dim data As DataTable = XMLUtils.LoadDataTableFromXml("GDPofG7.xml", "GDP")
            Return data.AsEnumerable().Where(Function(row) row.Field(Of Integer)("Year") >= 2010).Select(Function(row) New With {Key .Country = row.Field(Of String)("Country"), Key .Year = row.Field(Of Integer)("Year"), Key .Product = row.Field(Of Double)("Product")}).ToList()
        End Function
    End Class

    Public Class DevAVDataItem
        Public Shared Function CreateByYearRegionSales(ByVal year As Integer, ByVal region As String, ByVal sales As Decimal) As DevAVDataItem
            Dim item As New DevAVDataItem()
            item.Year = year
            item.Region = region
            item.Sales = sales
            Return item
        End Function
        Public Shared Function CreateByProductCategoryRegionSales(ByVal productCategory As String, ByVal region As String, ByVal sales As Decimal) As DevAVDataItem
            Dim item As New DevAVDataItem()
            item.ProductCategory = productCategory
            item.Region = region
            item.Sales = sales
            Return item
        End Function
        Public Shared Function CreateByDateCompanySales(ByVal [date] As Date, ByVal company As String, ByVal sales As Decimal, ByVal charges As Decimal, ByVal penalties As Decimal) As DevAVDataItem
            Dim item As New DevAVDataItem()
            item.Company = company
            item.SaleDate = [date]
            item.Sales = sales
            item.Year = [date].Year
            item.Charges = charges
            item.Penalties = penalties
            Return item
        End Function
        Public Shared Function CreateByDateRegionSales(ByVal [date] As Date, ByVal region As String, ByVal sales As Decimal) As DevAVDataItem
            Dim item As New DevAVDataItem()
            item.Region = region
            item.SaleDate = [date]
            item.Sales = sales
            Return item
        End Function
        Public Shared Function CreateByDateCompanyCost(ByVal [date] As Date, ByVal company As String, ByVal cost As Decimal) As DevAVDataItem
            Dim item As New DevAVDataItem()
            item.Company = company
            item.SaleDate = [date]
            item.Cost = cost
            Return item
        End Function
        Public Shared Function CreateByNameProductCategoryRegionSales(ByVal [date] As Date, ByVal productName As String, ByVal productCategory As String, ByVal region As String, ByVal sales As Decimal) As DevAVDataItem
            Dim item As New DevAVDataItem()
            item.SaleDate = [date]
            item.ProductName = productName
            item.ProductCategory = productCategory
            item.Region = region
            item.Sales = sales
            Return item
        End Function

        Private privateYear As Integer
        Public Property Year() As Integer
            Get
                Return privateYear
            End Get
            Private Set(ByVal value As Integer)
                privateYear = value
            End Set
        End Property
        Private privateRegion As String
        Public Property Region() As String
            Get
                Return privateRegion
            End Get
            Private Set(ByVal value As String)
                privateRegion = value
            End Set
        End Property
        Private privateSales As Decimal
        Public Property Sales() As Decimal
            Get
                Return privateSales
            End Get
            Private Set(ByVal value As Decimal)
                privateSales = value
            End Set
        End Property
        Private privateCost As Decimal
        Public Property Cost() As Decimal
            Get
                Return privateCost
            End Get
            Private Set(ByVal value As Decimal)
                privateCost = value
            End Set
        End Property
        Private privateProductCategory As String
        Public Property ProductCategory() As String
            Get
                Return privateProductCategory
            End Get
            Private Set(ByVal value As String)
                privateProductCategory = value
            End Set
        End Property
        Private privateProductName As String
        Public Property ProductName() As String
            Get
                Return privateProductName
            End Get
            Private Set(ByVal value As String)
                privateProductName = value
            End Set
        End Property
        Private privateCompany As String
        Public Property Company() As String
            Get
                Return privateCompany
            End Get
            Private Set(ByVal value As String)
                privateCompany = value
            End Set
        End Property
        Private privateSaleDate As Date
        Public Property SaleDate() As Date
            Get
                Return privateSaleDate
            End Get
            Private Set(ByVal value As Date)
                privateSaleDate = value
            End Set
        End Property
        Private privateCharges As Decimal
        Public Property Charges() As Decimal
            Get
                Return privateCharges
            End Get
            Private Set(ByVal value As Decimal)
                privateCharges = value
            End Set
        End Property
        Private privatePenalties As Decimal
        Public Property Penalties() As Decimal
            Get
                Return privatePenalties
            End Get
            Private Set(ByVal value As Decimal)
                privatePenalties = value
            End Set
        End Property

        Private Sub New()
        End Sub
    End Class

    Public Class DevAV
        Private ReadOnly Shared regions() As String = { "DevAV North", "DevAV South", "DevAV West", "DevAV East", "DevAV Central" }

        Private Shared categorizedProducts_Renamed As Dictionary(Of String, List(Of String))

        Public Shared ReadOnly Property CategorizedProducts() As Dictionary(Of String, List(Of String))
            Get
                If categorizedProducts_Renamed Is Nothing Then
                    categorizedProducts_Renamed = New Dictionary(Of String, List(Of String))()
                    categorizedProducts_Renamed("Cameras") = New List(Of String)() From {"Camera", "Camcorder", "Binoculars", "Flash", "Tripod"}
                    categorizedProducts_Renamed("Cell Phones") = New List(Of String)() From {"Smartphone", "Mobile Phone", "Smart Watch", "Sim Card"}
                    categorizedProducts_Renamed("Computers") = New List(Of String)() From {"Desktop", "Laptop", "Tablet", "Printer"}
                    categorizedProducts_Renamed("TV, Audio") = New List(Of String)() From {"Television", "Home Audio", "Headphone", "DVD Player"}
                    categorizedProducts_Renamed("Vehicle Electronics") = New List(Of String)() From {"GPS Unit", "Radar", "Car Alarm", "Car Accessories"}
                    categorizedProducts_Renamed("Multipurpose Batteries") = New List(Of String)() From {"Battery", "Charger", "Converter", "Tester", "AC/DC Adapter"}
                End If
                Return categorizedProducts_Renamed
            End Get
        End Property


        Public Shared Function GetSales() As List(Of DevAVDataItem)
            Dim list As New List(Of DevAVDataItem)(15)
            Dim prevYear As Integer = Date.Now.Year - 1

            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "Asia", 4.2372D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "Australia", 1.7871D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "Europe", 3.0884D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "North America", 3.4855D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 2, "South America", 1.6027D))

            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "Asia", 4.7685D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "Australia", 1.9576D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "Europe", 3.3579D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "North America", 3.7477D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear - 1, "South America", 1.8237D))

            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "Asia", 5.2890D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "Australia", 2.2727D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "Europe", 3.7257D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "North America", 4.1825D))
            list.Add(DevAVDataItem.CreateByYearRegionSales(prevYear, "South America", 2.1172D))

            Return list
        End Function
        Public Shared Function GetSalesMixByRegion() As List(Of DevAVDataItem)
            Dim list As New List(Of DevAVDataItem)(20)

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "Asia", 853D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "Australia", 321D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "Europe", 655D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "North America", 1325D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(0).Key, "South America", 653D))

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "Asia", 172D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "Australia", 255D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "Europe", 981D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "North America", 963D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(1).Key, "South America", 123D))

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "Asia", 1011D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "Australia", 359D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "Europe", 721D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "North America", 565D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(2).Key, "South America", 532D))

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "Asia", 998D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "Australia", 222D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "Europe", 865D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "North America", 787D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(3).Key, "South America", 332D))

            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "Asia", 1356D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "Australia", 232D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "Europe", 1323D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "North America", 1125D))
            list.Add(DevAVDataItem.CreateByProductCategoryRegionSales(CategorizedProducts.ElementAt(4).Key, "South America", 865D))

            Return list
        End Function
        Public Shared Function GetBranchesSales() As List(Of DevAVDataItem)
            Dim lastYear As Integer = Date.Now.Year - 1

            Dim list As New List(Of DevAVDataItem)(46)

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 10, 12, 31), "DevAV North", 1.010D, 0.430D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 10, 12, 31), "DevAV Central", 3.032D, 0.412D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 10, 12, 31), "DevAV South", 1.31D, 0.312D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 9, 12, 31), "DevAV North", 1.512D, 0.351D, 0.0012D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 9, 12, 31), "DevAV Central", 3.050D, 0.411D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 9, 12, 31), "DevAV South", 1.34D, 0.333D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 8, 12, 31), "DevAV North", 1.723D, 0.431D, 0.0027D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 8, 12, 31), "DevAV West", 0.005D, 0.215D, 0.00021D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 8, 12, 31), "DevAV Central", 3.054D, 0.315D, 0.001D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 8, 12, 31), "DevAV South", 1.30D, 0.410D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 7, 12, 31), "DevAV West", 0.31D, 0.412D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 7, 12, 31), "DevAV North", 2.001D, 0.321D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 7, 12, 31), "DevAV Central", 2.975D, 0.327D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 7, 12, 31), "DevAV South", 1.283D, 0.412D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 6, 12, 31), "DevAV West", 0.41D, 0.323D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 6, 12, 31), "DevAV North", 2.612D, 0.411D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 6, 12, 31), "DevAV Central", 2.066D, 0.442D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 6, 12, 31), "DevAV South", 0.88D, 0.398D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 5, 12, 31), "DevAV West", 0.95D, 0398D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 5, 12, 31), "DevAV North", 2.666D, 0.389D, 0.012D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 5, 12, 31), "DevAV Central", 2.078D, 0.421D, 0.124D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 5, 12, 31), "DevAV South", 1.09D, 0.401D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 4, 12, 31), "DevAV West", 1.53D, 0.435D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 4, 12, 31), "DevAV North", 3.665D, 0.444D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 4, 12, 31), "DevAV Central", 3.888D, 0.381D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 4, 12, 31), "DevAV South", 1.01D, 0.412D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 3, 12, 31), "DevAV East", 0.003D, 0.332D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 3, 12, 31), "DevAV West", 1.75D, 0.412D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 3, 12, 31), "DevAV North", 3.555D, 0.229D, 0.0012D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 3, 12, 31), "DevAV Central", 3.008D, 0.431D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 3, 12, 31), "DevAV South", 1.11D, 0.223D, 0.0012D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 2, 12, 31), "DevAV East", 0.32D, 0.450D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 2, 12, 31), "DevAV West", 1.31D, 0.413D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 2, 12, 31), "DevAV North", 3.485D, 0.426D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 2, 12, 31), "DevAV Central", 3.088D, 0.385D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 2, 12, 31), "DevAV South", 1.12D, 0.338D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 1, 12, 31), "DevAV East", 0.51D, 0.325D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 1, 12, 31), "DevAV West", 1.31D, 0.421D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 1, 12, 31), "DevAV North", 3.747D, 0.324D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 1, 12, 31), "DevAV Central", 3.357D, 0.441D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear - 1, 12, 31), "DevAV South", 1.12D, 0.524D, 0D))

            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear, 12, 31), "DevAV East", 1.71D, 0.998D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear, 12, 31), "DevAV West", 1.22D, 0.324D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear, 12, 31), "DevAV North", 4.182D, 0.325D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear, 12, 31), "DevAV Central", 3.725D, 0.341D, 0D))
            list.Add(DevAVDataItem.CreateByDateCompanySales(New Date(lastYear, 12, 31), "DevAV South", 1.111D, 0.439D, 0D))

            Return list
        End Function
        Public Shared Function GetSalesByLast10Years() As List(Of DevAVDataItem)
            Dim list As New List(Of DevAVDataItem)(33)
            Dim lastYear As Integer = Date.Now.Year - 1

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 10, 12, 31), "North America", 3.010D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 10, 12, 31), "Europe", 3.032D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 10, 12, 31), "Australia", 1.31D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 9, 12, 31), "North America", 3.212D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 9, 12, 31), "Europe", 3.050D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 9, 12, 31), "Australia", 1.64D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 8, 12, 31), "North America", 3.223D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 8, 12, 31), "Europe", 3.054D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 8, 12, 31), "Australia", 1.70D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 7, 12, 31), "North America", 3.001D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 7, 12, 31), "Europe", 2.775D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 7, 12, 31), "Australia", 1.083D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 6, 12, 31), "North America", 2.612D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 6, 12, 31), "Europe", 2.066D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 6, 12, 31), "Australia", 0.88D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 5, 12, 31), "North America", 2.666D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 5, 12, 31), "Europe", 2.078D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 5, 12, 31), "Australia", 1.09D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 4, 12, 31), "North America", 3.665D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 4, 12, 31), "Europe", 3.888D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 4, 12, 31), "Australia", 2.01D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 3, 12, 31), "North America", 3.555D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 3, 12, 31), "Europe", 3.008D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 3, 12, 31), "Australia", 1.85D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 2, 12, 31), "North America", 3.485D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 2, 12, 31), "Europe", 3.088D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 2, 12, 31), "Australia", 1.78D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 1, 12, 31), "North America", 3.747D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 1, 12, 31), "Europe", 3.357D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear - 1, 12, 31), "Australia", 1.957D))

            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear, 12, 31), "North America", 4.182D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear, 12, 31), "Europe", 3.725D))
            list.Add(DevAVDataItem.CreateByDateRegionSales(New Date(lastYear, 12, 31), "Australia", 2.272D))

            Return list
        End Function
        Public Shared Function GetOutsideVendorCosts() As List(Of DevAVDataItem)
            Dim list As New List(Of DevAVDataItem)(12)
            Dim lastYear As Integer = Date.Now.Year - 1

            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 6, 1, 1), "DevAV North", 362.5D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 5, 1, 1), "DevAV North", 348.4D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 4, 1, 1), "DevAV North", 279.0D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 3, 1, 1), "DevAV North", 230.9D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 2, 1, 1), "DevAV North", 203.5D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 1, 1, 1), "DevAV North", 197.1D))

            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 6, 1, 1), "DevAV South", 277.0D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 5, 1, 1), "DevAV South", 328.5D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 4, 1, 1), "DevAV South", 297.0D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 3, 1, 1), "DevAV South", 255.3D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 2, 1, 1), "DevAV South", 173.5D))
            list.Add(DevAVDataItem.CreateByDateCompanyCost(New Date(lastYear - 1, 1, 1), "DevAV South", 131.8D))

            Return list
        End Function

        Private Shared totalSales As List(Of DevAVDataItem)
        Public Shared Function GetTotalSales() As List(Of DevAVDataItem)
            If totalSales Is Nothing Then
                Dim rnd = DevExpress.Data.Utils.NonCryptographicRandom.Default
                Dim now As Date = Date.Now
                Dim endDate As New Date(now.Year, now.Month, 1)
                Dim items As New List(Of DevAVDataItem)()
                For Each region As String In regions
                    Dim companyFactor As Double = rnd.NextDouble() * 0.6 + 1
                    For Each productCategory As String In CategorizedProducts.Keys
                        Dim categoryFactor As Double = rnd.NextDouble() * 0.6 + 1
                        For Each productName As String In CategorizedProducts(productCategory)
                            Dim maxSales As Integer = rnd.Next(60, 140)
                            For i As Integer = 0 To 999
                                If i Mod 100 = 0 Then
                                    maxSales = Math.Max(40, rnd.Next(maxSales - 20, maxSales + 20))
                                End If
                                Dim [date] As Date = endDate.AddDays(-i - 1)
                                Dim sales As Decimal = Convert.ToDecimal(rnd.Next(20, maxSales) * companyFactor * categoryFactor)
                                items.Add(DevAVDataItem.CreateByNameProductCategoryRegionSales([date], productName, productCategory, region, sales))
                            Next i
                        Next productName
                    Next productCategory
                Next region
                totalSales = items
            End If
            Return totalSales
        End Function
    End Class

    Public Class AgeStructure

        Private Shared ageStructureTable_Renamed As DataTable
        Private Shared ReadOnly Property AgeStructureTable() As DataTable
            Get
                If ageStructureTable_Renamed Is Nothing Then
                    ageStructureTable_Renamed = LoadPopulationAgeStructure()
                End If
                Return ageStructureTable_Renamed
            End Get
        End Property

        Private Shared Function LoadPopulationAgeStructure() As DataTable ' data for end of 2016
            Return XMLUtils.LoadDataTableFromXml("Population.xml", "Population")
        End Function
        Public Shared Function GetDataByAgeAndGender() As IList
            Return AgeStructureTable.AsEnumerable().Select(Function(row) New With {Key .GenderAge = New GenderAgeInfo(row.Field(Of String)("Gender"), row.Field(Of String)("Age")), Key .Country = row.Field(Of String)("Country"), Key .Population = row.Field(Of Long)("Population")}).ToList()
        End Function
        Public Shared Function GetDataByMaleAge() As IList
            Return AgeStructureTable.AsEnumerable().Where(Function(row) row.Field(Of String)("Gender") = "Male").Select(Function(row) New With {Key .Age = row.Field(Of String)("Age"), Key .Country = row.Field(Of String)("Country"), Key .Population = row.Field(Of Long)("Population")}).ToList()
        End Function
        Public Shared Function GetDataByFemaleAge() As IList
            Return AgeStructureTable.AsEnumerable().Where(Function(row) row.Field(Of String)("Gender") = "Female").Select(Function(row) New With {Key .Age = row.Field(Of String)("Age"), Key .Country = row.Field(Of String)("Country"), Key .Population = row.Field(Of Long)("Population")}).ToList()
        End Function
        Public Shared Function GetGenderAgeItemsWithPopulation() As IList
            Return AgeStructureTable.AsEnumerable().Select(Function(row) New With {Key .GenderAge = New GenderAgeInfo(row.Field(Of String)("Gender"), row.Field(Of String)("Age")), Key .Country = row.Field(Of String)("Country"), Key .Population = row.Field(Of Long)("Population"), Key .PopulationString = row.Field(Of Long)("Population").ToString("0,,.00")}).ToList()
        End Function
        Public Shared Function GetPopulationAgeStructure() As IList
            Return AgeStructureTable.AsEnumerable().Select(Function(row) New AgePopulation(row.Field(Of String)("Country"), row.Field(Of String)("Age"), row.Field(Of String)("Gender"), row.Field(Of Long)("Population"))).ToList()
        End Function
    End Class
    Public Structure GenderAgeInfo

        Private gender_Renamed As String

        Private age_Renamed As String

        Public ReadOnly Property Gender() As String
            Get
                Return gender_Renamed
            End Get
        End Property
        Public ReadOnly Property Age() As String
            Get
                Return age_Renamed
            End Get
        End Property

        Public Sub New(ByVal gender As String, ByVal age As String)
            Me.gender_Renamed = gender
            Me.age_Renamed = age
        End Sub
        Public Overrides Function ToString() As String
            Return gender_Renamed & ": " & age_Renamed
        End Function
    End Structure
    Public Class AgePopulation

        Private name_Renamed As String

        Private age_Renamed As String

        Private gender_Renamed As String

        Private population_Renamed As Double

        Public ReadOnly Property Name() As String
            Get
                Return name_Renamed
            End Get
        End Property
        Public ReadOnly Property Age() As String
            Get
                Return age_Renamed
            End Get
        End Property
        Public ReadOnly Property Gender() As String
            Get
                Return gender_Renamed
            End Get
        End Property
        Public ReadOnly Property GenderAgeKey() As String
            Get
                Return gender_Renamed.ToString() & ": " & age_Renamed
            End Get
        End Property
        Public ReadOnly Property CountryAgeKey() As String
            Get
                Return name_Renamed & ": " & age_Renamed
            End Get
        End Property
        Public ReadOnly Property CountryGenderKey() As String
            Get
                Return name_Renamed & ": " & gender_Renamed.ToString()
            End Get
        End Property
        Public ReadOnly Property Population() As Double
            Get
                Return population_Renamed
            End Get
        End Property

        Public Sub New(ByVal name As String, ByVal age As String, ByVal gender As String, ByVal population As Double)
            Me.name_Renamed = name
            Me.age_Renamed = age
            Me.gender_Renamed = gender
            Me.population_Renamed = population
        End Sub
    End Class

    Public Class MarketPrices
        Public Shared Function GetGoogleStockPrices() As DataTable
            Return XMLUtils.LoadDataTableFromXml("GoogleStock.xml", "StockPrice")
        End Function
        Public Shared Function GetAppleStockPrices() As DataTable
            Return XMLUtils.LoadDataTableFromXml("AppleStock.xml", "StockPrice")
        End Function
        Public Shared Function GetPartialAppleStockPrices() As IList
            Return GetAppleStockPrices().AsEnumerable().Where(Function(row) row.Field(Of Date)("Date") >= New Date(2016, 09, 1)).Select(Function(row) New With {Key .Date = row.Field(Of Date)("Date"), Key .Low = row.Field(Of Double)("Low"), Key .High = row.Field(Of Double)("High"), Key .Open = row.Field(Of Double)("Open"), Key .Close = row.Field(Of Double)("Close")}).ToList()
        End Function
    End Class

    Public Class SourceOfEnergy
        Public Shared Function GetEuropeBrentPrices() As DataTable
            Dim table As New DataTable("Europe Brent")
            table.Columns.AddRange(New DataColumn() {
                New DataColumn("Date", GetType(Date)),
                New DataColumn("Min", GetType(Single)),
                New DataColumn("Max", GetType(Single))
            })
            table.Rows.Add(New Date(2015, 01, 1), 45.13, 55.38)
            table.Rows.Add(New Date(2015, 02, 1), 51.74, 61.89)
            table.Rows.Add(New Date(2015, 03, 1), 52.00, 61.18)
            table.Rows.Add(New Date(2015, 04, 1), 55.73, 63.97)
            table.Rows.Add(New Date(2015, 05, 1), 60.12, 66.33)
            table.Rows.Add(New Date(2015, 06, 1), 59.03, 64.68)
            table.Rows.Add(New Date(2015, 07, 1), 53.29, 61.73)
            table.Rows.Add(New Date(2015, 08, 1), 41.59, 49.49)
            table.Rows.Add(New Date(2015, 09, 1), 45.87, 50.41)
            table.Rows.Add(New Date(2015, 10, 1), 45.54, 52.13)
            table.Rows.Add(New Date(2015, 11, 1), 40.28, 48.00)
            table.Rows.Add(New Date(2015, 12, 1), 35.26, 42.97)
            Return table
        End Function
        Public Shared Function GetOkWtiPrices() As DataTable
            Dim table As New DataTable("OK WTI")
            table.Columns.AddRange(New DataColumn() {
                New DataColumn("Date", GetType(Date)),
                New DataColumn("Min", GetType(Single)),
                New DataColumn("Max", GetType(Single))
            })
            table.Rows.Add(New Date(2015, 01, 1), 44.08, 52.72)
            table.Rows.Add(New Date(2015, 02, 1), 47.65, 49.84)
            table.Rows.Add(New Date(2015, 03, 1), 43.39, 51.53)
            table.Rows.Add(New Date(2015, 04, 1), 49.13, 59.62)
            table.Rows.Add(New Date(2015, 05, 1), 57.29, 60.93)
            table.Rows.Add(New Date(2015, 06, 1), 58.00, 61.36)
            table.Rows.Add(New Date(2015, 07, 1), 47.11, 56.94)
            table.Rows.Add(New Date(2015, 08, 1), 38.22, 49.20)
            table.Rows.Add(New Date(2015, 09, 1), 44.07, 47.12)
            table.Rows.Add(New Date(2015, 10, 1), 43.19, 49.67)
            table.Rows.Add(New Date(2015, 11, 1), 39.27, 47.88)
            table.Rows.Add(New Date(2015, 12, 1), 34.55, 41.08)
            Return table
        End Function
        Public Shared Function GetGasolinePrices() As DataTable
            Dim table As New DataTable("Gasoline")
            table.Columns.AddRange(New DataColumn() {
                New DataColumn("Date", GetType(Date)),
                New DataColumn("Price", GetType(Single))
            })
            table.Rows.Add(New Date(2015, 01, 1), 2.208)
            table.Rows.Add(New Date(2015, 02, 1), 2.301)
            table.Rows.Add(New Date(2015, 03, 1), 2.546)
            table.Rows.Add(New Date(2015, 04, 1), 2.555)
            table.Rows.Add(New Date(2015, 05, 1), 2.802)
            table.Rows.Add(New Date(2015, 06, 1), 2.885)
            table.Rows.Add(New Date(2015, 07, 1), 2.880)
            table.Rows.Add(New Date(2015, 08, 1), 2.726)
            table.Rows.Add(New Date(2015, 09, 1), 2.462)
            table.Rows.Add(New Date(2015, 10, 1), 2.387)
            table.Rows.Add(New Date(2015, 11, 1), 2.260)
            table.Rows.Add(New Date(2015, 12, 1), 2.144)
            Return table
        End Function
        Public Shared Function GetFuelPrices() As DataTable
            Dim table As New DataTable()
            Dim lastYear As Integer = Date.Now.Year - 1
            table.Columns.AddRange(New DataColumn() {
                New DataColumn("Date", GetType(Date)),
                New DataColumn("Price", GetType(Decimal))
            })
            table.Rows.Add(New Date(lastYear, 1, 1, 0, 0, 0), 1.05D)
            table.Rows.Add(New Date(lastYear, 3, 3, 0, 0, 0), 1.07D)
            table.Rows.Add(New Date(lastYear, 3, 20, 0, 0, 0), 1.12D)
            table.Rows.Add(New Date(lastYear, 4, 15, 0, 0, 0), 1.15D)
            table.Rows.Add(New Date(lastYear, 5, 12, 0, 0, 0), 1.30D)
            table.Rows.Add(New Date(lastYear, 7, 15, 0, 0, 0), 1.25D)
            table.Rows.Add(New Date(lastYear, 7, 20, 0, 0, 0), 1.21D)
            table.Rows.Add(New Date(lastYear, 9, 15, 0, 0, 0), 1.20D)
            table.Rows.Add(New Date(lastYear, 10, 10, 0, 0, 0), 1.18D)
            table.Rows.Add(New Date(lastYear, 12, 30, 0, 0, 0), 1.12D)
            Return table
        End Function
        Public Shared Function GetCoalProduction() As DataTable
            Dim table As New DataTable()
            table.Columns.AddRange(New DataColumn() {
                New DataColumn("Date", GetType(Date)),
                New DataColumn("South Africa", GetType(Decimal)),
                New DataColumn("Poland", GetType(Decimal)),
                New DataColumn("Russia", GetType(Decimal))
            })
            table.Rows.Add(New Date(2015, 12, 31, 0, 0, 0), 252.099, 135.523, 373.300)
            table.Rows.Add(New Date(2014, 12, 31, 0, 0, 0), 261.523, 137.148, 357.396)
            table.Rows.Add(New Date(2013, 12, 31, 0, 0, 0), 256.562, 142.906, 355.231)
            table.Rows.Add(New Date(2012, 12, 31, 0, 0, 0), 258.575, 144.093, 358.300)
            table.Rows.Add(New Date(2011, 12, 31, 0, 0, 0), 252.756, 139.289, 337.400)
            table.Rows.Add(New Date(2010, 12, 31, 0, 0, 0), 254.521, 133.238, 322.920)
            table.Rows.Add(New Date(2009, 12, 31, 0, 0, 0), 247.820, 135.172, 302.382)
            table.Rows.Add(New Date(2008, 12, 31, 0, 0, 0), 252.213, 144.013, 330.182)
            table.Rows.Add(New Date(2007, 12, 31, 0, 0, 0), 247.666, 145.850, 315.570)
            table.Rows.Add(New Date(2006, 12, 31, 0, 0, 0), 244.774, 156.065, 311.370)
            table.Rows.Add(New Date(2005, 12, 31, 0, 0, 0), 244.985, 159.540, 299.970)
            table.Rows.Add(New Date(2004, 12, 31, 0, 0, 0), 242.821, 161.284, 284.398)
            table.Rows.Add(New Date(2003, 12, 31, 0, 0, 0), 238.751, 163.790, 278.746)
            table.Rows.Add(New Date(2002, 12, 31, 0, 0, 0), 220.212, 161.920, 258.912)
            table.Rows.Add(New Date(2001, 12, 31, 0, 0, 0), 223.560, 163.540, 274.001)
            table.Rows.Add(New Date(2000, 12, 31, 0, 0, 0), 224.199, 162.820, 262.081)
            table.Rows.Add(New Date(1999, 12, 31, 0, 0, 0), 223.514, 172.730, 255.050)
            table.Rows.Add(New Date(1998, 12, 31, 0, 0, 0), 222.976, 178.550, 235.383)
            table.Rows.Add(New Date(1997, 12, 31, 0, 0, 0), 220.072, 200.930, 250.617)
            table.Rows.Add(New Date(1996, 12, 31, 0, 0, 0), 206.362, 201.720, 262.052)
            table.Rows.Add(New Date(1995, 12, 31, 0, 0, 0), 206.210, 200.720, 269.574)
            table.Rows.Add(New Date(1994, 12, 31, 0, 0, 0), 195.805, 200.700, 278.304)
            table.Rows.Add(New Date(1993, 12, 31, 0, 0, 0), 188.214, 198.580, 311.862)
            table.Rows.Add(New Date(1992, 12, 31, 0, 0, 0), 184.045, 198.380, 349.004)
            table.Rows.Add(New Date(1991, 12, 31, 0, 0, 0), 178.390, 209.790, 362.235)
            table.Rows.Add(New Date(1990, 12, 31, 0, 0, 0), 174.780, 215.320, 405.194)
            Return table
        End Function
    End Class

    Public Class FinancialPoint

        Private argument_Renamed As String

        Private dateTimeArgument_Renamed As Date

        Private highValue_Renamed As Double

        Private lowValue_Renamed As Double

        Private openValue_Renamed As Double

        Private closeValue_Renamed As Double

        Public Property Argument() As String
            Get
                Return argument_Renamed
            End Get
            Set(ByVal value As String)
                argument_Renamed = value
            End Set
        End Property
        Public Property DateTimeArgument() As Date
            Get
                Return dateTimeArgument_Renamed
            End Get
            Set(ByVal value As Date)
                dateTimeArgument_Renamed = value
            End Set
        End Property
        Public Property HighValue() As Double
            Get
                Return highValue_Renamed
            End Get
            Set(ByVal value As Double)
                highValue_Renamed = value
            End Set
        End Property
        Public Property LowValue() As Double
            Get
                Return lowValue_Renamed
            End Get
            Set(ByVal value As Double)
                lowValue_Renamed = value
            End Set
        End Property
        Public Property OpenValue() As Double
            Get
                Return openValue_Renamed
            End Get
            Set(ByVal value As Double)
                openValue_Renamed = value
            End Set
        End Property
        Public Property CloseValue() As Double
            Get
                Return closeValue_Renamed
            End Get
            Set(ByVal value As Double)
                closeValue_Renamed = value
            End Set
        End Property
    End Class

    Public Class FinancialData
        Public Shared Function GetUSDJPYData() As List(Of FinancialPoint)
            Return CsvReader.ReadFinancialData("USDJPYDaily.csv")
        End Function
        Public Shared Function GetAUDUSDData() As List(Of FinancialPoint)
            Return CsvReader.ReadFinancialData("AUDUSDDaily.csv")
        End Function
    End Class

    Public Class PowerConsumption
        Public Shared Function GetData() As DataTable
            Dim table As New DataTable()
            table.Columns.AddRange(New DataColumn() {
                New DataColumn("Branch", GetType(String)),
                New DataColumn("Time", GetType(Date)),
                New DataColumn("Power", GetType(Double))
            })

            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 7, 0, 0), 429)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 8, 0, 0), 432)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 9, 0, 0), 301)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 10, 0, 0), 307)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 11, 0, 0), 310)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 12, 0, 0), 380)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 13, 0, 0), 384)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 14, 0, 0), 398)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 15, 0, 0), 379)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 16, 0, 0), 220)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 17, 0, 0), 321)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 18, 0, 0), 341)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 19, 0, 0), 368)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 20, 0, 0), 557)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 21, 0, 0), 523)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 22, 0, 0), 501)
            table.Rows.Add("Branch ""Center""", New Date(1, 1, 1, 23, 0, 0), 443)

            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 7, 0, 0), 260)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 8, 0, 0), 287)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 9, 0, 0), 285)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 10, 0, 0), 281)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 11, 0, 0), 294)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 12, 0, 0), 303)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 13, 0, 0), 325)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 14, 0, 0), 336)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 15, 0, 0), 325)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 16, 0, 0), 186)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 17, 0, 0), 420)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 18, 0, 0), 455)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 19, 0, 0), 481)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 20, 0, 0), 487)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 21, 0, 0), 490)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 22, 0, 0), 467)
            table.Rows.Add("Branch ""East""", New Date(1, 1, 1, 23, 0, 0), 409)

            Return table
        End Function
    End Class

    Public Class WebSitePerformanceIndicatorItem
        Public Property ReportDate() As Date
        Public Property TrafficTime() As Integer
        Public Property ResponseTime() As Integer
        Public Property AveragePageLoadTime() As Double
        Public Property MemoryUsage() As Integer
        Public Property CPUUsage() As Integer
        Public Property ClientErrors() As Integer
        Public Property ServerErrors() As Integer
        Public Property NewVisitors() As Integer
        Public Property ReturnVisitors() As Integer
    End Class

    Public Class WebSitePerformanceIndicator

        Private Shared data_Renamed As List(Of WebSitePerformanceIndicatorItem)
        Public Shared ReadOnly Property Data() As List(Of WebSitePerformanceIndicatorItem)
            Get
                If data_Renamed Is Nothing Then
                    data_Renamed = GetData()
                End If
                Return data_Renamed
            End Get
        End Property
        Private Shared Function GetData() As List(Of WebSitePerformanceIndicatorItem)

            Dim data_Renamed As New List(Of WebSitePerformanceIndicatorItem)()
            Dim lastDate As Date = Date.Now.AddDays(-1)
            Dim random = DevExpress.Data.Utils.NonCryptographicRandom.Default
            For i As Integer = 0 To 29
                Dim newVisitors As Integer = random.Next(18, 77)
                data_Renamed.Add(New WebSitePerformanceIndicatorItem() With {.ReportDate = lastDate.AddDays(-i), .TrafficTime = random.Next(3, 12), .ResponseTime = random.Next(40, 110), .AveragePageLoadTime = random.NextDouble() * 3 + 0.5, .MemoryUsage = random.Next(500, 2000), .CPUUsage = random.Next(10, 77), .ClientErrors = random.Next(2, 45), .ServerErrors = random.Next(2, 7), .NewVisitors = newVisitors, .ReturnVisitors = random.Next(10, newVisitors)})
            Next i
            Return data_Renamed
        End Function
    End Class

    Public NotInheritable Class PointGenerator

        Private Sub New()
        End Sub

        Public Shared Function CalcRandomPoints(ByVal random As DevExpress.Data.Utils.NonCryptographicRandom, ByVal count As Integer, ByVal xMin As Integer, ByVal xMax As Integer, ByVal yMin As Integer, ByVal yMax As Integer) As Point()
            If count > Math.Abs(xMax - xMin) * Math.Abs(yMax - yMin) Then
                Throw New ArgumentException("Parameter ""count"" very large. Can't calculate unique random points.")
            End If
            Dim points(count - 1) As Point
            For i As Integer = 0 To points.Length - 1
                Dim repeat As Boolean
                Do
                    repeat = False
                    points(i).X = random.Next(xMin, xMax)
                    points(i).Y = random.Next(yMin, yMax)
                    For k As Integer = 0 To i - 1
                        If points(k) = points(i) Then
                            repeat = True
                            Exit For
                        End If
                    Next k
                Loop While repeat
            Next i
            Return points
        End Function
        Public Shared Function GenerateCluster(ByVal random As DevExpress.Data.Utils.NonCryptographicRandom, ByVal xPlus As Integer, ByVal xMinus As Integer, ByVal yPlus As Integer, ByVal yMinus As Integer, ByVal count As Integer) As Point()
            Dim seriesPoints(count - 1) As Point
            Dim deltaX As Integer = xMinus - xPlus
            Dim deltaY As Integer = yMinus - yPlus
            Dim centerX As Integer = xMinus \ 2 + xPlus \ 2
            Dim centerY As Integer = yMinus \ 2 + yPlus \ 2
            For i As Integer = 0 To count - 1
                Dim half As Integer = i \ 2 + 1
                Dim ratio As Double = Math.Max(2.1, CDbl(count) / half)
                Dim xOffset As Integer = CInt((deltaX / ratio))
                Dim yOffset As Integer = CInt((deltaY / ratio))
                Dim delta As Integer = xMinus - xOffset - centerX
                Dim rx, ry As Integer
                Do
                    rx = random.Next(xPlus + xOffset, xMinus - xOffset)
                    ry = random.Next(yPlus + yOffset, yMinus - yOffset)
                Loop While delta * delta < Math.Pow((centerX - rx), 2) + Math.Pow((centerY - ry), 2)
                seriesPoints(i) = New Point(rx, ry)
            Next i
            Return seriesPoints
        End Function
    End Class

    Public NotInheritable Class WeatherInWashington

        Private Sub New()
        End Sub

        Private Shared data_Renamed As List(Of WeatherPoint)

        Public Shared ReadOnly Property Data() As List(Of WeatherPoint)
            Get
                If data_Renamed Is Nothing Then
                    InitCollection()
                End If
                Return data_Renamed
            End Get
        End Property
        Private Shared Sub InitCollection()
            data_Renamed = New List(Of WeatherPoint)()
            Dim lastYear As Integer = Date.Now.Year - 1
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 10), .DayTemperature = 23, .NightTemperature = 22, .Pressure = 732})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 11), .DayTemperature = 28, .NightTemperature = 22, .Wind = 5, .Pressure = 729})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 12), .DayTemperature = 27, .NightTemperature = 22, .Wind = 5, .Pressure = 734})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 13), .DayTemperature = 29, .Wind = 6, .Pressure = 734})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 14), .DayTemperature = 28, .NightTemperature = 25, .Wind = 3, .Pressure = 735})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 15)})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 16), .DayTemperature = 29, .NightTemperature = 27, .Wind = 6, .Pressure = 731})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 17), .DayTemperature = 22, .NightTemperature = 21, .Wind = 5, .Pressure = 731})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 18), .DayTemperature = 26, .NightTemperature = 19, .Wind = 5, .Pressure = 734})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 19), .DayTemperature = 27, .NightTemperature = 26, .Wind = 4, .Pressure = 733})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 20), .DayTemperature = 27, .NightTemperature = 26, .Wind = 3, .Pressure = 731})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 21), .DayTemperature = 26, .Wind = 7, .Pressure = 731})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 22), .DayTemperature = 23, .NightTemperature = 23, .Wind = 2, .Pressure = 735})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 23), .DayTemperature = 25, .Pressure = 735})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 24), .DayTemperature = 26, .NightTemperature = 26, .Pressure = 732})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 25), .DayTemperature = 37, .NightTemperature = 27, .Wind = 4, .Pressure = 729})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 26), .DayTemperature = 30, .NightTemperature = 27, .Wind = 5, .Pressure = 731})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 27), .DayTemperature = 30, .NightTemperature = 28, .Wind = 4, .Pressure = 731})
            data_Renamed.Add(New WeatherPoint() With {.ReportDate = New Date(lastYear, 7, 28), .DayTemperature = 28, .NightTemperature = 28, .Wind = 4, .Pressure = 731})
        End Sub

        Public Class WeatherPoint
            Public Property ReportDate() As Date
            Public Property NightTemperature() As Double?
            Public Property DayTemperature() As Double?
            Public Property Wind() As Double?
            Public Property Pressure() As Double?

        End Class
    End Class
End Namespace
