<style type="text/css">
	.ty-wallet-my_wallet {
		
		display: table;
		padding: 30px;
		width: 40%;
	}
	.add-bank {
	background-color: #2ecc71;
	}
	.test_button_blick:hover {
	background-color: #ff6a38;
    }

	.ty-control-group_radio {
		display: block;
		padding: 10px 20px;		
		border: 1px solid #bbbbbb;
		margin-bottom: 15px;
    
	}
	.bank-detail {
		display: inline-block;
    	vertical-align: middle;
    	margin-left: 20px;
	}

	#transfer-amount {
		width: 100%;
	}

	.add_bank_link{
		display: inline-block;
		color: #2ecc71;
		margin: 5px 5px 0 0;
	}

	.remove_bank_link{
		display: inline-block;
		color: #ca1c1c;
		margin: 5px 5px 0 0;
	}

	.remove_bank_link:hover{		
		color: #ca1c1c;
		
	}
</style>

<div class="ty-wallet-my_wallet">


<strong style="font-size:20px;">{__("bank_accounts")}</strong>
<br>
	
		<br><br>
		
		{foreach $banks as $bank}

	    <label class="ty-control-group_radio" for="bank-{$bank.id}">		
			<div class="bank-detail">
				<p>Bank Name : <span>{$bank.bank_name}</span></p>
				<p>Account No : <span>{$bank.account_number}</span></p>
				<p>IFSC Code : <span>{$bank.ifsc_code}</span></p>
				<a class="add_bank_link" href="{"wallet_system.update_bank?id=`$bank.id`"|fn_url}">Edit</a>
				<a class="remove_bank_link" href="{"wallet_system.remove_bank?id=`$bank.id`"|fn_url}">Remove</a>
			</div>
		</label>

		
		{/foreach}

    
</div>

