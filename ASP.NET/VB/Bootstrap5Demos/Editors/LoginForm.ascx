<%@ Control Language="vb" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_Login" Codebehind="LoginForm.ascx.vb" %>
<div class="form-group">
    <dx:BootstrapTextBox ID="UsernameTextBox" NullText="Username" runat="server">
        <ValidationSettings ValidationGroup="Validation">
            <RequiredField IsRequired="true" ErrorText="Username is required" />
        </ValidationSettings>
    </dx:BootstrapTextBox>
</div>
<div class="form-group">
    <dx:BootstrapTextBox ID="PasswordTextBox" NullText="Password" Password="true" runat="server">
        <ValidationSettings ValidationGroup="Validation">
            <RequiredField IsRequired="true" ErrorText="Password is required" />
        </ValidationSettings>
    </dx:BootstrapTextBox>
</div>
<div class="form-group">
    <dx:BootstrapButton ID="LoginButton" runat="server" Text="Login" AutoPostBack="true" ValidationGroup="Validation">
        <SettingsBootstrap RenderOption="Primary" />
        <CssClasses Control="form-control" />
    </dx:BootstrapButton>
</div>
<%
If ShowRegistrationLink Then
%>
    <div class="text-center">
        <span class="text-muted">Do not have an account?</span><br />
        <dx:BootstrapButton ID="RegisterButton" runat="server" Text="Create an account" PostBackUrl="?ShowLogin=false">
            <SettingsBootstrap RenderOption="Link" />
        </dx:BootstrapButton>
    </div>
<%
End If
%>