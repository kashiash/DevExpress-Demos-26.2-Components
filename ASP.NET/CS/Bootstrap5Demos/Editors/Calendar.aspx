<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_Calendar" Codebehind="Calendar.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DefaultCalendar">
        <dx:BootstrapCalendar ID="CalendarDefault" runat="server" SelectedDate="1.1.2017">
        </dx:BootstrapCalendar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultiSelect">
        <dx:BootstrapCalendar ID="CalendarMultiSelect" runat="server" EnableMultiSelect="true">
        </dx:BootstrapCalendar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MultiMonthView">
        <dx:BootstrapCalendar ID="CalendarMultiMonthView" runat="server" Columns="2" Rows="2">
        </dx:BootstrapCalendar>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DisabledDates">
        <script type="text/javascript">
            function onCustomDisabledDate(s, e) {
                if(e.date.getDay() == 3)
                    e.isDisabled = true;
            }
        </script>
        <dx:BootstrapCalendar ID="CalendarDisabledDates" runat="server" OnCustomDisabledDate="Calendar_CustomDisabledDate">
            <ClientSideEvents CustomDisabledDate="onCustomDisabledDate" />
        </dx:BootstrapCalendar>
        <script runat="server">
            protected void Page_Load(object sender, EventArgs e) {
                CalendarDisabledDates.DisabledDates.AddRange(GetDisabledDates());
            }
            public IEnumerable<DateTime> GetDisabledDates() {
                List<DateTime> disabledDates = new List<DateTime>();
                disabledDates.Add(new DateTime(DateTime.Today.Year, DateTime.Today.Month, 7));
                disabledDates.Add(new DateTime(DateTime.Today.Year, DateTime.Today.Month, 11));
                disabledDates.Add(new DateTime(DateTime.Today.Year, DateTime.Today.Month, 13));
                disabledDates.Add(new DateTime(DateTime.Today.Year, DateTime.Today.Month, 17));
                disabledDates.Add(new DateTime(DateTime.Today.Year, DateTime.Today.Month, 19));
                return disabledDates;
            }
            protected void Calendar_CustomDisabledDate(object sender, CalendarCustomDisabledDateEventArgs e) {
                if(e.Date.DayOfWeek == DayOfWeek.Wednesday)
                    e.IsDisabled = true;
            }
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>
