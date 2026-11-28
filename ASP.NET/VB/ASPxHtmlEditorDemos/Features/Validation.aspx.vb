Imports System
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.ASPxHtmlEditor
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Features_Validation
        Inherits Page

        Public Const MaxLength As Integer = 50
        Public CustomErrorText As String = String.Format("Custom validation fails because the HTML content's length exceeds {0} characters.", MaxLength)

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1000)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups, .RightBlockWidth = 250})
        End Sub

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                DemoHtmlEditor.Html = HtmlEditorUtils.GetHtml(Page, "Features/Validation.html")
            End If
            DemoHtmlEditor.SettingsValidation.RequiredField.IsRequired = chbIsRequired.Checked
            lblContentLength.Text = DemoHtmlEditor.Html.Length.ToString()
        End Sub

        Protected Sub DemoHtmlEditor_Validation(ByVal sender As Object, ByVal e As HtmlEditorValidationEventArgs)
            If chbValidateOnServer.Checked AndAlso e.Html.Length > MaxLength Then
                e.IsValid = False
                e.ErrorText = CustomErrorText
            End If
        End Sub
    End Class
End Namespace
