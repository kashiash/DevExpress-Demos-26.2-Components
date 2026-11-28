using System;
using System.Collections.Generic;
using System.Drawing;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.UI;
using System.Xml;
using DevExpress.Web;

namespace DevExpress.Web.Demos {
    public partial class ASPxCalendar_DayRender : Page {
        XmlDocument xml;

        protected void Page_Load(object sender, EventArgs e) {
            string xmlContent = File.ReadAllText(MapPath("~/App_Data/CalendarNotes.xml"));
            this.xml = DevExpress.Utils.SafeXml.CreateDocument(xmlContent);
        }

        protected void ASPxCalendar_DayCellInitialize(object sender, CalendarDayCellInitializeEventArgs e) {
            if (GetNoteNodes(e.Date).Count > 0)
                e.IsWeekend = false;
            else
                e.IsWeekend = true;
        }

        protected void ASPxCalendar_DayCellPrepared(object sender, CalendarDayCellPreparedEventArgs e) {
            if(GetNoteNodes(e.Date).Count > 0) {
                e.TextControl.CssClass = "highlightedDate";
                e.Cell.Attributes.Add("data-info", GetNote(e.Date));
            }
        }

        string GetDateString(DateTime date) {
            return date.ToString("M/d/yyyy", CultureInfo.InvariantCulture);
        }

        string GetNote(DateTime date) {
            List<string> list = new List<string>();
            foreach(XmlNode node in GetNoteNodes(date)) {
                list.Add(HttpUtility.HtmlEncode(node.Attributes["Text"].Value));
            }
            return GetDateString(date) + "|" + String.Join("<br/><br/>", list.ToArray());
        }

        XmlNodeList GetNoteNodes(DateTime date) {
            var dateString = GetDateString(date);
#pragma warning disable DX0025 // use safe string formatting
            return this.xml.SelectNodes(string.Format("//Notes/Note[@Date='{0}']", dateString));
#pragma warning restore DX0025
        }
    }
}
