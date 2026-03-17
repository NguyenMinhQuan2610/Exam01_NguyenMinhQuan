<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="Exam_HoTen.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">

    <h2>Trang quản trị tour</h2>
    <hr />
    <div class="row">
        <div class="col-md-6">
            <div class="form-inline">
                Tên Tour
                <asp:TextBox ID="txtTen" runat="server" CssClass="form-control"></asp:TextBox>
                <asp:Button ID="btnTraCuu" runat="server" Text="Tra cứu" CssClass="btn btn-primary" />
            </div>
        </div>
        <div class="col-md-6 text-right">
            <a href="ThemTour.aspx" class="btn btn-success">Thêm Tour mới</a>
        </div>
    </div>

    <div style="margin-top: 20px">
        <asp:GridView ID="gvTour" runat="server" AllowPaging="True" PageSize="5"
            DataSourceID="odsTour" CssClass="table table-bordered"
            AutoGenerateColumns="False" DataKeyNames="MaTour">
            <Columns>
                <asp:BoundField DataField="TenTour" HeaderText="Tên Tour" ReadOnly="true"></asp:BoundField>
                <asp:ImageField DataImageUrlField="Hinh" DataImageUrlFormatString="/Hinh_Tour/{0}"
                    ControlStyle-Width="150px" HeaderText="Hình ảnh" ReadOnly="true">
                </asp:ImageField>
                <asp:BoundField DataField="Dongia" DataFormatString="{0 : #,##0 đồng}" HeaderText="Đơn giá"></asp:BoundField>
                <asp:BoundField DataField="SoNgay" HeaderText="Số ngày"></asp:BoundField>
                <asp:CommandField ShowEditButton="true" ButtonType="Button" />
                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:Button ID="btnXoa" runat="server" Text="Xóa" CommandName="Delete"
                            OnClientClick="return confirm('Bạn có chắc chắn xóa không?')" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
            <PagerStyle HorizontalAlign="Center" />
        </asp:GridView>
    </div>

    <asp:ObjectDataSource ID="odsTour" runat="server" DataObjectTypeName="Exam_HoTen.Models.Tour"
        DeleteMethod="Delete" SelectMethod="getTheoTen" TypeName="Exam_HoTen.Models.TourDAO"
        UpdateMethod="Update">
        <SelectParameters>
            <asp:ControlParameter ControlID="txtTen" PropertyName="Text" Name="tentour" Type="String"></asp:ControlParameter>
        </SelectParameters>
    </asp:ObjectDataSource>



</asp:Content>
