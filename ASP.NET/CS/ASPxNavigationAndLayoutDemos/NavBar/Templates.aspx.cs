using System;
using DevExpress.Web;
using System.Web.UI;
using System.Xml;

namespace DevExpress.Web.Demos {
    public partial class NavBar_Templates : Page {
        protected void Page_Load(object sender, EventArgs e) {
        }
        protected string GetText(object group) {
            XmlElement xmlElement = ((group as NavBarGroup).DataItem as IHierarchyData).Item as XmlElement;
            return xmlElement.InnerXml;
        }
    }
}
