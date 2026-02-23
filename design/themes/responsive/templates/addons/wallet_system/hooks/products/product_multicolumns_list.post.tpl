<style>
    .grid-list >  .ty-column3 #wallet-cashbacks{
       position: absolute;
       right: 10px;
       bottom: 19px;
       z-index: 999;
    }

    .grid-list > .ty-column4 #wallet-cashbacks{
        display: none;
    }
</style>

{if $product.product_promotion}
    <div id="wallet-cashbacks">
        {if $product.product_promotion_type == 'by_percentage'}
            <strong id="offer-cashbacks" style="display:inline-block;  color:#343434;padding:5px 0px; font-size:16px;">Offer : Get {$product.product_promotion}% Cashback</strong>
        {else}
            <strong id="offer-cashbacks" style="display:inline-block;  color:#343434;padding:5px 0px; font-size:16px;">Offer : Get {include file="common/price.tpl" value=$product.product_promotion} Cashback</strong>
        {/if}
    
    </div>
{/if}