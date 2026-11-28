<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Customers" Codebehind="Customers.aspx.cs" %>
<asp:Content ID="Content4" ContentPlaceHolderID="MainContentPlaceHolder" runat="Server">
    <dx:Customers_Master ID="Customers_Master" runat="server" OnLoad="Customers_Master_Load" />
    <div class="card">
        <div class="card-body">
            <dx:BootstrapCallbackPanel ID="DetailsCallbackPanel" ClientInstanceName="detailsCallbackPanel" runat="server" 
                OnCallback="DetailsCallbackPanel_Callback">
                <CssClasses Control="customers-details-panel" />
                <ContentCollection>
                    <dx:ContentControl>
                        <div runat="server" id="ImageSliderMenuContainer" class="customers-details">
                            <div>
                                <span runat="server" class="lead m-0" id="CustomerNameText"></span>
                                <dx:BootstrapMenu ID="SliderMenu" runat="server" ShowPopOutImages="True">
                                    <CssClasses Control="m-0" MenuItem="lead m-0 customers-details-menu-item" />
                                    <Items>
                                        <dx:BootstrapMenuItem Name="Root">
                                            <Items>
                                                <dx:BootstrapMenuItem Text="Stores" Name="Stores"></dx:BootstrapMenuItem>
                                                <dx:BootstrapMenuItem Text="Contacts" Name="Contacts"></dx:BootstrapMenuItem>
                                            </Items>
                                        </dx:BootstrapMenuItem>
                                    </Items>
                                    <ClientSideEvents ItemClick="DevAV.Page.SliderMenu_ItemClick" />
                                </dx:BootstrapMenu>
                            </div>
                        </div>
                    </dx:ContentControl>
                </ContentCollection>
            </dx:BootstrapCallbackPanel>
        </div>
    </div>
    <dx:RevenueAnalysisPopup ID="RevenueAnalysisPopup" runat="server" />
    <div id="EditFormsContainer">
        <dx:CustomerEmployeeEditForm ID="CustomerEmployeeEditForm" runat="server" />
    </div>
</asp:Content>
