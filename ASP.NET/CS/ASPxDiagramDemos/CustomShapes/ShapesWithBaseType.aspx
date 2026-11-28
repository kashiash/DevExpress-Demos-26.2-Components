<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/Site.master" Inherits="DevExpress.Web.Demos.CustomShapes_ShapesWithBaseType" Codebehind="ShapesWithBaseType.aspx.cs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxDiagram ID="Diagram" runat="server" Width="100%" Height="600px">
        <SettingsToolbox>
            <Groups>
                <dx:DiagramToolboxGroup Category="Custom" CustomCategoryName="CategoryEmployees" Title="Employees"  DisplayMode="Texts"/>
            </Groups>
        </SettingsToolbox>
        <SettingsContextToolbox DisplayMode="Texts" />
    </dx:ASPxDiagram>
</asp:Content>
