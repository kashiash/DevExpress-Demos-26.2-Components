<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Docking_Callbacks" Codebehind="Callbacks.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="CustomHeadHolder" runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxDockPanel runat="server" ID="employeesPanel" ClientInstanceName="employeesPanel" DragElement="Window"
        PanelUID="dockPanel" OwnerZoneUID="developmentDepartmentZone" HeaderText="Employees" ShowCloseButton="false"
        Height="450px" Width="340px" LoadContentViaCallback="OnDockStateChange" OnLoad="employeesPanel_Load">
        <Styles>
            <Content>
                <Paddings PaddingLeft="17px" PaddingRight="17px" PaddingTop="13px" />
            </Content>
        </Styles>
    </dx:ASPxDockPanel>
    <div class="horizontal-center-aligned" style="max-width: 693px">
        <p>Move the dock panel between zones to see the feature in action.</p>
        <div style="float: left; padding-right: 13px; padding-bottom: 13px;">
            <dx:ASPxDockZone runat="server" ID="developmentDepartmentZone" Width="340px" ZoneUID="developmentDepartmentZone"
                Height="450px">
                <BackgroundImage ImageUrl="~/Docking/Images/Callbacks/bgDevelopmentDep.png" />
            </dx:ASPxDockZone>
        </div>
        <div style="float: left">
            <dx:ASPxDockZone runat="server" ID="designDepartmentZone" ZoneUID="designDepartmentZone" Width="340px"
                Height="450px">
                <BackgroundImage ImageUrl="~/Docking/Images/Callbacks/bgDesignDep.png" />
            </dx:ASPxDockZone>
        </div>
    </div>
</asp:Content>
