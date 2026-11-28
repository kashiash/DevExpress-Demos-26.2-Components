Imports System
Imports System.Web.UI
Imports DevExpress.Web.Internal
Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Validation_Inplace
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 210, .RightBlockWidth = 220, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            ApplySettingsInContainer(ServerContainer)
        End Sub
        Private ReadOnly Property ErrorDisplayMode() As ErrorDisplayMode
            Get
                If ImageWithText.Checked Then
                    Return ErrorDisplayMode.ImageWithText
                End If
                If ImageWithTooltip.Checked Then
                    Return ErrorDisplayMode.ImageWithTooltip
                End If
                If Text.Checked Then
                    Return ErrorDisplayMode.Text
                End If
                Return ErrorDisplayMode.None
            End Get
        End Property
        Private Sub ApplySettingsInContainer(ByVal container As Control)
            For Each child As Control In container.Controls
                Dim edit As ASPxEdit = TryCast(child, ASPxEdit)
                If edit IsNot Nothing Then
                    edit.ValidationSettings.ErrorDisplayMode = ErrorDisplayMode
                    edit.ValidationSettings.ValidateOnLeave = chbValidateOnLeave.Checked
                    edit.ValidationSettings.SetFocusOnError = chbSetFocusOnError.Checked
                Else
                    ApplySettingsInContainer(child)
                End If
            Next child
        End Sub
        Protected Sub NameTextBox_Validation(ByVal sender As Object, ByVal e As ValidationEventArgs)
            If (TryCast(e.Value, String)).Length < 2 Then
                e.IsValid = False
            End If
        End Sub
        Protected Sub AgeTextBox_Validation(ByVal sender As Object, ByVal e As ValidationEventArgs)
            If CommonUtils.IsNullValue(e.Value) OrElse (CStr(e.Value) = "") Then
                Return
            End If
            Dim strAge As String = CStr(e.Value).TrimStart("0"c)
            If strAge.Length = 0 Then
                Return
            End If
            Dim age As UInt32 = 0
            If (Not UInt32.TryParse(strAge, age)) OrElse age < 18 Then
                e.IsValid = False
            End If
        End Sub
        Protected Sub ArrivalDateEdit_Validation(ByVal sender As Object, ByVal e As ValidationEventArgs)
            If Not(TypeOf e.Value Is Date) Then
                Return
            End If
            Dim selectedDate As Date = CDate(e.Value)
            Dim currentDate As Date = Date.Now
            If selectedDate.Year <> currentDate.Year OrElse selectedDate.Month <> currentDate.Month Then
                e.IsValid = False
            End If
        End Sub
    End Class
End Namespace
