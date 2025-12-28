<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Khalti Payment</title>
    <script src="https://khalti.com/static/khalti-checkout.js"></script>
</head>
<body>

    <h2>Pay with Khalti</h2>

    <button id="payment-button">Pay Now</button>

    <script>
    var config = {
    	    publicKey: "test_public_key_dc74f6d3f7174b2296e53e11efb5a7a3",
    	    productIdentity: "1234567890",
    	    productName: "Agro Product",
    	    productUrl: "http://localhost:9090/products",
    	    amount: 1000, // amount in paisa (e.g., Rs.10 = 1000 paisa)
    	    eventHandler: {
    	        onSuccess(payload) {
    	            console.log(payload);
    	            // Verify payment with your server here
    	        },
    	        onError(error) {
    	            console.error(error);
    	        },
    	        onClose() {
    	            console.log("Widget closed");
    	        }
    	    }
    	};
 
 
        var checkout = new KhaltiCheckout(config);
        document.getElementById("payment-button").onclick = function () {
            checkout.show({ amount: ${amount} });
        }
    </script>
    <script>
    var config = {
        publicKey: "test_public_key_dc74b6ca504740f9aa2248ee6614104a", // replace with yours
        productIdentity: "1234567890",
        productName: "Agro Cart Payment",
        productUrl: "http://localhost:9090/user/cart/view",
        eventHandler: {
            onSuccess(payload) {
                fetch("${cp}/user/khalti/success", {
                    method: "POST",
                    headers: {
                        "Content-Type": "application/x-www-form-urlencoded"
                    },
                    body: `token=${payload.token}&amount=${payload.amount}`
                })
                .then(res => res.text())
                .then(data => {
                    alert("Payment Successful: " + data);
                    window.location.href = "${cp}/user/order/show?khalti_order=success";
                })
                .catch(err => {
                    console.error("Khalti Payment Error:", err);
                    alert("Khalti payment verification failed.");
                });
            },
            onError(error) {
                console.log("Khalti error:", error);
                alert("Khalti payment failed.");
            },
            onClose() {
                console.log("Khalti widget is closing.");
            }
        }
    };

    var checkout = new KhaltiCheckout(config);
    var btn = document.getElementById("khalti-button");
    btn.onclick = function () {
        // Amount must be in paisa
        checkout.show({ amount: 1000 }); // Example: 1000 paisa = Rs. 10
    }
</script>
    

</body>
</html>

