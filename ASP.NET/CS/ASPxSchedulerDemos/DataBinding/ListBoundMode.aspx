<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DataBinding_ListBoundMode" Codebehind="ListBoundMode.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxScheduler ID="ASPxScheduler1" runat="server" ActiveViewType="WorkWeek">
        <Views>
            <FullWeekView Enabled="true"/>
            <WeekView Enabled="false"/>
        </Views>
        <Storage EnableReminders="false">
            <Appointments AutoRetrieveId="true" />               
        </Storage>
    </dx:ASPxScheduler>
    <asp:ObjectDataSource ID="appointmentDataSource" runat="server" DataObjectTypeName="CustomEvent"
        TypeName="DevExpress.Web.Demos.CustomEventDataSource" DeleteMethod="DeleteMethodHandler" SelectMethod="SelectMethodHandler"
        InsertMethod="InsertMethodHandler" UpdateMethod="UpdateMethodHandler" OnObjectCreated="appointmentsDataSource_ObjectCreated"/>
</asp:Content>
