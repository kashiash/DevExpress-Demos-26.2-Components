Imports System
Imports System.Web.UI
Imports DevExpress.Web.ASPxPivotGrid
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class TopValuesDemo
        Inherits Page

        Private Const MaxTopValueCount As Integer = 20

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            If (Not IsPostBack) AndAlso (Not IsCallback) Then
                SetShowTopValuesDropDownList()
            End If
            SetSortBySummary()
            ddlTopCount.Theme = DemoHelper.Instance.Theme
            ddlField.Theme = DemoHelper.Instance.Theme
            cbShowOthers.Theme = DemoHelper.Instance.Theme
        End Sub
        Private Sub SetShowTopValuesDropDownList()
            For i As Integer = 1 To MaxTopValueCount
                ddlTopCount.Items.Add(i.ToString())
            Next i
            ddlTopCount.SelectedIndex = MaxTopValueCount \ 5
        End Sub
        Private Sub SetSortBySummary()
            For Each field As PivotGridField In pivotGrid.Fields
                If field IsNot fieldOrderAmount Then
                    field.Visible = False
                End If
            Next field
            Dim selField As PivotGridField = pivotGrid.Fields(ddlField.SelectedItem.Text)
            If selField Is Nothing Then
                Return
            End If
            selField.Visible = True
            selField.TopValueCount = Integer.Parse(ddlTopCount.SelectedItem.Text)
            selField.TopValueShowOthers = cbShowOthers.Checked
        End Sub
    End Class
End Namespace
