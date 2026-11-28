using System;
using System.Threading.Tasks;
using System.Web.Hosting;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.Web.Internal;

namespace DevExpress.Web.Demos {
    public partial class _Default : BasePage {
        protected override bool IsPopulateDatabasePage { get { return true; } }

        protected void Page_Load(object sender, EventArgs e) {
            // The settings are defined in the Page_Load event to override ASPxProgressBar skin's settings specified in the MetropolisBlue theme
            Progress.ShowPosition = true;
            Progress.Height = Unit.Pixel(32);
        }

        protected void Callback_Callback(object source, CallbackEventArgs e) {
            e.Result = HtmlConvertor.ToJSON(GetCallbackResult(e.Parameter));
        }
        object GetCallbackResult(string parameter) {
            if(parameter == "create") {
                if(!IsDatabasePopulating) {
                    IsDatabasePopulating = true;
                    HostingEnvironment.QueueBackgroundWorkItem((t) => {
                        DataContext.SalesContext.PopulateDatabaseIfNecessary();
                        IsDatabasePopulated = true;
                        IsDatabasePopulating = false;
                    });
                    return true;
                }
                else
                    return false;
            } else if(parameter == "progress") {
                return !IsDatabasePopulated ? DataContext.SalesContext.DatabasePopulatingProgressPercentValue : -1;
            }
            throw new ArgumentException("Wrong parameter");
        }
    }
}
