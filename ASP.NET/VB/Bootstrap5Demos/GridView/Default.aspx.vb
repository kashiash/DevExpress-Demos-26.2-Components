Imports System
Imports System.Web.UI
Imports DevExpress.Web.Demos.Bootstrap

Namespace DevExpress.Web.Demos.Bootstrap
    Partial Public Class GridView_Overview
        Inherits System.Web.UI.Page

        Protected Sub Page_Init(ByVal sender As Object, ByVal e As EventArgs)
            If Not IsPostBack Then
                GridViewOverview.ExpandAll()
            End If
        End Sub
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)

            Dim id_Renamed As String = Request.QueryString("id")
            If Not String.IsNullOrEmpty(id_Renamed) Then
                MultiView.ActiveViewIndex = 1
                IssuesDataSource.CommandText = "select top(1) it.ID, it.Name, it.Description, it.CreatedDate, it.Status, it.Type, (us.FirstName + ' ' + us.LastName) as Owner, us.Email, pr.Name as Project " & "from Items as it " & "inner join Users as us ON it.OwnerID = us.ID " & "inner join Projects as pr ON it.ProjectID = pr.ID " & "where it.ID = " & id_Renamed
                IssuesDataSource.EntitySetName = ""
            Else
                MultiView.ActiveViewIndex = 0
                IssuesDataSource.Select = ""
                IssuesDataSource.EntitySetName = "Items"
            End If
        End Sub
        Public Function GetIssueTypeIconHtml(ByVal dataItem As Object) As String
            If Object.Equals(DataBinder.Eval(dataItem, "Type"), IssueType.Bug) Then
                Return "<span class='fa fa-bug' title='Bug Report'></span>"
            End If
            Return ""
        End Function
        Public Function GetIssuePriorityIconHtml(ByVal dataItem As Object) As String
            Dim priorytyClass As String = "warning"

            Dim title_Renamed As String = "Medium"
            If Object.Equals(DataBinder.Eval(dataItem, "Priority"), IssuePriority.High) Then
                priorytyClass = "danger"
                title_Renamed = " High "
            End If
            If Object.Equals(DataBinder.Eval(dataItem, "Priority"), IssuePriority.Low) Then
                priorytyClass = "info"
                title_Renamed = " Low "
            End If
            Return String.Format("<span class='badge badge-{0} bg-{0}' title='{1} Priority'>{1}</span>", priorytyClass, title_Renamed)
        End Function

        Protected Sub GridView1_CustomColumnDisplayText(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs)
            If e.Column.FieldName = "Status" Then
                e.DisplayText = System.Enum.GetName(GetType(IssueStatus), e.Value)
            End If
        End Sub
        Protected Sub GridView1_HeaderFilterFillItems(ByVal sender As Object, ByVal e As DevExpress.Web.ASPxGridViewHeaderFilterEventArgs)
            If e.Column.FieldName = "Status" Then
                e.Values.Clear()
                Dim names = System.Enum.GetNames(GetType(IssueStatus))
                For i As Integer = 0 To names.Length - 1
                    e.Values.Add(New DevExpress.Web.FilterValue(names(i), i.ToString()))
                Next i
            End If
        End Sub
    End Class
End Namespace
