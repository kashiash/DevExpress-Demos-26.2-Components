using System;
using System.IO;
using System.Linq;
using DevExpress.Web.ASPxScheduler;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos.Bootstrap {
    public partial class ResourceHeader : System.Web.UI.UserControl {
        public ResourceHeaderTemplateContainer TemplateContainer { get { return (ResourceHeaderTemplateContainer)Parent; } }

        public byte[] GetImageContent(object id) {
            using(var context = new MedicsSchedulingDBContextSL()) {
                int medicID = Convert.ToInt32(id);
                return context.Medics.Single(medic => medic.ID.Equals(medicID)).PhotoBytes;
            }
        }
    }
}
