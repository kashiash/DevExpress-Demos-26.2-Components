Imports System
Imports System.Windows
Imports System.Windows.Controls
Imports System.Windows.Data
Imports System.Windows.Input
Imports System.Windows.Media
Imports System.Windows.Media.Imaging
Imports System.Windows.Shapes
Imports DevExpress.Xpf.Core.Native
Imports DevExpress.Xpf.DemoBase.Helpers
Imports DevExpress.Xpf.Editors

Namespace EditorsDemo

    Public Partial Class PaintControl
        Inherits UserControl

#Region "static"
        Public Shared ReadOnly ToolProperty As DependencyProperty

        Public Shared ReadOnly ShowAutomaticButtonProperty As DependencyProperty

        Public Shared ReadOnly ShowNoColorButtonProperty As DependencyProperty

        Public Shared ReadOnly ShowMoreColorsButtonProperty As DependencyProperty

        Public Shared ReadOnly ChipSizeProperty As DependencyProperty

        Shared Sub New()
            ToolProperty = DependencyProperty.Register("Tool", GetType(DrawingTool), GetType(PaintControl), New PropertyMetadata(CType(Nothing, PropertyChangedCallback)))
            ShowAutomaticButtonProperty = DependencyProperty.Register("ShowAutomaticButton", GetType(Boolean), GetType(PaintControl), New PropertyMetadata(True))
            ShowNoColorButtonProperty = DependencyProperty.Register("ShowNoColorButton", GetType(Boolean), GetType(PaintControl), New PropertyMetadata(False))
            ShowMoreColorsButtonProperty = DependencyProperty.Register("ShowMoreColorsButton", GetType(Boolean), GetType(PaintControl), New PropertyMetadata(False))
            ChipSizeProperty = DependencyProperty.Register("ChipSize", GetType(ChipSize), GetType(PaintControl), New PropertyMetadata(ChipSize.Default))
        End Sub

