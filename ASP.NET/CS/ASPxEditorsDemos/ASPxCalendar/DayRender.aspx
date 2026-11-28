<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxCalendar_DayRender" Codebehind="DayRender.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .highlightedDate {
            font-weight: bold;
            color: black;
        }
        .dxTheme-Office365Dark .highlightedDate {
            color: white;
        }
    </style>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="server">
    <p>
        Click a highlighted date
    </p>
    <br />
    <div style="float: left">
        <dx:ASPxCalendar ID="ASPxCalendar1" runat="server" VisibleDate="2010-10-1" ReadOnly="True"
            EnableMonthNavigation="false" EnableYearNavigation="false" ClientInstanceName="clientCalendar"
            OnDayCellInitialize="ASPxCalendar_DayCellInitialize"
            OnDayCellPrepared="ASPxCalendar_DayCellPrepared" >
            <FastNavProperties DisplayMode="Inline" />
        </dx:ASPxCalendar>
    </div>
    <dx:ASPxHint ID="ASPxHint" runat="server"></dx:ASPxHint>
    <script>
        var calendarRect = clientCalendar.GetMainElement().getBoundingClientRect();
        ASPxClientHint.Register('[data-info]', {
            onShowing: function (s, e) {
                var parts = e.targetElement.getAttribute("data-info").split("|");
                return {
                    title: parts[0],
                    content: parts[1]
                };
            },
            position: 'right',
            x: calendarRect.right + 6,
            y: calendarRect.top,
            triggerAction: 'click',
            showTitle: true
        });
    </script>
</asp:Content>
