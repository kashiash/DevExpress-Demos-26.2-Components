<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxCalendar_CustomDisabledDates" Codebehind="CustomDisabledDates.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .container {
            display: table;
            padding-bottom: 5px;
        }
        .rightCalendar {
            padding-top:24px;
            padding-left: 0;
        }
        @media(min-width:920px) {
            .container > * {
                display: table-cell;
                vertical-align: top;
            }
            .rightCalendar {
                padding-top:0;
                padding-left: 20px;
            }
        }
        .caption {
            vertical-align: middle;
            width: 170px;
        }
        .title {
            text-align: center;
            padding: 0px 0px 20px 0px;
        }
    </style>
    <%--start highlighted block--%>
    <script type="text/javascript">
        function onCustomDisabledDate(s, e) {
            if (e.date.getDay() == 3)
                e.isDisabled = true;
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="server">
    <div class="container horizontal-center-aligned">
        <div>
            <h3 class="title">Disabled dates are defined by custom rules</h3>
            <dx:ASPxCalendar ID="ASPxCalendar1" runat="server" OnCustomDisabledDate="ASPxCalendar1_CustomDisabledDate">
                <FastNavProperties DisplayMode="Inline" />
                <ClientSideEvents CustomDisabledDate="onCustomDisabledDate" />
            </dx:ASPxCalendar>
        </div>
        <div class="rightCalendar">
            <h3 class="title">Disabled dates are defined by a list</h3>
            <dx:ASPxCalendar ID="ASPxCalendar2" runat="server">
                <FastNavProperties DisplayMode="Inline" />
            </dx:ASPxCalendar>
        </div>
    </div>
</asp:Content>
