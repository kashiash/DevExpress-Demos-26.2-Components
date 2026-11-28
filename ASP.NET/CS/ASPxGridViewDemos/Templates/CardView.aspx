<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Templates_CardView" Codebehind="CardView.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .templateTable
        {
            border-collapse: collapse;
            width: 100%;
        }
        .templateTable td
        {
            border: solid 1px #C2D4DA;
            padding: 6px;
        }
        .templateTable td.value
        {
            font-weight: bold;            
        }
        .imageCell 
        {
            width: 160px;
        }
        .dxTheme-Office365Dark .templateTable td {
            border-color: black;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="chkShowHeaders" Checked="true" Text="Show Headers"
                AutoPostBack="true" OnCheckedChanged="chkShowHeaders_CheckedChanged" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="EmployeesDataSource"
        KeyFieldName="EmployeeID" Width="100%" EnableRowsCache="false">
        <Columns>
            <dx:GridViewDataColumn FieldName="FirstName" />
            <dx:GridViewDataColumn FieldName="LastName" />
            <dx:GridViewDataColumn FieldName="BirthDate" />
            <dx:GridViewDataColumn FieldName="Title" />
            <dx:GridViewDataColumn FieldName="HireDate" />
        </Columns>
        <SettingsPager PageSize="5" />
        <Templates>
            <DataRow>
                <div style="padding: 5px">
                    <table class="templateTable">
                        <tr>
                            <td class="imageCell" rowspan="4">
                                <dx:ASPxBinaryImage ID="ASPxBinaryImage1" runat="server" Value='<%# Eval("Photo") %>' />
                            </td>
                            <td>
                                First Name
                            </td>
                            <td class="value">
                                <dx:ASPxLabel ID="lblFirstName" runat="server" Text='<%# Eval("FirstName") %>' />
                            </td>
                            <td>
                                Last Name
                            </td>
                            <td class="value">
                                <dx:ASPxLabel ID="lblLastName" runat="server" Text='<%# Eval("LastName") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Title
                            </td>
                            <td  class="value" colspan="3">
                                <dx:ASPxLabel ID="lblTitle" runat="server" Text='<%# Eval("Title") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td>
                                Birth Date
                            </td>
                            <td class="value">
                                <dx:ASPxLabel ID="lblBirthDate" runat="server" Text='<%# Eval("BirthDate", "{0:d}") %>' />
                            </td>
                            <td>
                                Hire Date
                            </td>
                            <td class="value">
                                <dx:ASPxLabel ID="lblHireDate" runat="server" Text='<%# Eval("HireDate", "{0:d}") %>' />
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4" style="vertical-align: top;">
                                <dx:ASPxLabel ID="lblNotes" runat="server" Text='<%# Eval("Notes") %>' />
                            </td>
                        </tr>
                    </table>
                </div>
            </DataRow>
        </Templates>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
