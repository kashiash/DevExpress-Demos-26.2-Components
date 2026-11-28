<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_Overview" Codebehind="Default.aspx.cs" %>
<%@ Register Src="~/Editors/RegisterForm.ascx" TagPrefix="demo" TagName="RegisterForm" %>
<%@ Register Src="~/Editors/LoginForm.ascx" TagPrefix="demo" TagName="LoginForm" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server" ID="Overview">
        <div class="card overview-form">
            <asp:MultiView runat="server" ID="MultiView" ActiveViewIndex="0">
                <asp:View runat="server">
                    <div class="card-header text-center">
                        <h3>Register to DevExpress</h3>
                        <p class="text-muted">Create a new account to see it in action</p>
                    </div>
                    <div class="card-body">
                        <demo:RegisterForm runat="server" ID="RegisterForm" />
                    </div>
                </asp:View>
                <asp:View runat="server">
                    <div class="card-header text-center">
                        <h3>Welcome to DevExpress</h3>
                        <p class="text-muted">Log in to see it in action</p>
                    </div>
                    <div class="card-body">
                        <demo:LoginForm runat="server" ID="LoginForm" ShowRegistrationLink="true" />
                    </div>
                </asp:View>
            </asp:MultiView>
        </div>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
