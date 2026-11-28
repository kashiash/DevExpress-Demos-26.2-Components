Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class ASPxCaptcha_Features
        Inherits Page

        Private Const MaxCharacterSetLength As Integer = 50
        Private Const CaptchaCssPostfixSessionName As String = "6aad54c0-25ef-11df-8a39-0800200c9a66"
        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 370, .RightBlockWidth = 420, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                Session(CaptchaCssPostfixSessionName) = Captcha.CssPostfix
                tbCharacterSet.Text = Captcha.CharacterSet
                seCodeLength.Value = Captcha.CodeLength
                cbFontFamily.Value = Captcha.ChallengeImage.FontFamily
                InitializeAppearanceEditors()
            End If
            If Captcha.CssPostfix <> DirectCast(Session(CaptchaCssPostfixSessionName), String) Then
                InitializeAppearanceEditors()
                Captcha.IsValid = True
                Session(CaptchaCssPostfixSessionName) = Captcha.CssPostfix
            End If
            ASPxButtonApply.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub btnApply_Click(ByVal sender As Object, ByVal e As EventArgs)
            Dim parseResult As Integer = 0
            If tbCharacterSet.IsValid Then
                Captcha.CharacterSet = tbCharacterSet.Text
            End If
            If Integer.TryParse(seCodeLength.Text, parseResult) Then
                Captcha.CodeLength = parseResult
            End If
            Captcha.ChallengeImage.FontFamily = cbFontFamily.Value.ToString()
            Captcha.ChallengeImage.ForegroundColor = ceForegroundColor.Color
            Captcha.ChallengeImage.BackgroundColor = ceBackgroundColor.Color
            Captcha.ChallengeImage.BorderColor = ceBorderColor.Color
            If Integer.TryParse(seBorderWidth.Text, parseResult) Then
                Captcha.ChallengeImage.BorderWidth = parseResult
            End If
            Captcha.ValidationSettings.SetFocusOnError = chbSetFocusOnError.Checked
            Captcha.IsValid = True
        End Sub

        Protected Sub InitializeAppearanceEditors()
            ceForegroundColor.Color = Captcha.ChallengeImage.ForegroundColor
            ceBackgroundColor.Color = Captcha.ChallengeImage.BackgroundColor
            ceBorderColor.Color = Captcha.ChallengeImage.BorderColor
            seBorderWidth.Value = Captcha.ChallengeImage.BorderWidth
        End Sub
    End Class
End Namespace
