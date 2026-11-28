Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos
    Partial Public Class Features_NullText
        Inherits Page

        Protected Sub Page_Init()
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(400)
            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 350, .RightBlockWidth = 400, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim nullTextDisplayMode As NullTextDisplayMode = DirectCast(System.Enum.Parse(GetType(NullTextDisplayMode), nullTextDisplayModeComboBox.Value.ToString()), NullTextDisplayMode)
            TextBox.NullTextDisplayMode = nullTextDisplayMode
            PasswordTextBox.NullTextDisplayMode = nullTextDisplayMode
            ProductComboBox.NullTextDisplayMode = nullTextDisplayMode
            QuantityEdit.NullTextDisplayMode = nullTextDisplayMode
            EmployeeGridLookup.NullTextDisplayMode = nullTextDisplayMode
            DateEdit.NullTextDisplayMode = nullTextDisplayMode
            Notes.NullTextDisplayMode = nullTextDisplayMode
            nullTextDisplayModeComboBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
