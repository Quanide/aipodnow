<style type="text/css">
	.ty-wallet-my_wallet{
		margin-left: 35%;
		border: 1px solid grey;
		display: table;
		padding: 30px;
	}
	.test_button_blick{
	background-color: #2ecc71;
	}
	.test_button_blick:hover {
	background-color: #ff6a38;
    }
</style>
<div class="ty-wallet-my_wallet">

{capture name="mainbox_title"}{__("transfer_wallet_cash")}{/capture}
<center><span><img src="images/wallet/icon.png" width="23" /></span>&nbsp;&nbsp;
<strong style="font-size:20px;">{__("total_amount")}&nbsp;&nbsp;{include file="common/price.tpl" value=$total_cash}</strong></center>
	<form action="{"wallet_system.create_transfer"|fn_url}" method="post" name="my_wallet_create_transfer" class="" onsubmit="return confirmation()" id="wallet_transfer_form">
		<br>
	    <label class="cm-required cm-email ty-control-group__title" for="this_wallet_enter_email">{__("enter_email_address")}</label>
	    <input type="text" name="wallet_transfer_system[transfer_email]" id="this_wallet_enter_email" class="ty-input-text" value="{$transfer_email}" style="width:100%">
	    <br>
	    <label class="cm-required cm-numeric ty-control-group__title" for="this_wallet_enter_amount">{__("enter_amount")}</label>
	    <input type="text" name="wallet_transfer_system[transfer_amount]" id="this_wallet_enter_amount" class="ty-input-text" value="{$transfer_amount}" style="width:100%">
	    <br>
	    <br>
	    <div style="text-align:center;">
	        {include file="buttons/button.tpl" but_text=__("transfer") but_name="wallet_transfer_submit" but_meta="test_button_blick" }
	   
	    </div>
	</form>
	<br>
	<center>
		<strong>
			<a href="?dispatch=wallet_system.my_wallet">
				<i class="fa fa-arrow-left"></i>{__("back_to_wallet")}
			</a>
		</strong>
	</center>
</div>

<script>

function confirmation() {

	var error = true;
	var elm_wallet_email = document.getElementById('this_wallet_enter_email');
	var elm_wallet_amount = document.getElementById('this_wallet_enter_amount');
	var wallet_transfer_form = document.getElementById('wallet_transfer_form');

	if(elm_wallet_email.value && elm_wallet_amount.value){
		var confirm_value = confirm("Are you sure you want to proceed?");
		if(confirm_value == true){
			error = false;
		}
	}

	if(error){
		return false;
	}else{
		wallet_transfer_form.submit();
		
	}

  }

</script>