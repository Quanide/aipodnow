<div class="control-group">
<label class="control-label" for="elm_abt__ut2_mv_vendor_home_page_{$id}">{__("abt__ut2_mv.abt__ut2_mv_microstore_homepage")}:</label>
<div class="controls">
<input type="hidden" name="plan_data[abt__ut2_mv_vendor_home_page]" value="0" />
<input {if empty($plan.vendor_store)}disabled{/if} type="checkbox" id="elm_abt__ut2_mv_vendor_home_page_{$id}" name="plan_data[abt__ut2_mv_vendor_home_page]" size="10" value="1"{if $plan.abt__ut2_mv_vendor_home_page} checked="checked"{/if} />
<p class="muted description">{__("abt__ut2_mv.abt__ut2_mv_microstore_homepage.tooltip") nofilter}</p>
</div>
</div>
<div class="control-group">
<label class="control-label" for="elm_abt__ut2_mv_banners_for_products_{$id}">{__("abt__ut2_mv.abt__ut2_mv_banners_for_products")}:</label>
<div class="controls">
<input type="hidden" name="plan_data[abt__ut2_mv_banners_for_products]" value="0" />
<input type="checkbox" id="elm_abt__ut2_mv_banners_for_products_{$id}" name="plan_data[abt__ut2_mv_banners_for_products]" size="10" value="1"{if $plan.abt__ut2_mv_banners_for_products} checked="checked"{/if} />
<p class="muted description">{__("abt__ut2_mv.abt__ut2_mv_banners_for_products.tooltip") nofilter}</p>
</div>
</div>
<div class="control-group">
<label class="control-label" for="elm_abt__ut2_mv_personal_design_{$id}">{__("abt__ut2_mv.abt__ut2_mv_personal_design")}:</label>
<div class="controls">
<input type="hidden" name="plan_data[abt__ut2_mv_personal_design]" value="0" />
<input type="checkbox" id="elm_abt__ut2_mv_personal_design_{$id}" name="plan_data[abt__ut2_mv_personal_design]" size="10" value="1"{if $plan.abt__ut2_mv_personal_design} checked="checked"{/if} />
<p class="muted description">{__("abt__ut2_mv.abt__ut2_mv_personal_design.tooltip") nofilter}</p>
</div>
</div>
<script>
(function(_, $) {
$("#elm_vendor_store_{$id}").on('change', function (){
$("#elm_abt__ut2_mv_vendor_home_page_{$id}").attr('disabled', !this.checked)
})
}(Tygh, Tygh.$));
</script>