#End Region
        Public Property Tool As DrawingTool
            Get
                Return CType(GetValue(ToolProperty), DrawingTool)
            End Get

            Set(ByVal value As DrawingTool)
                SetValue(ToolProperty, value)
            End Set
        End Property

        Public Property ShowAutomaticButton As Boolean
            Get
                Return CBool(GetValue(ShowAutomaticButtonProperty))
            End Get

            Set(ByVal value As Boolean)
                SetValue(ShowAutomaticButtonProperty, value)
            End Set
        End Property

        Public Property ShowNoColorButton As Boolean
            Get
                Return CBool(GetValue(ShowNoColorButtonProperty))
            End Get

            Set(ByVal value As Boolean)
                SetValue(ShowNoColorButtonProperty, value)
            End Set
        End Property

        Public Property ShowMoreColorsButton As Boolean
            Get
                Return CBool(GetValue(ShowMoreColorsButtonProperty))
            End Get

            Set(ByVal value As Boolean)
                SetValue(ShowMoreColorsButtonProperty, value)
            End Set
        End Property

        Public Property ChipSize As ChipSize
            Get
                Return CType(GetValue(ChipSizeProperty), ChipSize)
            End Get

            Set(ByVal value As ChipSize)
                SetValue(ChipSizeProperty, value)
            End Set
        End Property

        Private currentCursorField As System.Windows.Controls.Image

        Public Sub New()
            InitializeComponent()
            AddHandler Loaded, AddressOf OnLoaded
        End Sub

        Protected Property CurrentCursor As System.Windows.Controls.Image
            Get
                Return currentCursorField
            End Get

            Set(ByVal value As System.Windows.Controls.Image)
                If CurrentCursor Is value Then Return
                If CurrentCursor IsNot Nothing Then canvas.Children.Remove(CurrentCursor)
                currentCursorField = value
                If CurrentCursor IsNot Nothing Then
                    CurrentCursor.Width = 32R
                    CurrentCursor.Height = 32R
                    CurrentCursor.SetValue(RenderOptions.BitmapScalingModeProperty, BitmapScalingMode.NearestNeighbor)
                    Dim tgroup As TransformGroup = New TransformGroup()
                    tgroup.Children.Add(New TranslateTransform() With {.X = 0, .Y = 10})
                    If FlowDirection = FlowDirection.RightToLeft Then
                        tgroup.Children.Add(New ScaleTransform() With {.ScaleX = -1})
                        tgroup.Children.Add(New TranslateTransform() With {.X = 32R})
                    End If

                    CurrentCursor.RenderTransform = tgroup
                    canvas.Children.Add(CurrentCursor)
                    Call Canvas.SetZIndex(CurrentCursor, canvas.Children.Count)
                End If
            End Set
        End Property

        Private Sub OnLoaded(ByVal sender As Object, ByVal e As RoutedEventArgs)
            Call Canvas.SetLeft(logoImage, (canvas.ActualWidth - logoImage.ActualWidth) / 2)
            Call Canvas.SetTop(logoImage, (canvas.ActualHeight - logoImage.ActualHeight) / 2)
            Tool = CreateBrushTool()
        End Sub

        Private Sub brushColorEdit_ColorChanged(ByVal sender As Object, ByVal e As EventArgs)
            If Tool IsNot Nothing Then Tool.Color = brushColorEdit.Color
        End Sub

        Protected Overridable Function CreateBrushTool() As PenTool
            Dim tool As PenTool = New PenTool(canvas)
            Call BindingOperations.SetBinding(tool, DrawingTool.ColorProperty, New Binding("Color") With {.Source = swatchesEdit, .Mode = BindingMode.TwoWay})
            Call BindingOperations.SetBinding(tool, DrawingTool.SizeProperty, New Binding("Value") With {.Source = brushSizeEdit})
            tool.Color = brushColorEdit.Color
            Return tool
        End Function

        Private Sub canvas_MouseDown(ByVal sender As Object, ByVal e As MouseButtonEventArgs)
            Tool.OnMouseDown(e)
        End Sub

        Private Sub canvas_MouseMove(ByVal sender As Object, ByVal e As MouseEventArgs)
            UpdateCursorPosition(e)
            Tool.OnMouseMove(e)
        End Sub

        Private Sub UpdateCursorPosition(ByVal e As MouseEventArgs)
            If CurrentCursor IsNot Nothing Then
                Call Canvas.SetLeft(CurrentCursor, e.GetPosition(canvas).X - Tool.CursorHorizontalOffset)
                Call Canvas.SetTop(CurrentCursor, e.GetPosition(canvas).Y - Tool.CursorVerticalOffset)
            End If
        End Sub

        Private Sub canvas_MouseUp(ByVal sender As Object, ByVal e As MouseButtonEventArgs)
            Tool.OnMouseUp(e)
        End Sub

        Private Sub canvas_KeyDown(ByVal sender As Object, ByVal e As KeyEventArgs)
            Tool.OnKeyDown(e)
        End Sub

        Private Sub canvas_MouseEnter(ByVal sender As Object, ByVal e As MouseEventArgs)
            If Tool IsNot Nothing Then
                CurrentCursor = New System.Windows.Controls.Image() With {.Source = Tool.GetCursor(), .UseLayoutRounding = True}
                UpdateCursorPosition(e)
            End If
        End Sub

        Private Sub canvas_MouseLeave(ByVal sender As Object, ByVal e As MouseEventArgs)
            CurrentCursor = Nothing
        End Sub

#Region "Inner classes"
        Public MustInherit Class DrawingTool
            Inherits DependencyObject

            Private _Canvas As Canvas

#Region "static"
            Public Shared ReadOnly ColorProperty As DependencyProperty

            Public Shared ReadOnly SizeProperty As DependencyProperty

            Shared Sub New()
                ColorProperty = DependencyProperty.Register("Color", GetType(Color), GetType(DrawingTool), New PropertyMetadata(Colors.Black, AddressOf EditorsDemo.PaintControl.DrawingTool.OnPropertyChanged))
                SizeProperty = DependencyProperty.Register("Size", GetType(Double), GetType(DrawingTool), New PropertyMetadata(16R, AddressOf EditorsDemo.PaintControl.DrawingTool.OnPropertyChanged))
            End Sub

            Protected Shared Overloads Sub OnPropertyChanged(ByVal d As DependencyObject, ByVal e As DependencyPropertyChangedEventArgs)
                CType(d, DrawingTool).OnPropertyChanged()
            End Sub

