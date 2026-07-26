using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace GreenThreads.WebForms
{
    public partial class Payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void submitPayment_Click(object sender, EventArgs e)
        { 
            // Show SweetAlert and redirect to Buy.aspx after dismissal
            string script = @"
        Swal.fire({
            title: 'Order Placed!',
            text: 'You have successfully placed your order.',
            icon: 'success',
            confirmButtonText: 'OK'
        }).then((result) => {
            if (result.isConfirmed) {
                window.location.href = 'Buy.aspx';
            }
        });
    ";

            ScriptManager.RegisterStartupScript(this, GetType(), "OrderPlacedAlert", script, true);

            // Clear the text boxes
            cardHolder.Text = string.Empty;
            cardNumber.Text = string.Empty;
            cvv.Text = string.Empty;
            expiryDate.Text = string.Empty;
        }
    }
}