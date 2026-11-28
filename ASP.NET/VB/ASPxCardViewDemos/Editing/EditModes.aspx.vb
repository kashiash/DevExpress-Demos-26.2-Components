Imports DevExpress.Web
Imports DevExpress.Web.Demos
Imports System
Imports System.Web.UI

Namespace DevExpress.Web.Demos
    Partial Public Class Editing_EditModes
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            CardView.SettingsEditing.Mode = DirectCast(System.Enum.Parse(GetType(CardViewEditingMode), EditModeComboBox.Text, True), CardViewEditingMode)

            If Not IsPostBack Then
                CardView.StartEdit(1)
            End If

            EditModeComboBox.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
