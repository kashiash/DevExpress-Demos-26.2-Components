Imports System
Imports System.Web.UI
Imports System.Web.UI.WebControls
Imports DevExpress.Web.Demos
Imports System.Threading

Namespace DevExpress.Web.Demos
    Partial Public Class CallbackPanel_Example
        Inherits Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(660)

            DemoHelper.Instance.PrepareControlOptions(OptionsFormLayout, New ControlOptionsSettings With {.ColumnMinWidth = 280, .RightBlockWidth = 300, .ColumnCountMode = RecalculateColumnCountMode.ChildGroups})


            Dim enableAnimation As Boolean = cbEnableAnimation.Checked
            Utils.RegisterCssLink(Me, "~/CallbackPanel/CSS/Example.css")
            If ASPxCallbackPanel1.IsCallback Then
                ' Intentionally pauses server-side processing, 
                ' to demonstrate the Loading Panel functionality.
                If Not enableAnimation Then
                    System.Threading.Thread.Sleep(500)
                End If
            End If
            Dim selectedValue As String = String.Empty
            If IsPostBack AndAlso ASPxListBox1.SelectedItem IsNot Nothing Then
                selectedValue = ASPxListBox1.SelectedItem.Value.ToString()
                EmployeesDataSource2.WhereParameters("EmployeeID").DefaultValue = selectedValue
                DataBind()
            Else
                DataBind()
                selectedValue = EmployeesDataSource2.WhereParameters("EmployeeID").DefaultValue
                ASPxListBox1.SelectedIndex = ASPxListBox1.Items.IndexOfValue(selectedValue)
            End If
            ASPxCallbackPanel1.EnableCallbackAnimation = enableAnimation
            ASPxCallbackPanel1.SettingsLoadingPanel.Enabled = Not enableAnimation
        End Sub

    End Class
End Namespace
