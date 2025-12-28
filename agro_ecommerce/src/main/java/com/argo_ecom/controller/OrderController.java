package com.argo_ecom.controller;

import java.security.Principal;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.client.RestTemplate;

import com.argo_ecom.entity.Cart;
import com.argo_ecom.entity.OrderDetail;
import com.argo_ecom.entity.OrderProduct;
import com.argo_ecom.entity.PaymentModel;
import com.argo_ecom.entity.UserDetail;
import com.argo_ecom.service.AgroEmailService;
import com.argo_ecom.service.CartService;
import com.argo_ecom.service.KhaltiVerificationService;
import com.argo_ecom.service.OrderDetailService;
import com.argo_ecom.service.PaymentSecurityService;
import com.argo_ecom.service.UserDetailService;

@Controller
public class OrderController {
	@Autowired
	private UserDetailService userDetailService;

	@Autowired
	private CartService cartService;

	@Autowired
	private OrderDetailService orderDetailService;

	@Autowired
	private PaymentSecurityService paymentSecurityService;

	@Autowired
	private AgroEmailService agroEmailService;
	
	@Autowired
	private KhaltiVerificationService khaltiVerificationService;

	
	
	@GetMapping("user/pay/cod")
	public String addCodOrder(Model model, Principal p) {

		UserDetail user = userDetailService.getUserByUsername(p.getName());
		List<Cart> cartList = cartService.getUserCart(user);

		model.addAttribute("cart_list", cartList);
		model.addAttribute("pdc", 100);

		return "cod";

	}

	@GetMapping("user/pay/esewa")
	public String addEsewaOrder(Model model, Principal p) {
		List<Cart> cartList = cartService.getUserCart(userDetailService.getUserByUsername(p.getName()));
		double amount = 0;
		for (Cart cartItem : cartList) {
			amount += (cartItem.getProduct().getPerUnitPrice() - cartItem.getProduct().getDiscount())
					* cartItem.getQuantity();
		}
		PaymentModel payment = new PaymentModel();
		payment.setAmount(amount);
		payment.setTaxAmount(amount * 0.13);
		payment.setPsc(100);
		payment.setPdc(100);
		payment.setTotalAmount(amount * 1.13 + 100 + 100);
		String uuid = "AGRO-" + (UUID.randomUUID().toString());
		payment.setTransactionUUID(uuid);
		payment.setProductCode("EPAYTEST");
		payment.setSuccessURL("http://localhost:9090/user/esewa/success/" + uuid);
		payment.setFailureURL("http://localhost:9090/user/esewa/failure/" + uuid);
		payment.setSignedFieldNames("total_amount,transaction_uuid,product_code");
		String secret_message = "total_amount=" + payment.getTotalAmount() + ",transaction_uuid="
				+ payment.getTransactionUUID() + ",product_code=" + payment.getProductCode();
		// encode a secret message and sent it to the form to be send to esewa
		payment.setSignature(paymentSecurityService.encodeMessage(secret_message, "8gBm/:&EnhH.1/q"));
		model.addAttribute("payment", payment);
		return "esewa_payment";

	}

	@GetMapping("user/order/save")
	public String saveOrder(Principal p) { // we now convert cart items into order product
		UserDetail user = userDetailService.getUserByUsername(p.getName());
		List<Cart> cartList = cartService.getUserCart(user);
		List<OrderProduct> orderedProducts = new ArrayList<OrderProduct>();
		OrderDetail orderDetail = new OrderDetail();
		double totalAmount = 0;
		for (Cart cartItem : cartList) {

			OrderProduct orderProduct = new OrderProduct();
			orderProduct.setProduct(cartItem.getProduct());
			orderProduct.setQuantity(cartItem.getQuantity());
			orderProduct.setOrderDetail(orderDetail);
			orderedProducts.add(orderProduct);
			totalAmount += (cartItem.getProduct().getPerUnitPrice()
					- cartItem.getProduct().getDiscount() * cartItem.getQuantity());

		}

		orderDetail.setOrderedProducts(orderedProducts);
		orderDetail.setDeliveryCharge(100);
		orderDetail.setBillAmount(totalAmount);
		orderDetail.setDeliveryDays(5);
		orderDetail.setOrderDate(LocalDate.now());
		orderDetail.setPaymentMode("COD");
		orderDetail.setStatus("PENDING");
		orderDetail.setServiceCharge(0);
		orderDetail.setSalesAmount(totalAmount);
		orderDetail.setUserDetail(user);

		// save user's order
		orderDetailService.saveOrder(orderDetail);

		// remove user cart items
		cartService.deleteUserCart(user);

		return "redirect:/user/order/show";

	}