#End Region
            Public Sub New(ByVal paramCanvas As Canvas)
                Canvas = paramCanvas
            End Sub

            Public Property Color As Color
                Get
                    Return CType(GetValue(ColorProperty), Color)
                End Get

                Set(ByVal value As Color)
                    SetValue(ColorProperty, value)
                End Set
            End Property

            Public Property Size As Double
                Get
                    Return CDbl(GetValue(SizeProperty))
                End Get

                Set(ByVal value As Double)
                    SetValue(SizeProperty, value)
                End Set
            End Property

            Protected Property Canvas As Canvas
                Get
                    Return _Canvas
                End Get

                Private Set(ByVal value As Canvas)
                    _Canvas = value
                End Set
            End Property

            Public MustOverride Sub OnMouseMove(ByVal e As MouseEventArgs)

            Public MustOverride Sub OnMouseDown(ByVal e As MouseButtonEventArgs)

            Public MustOverride Sub OnMouseUp(ByVal e As MouseButtonEventArgs)

            Public MustOverride Sub OnKeyDown(ByVal e As KeyEventArgs)

            Public Overridable Sub Release()
            End Sub

            Protected Overridable Overloads Sub OnPropertyChanged()
            End Sub

            Public MustOverride Function GetCursor() As BitmapSource

            Public Overridable ReadOnly Property CursorHorizontalOffset As Double
                Get
                    Return 0
                End Get
            End Property

            Public Overridable ReadOnly Property CursorVerticalOffset As Double
                Get
                    Return 0
                End Get
            End Property
        End Class

        Public Class PenTool
            Inherits DrawingTool

            Private Shared ReadOnly PenCursor As BitmapSource = ImageHelper.CreateImageFromEmbeddedResource(GetType(PenTool).Assembly, DemoHelper.GetPath("EditorsDemo.Images.Cursors.", GetType(PenTool).Assembly) & "cursor_pen.png")

            Public Sub New(ByVal canvas As Canvas)
                MyBase.New(canvas)
            End Sub

            Protected Property IsMouseDown As Boolean

            Protected Property LastPoint As Point

            Protected Property CurrentPoint As Point

            Public Overrides Sub OnMouseDown(ByVal e As MouseButtonEventArgs)
                IsMouseDown = True
                CurrentPoint = e.GetPosition(Canvas)
                DrawLine(CurrentPoint, CurrentPoint)
                LastPoint = CurrentPoint
                Canvas.CaptureMouse()
            End Sub

            Public Overrides Sub OnMouseMove(ByVal e As MouseEventArgs)
                If IsMouseDown Then
                    CurrentPoint = e.GetPosition(Canvas)
                    DrawLine(CurrentPoint, LastPoint)
                    LastPoint = CurrentPoint
                End If
            End Sub

            Protected Sub DrawLine(ByVal fromPoint As Point, ByVal toPoint As Point)
                Dim line As Line = New Line() With {.StrokeStartLineCap = PenLineCap.Round, .StrokeEndLineCap = PenLineCap.Round, .StrokeThickness = Size, .Stroke = New SolidColorBrush(Color)}
                line.X1 = toPoint.X
                line.Y1 = toPoint.Y
                line.X2 = fromPoint.X
                line.Y2 = fromPoint.Y
                Canvas.Children.Add(line)
            End Sub

            Public Overrides Sub OnMouseUp(ByVal e As MouseButtonEventArgs)
                Canvas.ReleaseMouseCapture()
                IsMouseDown = False
            End Sub

            Public Overrides Sub OnKeyDown(ByVal e As KeyEventArgs)
            End Sub

            Public Overrides Function GetCursor() As BitmapSource
                Return PenCursor
            End Function

            Public Overrides ReadOnly Property CursorHorizontalOffset As Double
                Get
                    Return 4
                End Get
            End Property

            Public Overrides ReadOnly Property CursorVerticalOffset As Double
                Get
                    Return 30
                End Get
            End Property
        End Class
#End Region
    End Class

#Region "Helpers"
    Public Class FontSizes

        Public Shared ReadOnly Property Sizes As Double()
            Get
                Return New Double() {8.0, 9.0, 10.0, 11.0, 12.0, 13.0, 14.0, 15.0, 16.0, 17.0, 18.0, 19.0, 20.0, 22.0, 24.0, 26.0, 28.0, 30.0, 32.0, 34.0, 36.0, 38.0, 40.0, 44.0, 48.0, 52.0, 56.0, 60.0, 64.0, 68.0, 72.0}
            End Get
        End Property
    End Class

#End Region
#Region "Converters"
    Public Class PaletteCollectionConverter
        Implements IValueConverter

#Region "IValueConverter Members"
        Private Function Convert(ByVal value As Object, ByVal targetType As Type, ByVal parameter As Object, ByVal culture As Globalization.CultureInfo) As Object Implements IValueConverter.Convert
            Dim collection As PaletteCollection = TryCast(value, PaletteCollection)
            If collection IsNot Nothing Then Return collection(0).Colors
            Return Nothing
        End Function

        Private Function ConvertBack(ByVal value As Object, ByVal targetType As Type, ByVal parameter As Object, ByVal culture As Globalization.CultureInfo) As Object Implements IValueConverter.ConvertBack
            Throw New NotImplementedException()
        End Function
#End Region
    End Class
#End Region
End Namespace
