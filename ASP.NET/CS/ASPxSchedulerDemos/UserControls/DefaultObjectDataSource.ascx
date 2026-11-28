<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DefaultObjectDataSource" Codebehind="DefaultObjectDataSource.ascx.cs" %>
<asp:ObjectDataSource ID="objAppointmentDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.CustomEvent" DeleteMethod="DeleteMethodHandler" SelectMethod="SelectMethodHandler" TypeName="DevExpress.Web.Demos.CustomEventDataSource" InsertMethod="InsertMethodHandler" OnObjectCreated="appointmentsDataSource_ObjectCreated" UpdateMethod="UpdateMethodHandler">
</asp:ObjectDataSource>
