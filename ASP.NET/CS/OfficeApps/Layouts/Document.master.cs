using System;
using System.Web;
using System.Web.UI;

namespace DevExpress.Web.Demos {
    public partial class Layout_Document : MasterPage {
        public bool IsViewMode { get { return DocumentEditLink.Visible; } }

        public LoadingContainer GetLoadingContainer() {
            return LoadingContainer;
        }
        protected void Page_Init(object sender, EventArgs e) {
            if(!IsPostBack) {
                var currentDocumentId = Request.QueryString["id"];
                int id = -1;
                if(int.TryParse(currentDocumentId, out id)) {
                    var item = DataHelper.FindDocument(id);
                    if(item != null) {
                        DocumentTitleLabel.Text = item.Name;
                        var queryParams = HttpUtility.ParseQueryString(Request.Url.Query);
                        if(string.IsNullOrEmpty(queryParams["edit"])) {
                            queryParams.Add("edit", "true");
                            DocumentEditLink.NavigateUrl = Request.Url.AbsolutePath + "?" + queryParams.ToString();
                            DocumentEditLink.Visible = true;
                        } else {
                            queryParams.Remove("edit");
                            DocumentBackLink.NavigateUrl = Request.Url.AbsolutePath + "?" + queryParams.ToString();
                        }
                    }
                }
            }
        }
    }
}
