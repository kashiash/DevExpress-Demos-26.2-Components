<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.NavBar_ServerSide" Codebehind="ServerSide.aspx.cs" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style>
        .custom-nav-bar {
            padding: 0;
            width: 100%;
            margin-bottom: 10px;
            max-width: 350px;
        }
    </style>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ddlItems" runat="server" AutoPostBack="True" Caption="Choose item:" OnSelectedIndexChanged="ddlItems_SelectedIndexChanged" OnLoad="ddlItems_Load">
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbEnable" runat="server" AutoPostBack="true" Checked="true" OnCheckedChanged="cbEnable_CheckedChanged" Text="Enable" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbVisible" runat="server" AutoPostBack="true" Checked="true" OnCheckedChanged="cbVisible_CheckedChanged" Text="Visible" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="cbSelect" runat="server" AutoPostBack="true" Checked="true" OnCheckedChanged="cbSelect_CheckedChanged" Text="Expanded" />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxNavBar ID="ASPxNavBar1" runat="server" CssClass="custom-nav-bar" OnItemClick="ASPxNavBar1_ItemClick"
        Width="100%" OnHeaderClick="ASPxNavBar1_HeaderClick" AutoPostBack="True" AllowSelectItem="True"
        OnExpandedChanged="ASPxNavBar1_ExpandedChanged" OnExpandedChanging="ASPxNavBar1_ExpandedChanging">
        <GroupHeaderStyle HorizontalAlign="Left" />
        <ItemStyle HorizontalAlign="Left" />
        <Groups>
            <dx:NavBarGroup Name="developers" Text="Developers">
                <Items>
                    <dx:NavBarItem Name="kevin" Text="Kevin" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="john" Text="John" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="barry" Text="Barry" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="jane" Text="Jane" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="bob" Text="Bob" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
            <dx:NavBarGroup Name="support" Text="Support Engineers">
                <Items>
                    <dx:NavBarItem Name="harry" Text="Harry" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Name="steven" Text="Steven" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
            <dx:NavBarGroup Text="Technical Writers" Name="writers">
                <Items>
                    <dx:NavBarItem Text="Jeff" Name="jeff" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Text="Jerry" Name="jerry" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                    <dx:NavBarItem Text="Bill" Name="bill" Selected="True" Image-Url="~/NavBar/Images/online.png">
                    </dx:NavBarItem>
                </Items>
            </dx:NavBarGroup>
        </Groups>
    </dx:ASPxNavBar>
    <dx:ServerEventMonitor ID="EventMonitor" runat="server" EventNames="ItemClick HeaderClick ExpandedChanging ExpandedChanged" EventLogWidth="540" />
</asp:Content>
