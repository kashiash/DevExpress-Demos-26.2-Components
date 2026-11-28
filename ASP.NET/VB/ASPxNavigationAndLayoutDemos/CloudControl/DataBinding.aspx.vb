Imports System
Imports System.Web.UI
Imports DevExpress.Web
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class CloudControl_DataBinding
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            Dim sql As String = "select c.Name, c.Area, c.Population from countries AS c"
            If FilterComboBox.SelectedItem.Value.ToString() <> "" Then
                sql &= " where " & FilterComboBox.SelectedItem.Value.ToString()
            End If
            CountriesDataSource.CommandText = sql
            CloudControl.ValueField = ValueFieldComboBox.SelectedItem.Value.ToString()
            ValueFieldComboBox.Theme = DemoHelper.Instance.Theme
            FilterComboBox.Theme = DemoHelper.Instance.Theme
        End Sub

        Protected Sub CloudControl_ItemDataBound(ByVal sender As Object, ByVal e As CloudControlItemEventArgs)
            e.Item.Text = e.Item.Text.ToUpper()
        End Sub
    End Class
End Namespace
