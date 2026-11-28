<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.DefaultDataSources" Codebehind="DefaultDataSources.ascx.vb" %>
<asp:ObjectDataSource ID="temporaryAppointmentDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.SchedulerCustomEvent" 
    TypeName="DevExpress.Web.Demos.Bootstrap.SchedulerCustomEventDataSource" 
    DeleteMethod="DeleteMethodHandler" SelectMethod="SelectMethodHandler" InsertMethod="InsertMethodHandler" 
    OnObjectCreated="temporaryAppointmentDataSource_ObjectCreated" UpdateMethod="UpdateMethodHandler">
</asp:ObjectDataSource>
<asp:ObjectDataSource ID="temporaryResourceDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.SchedulerCustomResource" 
    TypeName="DevExpress.Web.Demos.Bootstrap.SchedulerCustomResourceDataSource" 
    DeleteMethod="DeleteMethodHandler" SelectMethod="SelectMethodHandler" InsertMethod="InsertMethodHandler" 
    OnObjectCreated="temporaryResourceDataSource_ObjectCreated" UpdateMethod="UpdateMethodHandler">
</asp:ObjectDataSource>