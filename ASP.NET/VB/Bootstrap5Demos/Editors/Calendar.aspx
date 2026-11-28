<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_Calendar" Codebehind="Calendar.aspx.vb" %>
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
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                CalendarDisabledDates.DisabledDates.AddRange(GetDisabledDates())
            End Sub
            Public Function GetDisabledDates() As IEnumerable(Of Date)
                Dim disabledDates As New List(Of Date)()
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 7))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 11))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 13))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 17))
                disabledDates.Add(New Date(Date.Today.Year, Date.Today.Month, 19))
                Return disabledDates
            End Function
            Protected Sub Calendar_CustomDisabledDate(ByVal sender As Object, ByVal e As CalendarCustomDisabledDateEventArgs)
                If e.Date.DayOfWeek = DayOfWeek.Wednesday Then
                    e.IsDisabled = True
                End If
            End Sub
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>