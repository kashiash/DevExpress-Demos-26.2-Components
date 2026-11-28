<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.MailMerge_MailMerge" Codebehind="MailMerge.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
            <div class="BottomMargin">
                <dx:ASPxLabel ID="lblChosen" runat="server" Text="Choose mail merge mode:"/>
            </div>
            <dx:ASPxRadioButtonList ID="rblMailMergeMode" runat="server" AutoPostBack="true" RepeatDirection="Vertical" RepeatLayout="Table" Border-BorderStyle="None">
                <Items>
                    <dx:ListEditItem Text="Single Sheet (merged ranges for all data source records are inserted one after another into a single worksheet)" Value="OneWorksheet" Selected="true" />
                    <dx:ListEditItem Text="Multiple Sheets (the merged range for each data source record is inserted into a separate worksheet in a single workbook)" Value="Worksheets" />
                </Items>
            </dx:ASPxRadioButtonList>
        </div>
</asp:Content>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxSpreadsheet ID="Spreadsheet" runat="server" Width="100%" Height="740px" ActiveTabIndex="0" ShowConfirmOnLosingChanges="false">
    </dx:ASPxSpreadsheet>
</asp:Content>