	@GetMapping("/user/order/show")
	public String showUsersOrders(Model model, Principal p) {

		UserDetail user = userDetailService.getUserByUsername(p.getName());
		List<OrderDetail> orderList = orderDetailService.getUsersOrders(user);
		model.addAttribute("order_list", orderList);
		return "order";

	}

	@GetMapping("/admin/order/show")
	public String showAllOrders(Model model, Principal p) {

		List<OrderDetail> orderList = orderDetailService.getAllOrders();
		model.addAttribute("order_list", orderList);
		return "admin/orders";

	}

	@GetMapping("/admin/order/update/{id}")
	public String updateOrder(@PathVariable int id, @RequestParam String status) {

		OrderDetail order = orderDetailService.getOrderById(id);
		if (!order.getStatus().equals(status)) { // if status changes
			// send mail to customer
			String message = String.format(
					"Dear %s,\n\r We are pleased to inform that your order in %s "
							+ "Your order will be delivered with in %s. \n\r"
							+ "Thank you\n\rAgro Nepal PVT.LTD.\n\rBest Regards\n\r",
					order.getUserDetail().getLastName(), order.getStatus(), status,
					order.getOrderDate().plusDays(order.getDeliveryDays()));

			String to = order.getUserDetail().getEmail();
			String subject = String.format("Order changes status %s to %s.", order.getStatus(), status);

			agroEmailService.SendEmailMessage(message, to, subject);

		} else {
			return "redirect:/admin/order/show?mail_not_send";
		}
		order.setStatus(status);
		orderDetailService.updateOrder(order);
		return "redirect:/admin/order/show";

	}

	@GetMapping("/user/esewa/success/{uuid}")
	public String saveEsewaOrder(@PathVariable String uuid, Principal p) {
		UserDetail user = userDetailService.getUserByUsername(p.getName());
		List<Cart> cartList = cartService.getUserCart(user);
		List<OrderProduct> orderedProducts = new ArrayList<OrderProduct>();
		OrderDetail orderDetail = new OrderDetail();
		double totalAmount = 0;
		for (Cart cartItem : cartList) {
			OrderProduct orderProduct = new OrderProduct();
			orderProduct.setProduct(cartItem.getProduct());
			orderProduct.setQuantity(cartItem.getQuantity());
			orderProduct.setOrderDetail(orderDetail);
			orderedProducts.add(orderProduct);
			totalAmount += (cartItem.getProduct().getPerUnitPrice() - cartItem.getProduct().getDiscount())
					* cartItem.getQuantity();
		}
		orderDetail.setOrderedProducts(orderedProducts);
		orderDetail.setDeliveryCharge(100);
		orderDetail.setBillAmount(totalAmount);
		orderDetail.setDeliveryDays(5);
		orderDetail.setOrderDate(LocalDate.now());
		orderDetail.setPaymentMode("ESEWA_transaction_id=" + uuid);
		orderDetail.setStatus("PENDING");
		orderDetail.setServiceCharge(100);
		orderDetail.setSalesAmount(totalAmount);
		orderDetail.setUserDetail(user);
		// save user's order
		orderDetailService.saveOrder(orderDetail);
		// remove user's cart items
		cartService.deleteUserCart(user);
		return "redirect:/user/order/show?esewa_order=success";
	}

