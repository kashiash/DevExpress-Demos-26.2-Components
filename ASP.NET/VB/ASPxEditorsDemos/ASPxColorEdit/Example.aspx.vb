Imports System
Imports System.Drawing
Imports System.Web.UI
Imports DevExpress.Web
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxColorEdit_Example
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.RootGroup})
        End Sub
        Public Enum Palette
            [Default] = 0
            Gray
            Red
            Green
            Blue = 4
        End Enum

        Protected Shared CountHues As Integer = 40

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim enableCustomColors As Boolean = ASPxCheckBoxEnableCustomColors.Checked
            Dim columns As Integer = CInt((ASPxSpinEditColumns.Number))

            ColorEditHeaderBackColor.ColumnCount = columns
            ColorEditHeaderFontColor.ColumnCount = columns
            ColorEditBackColor.ColumnCount = columns
            ColorEditBorderColor.ColumnCount = columns
            ColorEditForeColor.ColumnCount = columns

            ColorEditHeaderBackColor.EnableCustomColors = enableCustomColors
            ColorEditHeaderFontColor.EnableCustomColors = enableCustomColors
            ColorEditBackColor.EnableCustomColors = enableCustomColors
            ColorEditBorderColor.EnableCustomColors = enableCustomColors
            ColorEditForeColor.EnableCustomColors = enableCustomColors

            Dim pallete As New ColorEditItemCollection()
            If ASPxComboBoxPalettes.SelectedIndex = CInt(Palette.Default) Then
                pallete.CreateDefaultItems(True)
            Else
                pallete.Assign(CreatePalette(CountHues, CType(ASPxComboBoxPalettes.SelectedIndex, Palette)))
            End If

            ColorEditHeaderBackColor.Items.Assign(pallete)
            ColorEditHeaderFontColor.Items.Assign(pallete)
            ColorEditBackColor.Items.Assign(pallete)
            ColorEditBorderColor.Items.Assign(pallete)
            ColorEditForeColor.Items.Assign(pallete)

            ApplyColorOnRoundPanel()

            ASPxButtonApply.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub OnCallBack(ByVal sender As Object, ByVal e As EventArgs)
            ApplyColorOnRoundPanel()
        End Sub

        Protected Sub ApplyColorOnRoundPanel()
            RoundPanel.HeaderStyle.BackColor = ColorEditHeaderBackColor.Color
            RoundPanel.HeaderStyle.ForeColor = ColorEditHeaderFontColor.Color
            RoundPanel.BackColor = ColorEditBackColor.Color
            RoundPanel.Border.BorderColor = ColorEditBorderColor.Color
            RoundPanel.ForeColor = ColorEditForeColor.Color
        End Sub

        Protected Function CreatePalette(ByVal countColors As Integer, ByVal palette As Palette) As ColorEditItemCollection
            Dim colorEditItemCollection As New ColorEditItemCollection()
            Dim [step] As Integer = 256 \ countColors

            For i As Integer = 0 To countColors - 1
                colorEditItemCollection.Add(GetHue(palette, i * [step]))
            Next i

            Return colorEditItemCollection
        End Function

        Protected Function GetHue(ByVal palette As Palette, ByVal value As Integer) As Color
            Dim color As Color = System.Drawing.Color.Empty
            Select Case palette
                Case DevExpress.Web.Demos.ASPxColorEdit_Example.Palette.Red
                    color = System.Drawing.Color.FromArgb(value, 0, 0)
                Case DevExpress.Web.Demos.ASPxColorEdit_Example.Palette.Green
                    color = System.Drawing.Color.FromArgb(0, value, 0)
                Case DevExpress.Web.Demos.ASPxColorEdit_Example.Palette.Blue
                    color = System.Drawing.Color.FromArgb(0, 0, value)
                Case DevExpress.Web.Demos.ASPxColorEdit_Example.Palette.Gray
                    color = System.Drawing.Color.FromArgb(value, value, value)
            End Select
            Return color
        End Function
    End Class
End Namespace
