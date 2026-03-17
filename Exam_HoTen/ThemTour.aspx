<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemTour.aspx.cs" Inherits="Exam_HoTen.ThemTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
     <h2>Trang thêm tour</h2>
     <hr />
<div class="row">
    <div class="col-md-8 offset-md-2">
        <div class="card shadow p-4">
            <div class="mb-3">
                <asp:Label runat="server" CssClass="form-label">Địa điểm</asp:Label>
                <asp:DropDownList ID="ddlDiaDiem" runat="server" DataSourceID="odsDiaDiem" 
                    DataTextField="TenDiaDiem" DataValueField="MDD" CssClass="form-select">
                </asp:DropDownList>
            </div>

            <div class="mb-3">
                <asp:Label runat="server" CssClass="form-label">Tên Tour</asp:Label>
                <asp:TextBox ID="txtTenTour" runat="server" CssClass="form-control" placeholder="Nhập tên tour"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvTenTour" runat="server" ControlToValidate="txtTenTour"
                    ErrorMessage="Tên Tour không được để trống!" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>

            <div class="mb-3">
                <asp:Label runat="server" CssClass="form-label">Chương trình</asp:Label>
                <asp:TextBox ID="txtChuongTrinh" runat="server" TextMode="MultiLine" Rows="5" 
                    CssClass="form-control" placeholder="Nhập nội dung chương trình"></asp:TextBox>
            </div>

            <div class="mb-3 row">
                <div class="col-md-6">
                    <asp:Label runat="server" CssClass="form-label">Số ngày</asp:Label>
                    <asp:TextBox ID="txtSoNgay" runat="server" CssClass="form-control" placeholder="Nhập số ngày"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvSoNgay" runat="server" ControlToValidate="txtSoNgay"
                        ErrorMessage="Số ngày không được để trống!" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvSoNgay" runat="server" ControlToValidate="txtSoNgay"
                        MinimumValue="1" MaximumValue="100" Type="Integer" ErrorMessage="Số ngày phải lớn hơn 0!"
                        CssClass="text-danger" Display="Dynamic"></asp:RangeValidator>
                </div>
                <div class="col-md-6">
                    <asp:Label runat="server" CssClass="form-label">Đơn giá</asp:Label>
                    <asp:TextBox ID="txtDonGia" runat="server" CssClass="form-control" placeholder="Nhập đơn giá"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvDonGia" runat="server" ControlToValidate="txtDonGia"
                        ErrorMessage="Đơn giá không được để trống!" CssClass="text-danger" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="rvDonGia" runat="server" ControlToValidate="txtDonGia"
                        MinimumValue="1" MaximumValue="1000000000" Type="Double" ErrorMessage="Đơn giá phải lớn hơn 0!"
                        CssClass="text-danger" Display="Dynamic"></asp:RangeValidator>
                </div>
            </div>

            <div class="mb-3">
                <asp:Label runat="server" CssClass="form-label">Hình ảnh đại diện</asp:Label>
                <asp:FileUpload ID="fulHinh" runat="server" CssClass="form-control"/>
            </div>


            <div class="text-center">
                <asp:Button ID="btnThem" runat="server" Text="Thêm Tour" OnClick="btnThem_Click" CssClass="btn btn-success px-4"/>
            </div>


            <asp:ObjectDataSource ID="odsDiaDiem" runat="server" SelectMethod="getAll" TypeName="Exam_HoTen.Models.DiaDiemDAO"></asp:ObjectDataSource>
        </div>
    </div>
</div>
     
  

</asp:Content>
