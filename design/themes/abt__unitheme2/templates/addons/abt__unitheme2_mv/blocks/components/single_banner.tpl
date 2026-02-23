{if $b.type == 'abt__ut2'}
    {include file="addons/abt__unitheme2/blocks/components/abt__ut2_banner.tpl" block=["properties"=>["height"=>"100px"]]}
{elseif $b.type == "G"}
    <div class="ut2-banner">
        {if $b.url}<a href="{$b.url|fn_url}"{if $b.target == "B"} target="_blank"{/if}>{/if}
            {include file="common/image.tpl" images=$b.main_pair image_auto_size=true}
            {if $b.url}</a>{/if}
    </div>
{else}
    <div class="ut2-banner ty-wysiwyg-content">
        {$b.description nofilter}
    </div>
{/if}