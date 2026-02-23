
{if $product_promotion}
<div id="wallet-cashback">
    {if $product_promotion_type == 'by_percentage'}
        <strong id="offer-cashback" style="display:inline-block; margin:10px 0;  color:##000000;padding:10px 0px; font-size:16px;" data-amount="{$product_promotion_quantity}">Offer : Get an Offer of {$product_promotion}% Cashback  For {$product_promotion_quantity} Products</strong>
    {else}
        <strong id="offer-cashback" style="display:inline-block; margin:10px 0;  color:##000000;padding:10px 0px; font-size:16px;" data-amount="{$product_promotion_quantity}">Offer : Get an Offer of {include file="common/price.tpl" value=$product_promotion} Cashback  For {$product_promotion_quantity} Products</strong>
    {/if}

</div>
{elseif $product.product_promotion}
    <div id="wallet-cashback">
        {if $product.product_promotion_type == 'by_percentage'}
            <strong id="offer-cashback" style="display:inline-block; margin:10px 0;  color:##000000;padding:10px 0px; font-size:16px;" data-amount="{$product.product_promotion_quantity}">Offer : Get an Offer of {$product.product_promotion}% Cashback  For {$product.product_promotion_quantity} Products</strong>
        {else}
            <strong id="offer-cashback" style="display:inline-block; margin:10px 0;  color:##000000;padding:10px 0px; font-size:16px;" data-amount="{$product.product_promotion_quantity}">Offer : Get an Offer of {include file="common/price.tpl" value=$product.product_promotion} Cashback  For {$product.product_promotion_quantity} Products</strong>
        {/if}

    </div>
{/if}

<script type="text/javascript">
{*
    var qty_count = document.querySelector(`[id^="qty_count_"]`);

    var wallet_cashback = document.querySelector(`[id^="wallet-cashback"]`);

    var offer_cashback = document.querySelector(`[id^="offer-cashback"]`);
    var quantity = offer_cashback.getAttribute('data-amount');

    qty_count.addEventListener('change', function(evt){
        if(qty_count.value == quantity){
            wallet_cashback.style.display = "block";
        }else{
            wallet_cashback.style.display = "none";
        }
    });

    document.addEventListener("DOMContentLoaded", function(){
        var elm_increase = document.getElementsByClassName('cm-increase')[0];
        var elm_decrease = document.getElementsByClassName('cm-decrease')[0];

        elm_increase.addEventListener('click', function(evt){
            var amount = parseInt(qty_count.value) + 1;
            if(amount == quantity){
                wallet_cashback.style.display = "block";
            }else{
                wallet_cashback.style.display = "none";
            }
        }); 


        elm_decrease.addEventListener('click', function(evt){
            var amount = parseInt(qty_count.value) - 1;

            if(amount == 0){
                amount = 1;
            }

            if(amount == quantity){
                wallet_cashback.style.display = "block";
            }else{
                wallet_cashback.style.display = "none";
            }
        }); 
        
    });







*}
    
</script>