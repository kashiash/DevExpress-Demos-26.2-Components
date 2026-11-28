Imports System
Imports System.Collections.Generic
Imports System.Data
Imports System.Linq
Imports System.Web
Imports System.Web.UI
Imports System.Web.UI.WebControls

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class Sparkline_DataBinding
        Inherits System.Web.UI.Page

        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            BindToObjectSparkline.DataSource = GetDataTable()
        End Sub

        Private Function GetDataTable() As DataTable
            Dim dataTable As New DataTable()
            dataTable.Columns.Add("Argument", GetType(String))
            dataTable.Columns.Add("Value", GetType(Integer))

            dataTable.Rows.Add(New Object() { "1", 3 })
            dataTable.Rows.Add(New Object() { "2", 2 })
            dataTable.Rows.Add(New Object() { "3", 5 })
            dataTable.Rows.Add(New Object() { "4", 9 })
            dataTable.Rows.Add(New Object() { "5", 1 })

            Return dataTable
        End Function
    End Class
End Namespace
