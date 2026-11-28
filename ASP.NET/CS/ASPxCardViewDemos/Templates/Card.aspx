<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Templates_Card" Codebehind="Card.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="Server">
    <link href="../Templates/CSS/Card.css" rel="Stylesheet" type="text/css" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <span style="line-height: 40px;">Move the mouse pointer over cards to see the detail information.</span>
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="EmployeesDataSource" EnableCardsCache="false">
        <SettingsPager SettingsTableLayout-RowsPerPage="2" EnableAdaptivity="true" />
        <Columns>
            <dx:CardViewBinaryImageColumn FieldName="Photo">
                <PropertiesBinaryImage ImageWidth="150px" ImageHeight="150px" />
            </dx:CardViewBinaryImageColumn>
            <dx:CardViewColumn FieldName="FirstName" />
            <dx:CardViewColumn FieldName="LastName" />
            <dx:CardViewColumn FieldName="FullName" UnboundType="String" UnboundExpression="[FirstName] + '&nbsp;' + [LastName]" />
            <dx:CardViewColumn FieldName="Title" />
            <dx:CardViewColumn FieldName="Country" />
            <dx:CardViewColumn FieldName="City" />
            <dx:CardViewColumn FieldName="Location" UnboundType="String" UnboundExpression="[Country] + '&nbsp;' + [City]" />
            <dx:CardViewColumn FieldName="Address" />
        </Columns>
        <Templates>
            <Card>
                <dx:ASPxBinaryImage ID="Photo" runat="server" Value='<%# Eval("Photo") %>' />
                <div class="info">
                    <p><dx:ASPxLabel runat="server" Text='<%# Eval("FullName") %>' /></p>
                    <dx:ASPxLabel runat="server" Text='<%# Eval("Title") %>' />
                    <div class="address">
                        <dx:ASPxLabel runat="server" Text='<%# Eval("Location") %>' />
                        <br />
                        <dx:ASPxLabel runat="server" Text='<%# Eval("Address") %>' />
                    </div>
                </div>
            </Card>
        </Templates>
        <Styles>
            <Card CssClass="card" />
        </Styles>
    </dx:ASPxCardView>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
