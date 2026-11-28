<%@ Page Title="" Language="C#" MasterPageFile="~/Layouts/Document.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Apps_Documents_RichEdit" EnableViewState="false" Codebehind="RichEdit.aspx.cs" %>
<%@ MasterType TypeName="DevExpress.Web.Demos.Layout_Document" %>
<asp:Content ID="Content4" ContentPlaceHolderID="DocumentContentPlaceholder" runat="Server">
    <div class="viewer-wrapper" ID="viewerWrapper" runat="server">
        <div runat="server" ID="viewer" class="viewer">
        </div>
    </div>
    <dx:ASPxRichEdit ID="richEdit" runat="server" Width="100%" Height="100%" ClientInstanceName="richEdit" OnSaving="richEdit_Saving">
        <Settings>
            <Behavior FullScreen="Hidden" CreateNew="Hidden" Open="Hidden" SaveAs="Hidden"></Behavior>
            <RangePermissions Visibility="Auto"></RangePermissions>
        </Settings>
    </dx:ASPxRichEdit>
</asp:Content>
