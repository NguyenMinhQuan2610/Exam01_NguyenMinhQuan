using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Exam_HoTen.Models;

namespace Exam_HoTen
{
    public partial class ThemTour : System.Web.UI.Page
    {
        TourDAO tourDAO = new TourDAO();
        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void btnThem_Click(object sender, EventArgs e)
        {
            try
            {
                int mdd = int.Parse(ddlDiaDiem.SelectedValue);
                string tentour = txtTenTour.Text;
                string chuongtrinh = txtChuongTrinh.Text;
                int dongia = int.Parse(txtDonGia.Text);
                int songay = int.Parse(txtSoNgay.Text);

                string hinh = fulHinh.FileName;
                string path = Server.MapPath("~/Hinh_Tour") + "/" + fulHinh.FileName;
                fulHinh.SaveAs(path);

                Tour tour = new Tour
                {
                    MDD = mdd,
                    TenTour = tentour,
                    ChuongTrinh = chuongtrinh,
                    Dongia = dongia,
                    SoNgay = songay,
                    Hinh = hinh
                };

                tourDAO.Insert(tour);
                string script = "alert('Thêm Tour thành công!'); window.location='QTTour.aspx';";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Thêm Tour thất bại!');</script>");
            }
        }
    }
}