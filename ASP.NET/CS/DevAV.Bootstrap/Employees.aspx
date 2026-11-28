<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Employees" EnableViewState="false" Codebehind="Employees.aspx.cs" %>
<asp:Content ID="MainContent" ContentPlaceHolderID="MainContentPlaceHolder" runat="Server">
    <div id="MasterContainer" runat="server"></div>
    <div class="card">
        <div class="card-body">
            <dx:BootstrapCallbackPanel ID="DetailsCallbackPanel" runat="server" ClientInstanceName="detailsCallbackPanel" Width="100%"
                OnCallback="DetailsCallbackPanel_Callback" >
            </dx:BootstrapCallbackPanel>
        </div>
    </div>
    <div id="EditFormsContainer">
        <dx:EmployeeEditForm ID="EmployeeEditForm" runat="server" />
        <dx:TaskEditForm ID="TaskEditForm" runat="server" />
        <dx:EvaluationEditForm ID="EvaluationEditForm" runat="server" />
    </div>
</asp:Content>
