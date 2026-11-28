<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Shared_CreateDatabaseControl" Codebehind="CreateDatabaseControl.ascx.cs" %>
<asp:PlaceHolder runat="server" ID="Message">
    <div class="alert alert-info" role="alert">
        <span class="message">This demo requires a large database. To create a sample database, click the Create Database button below. This may take a few minutes.</span>
        <br /><br />
        <dx:BootstrapButton runat="server" ID="CreateButton" Text="Create Database" AutoPostBack="false">
            <ClientSideEvents Click="function(s, e) { dxbsDemo.dbCreator.onCreateDbButtonClick(s, e); }" />
        </dx:BootstrapButton>
        <dx:BootstrapProgressBar runat="server" ID="ProgressBar" ClientInstanceName="progressBar" ClientVisible="false">
            <SettingsBootstrap Striped="true" Animated="true" />
        </dx:BootstrapProgressBar>
    </div>
</asp:PlaceHolder>
<dx:ASPxCallback runat="server" ID="Callback" ClientInstanceName="createDbCallback" OnCallback="Callback_Callback">
    <ClientSideEvents CallbackComplete="function(s, e) { dxbsDemo.dbCreator.onCallbackComplete(s, e); }" CallbackError="function(s, e) { dxbsDemo.dbCreator.onCallbackError(s, e); }" />
</dx:ASPxCallback>
