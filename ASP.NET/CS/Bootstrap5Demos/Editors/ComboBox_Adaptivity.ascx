<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_ComboBox_Adaptivity" Codebehind="ComboBox_Adaptivity.ascx.cs" %>
<%--EndHide--%>
<div class="container mt-2">
    <dx:BootstrapComboBox runat="server" ID="ComboBoxAdaptivity"
        Caption="Ticket Type" HelpText="All special offers are available on the website">
        <SettingsAdaptivity Mode="OnWindowInnerWidth" ModalDropDownCaption="Choose ticket type" />
        <Items>
            <dx:BootstrapListEditItem Text="Standard" Value="Standard" Selected="true" />
            <dx:BootstrapListEditItem Text="Business" Value="Business" />
            <dx:BootstrapListEditItem Text="Economy" Value="Economy" />
            <dx:BootstrapListEditItem Text="Special Offer" Value="SO" />
        </Items>
    </dx:BootstrapComboBox>
</div>
