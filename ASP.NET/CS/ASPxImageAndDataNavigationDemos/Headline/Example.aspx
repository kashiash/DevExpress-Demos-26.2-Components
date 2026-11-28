<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Headline_Example" Codebehind="Example.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <asp:Repeater ID="Repeater1" runat="server" DataSourceID="XmlDataSource1" EnableViewState="false">
        <ItemTemplate>
            <dx:ASPxHeadline TailText="Details" EncodeHtml="false" ID="ASPxHeadline1" EnableViewState="false"
                runat="server" ContentText='<%# Eval("Text") %>' Date='<%# ConvertToDate(Eval("Date")) %>'
                NavigateUrl='<%# Eval("NavigateUrl") %>' HeaderText='<%# Eval("Header") %>'>
            </dx:ASPxHeadline>
            <br />
        </ItemTemplate>
    </asp:Repeater>
    <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/WebSiteNewsRSS.xml" TransformFile="~/App_Data/HeadlineRSS.xslt" />
</asp:Content>
