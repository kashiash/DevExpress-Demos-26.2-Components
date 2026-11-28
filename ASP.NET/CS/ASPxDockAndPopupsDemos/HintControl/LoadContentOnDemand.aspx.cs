using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web.Demos;

namespace DevExpress.Web.Demos {
    public partial class HintControl_HintForGridCell : Page {
        protected void Page_Load(object sender, EventArgs e) {
            if(!string.IsNullOrEmpty(Request.Params["photo"]))
                WriteBinaryImage(Request.Params["photo"]);
        }

        void WriteBinaryImage(string key) {
            byte[] image = GetImage(key);
            if(image != null) {
                Response.ContentType = "image/jpeg";
                using(MemoryStream ms = new MemoryStream(image))
                    ms.WriteTo(Response.OutputStream);
            }
            Response.End();
        }
        byte[] GetImage(string id) {
            using(NorthwindContext context = new NorthwindContext()) {
                int employeeId = Convert.ToInt32(id);
                var employee = context.Employees.Single(em => em.EmployeeID == employeeId);
                return employee.Photo;
            }
        }
    }
}
