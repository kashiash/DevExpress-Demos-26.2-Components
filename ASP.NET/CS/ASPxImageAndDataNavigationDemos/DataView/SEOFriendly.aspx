<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.DataViewControl_SEOFriendly" Codebehind="SEOFriendly.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxDataView ID="ASPxDataView1" runat="server" DataSourceID="EmployeesDataSource" Width="680px">
        <SettingsTableLayout ColumnCount="2" RowsPerPage="2" />
        <ItemTemplate>
            <div class="BottomMargin">
                <dx:ASPxBinaryImage ID="ASPxBinaryImage1" runat="server" Value='<%# Eval("Photo") %>' />
            </div>
            <div>
                <div class="BottomMargin">
                    <b>FirstName:</b>
                    <dx:ASPxLabel ID="FirstNameLabel" runat="server" Text='<%# Eval("FirstName") %>' />
                </div>
                <div class="BottomMargin">
                    <b>LastName:</b>
                    <dx:ASPxLabel ID="LastNameLabel" runat="server" Text='<%# Eval("LastName") %>' />
                </div>
                <div class="BottomMargin">
                    <b>Title:</b>
                    <dx:ASPxLabel ID="TitleLabel" runat="server" Text='<%# Eval("Title") %>' />
                </div>
            </div>
        </ItemTemplate>
        <PagerSettings SEOFriendly="Enabled">
            <AllButton Visible="True" />
        </PagerSettings>
    </dx:ASPxDataView>
    <ef:EntityDataSource ID="EmployeesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
