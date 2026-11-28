Imports System
Imports System.Collections.Generic
Imports System.Linq
Imports System.Web.UI
Imports DevExpress.Web.Demos

Namespace DevExpress.Web.Demos
    Partial Public Class DataView_EnableCallback
        Inherits Page

        Protected sortField As String = ""
        Protected sortDescending As Boolean = False

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            cbSortOrder.Theme = DemoHelper.Instance.Theme
            cbSortField.Theme = DemoHelper.Instance.Theme
            Utils.RegisterCssLink(Me, "~/DataView/CSS/CustomCallback.css")
            dvHeadphones.DataSource = PrepareDataSource()
            dvHeadphones.DataBind()
        End Sub

        Public Function SortColor(ByVal parameter As String) As String
            Return If(Me.sortField.Equals(parameter), "dvcSortColor", "")
        End Function

        Protected Function PrepareDataSource() As List(Of Headphone)
            Me.sortField = If(cbSortField.Value IsNot Nothing, cbSortField.Value.ToString(), "")
            Me.sortDescending = cbSortOrder.SelectedIndex = 1
            Dim sortOrder As String = If(sortDescending, "DESC", String.Empty)
            Dim dataSource = HeadphonesDataProvider.SelectHeadphones()
            If Not String.IsNullOrEmpty(Me.sortField) Then
                If sortOrder = "DESC" Then
                    dataSource = If(Me.sortField = "Model", dataSource.OrderByDescending(Function(x) x.Model).ToList(), dataSource.OrderByDescending(Function(x) x.Price).ToList())
                Else
                    dataSource = If(Me.sortField = "Model", dataSource.OrderBy(Function(x) x.Model).ToList(), dataSource.OrderBy(Function(x) x.Price).ToList())
                End If
            End If
            Return dataSource
        End Function
    End Class
End Namespace