	@GetMapping("user/pay/khalti")
	public String addKhaltiOrder(Model model, Principal principal) {
		UserDetail user = userDetailService.getUserByUsername(principal.getName());
		List<Cart> cartList = cartService.getUserCart(user);

		double amountInRupees = 0;
		for (Cart cartItem : cartList) {
			double discountedPrice = cartItem.getProduct().getPerUnitPrice()
					- (cartItem.getProduct().getPerUnitPrice() * cartItem.getProduct().getDiscount() / 100);
			amountInRupees += discountedPrice * cartItem.getQuantity();
		}

		// Khalti expects amount in paisa (1 Rupee = 100 paisa)
		int amountInPaisa = (int) Math.ceil(amountInRupees * 100);

		String productIdentity = "AGRO-" + UUID.randomUUID().toString();
		String productName = "Agro Product Order";

		// You can create a custom DTO like KhaltiPaymentRequest, but for now passing as
		// model attributes
		model.addAttribute("publicKey", "test_public_key_dc74b7a6efb04a7c86e2d8a441f32a2f"); // Replace with your public
																								// key
		model.addAttribute("productIdentity", productIdentity);
		model.addAttribute("productName", productName);
		model.addAttribute("amount", amountInPaisa);

		return "khalti_payment"; // Create this JSP to show Khalti Pay Button
	}
	
	@GetMapping("/user/khalti/verify")
	public String verifyKhalti(@RequestParam String token, @RequestParam int amount, Model model) {
	    boolean verified = khaltiVerificationService.verifyPayment(token, amount);

	    if (verified) {
	        // Save order logic here
	        model.addAttribute("message", "Khalti payment successful!");
	        return "payment_success";
	    } else {
	        model.addAttribute("message", "Khalti payment verification failed.");
	        return "payment_failure";
	    }
	}
	
	@PostMapping("/user/khalti/success")
	@ResponseBody
	public ResponseEntity<?> saveKhaltiOrder(@RequestParam("token") String token,
	                                         @RequestParam("amount") String amount,
	                                         Principal principal) {
	    try {
	        // 1. Verify token with Khalti server
	        String url = "https://khalti.com/api/v2/payment/verify/";
	        HttpHeaders headers = new HttpHeaders();
	        headers.setContentType(MediaType.APPLICATION_JSON);
	        headers.set("Authorization", "Key YOUR_SECRET_KEY_HERE"); // Replace with your secret key

	        Map<String, Object> payload = new HashMap<>();
	        payload.put("token", token);
	        payload.put("amount", amount);

	        HttpEntity<Map<String, Object>> entity = new HttpEntity<>(payload, headers);

	        RestTemplate restTemplate = new RestTemplate();
	        ResponseEntity<String> response = restTemplate.postForEntity(url, entity, String.class);

	        if (response.getStatusCode().is2xxSuccessful()) {
	            // 2. Proceed to save the order
	            UserDetail user = userDetailService.getUserByUsername(principal.getName());
	            List<Cart> cartList = cartService.getUserCart(user);
	            List<OrderProduct> orderedProducts = new ArrayList<>();
	            OrderDetail orderDetail = new OrderDetail();

	            double totalAmount = 0;
	            for (Cart cartItem : cartList) {
	                OrderProduct orderProduct = new OrderProduct();
	                orderProduct.setProduct(cartItem.getProduct());
	                orderProduct.setQuantity(cartItem.getQuantity());
	                orderProduct.setOrderDetail(orderDetail);
	                orderedProducts.add(orderProduct);
	                totalAmount += (cartItem.getProduct().getPerUnitPrice() - cartItem.getProduct().getDiscount()) * cartItem.getQuantity();
	            }

	            orderDetail.setOrderedProducts(orderedProducts);
	            orderDetail.setDeliveryCharge(100);
	            orderDetail.setServiceCharge(100);
	            orderDetail.setBillAmount(totalAmount);
	            orderDetail.setSalesAmount(totalAmount);
	            orderDetail.setOrderDate(LocalDate.now());
	            orderDetail.setDeliveryDays(5);
	            orderDetail.setStatus("PENDING");
	            orderDetail.setPaymentMode("KHALTI_token=" + token);
	            orderDetail.setUserDetail(user);

	            orderDetailService.saveOrder(orderDetail);
	            cartService.deleteUserCart(user);

	            return ResponseEntity.ok("Khalti payment verified and order saved.");
	        } else {
	            return ResponseEntity.status(HttpStatus.BAD_REQUEST).body("Khalti verification failed.");
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	        return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR).body("Error occurred during verification.");
	    }
	}


}
