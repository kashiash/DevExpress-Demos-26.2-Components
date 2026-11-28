<%@ Page Language="vb" AutoEventWireup="true" MasterPageFile="~/Site.master"
    Inherits="DevExpress.Web.Demos.DataView_EnableCallback" CodeBehind="CustomCallback.aspx.vb" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cbSortField" runat="server" ClientInstanceName="cbSortField" SelectedIndex="0" Width="90px" Caption="Sort by">
                <Items>
                    <dx:ListEditItem Text="(none)" Value="" />
                    <dx:ListEditItem Text="Model" Value="Model" />
                    <dx:ListEditItem Text="Price" Value="Price" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s, e) { dvHeadphones.PerformCallback(); }" />
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox ID="cbSortOrder" runat="server" ClientInstanceName="cbSortOrder" SelectedIndex="0" Width="120px">
                <Items>
                    <dx:ListEditItem Text="Ascending" Value="" />
                    <dx:ListEditItem Text="Descending" Value="DESC" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s, e) { if(cbSortField.GetValue() != '') dvHeadphones.PerformCallback(); }" />
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxDataView ID="dvHeadphones" runat="server" Width="100%" ClientInstanceName="dvHeadphones" Style="clear: both">
        <SettingsTableLayout ColumnCount="2" RowsPerPage="5" />
        <ItemStyle Height="50px">
            <Paddings PaddingTop="5px" PaddingBottom="5px" />
        </ItemStyle>
        <ItemTemplate>
            <table>
                <tbody>
                    <tr>
                        <td>
                            <dx:ASPxBinaryImage ID="BinaryImage" runat="server" ContentBytes='<%#DirectCast(Eval("Photo"), Byte())%>' />
                        </td>
                        <td>
                            <div style="width: 5px" class="Spacer"></div>
                        </td>
                        <td>
                            <dx:ASPxLabel ID="ModelLabel" runat="server" Text='<%#Eval("Model")%>' Font-Bold="True" CssClass='<%#SortColor("Model")%>' />
                            <br />
                            <dx:ASPxLabel ID="RatingLabel" runat="server" Text='<%#String.Format("{0:c}", Eval("Price"))%>' CssClass='<%#SortColor("Price")%>' />
                        </td>
                    </tr>
                </tbody>
            </table>
        </ItemTemplate>
    </dx:ASPxDataView>
</asp:Content>