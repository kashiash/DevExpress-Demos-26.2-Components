using System;
using System.Collections.Generic;
using System.Linq;
using System.Linq.Expressions;
using DevExpress.Web;
using DevExpress.Web.Demos;
using DevExpress.Data.Linq.Helpers;
using System.Collections;
using DevExpress.Data.Filtering;
using DevExpress.Data.Linq;

namespace DevExpress.Web.Demos {
    public partial class Customization_Toolbar : System.Web.UI.Page {
        const string DisplayAllRowsKey = "7B04DBE0-9B05-4D3A-97E0-1CA97F70C0F2";
        protected bool RequireDisplayAllRows {
            get {
                if(Session[DisplayAllRowsKey] == null)
                    Session[DisplayAllRowsKey] = true;
                return (bool)Session[DisplayAllRowsKey];
            }
            set { Session[DisplayAllRowsKey] = value; }
        }

        protected void Page_Load(object sender, EventArgs e) {
            VerticalGrid.DataSource = GetHeadphones();
            VerticalGrid.DataBind();
        }

        protected void VerticalGrid_ToolbarItemClick(object source, ASPxGridToolbarItemClickEventArgs e) {
            switch(e.Item.Name) {
                case "All":
                    RequireDisplayAllRows = true;
                    DisplayAllRows();
                    e.Handled = true;
                    break;
                case "Distinct":
                    RequireDisplayAllRows = false;
                    DisplayRowsWithDifferences();
                    e.Handled = true;
                    break;
            }
        }

        protected IEnumerable<Headphone> GetHeadphones() {
            return HeadphonesDataProvider.SelectHeadphones().Take(2);
        }

        protected void RefreshRowsVisibility() {
            if(RequireDisplayAllRows)
                DisplayAllRows();
            else
                DisplayRowsWithDifferences();
        }
        protected void DisplayAllRows() {
            foreach(VerticalGridRow row in VerticalGrid.Rows)
                row.Visible = true;
        }
        protected void DisplayRowsWithDifferences() {
            foreach(var row in VerticalGrid.DataRows)
                row.Visible = GetUniqueValuesForRow(row.FieldName).Count() > 1;
        }
        static ICriteriaToExpressionConverter Converter = new CriteriaToExpressionConverter();
        IQueryable GetUniqueValuesForRow(string fieldName) {
            var query = GetHeadphones().AsQueryable().MakeSelect(Converter, new OperandProperty(fieldName));
            var queryExpression = Expression.Call(typeof(Queryable), "Distinct", new Type[] { query.ElementType }, query.Expression);
            return query.Provider.CreateQuery(queryExpression);
        }
    }
}
