<%@ Page Title="" Language="C#" MasterPageFile="~/Layouts/Document.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Apps_Documents_SpreadSheet" EnableViewState="false" Codebehind="SpreadSheet.aspx.cs" %>
<%@ MasterType TypeName="DevExpress.Web.Demos.Layout_Document" %>
<asp:Content ID="Content4" ContentPlaceHolderID="DocumentContentPlaceholder" runat="Server">
    <dx:ASPxSpreadSheet ID="spreadSheet" runat="server" Width="100%" Height="100%" ClientInstanceName="spreadSheet" OnSaving="spreadSheet_Saving">
        <Settings>
            <Behavior CreateNew="Hidden" Open="Hidden" SaveAs="Hidden" SwitchViewModes="Hidden"></Behavior>
        </Settings>
    </dx:ASPxSpreadSheet>
</asp:Content>
