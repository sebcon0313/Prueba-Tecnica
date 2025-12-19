using System;

namespace WebApp
{
    public partial class Validar : System.Web.UI.Page
    {
        protected void btnValidar_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string usuario = txtUsuario.Text;
                string password = txtPassword.Text;

                // Aquí iría la validación contra base de datos o servicio
                lblMensaje.Text = "Datos enviados correctamente";
                lblMensaje.ForeColor = System.Drawing.Color.Green;
            }
        }
    }
}
