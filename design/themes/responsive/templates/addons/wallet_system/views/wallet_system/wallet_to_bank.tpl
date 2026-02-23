<style type="text/css">
	.ty-wallet-my_wallet {
		margin-left: 30%;
		border: 1px solid grey;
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
</style>

<div class="ty-wallet-my_wallet">


<strong style="font-size:20px;">{__("transfer_wallet_to_bank")}</strong>
<br>
	<form action="{"wallet_system.wallet_to_bank"|fn_url}" method="post" name="my_wallet_add_bank">
		<br><br>
		{$bank_index = 0}
		{foreach $banks as $bank}

	    <label class="ty-control-group_radio" for="bank-{$bank.id}">
		<input type="radio" name="bank_id" id="bank-{$bank.id}" class="ty-input-text" value="{$bank.id}" {if $bank_index == 0}checked{/if} >
			<div class="bank-detail">
				<p>Bank Name : <span>{$bank.bank_name}</span></p>
				<p>Account No : <span>{$bank.account_number}</span></p>
				<p>IFSC Code : <span>{$bank.ifsc_code}</span></p>				
			</div>
		</label>

		{$bank_index = $bank_index+1}
		{/foreach}

		<label class="cm-required cm-integer ty-control-group__title" for="transfer-amount">{__("transfer_amount")}</label>
	    <input type="text" name="transfer_amount" id="transfer-amount" class="cm-value-integer ty-input-text" value="" ><br><br>


	    <div style="text-align:center;">
	        {include file="buttons/button.tpl" but_text=__("transfer_to_bank") but_name="wallet_to_bank" but_meta="add-bank"}
	    </div>
	</form><br>
    
</div>

{capture name="mainbox_title"}{__("my_wallet")}{/capture}