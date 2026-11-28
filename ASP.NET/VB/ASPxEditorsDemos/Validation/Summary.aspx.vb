Imports System
Imports DevExpress.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Validation_Summary
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 210, .RightBlockWidth = 220, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Private ReadOnly Property ValidationSummaryRenderMode() As ValidationSummaryRenderMode
            Get
                If BulletedList.Checked Then
                    Return ValidationSummaryRenderMode.BulletedList
                End If
                If OrderedList.Checked Then
                    Return ValidationSummaryRenderMode.OrderedList
                End If
                Return ValidationSummaryRenderMode.Table
            End Get
        End Property
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ApplyValidationSummarySettings()
            ApplyEditorsSettings()

            If (Not IsPostBack) AndAlso (Not IsCallback) Then
                ASPxEdit.ValidateEditorsInContainer(Me)
            End If
        End Sub

        Private Sub ApplyValidationSummarySettings()
            vsValidationSummary1.RenderMode = ValidationSummaryRenderMode
            vsValidationSummary1.ShowErrorAsLink = chbShowErrorAsLink.Checked
        End Sub
        Private Sub ApplyEditorsSettings()
            Dim editors() As ASPxEdit = { tbName, deBirthday, cbOccupation, tbEmail }
            For Each editor As ASPxEdit In editors
                editor.ValidationSettings.SetFocusOnError = chbSetFocusOnError.Checked
            Next editor
        End Sub
    End Class
End Namespace
