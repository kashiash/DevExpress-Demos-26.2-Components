<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.RichEditDemoExportToPDF" Codebehind="ExportToPDF.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxRichEdit ID="DemoRichEdit" runat="server" Width="100%" Height="600px"
        ActiveTabIndex="0" ShowConfirmOnLosingChanges="false" OnPreRender="DemoRichEdit_PreRender">
    </dx:ASPxRichEdit>
</asp:Content>
<asp:Content ID="ControlOptions" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxButton ID="ExportButton" runat="server" Text="Export to PDF" OnClick="ExportButton_Click">
                <image iconid="export_exporttopdf_32x32" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
