Imports System
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class Adaptivity_Default
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DateEdit.Date = Date.Today
            DateEdit.PickerDisplayMode = DirectCast(System.Enum.Parse(GetType(DatePickerDisplayMode), cmbPickerDisplayMode.Value.ToString()), DatePickerDisplayMode)
            DateEdit.TimeSectionProperties.Visible = cbShowTimeSection.Checked
            DateEdit.PickerType = DirectCast(System.Enum.Parse(GetType(DatePickerType), cmbPickerType.Value.ToString()), DatePickerType)
            DateEdit.EditFormatString = If(cbShowTimeSection.Checked, "d MMM yyyy HH:mm", "d MMM yyyy")
            formlayout.Theme = DemoHelper.Instance.Theme
            cmbPickerType.Theme = DemoHelper.Instance.Theme
            cmbPickerDisplayMode.Theme = DemoHelper.Instance.Theme
            cbShowTimeSection.Theme = DemoHelper.Instance.Theme
        End Sub
    End Class
End Namespace
