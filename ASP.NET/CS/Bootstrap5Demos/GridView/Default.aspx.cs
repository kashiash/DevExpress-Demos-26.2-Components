using System;
using System.Web.UI;
using DevExpress.Web.Demos.Bootstrap;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class GridView_Overview : System.Web.UI.Page {
        protected void Page_Init(object sender, EventArgs e) {
            if(!IsPostBack)
                GridViewOverview.ExpandAll();
        }
        protected void Page_Load(object sender, EventArgs e) {
            string id = Request.QueryString["id"];
            if(!string.IsNullOrEmpty(id)) {
                MultiView.ActiveViewIndex = 1;
                IssuesDataSource.CommandText = "select top(1) it.ID, it.Name, it.Description, it.CreatedDate, it.Status, it.Type, (us.FirstName + ' ' + us.LastName) as Owner, us.Email, pr.Name as Project " + 
                    "from Items as it " + 
                    "inner join Users as us ON it.OwnerID = us.ID " +
                    "inner join Projects as pr ON it.ProjectID = pr.ID " +
                    "where it.ID = " + id;
                IssuesDataSource.EntitySetName = "";
            }
            else {
                MultiView.ActiveViewIndex = 0;
                IssuesDataSource.Select = "";
                IssuesDataSource.EntitySetName = "Items";
            }
        }
        public string GetIssueTypeIconHtml(object dataItem) {
            if(object.Equals(DataBinder.Eval(dataItem, "Type"), IssueType.Bug))
                return "<span class='fa fa-bug' title='Bug Report'></span>";
            return "";
        }
        public string GetIssuePriorityIconHtml(object dataItem) {
            string priorytyClass = "warning";
            string title = "Medium";
            if(object.Equals(DataBinder.Eval(dataItem, "Priority"), IssuePriority.High)) {
                priorytyClass = "danger";
                title = " High ";
            }
            if(object.Equals(DataBinder.Eval(dataItem, "Priority"), IssuePriority.Low)) {
                priorytyClass = "info";
                title = " Low ";
            }
            return string.Format("<span class='badge badge-{0} bg-{0}' title='{1} Priority'>{1}</span>", priorytyClass, title);
        }

        protected void GridView1_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e) {
            if(e.Column.FieldName == "Status")
                e.DisplayText = Enum.GetName(typeof(IssueStatus), e.Value);
        }
        protected void GridView1_HeaderFilterFillItems(object sender, DevExpress.Web.ASPxGridViewHeaderFilterEventArgs e) {
            if(e.Column.FieldName == "Status") {
                e.Values.Clear();
                var names = Enum.GetNames(typeof(IssueStatus));
                for(int i = 0; i < names.Length; i++)
                    e.Values.Add(new DevExpress.Web.FilterValue(names[i], i.ToString()));
            }
        }
    }
}
