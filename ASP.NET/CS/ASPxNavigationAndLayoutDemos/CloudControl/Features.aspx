<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.CloudControl_Features" Codebehind="Features.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="RankCountComboBox" SelectedIndex="2" runat="server" AutoPostBack="true"
                Width="70px" Caption="RankCount">
                <Items>
                    <dx:ListEditItem Text="3" Value="3" />
                    <dx:ListEditItem Text="5" Value="5" />
                    <dx:ListEditItem Text="7" Value="7" />
                    <dx:ListEditItem Text="9" Value="9" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="ScalesComboBox" SelectedIndex="1" runat="server" AutoPostBack="True"
                Width="170px" Caption="Scale">
                <Items>
                    <dx:ListEditItem Text="Linear" Value="Linear" />
                    <dx:ListEditItem Text="Logarithmic" Value="Logarithmic" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="ShowValuesCheckBox" runat="server" AutoPostBack="True" Text="ShowValues"/>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCloudControl ID="CloudControl" DataSourceID="WordsDataSource" runat="server"
        NavigateUrlFormatString="javascript:void({0})" Width="100%">
    </dx:ASPxCloudControl>
    <asp:XmlDataSource ID="WordsDataSource" runat="server" DataFile="~/App_Data/CloudControlWords.xml" />
</asp:Content>
