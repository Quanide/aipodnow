<style type="text/css">
	.ty-wallet-my_wallet{
		margin-left: 35%;
		border: 1px solid grey;
		display: table;
		padding: 30px;
	}
	.add-bank{
	background-color: #2ecc71;
	}
	.test_button_blick:hover {
	background-color: #ff6a38;
    }
.spn-error{
	display: inline-block;
	width: 100%;
	color: #b94a48;
}

</style>
<div class="ty-wallet-my_wallet">


<strong style="font-size:20px;">{__("add_bank_detail")}</strong>
<br>

	{if $banks}
		{$url = "wallet_system.update_bank"}
	{else}
		{$url = "wallet_system.add_bank"}
	{/if}

	<form action="{$url|fn_url}" method="post" name="my_wallet_add_bank" id="form-add-bank">
		
	{if $banks}
		<input type="hidden" name="id" value="{$banks.id}" >
	{/if}

		<br>
		<div>
	    	<label class="cm-required ty-control-group__title" for="ifsc-code">{__("enter_ifsc_code")}</label>
	    	<input type="text" name="ifsc_code" id="ifsc-code" class="ty-input-text" value="{if $banks}{$banks.ifsc_code}{/if}" >
		</div>
		<br>

		<div>
        	<label class="cm-required ty-control-group__title" for="account-number">{__("enter_account_number")}</label>
	    	<input type="text" name="account_number" id="account-number" class="ty-input-text" value="{if $banks}{$banks.account_number}{/if}" >
		</div><br>

		<div>
        	<label class="cm-required ty-control-group__title" for="holder-name">{__("enter_account_holder_name")}</label>
	    	<input type="text" name="holder_name" id="holder-name" class="ty-input-text" value="{if $banks}{$banks.holder_name}{/if}" >
		</div><br>

		<div>
        	<label class="cm-required ty-control-group__title" for="bank-name">{__("enter_bank_name")}</label>
	    	<input type="text" name="bank_name" id="bank-name" class="ty-input-text" value="{if $banks}{$banks.bank_name}{/if}" >
		</div><br>


	    <div style="text-align:center;">
		{if $banks}
			{include file="buttons/button.tpl" but_text=__("update_bank") but_name="bank_submit" but_meta="add-bank"}
		{else}
	        {include file="buttons/button.tpl" but_text=__("add_bank") but_name="bank_submit" but_meta="add-bank"}
		{/if}
	    </div>
	</form><br>
    
</div>

{capture name="mainbox_title"}{__("my_wallet")}{/capture}
	


<script>

const isString = str => /^[+0-9A-Za-z ]+$/gi.test(str);

	document.querySelector(`[id^="form-add-bank"]`).addEventListener('submit', function(evt){
	var error = false;


	var elm_ifsc_code =  document.getElementById('ifsc-code');
		value_ifsc_code = elm_ifsc_code.value;

	if(value_ifsc_code == '' || value_ifsc_code[0] == ' '){
		error = true;
		
		err_ifsc_code = document.getElementsByClassName('err_ifsc_code');

		if(value_ifsc_code == ''){
			if(err_ifsc_code.length > 0){
				err_ifsc_code[0].style.display = 'none';
			}
		}else{
			if(err_ifsc_code.length < 1){
				let span = document.createElement("span");
				span.className = 'err_ifsc_code spn-error';
				let spantext = document.createTextNode('{__("please_enter_the_valid_data")}');
				span.appendChild(spantext);

				var parent = elm_ifsc_code.parentElement;
				parent.appendChild(span);
			}else{
				err_ifsc_code[0].innerHTML = '{__("please_enter_the_valid_data")}'; 
				err_ifsc_code[0].style.display = 'inline-block'; 
			}
		}
	}else{
		err_ifsc_code = document.getElementsByClassName('err_ifsc_code');
		if(err_ifsc_code.length > 0){
			err_ifsc_code[0].style.display = 'none';
		}
	}



	var elm_account_number =  document.getElementById('account-number');
		value_account_number = elm_account_number.value;

	if(value_account_number == '' || value_account_number[0] == ' '){
		error = true;
		
		err_account_number = document.getElementsByClassName('err_account_number');

		if(value_account_number == ''){
			if(err_account_number.length > 0){
				err_account_number[0].style.display = 'none';
			}
		}else{

			if(err_account_number.length < 1){
				let span = document.createElement("span");
				span.className = 'err_account_number spn-error';
				let spantext = document.createTextNode('{__("please_enter_the_valid_data")}');
				span.appendChild(spantext);

				var parent = elm_account_number.parentElement;
				parent.appendChild(span);
			}else{
				err_account_number[0].innerHTML = '{__("please_enter_the_valid_data")}'; 
				err_account_number[0].style.display = 'inline-block'; 
			}
		}
	}else{
		err_account_number = document.getElementsByClassName('err_account_number');
		if(err_account_number.length > 0){
			err_account_number[0].style.display = 'none';
		}
	}



	var elm_holder_name =  document.getElementById('holder-name');
		value_holder_name = elm_holder_name.value;

	if(value_holder_name == '' || value_holder_name[0] == ' '){
		error = true;
		
		err_holder_name = document.getElementsByClassName('err_holder_name');

		if(value_holder_name == ''){
			if(err_holder_name.length > 0){
				err_holder_name[0].style.display = 'none';
			}
		}else{

			if(err_holder_name.length < 1){
				let span = document.createElement("span");
				span.className = 'err_holder_name spn-error';
				let spantext = document.createTextNode('{__("please_enter_the_valid_data")}');
				span.appendChild(spantext);

				var parent = elm_holder_name.parentElement;
				parent.appendChild(span);
			}else{
				err_holder_name[0].innerHTML = '{__("please_enter_the_valid_data")}'; 
				err_holder_name[0].style.display = 'inline-block'; 
			}
		}
	}else{
		err_holder_name = document.getElementsByClassName('err_holder_name');
		if(err_holder_name.length > 0){
			err_holder_name[0].style.display = 'none';
		}
	}


	var elm_bank_name =  document.getElementById('bank-name');
		value_bank_name = elm_bank_name.value;

	if(value_bank_name == '' || value_bank_name[0] == ' '){
		error = true;
		
		err_bank_name = document.getElementsByClassName('err_bank_name');

		if(value_bank_name == ''){
			if(err_bank_name.length > 0){
				err_bank_name[0].style.display = 'none';
			}
		}else{

			if(err_bank_name.length < 1){
				let span = document.createElement("span");
				span.className = 'err_bank_name spn-error';
				let spantext = document.createTextNode('{__("please_enter_the_valid_data")}');
				span.appendChild(spantext);

				var parent = elm_bank_name.parentElement;
				parent.appendChild(span);
			}else{
				err_bank_name[0].innerHTML = '{__("please_enter_the_valid_data")}'; 
				err_bank_name[0].style.display = 'inline-block'; 
			}
		}

	}else{
		err_bank_name = document.getElementsByClassName('err_bank_name');
		if(err_bank_name.length > 0){
			err_bank_name[0].style.display = 'none';
		}
	}


	if(error){
        evt.preventDefault();
    }else{
        document.querySelector(`[id^="form-add-bank"]`).submit();
    }

});

</script>