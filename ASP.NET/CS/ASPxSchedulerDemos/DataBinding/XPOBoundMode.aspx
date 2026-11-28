<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DataBinding_XPOBoundMode" Codebehind="XPOBoundMode.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" OnAppointmentRowInserted="ASPxScheduler1_AppointmentRowInserted"  ActiveViewType="WorkWeek">
        <Views>
            <FullWeekView Enabled="true"/>
            <WeekView Enabled="false"/>
        </Views>
        <Storage EnableReminders="false"/>
    </dx:ASPxScheduler>
    <dx:XpoDataSource ID="appointmentDataSource" runat="server" TypeName="DevExpress.Web.Demos.XPOData.Task"/>
    <dx:XpoDataSource ID="resourceDataSource" runat="server" TypeName="DevExpress.Web.Demos.XPOData.Employee" />
</asp:Content>
