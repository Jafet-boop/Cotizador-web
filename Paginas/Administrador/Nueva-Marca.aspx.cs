using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PUCotizador.Paginas.Administrador
{
    public partial class Nueva_Marca : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAgregarMarca_Click(object sender, EventArgs e)
        {
            string nuevaMarca = txbMarca.Text.Trim();

            if (!string.IsNullOrEmpty(nuevaMarca))
            {
                string connectionString = ConfigurationManager.ConnectionStrings["ConectaOn"].ConnectionString;
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    try
                    {
                        connection.Open();
                        string query = "INSERT INTO Marca (Marca) VALUES (@Marca)";
                        using (SqlCommand command = new SqlCommand(query, connection))
                        {
                            command.Parameters.AddWithValue("@Marca", nuevaMarca);
                            command.ExecuteNonQuery();
                        }
                        Response.Redirect("Index.aspx");
                    }
                    catch (Exception)
                    {
                        // Handle exception
                        // You can add code here to display an error message
                    }
                }
            }
            else
            {
                // You can add code here to display a validation message indicating that the input should not be empty
            }
        }
    }
}