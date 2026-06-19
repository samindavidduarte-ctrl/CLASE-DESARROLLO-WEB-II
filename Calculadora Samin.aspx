using System;
using System.Web.UI;

namespace Calculadora1
{
    public partial class Calculadora : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Código inicial si se requiere al cargar la página
        }

        protected void btnSumar_Click(object sender, EventArgs e)
        {
            if (ValidarCampos())
            {
                double n1 = Convert.ToDouble(txtNum1.Text);
                double n2 = Convert.ToDouble(txtNum2.Text);
                double resultado = n1 + n2;
                MostrarResultado("El resultado de la suma es: " + FormatearNumero(resultado), false);
            }
        }

        protected void btnRestar_Click(object sender, EventArgs e)
        {
            if (ValidarCampos())
            {
                double n1 = Convert.ToDouble(txtNum1.Text);
                double n2 = Convert.ToDouble(txtNum2.Text);
                double resultado = n1 - n2;
                MostrarResultado("El resultado de la resta es: " + FormatearNumero(resultado), false);
            }
        }

        protected void btnMultiplicar_Click(object sender, EventArgs e)
        {
            if (ValidarCampos())
            {
                double n1 = Convert.ToDouble(txtNum1.Text);
                double n2 = Convert.ToDouble(txtNum2.Text);
                double resultado = n1 * n2;
                MostrarResultado("El resultado de la multiplicación es: " + FormatearNumero(resultado), false);
            }
        }

        protected void btnDividir_Click(object sender, EventArgs e)
        {
            if (ValidarCampos())
            {
                double n1 = Convert.ToDouble(txtNum1.Text);
                double n2 = Convert.ToDouble(txtNum2.Text);

                if (n2 == 0)
                {
                    MostrarResultado("Error: No es posible dividir entre cero.", true);
                }
                else
                {
                    double resultado = n1 / n2;
                    MostrarResultado("El resultado de la división es: " + FormatearNumero(resultado), false);
                }
            }
        }

        private bool ValidarCampos()
        {
            if (string.IsNullOrEmpty(txtNum1.Text) || string.IsNullOrEmpty(txtNum2.Text))
            {
                MostrarResultado("Por favor, ingrese ambos números.", true);
                return false;
            }
            return true;
        }

        private string FormatearNumero(double numero)
        {
            // Usar cultura española para separador de miles (.) y decimal (,)
            System.Globalization.CultureInfo culturaPes = new System.Globalization.CultureInfo("es-ES");
            return numero.ToString("N2", culturaPes);
        }

        private void MostrarResultado(string mensaje, bool esError)
        {
            lblResultado.Text = mensaje;
            if (esError)
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.DarkGreen;
            }
        }

        protected void btnPorcentaje_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtNum1.Text) || string.IsNullOrEmpty(txtNum2.Text))
            {
                MostrarResultado("Por favor, ingrese ambos números para calcular el porcentaje.", true);
                return;
            }

            double n1 = Convert.ToDouble(txtNum1.Text);
            double n2 = Convert.ToDouble(txtNum2.Text);
            double resultado = (n1 * n2) / 100.0;
            MostrarResultado("El " + n2 + "% de " + FormatearNumero(n1) + " es: " + FormatearNumero(resultado), false);
        }

        protected void btnRaiz_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtNum1.Text))
            {
                MostrarResultado("Por favor, ingrese el número para calcular la raíz.", true);
                return;
            }

            double n = Convert.ToDouble(txtNum1.Text);
            if (n < 0)
            {
                MostrarResultado("Error: raíz cuadrada de número negativo.", true);
                return;
            }

            double resultado = Math.Sqrt(n);
            MostrarResultado("La raíz cuadrada de " + FormatearNumero(n) + " es: " + FormatearNumero(resultado), false);
        }

        protected void btnCuadrado_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txtNum1.Text))
            {
                MostrarResultado("Por favor, ingrese el número para calcular el cuadrado.", true);
                return;
            }

            double n = Convert.ToDouble(txtNum1.Text);
            double resultado = n * n;
            MostrarResultado("El cuadrado de " + FormatearNumero(n) + " es: " + FormatearNumero(resultado), false);
        }

        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            txtNum1.Text = string.Empty;
            txtNum2.Text = string.Empty;
            MostrarResultado("Esperando operación...", false);
        }
    }
}