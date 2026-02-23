{$dropdown_id="contacts_{$block.block_id}_{$vendor_info.company_id}"}
<div class="ut2-pn">
    <div class="ut2-pn__contacts">
    <div class="ty-dropdown-box">
        <div class="cm-combination" id="sw_dropdown_{$dropdown_id}">
            {if $settings.abt__device != "mobile"}
                {if $mv_vendor_info_block_type == "f"}
                    {$vendor_info.phone}
                {else}
                    <div class="vc__c">{if $vendor_info.phone}<span class="ut2-icon ut2-icon-local_phone"></span>{else}<span class="ut2-icon ut2-icon-location"></span>{/if}{__("abt__ut2.contacts")}</div>
                {/if}
            {else}
                {if $vendor_info.phone}
                    <span class="ut2-icon ut2-icon-local_phone"></span>
                {else}
                    <span class="ut2-icon ut2-icon-location"></span>
                {/if}
            {/if}
        </div>
        <div class="hidden cm-popup-box ut2-pn__items-full ty-dropdown-box__content"
             id="dropdown_{$dropdown_id}">
            <a href="javascript:void(0);" data-ca-external-click-id="sw_dropdown_{$dropdown_id}" rel="nofollow"
               class="cm-external-click cm-combination ut2-btn-close"><i class="ut2-icon-baseline-close"></i></a>

            <div class="ut2-pn__items">
                {if $vendor_info.phone}
                <small>{__("vendor_communication.contact_vendor")}</small>
                <a href="tel:{$vendor_info.phone}">{$vendor_info.phone}</a>
                {/if}

                {if $vendor_info.email}
                <p>
                    <small>{__("email")}</small>
                    <a href="mailto:{$vendor_info.email}" style="font-weight:normal;font-size: inherit;margin-top: 0;">{$vendor_info.email}</a>
                </p>
                {/if}

                {capture name="vendor_contacts"}
                    {if $vendor_info.city}{$vendor_info.city}, {/if}
                    {if $vendor_info.country}{$vendor_info.country}, {/if}
                    {$vendor_info.address}
                {/capture}

                {if $smarty.capture.vendor_contacts|trim|rtrim:", "}
                    <p>
                        <small>{__("address")}</small>
                        <span>
                            {$smarty.capture.vendor_contacts|trim|rtrim:", "}
                        </span>
                    </p>
                {/if}
            </div>

            {capture name="vendor_social_links"}
                {foreach $vendor_info.social_links as $type => $link}
                    {if $link}
                        <a href="{$link}"><i class="ut2-icon-{$type}"></i></a>
                    {/if}
                {/foreach}
            {/capture}

            {if $smarty.capture.vendor_social_links|trim}
                <div class="ut2__vendor-social-links">
                    <label>{__("abt__ut2_mv.vendor_social", ["[vendor]" => $company_data.company])}</label>
                    <div class="ut2__vendor-social-links--item">
                        {$smarty.capture.vendor_social_links nofilter}
                    </div>
                </div>
            {/if}

            <p><a class="ty-btn ty-btn__outline" href="{"companies.view?company_id=`$vendor_info.company_id`"|fn_url}#vendor-companies-contacts">{__("abt__ut2_mv.vendor_contact_page")}</a></p>
        </div>
    </div>
    </div>
</div>
