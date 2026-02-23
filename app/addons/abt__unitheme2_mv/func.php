<?php
/*******************************************************************************************
*   ___  _          ______                     _ _                _                        *
*  / _ \| |         | ___ \                   | (_)              | |              © 2026   *
* / /_\ | | _____  _| |_/ /_ __ __ _ _ __   __| |_ _ __   __ _   | |_ ___  __ _ _ __ ___   *
* |  _  | |/ _ \ \/ / ___ \ '__/ _` | '_ \ / _` | | '_ \ / _` |  | __/ _ \/ _` | '_ ` _ \  *
* | | | | |  __/>  <| |_/ / | | (_| | | | | (_| | | | | | (_| |  | ||  __/ (_| | | | | | | *
* \_| |_/_|\___/_/\_\____/|_|  \__,_|_| |_|\__,_|_|_| |_|\__, |  \___\___|\__,_|_| |_| |_| *
*                                                         __/ |                            *
*                                                        |___/                             *
* ---------------------------------------------------------------------------------------- *
* This is commercial software, only users who have purchased a valid license and accept    *
* to the terms of the License Agreement can install and use this program.                  *
* ---------------------------------------------------------------------------------------- *
* website: https://cs-cart.alexbranding.com                                                *
*   email: info@alexbranding.com                                                           *
*******************************************************************************************/
use Tygh\Addons\VendorRating\ServiceProvider;
use Tygh\BlockManager\Block;
use Tygh\Enum\Addons\Discussion\DiscussionObjectTypes;
use Tygh\Enum\Addons\Discussion\DiscussionTypes;
use Tygh\Enum\ObjectStatuses;
use Tygh\Enum\SiteArea;
use Tygh\Enum\UserTypes;
use Tygh\Enum\YesNo;
use Tygh\Models\Company;
use Tygh\Registry;
use Tygh\Shippings\Shippings;
if (!defined('BOOTSTRAP')) {
die('Access denied');
}
function fn_abt__unitheme2_mv_fn_abt__ut2_check_versions_post(&$arr)
{
$arr['multivendor'] = fn_get_addon_version('abt__unitheme2_mv');
}
function fn_abt__ut2_mv_copy_layouts()
{
$edition = 'multivendor';
$layouts = glob(Registry::get('config.dir.themes_repository') . "abt__unitheme2/layouts/layouts_{$edition}_*.xml");
if (!empty($layouts)) {
foreach (['responsive', 'abt__unitheme2'] as $theme) {
foreach ($layouts as $layout) {
$dir = Registry::get('config.dir.design_frontend') . $theme . '/layouts/';
if (is_dir($dir)) {
fn_copy($layout, $dir);
}
}
}
}
}
function fn_abt__ut2_mv_remove_cscart_layouts()
{
$layouts = db_get_fields('SELECT name FROM ?:bm_layouts WHERE theme_name = \'abt__unitheme2\'');
if (empty($layouts)) {
foreach (['themes_repository', 'design_frontend'] as $dir) {
$ultimate_layouts = glob(Registry::get("config.dir.{$dir}") . 'abt__unitheme2/layouts/layouts_ultimate_*.xml');
foreach ($ultimate_layouts as $ultimate_layout) {
fn_rm($ultimate_layout);
}
}
}
}
function fn_abt__ut2_mv_install()
{
$objects = [
['t' => '?:banners',
'i' => [
['n' => 'company_id', 'p' => 'int(11) NOT NULL DEFAULT \'0\''],
],
'indexes' => [
'company_id' => 'company_id',
],
],
['t' => '?:vendor_plans',
'i' => [
['n' => 'abt__ut2_mv_banners_for_products', 'p' => 'int(1) NOT NULL DEFAULT \'0\''],
['n' => 'abt__ut2_mv_personal_design', 'p' => 'int(1) NOT NULL DEFAULT \'0\''],
['n' => 'abt__ut2_mv_vendor_home_page', 'p' => 'int(1) NOT NULL DEFAULT \'0\''],
],
],
['t' => '?:company_descriptions',
'i' => [
['n' => 'ab__short_description', 'p' => 'TEXT'],
['n' => 'social_links', 'p' => 'TEXT NOT NULL'],
],
],
['t' => '?:companies',
'i' => [
['n' => 'personal_design', 'p' => 'TEXT NOT NULL'],
],
],
];
if (!empty($objects) && is_array($objects)) {
foreach ($objects as $o) {
$table_name = substr($o['t'], 2);
if (!db_has_table($table_name)) {
continue;
}
$fields = db_get_fields('DESCRIBE ' . $o['t']);
if (!empty($fields) && is_array($fields)) {
if (!empty($o['i']) && is_array($o['i'])) {
foreach ($o['i'] as $f) {
if (!in_array($f['n'], $fields)) {
db_query('ALTER TABLE ?p ADD ?p ?p', $o['t'], $f['n'], $f['p']);
if (!empty($f['add_sql']) && is_array($f['add_sql'])) {
foreach ($f['add_sql'] as $sql) {
db_query($sql);
}
}
}
}
}
if (!empty($o['indexes']) && is_array($o['indexes'])) {
foreach ($o['indexes'] as $index => $keys) {
$existing_indexes = db_get_array('SHOW INDEX FROM ?p WHERE key_name = ?s', $o['t'], $index);
if (empty($existing_indexes) && !empty($keys)) {
db_query('ALTER TABLE ?p ADD INDEX ?p (?p)', $o['t'], $index, $keys);
}
}
}
}
}
}
fn_abt__ut2_mv_migration_v4191a_v4181a();
}
function fn_abt__ut2_mv_migration_v4191a_v4181a(){
$company_ids = db_get_fields(
'SELECT company_id FROM ?:companies'
);
if (!empty($company_ids)) {
$companies_with_exist_compact_logo_field = db_get_fields(
'SELECT company_id FROM ?:logos WHERE company_id > 0 AND type = ?s '
, "compact"
);
$logo_data = [
'layout_id' => 0,
'style_id' => '',
'type' => 'compact',
'storefront_id' => 0,
];
foreach ($company_ids as $company_id) {
if (!in_array($company_id, $companies_with_exist_compact_logo_field)) {
$logo_data['company_id'] = $company_id;
db_query('INSERT INTO ?:logos ?e', $logo_data);
}
}
}
}
function fn_abt__ut2_mv_is_vendor_store_available($company_id = null)
{
static $available = null;
$company_id = $company_id ?: fn_abt__ut2_mv_get_vendor_id();
if (is_null($available)) {
$available = false;
if (Registry::get('addons.vendor_plans.status') === 'A') {
$company = Company::model()->find($company_id);
$available = $company->plan->abt__ut2_mv_vendor_home_page;
}
}
return (bool) $available;
}
function fn_abt__ut2_mv_is_banners_for_product_available($company_id = null)
{
static $available = null;
$company_id = $company_id ?: fn_abt__ut2_mv_get_vendor_id();
if (is_null($available)) {
$available = false;
if (Registry::get('addons.vendor_plans.status') === 'A') {
$company = Company::model()->find($company_id);
$available = $company->plan->abt__ut2_mv_banners_for_products;
}
}
return (bool) $available;
}
function fn_abt__ut2_mv_is_personal_design_available($company_id = null)
{
static $available = null;
$company_id = $company_id ?: fn_abt__ut2_mv_get_vendor_id();
if (is_null($available)) {
$available = false;
if (Registry::get('addons.vendor_plans.status') === ObjectStatuses::ACTIVE) {
$company = Company::model()->find($company_id);
$available = $company->plan->abt__ut2_mv_personal_design;
}
}
return (bool) $available;
}
function fn_abt__ut2_mv_get_vendor_id()
{
return AREA === 'C' ? ($_REQUEST['company_id'] ?? false) : Tygh::$app['session']['auth']['company_id'];
}
function fn_abt__ut2_mv_get_allowed_blocks()
{
return fn_get_schema('abt__ut2_mv_blocks', 'blocks');
}
function fn_abt__ut2_mv_get_blocks()
{
$core_blocks = fn_get_schema('block_manager', 'blocks');
$allowed_blocks = fn_abt__ut2_mv_get_allowed_blocks();
return array_intersect_key($core_blocks, $allowed_blocks);
}
function fn_abt__ut2_check_block_permissions($request_variables)
{
$allow = fn_abt__ut2_mv_is_vendor_store_available();
if (!empty($request_variables['block_data']['block_id'])) {
$allow = ($allow && db_get_field('SELECT COUNT(*) FROM ?:bm_blocks WHERE block_id = ?i AND company_id = ?i', $request_variables['block_data']['block_id'], fn_abt__ut2_mv_get_vendor_id()));
}
if (isset($request_variables['block_data']['type'])) {
$allowed_blocks = fn_abt__ut2_mv_get_allowed_blocks();
$allow = ($allow && isset($allowed_blocks[$request_variables['block_data']['type']]));
}
return $allow;
}
function fn_abt__ut2_check_banner_permissions($request_variables)
{
$allow = fn_abt__ut2_mv_is_vendor_store_available();
if (!empty($request_variables['banner_id'])) {
$allow = $allow && db_get_field('SELECT COUNT(*) FROM ?:banners WHERE banner_id = ?i AND company_id = ?i', $request_variables['banner_id'], fn_abt__ut2_mv_get_vendor_id());
}
return $allow;
}
function fn_abt__unitheme2_mv_check_company_permissions(&$permission, $controller, $mode, $request_method, $request_variables, $extra, $schema)
{
if (isset($schema[$controller]['modes'][$mode]['sub_condition'])) {
$permission = $permission || call_user_func_array($schema[$controller]['modes'][$mode]['sub_condition']['function'], [$request_variables]);
}
}
function fn_abt__unitheme2_mv_update_block_post($block_data, $description, $block_id)
{
if (isset($_REQUEST['abt__ut2_mv_is_vendor_block']) && isset($block_data['company_id'])) {
$company_id = fn_abt__ut2_mv_get_vendor_id();
if ($block_data['company_id'] != $company_id) {
return;
}
$block_exists = (bool) db_get_field('SELECT COUNT(*) FROM ?:abt__ut2_mv_vendor_blocks WHERE company_id = ?i AND block_id = ?i', $company_id, $block_id);
if (!$block_exists) {
$last_postition = db_get_field('SELECT MAX(position) FROM ?:abt__ut2_mv_vendor_blocks WHERE company_id = ?i', $company_id);
$vendor_block_data = [
'company_id' => $company_id,
'block_id' => $block_id,
'position' => $last_postition + 1,
];
db_replace_into('abt__ut2_mv_vendor_blocks', $vendor_block_data);
}
}
}
function fn_abt__unitheme2_mv_get_blocks(&$params, $items_per_page, $lang_code, &$fields, &$sortings, &$conditions, &$joins)
{
if (!empty($params['abt__ut2_mv_is_vendor_block'])) {
$params['sort_by'] = 'position';
$sortings['position'] = 'abt__mv_vendor_blocks.position';
if (empty($conditions['company_id'])) {
$conditions['company_id'] = db_quote('bm_blocks.company_id = ?i', fn_abt__ut2_mv_get_vendor_id());
}
$fields['status'] = db_quote('abt__mv_vendor_blocks.status');
$fields['position'] = db_quote('abt__mv_vendor_blocks.position');
$joins[] = db_quote('LEFT JOIN ?:abt__ut2_mv_vendor_blocks abt__mv_vendor_blocks ON bm_blocks.block_id = abt__mv_vendor_blocks.block_id');
$conditions['abt__mv_vb_block_id'] = db_quote('abt__mv_vendor_blocks.block_id IS NOT NULL');
if (!empty($params['status'])) {
$conditions['abt__mv_vb_status'] = db_quote('abt__mv_vendor_blocks.status = ?s', $params['status']);
}
$excluded_block_types = [];
if (SiteArea::isAdmin(AREA) && UserTypes::isVendor(Tygh::$app['session']['auth']['user_type'])) {
if (
Registry::get('addons.blog.status') !== ObjectStatuses::ACTIVE ||
!fn_check_view_permissions('pages.manage', 'GET')
) {
$excluded_block_types[] = 'vendor_blog';
}
if (!fn_check_view_permissions('banners.manage', 'GET')) {
$excluded_block_types[] = 'banners';
}
}
if (!empty($excluded_block_types)) {
$conditions['abt__mv_vb_excluded_block_types'] = db_quote('bm_blocks.type NOT IN (?a)', $excluded_block_types);
}
}
}

function fn_abt__ut2_mv_delete_block($block_id)
{
db_query('DELETE FROM ?:abt__ut2_mv_vendor_blocks WHERE block_id = ?i', $block_id);
}
function fn_abt__unitheme2_mv_render_block_pre(&$block, $block_schema, $params, $block_content)
{
if (Tygh::$app['session']['is_render_vendor_block'] && !empty($block['properties']['show_title'])) {
if ($block['properties']['show_title'] === 'Y') {
$block['wrapper'] = $block['properties']['wrapper'];
}
}
}
function fn_abt__ut2_mv_store_banner_info($banner_id, $vendor_id)
{
db_query('UPDATE ?:banners SET company_id = ?i WHERE banner_id = ?i', $vendor_id, $banner_id);
}
function fn_abt__unitheme2_mv_get_banners(&$params, &$condition, $sorting, $limit, $lang_code, $fields)
{
if (!empty($params['company_id'])) {
$condition .= db_quote(' AND ?:banners.company_id = ?i', $params['company_id']);
} elseif ($vendor_id = fn_abt__ut2_mv_get_vendor_id()) {
$condition .= db_quote(' AND ?:banners.company_id = ?i', $vendor_id);
}
if (!empty($params['abt__ut2_mv_company_id'])) {
$prevent_get_banners_condition = ' AND 1 = 2';
if (fn_abt__ut2_mv_is_personal_design_available($params['abt__ut2_mv_company_id'])) {
$company_data = fn_get_company_data($params['abt__ut2_mv_company_id']);
if (!empty($company_data['personal_design']['banner_main_page'])) {
$params['item_ids'] = $company_data['personal_design']['banner_main_page'];
$prevent_get_banners_condition = '';
}
}
$condition .= $prevent_get_banners_condition;
}
}
function fn_abt__unitheme2_mv_get_products_before_select(&$params, $join, $condition, $u_condition, $inventory_join_cond, $sortings, $total, $items_per_page, $lang_code, $having)
{
if (!empty($params['abt__ut2_mv_vendor_products']) && $params['abt__ut2_mv_vendor_products'] == 'Y' && empty($params['company_id'])) {
$product = Tygh::$app['view']->getTemplateVars('product');
$params['company_id'] = $product['company_id'] ?? $_REQUEST['company_id'] ?? false;
}
}
function fn_abt__ut2_mv_update_vendor_banner($type, $banner_id, $company_id)
{
$data = [
'company_id' => $company_id,
'type' => $type,
'banner_id' => $banner_id,
];
db_replace_into('abt__ut2_mv_vendor_banners', $data);
}
function fn_abt__ut2_mv_get_vendor_banners($company_id)
{
return db_get_hash_array('SELECT type, banner_id FROM ?:abt__ut2_mv_vendor_banners WHERE company_id = ?i', 'type', $company_id);
}
function fn_abt__unitheme2_mv_get_products($params, &$fields, $sortings, $condition, $join, $sorting, $group_by, $lang_code, $having)
{
if (AREA === 'C' && in_array('companies', $params['extend'])) {
$fields['abt__ut2_mv_company_city'] = 'companies.city as abt__ut2_mv_company_city';
$fields['abt__ut2_mv_company_country'] = 'companies.country as abt__ut2_mv_company_country';
}
}
function fn_abt__unitheme2_mv_gather_additional_products_data_post($product_ids, $params, &$products, $auth, $lang_code)
{
if ($products) {
$company_ids = array_unique(array_column($products, 'company_id'));
if (!empty($company_ids)){
$vendors_info = fn_abt__ut2_mv_get_vendors_info($company_ids);
foreach ($products as &$product) {
$product = array_merge($product, $vendors_info[$product['company_id']]);
}
}
}
}

function fn_abt__ut2_mv_get_vendors_info($vendor_ids)
{
static $vendors_info = [];
foreach ($vendor_ids as $vendor_id) {
if (!isset($vendors_info[$vendor_id])) {
$vendor_info = &$vendors_info[$vendor_id];
$vendor_info['abt__ut2_mv_company_logos'] = fn_get_logos($vendor_id);
fn_set_hook('abt__ut2_mv_get_vendor_info', $vendor_info, $vendor_id);
}
}
return $vendors_info;
}
function fn_vendor_rating_abt__ut2_mv_get_vendor_info(&$vendor_info, $company_id)
{
$service = ServiceProvider::getVendorService();
$vendor_info['abt__ut2_mv_company_rating'] = $service->getRelativeRating($company_id);
}
function fn_abt__ut2_mv_blocks_get_vendor_info($value, $block)
{
$company_id = $_REQUEST['company_id'] ?? null;
$vendor_info = fn_blocks_get_vendor_info();
if ($company_id) {
if (Registry::get('addons.discussion.status') === 'A') {
$rating_statistics = db_get_hash_single_array('SELECT r.rating_value, COUNT(b.post_id) as total_items'
. ' FROM ?:discussion as a LEFT JOIN ?:discussion_posts as b'
. ' ON a.thread_id=b.thread_id LEFT JOIN ?:discussion_rating r'
. ' ON r.post_id = b.post_id'
. ' WHERE a.object_type = ?s AND b.status = ?s'
. ' AND a.object_id = ?i'
. ' GROUP BY r.rating_value', ['rating_value', 'total_items'], DISCUSSION_OBJECT_TYPE_COMPANY, 'A', $company_id);
$vendor_info['discussion']['posts_count'] = array_sum($rating_statistics);
if ($vendor_info['discussion']['posts_count']) {
$total = $vendor_info['discussion']['posts_count'];
$percentages = array_map(function ($value) use ($total) {
return floor(($value / $total) * 100);
}, $rating_statistics);
$remaining = 100 - array_sum($percentages);
$nonZeroCount = count(array_filter($rating_statistics));
if ($remaining > 0 && $nonZeroCount > 0) {
$increment = ceil($remaining / $nonZeroCount);
foreach ($rating_statistics as $key => $value) {
if ($value > 0) {
$percentages[$key] += $increment;
$remaining -= $increment;
if ($remaining <= 0) {
break;
}
}
}
}
$vendor_info['discussion']['statistic'] = $percentages;
}
}
$vendor_info['total_products'] = db_get_field('SELECT COUNT(*) FROM ?:products WHERE company_id = ?i', $company_id);
$vendor_info['duration'] = fn_abt__ut2_mv_format_duration(TIME - $vendor_info['timestamp']);
}
return $vendor_info;
}
function fn_abt__ut2_mv_format_duration($seconds)
{
$minutes = floor($seconds / 60);
$hours = floor($minutes / 60);
$days = floor($hours / 24);
$months = floor($days / 30);
$years = floor($months / 12);
$duration = [];
if ($years > 0) {
$duration['years'] = $years;
$duration['months'] = $months % 12;
} elseif ($months > 0) {
$duration['months'] = $months;
$duration['days'] = $days % 30;
} elseif ($days > 0) {
$duration['days'] = $days;
} else {
$duration['days'] = 1;
}
return $duration;
}
function fn_abt__unitheme2_mv_ajax_destruct_before_response($ajax, $text, $embedded_is_enabled)
{
if (!empty($_REQUEST['_action_context']) && $_REQUEST['_action_context'] === 'page_in_popup' && is_string($result_id = reset($ajax->result_ids))) {
$start_position = strpos($text, '<div class="tygh-content clearfix">');
$end_position = strpos($text, '<div class="tygh-footer clearfix" id="tygh_footer">');
if ($start_position && $end_position && $start_position < $end_position) {
$page_content = substr($text, $start_position, $end_position - $start_position);
$ajax->assignHtml($result_id, $page_content);
$ajax->assign('title', null);
}
}
}
function fn_abt__unitheme2_mv_get_company_data_post($company_id, $lang_code, $extra, &$company_data)
{
$company_data['social_links'] = json_decode($company_data['social_links'], true) ?? [];
if (fn_abt__ut2_mv_is_personal_design_available($company_id)) {
$company_data['personal_design'] = json_decode($company_data['personal_design'], true);
$company_data['personal_design']['abt__v_info_block_bg'] = fn_get_image_pairs($company_id, 'abt__v_info_block_bg', 'M');
} else {
unset($company_data['personal_design']);
}
}
function fn_abt__unitheme2_mv_get_banner_data($banner_id, $lang_code, &$fields)
{
$fields[] = '?:banners.company_id';
}
function fn_abt__unitheme2_mv_update_company_pre(&$company_data, $company_id, $lang_code, $can_update)
{
if (!empty($company_data['personal_design'])) {
$company_data['personal_design'] = json_encode($company_data['personal_design']);
}
if (!empty($company_data['social_links'])) {
$company_data['social_links'] = json_encode($company_data['social_links']);
}
}
function fn_abt__ut2_mv_get_vendor_menu($params)
{
if (empty($params['company_ids'])) {
return;
}
$items = [];
if (!empty($params['vendor_categories']) && $params['vendor_categories'] === 'Y') {
list($items['vendor_categories']) = fn_get_vendor_categories($params);
$items['vendor_categories'] = fn_abt__ut2_mv_form_objects_href($items['vendor_categories'], 'category_id', 'companies.products?company_id=' . $params['company_ids'] . '&category_id=', 'subcategories');
array_unshift($items['vendor_categories'], ['category' => __('vendor_products'), 'href' => fn_url('companies.products?company_id=' . $params['company_ids'], 'C')]);
}
if (!empty($params['pages']) && $params['pages'] === 'Y') {
$pages_params = [
'get_tree' => 'multi_level',
'company_id' => $params['company_ids'],
'simple' => true,
'status' => 'A',
];
list($items['pages']) = fn_get_pages($pages_params);
$items['pages'] = fn_abt__ut2_mv_form_objects_href($items['pages'], 'page_id', 'pages.view?page_id=', 'subpages');
}
return [$items];
}
function fn_abt__ut2_mv_form_objects_href($objects, $object_id_field, $url_pattern, $children_path)
{
foreach ($objects as &$object) {
$object['href'] = fn_url($url_pattern . $object[$object_id_field], 'C');
if (!empty($object[$children_path])) {
$object[$children_path] = fn_abt__ut2_mv_form_objects_href($object[$children_path], $object_id_field, $url_pattern, $children_path);
}
}
return $objects;
}
function fn_abt__unitheme2_mv_logo_types(&$types, $for_company){
if ($for_company){
$types['compact'] = [
'for_layout' => true,
'text' => 'abt__ut2_mv.text_compact_logo',
'image' => '',
];
}
}
function fn_abt__unitheme2_mv_get_logos_post($company_id, $layout_id, $style_id, &$logos)
{
if(AREA == 'C' && !empty($company_id) && empty($logos['compact']['image'])){
$logos['compact']['image'] = $logos['theme']['image'];
}
}
function fn_abt__unitheme2_mv_get_products_post(&$products, $params)
{
if (Registry::get('addons.vendor_plans.status') === 'A' && AREA == 'C') {
$vendor_store_availabilities = db_get_hash_single_array('
SELECT
c.company_id,
vp.vendor_store
FROM ?:companies as c
LEFT JOIN ?:vendor_plans as vp ON vp.plan_id = c.plan_id
', ['company_id', 'vendor_store']);
foreach ($products as &$product) {
if (!empty($product['company_id'])){
$product['vendor_store_available'] = boolval($vendor_store_availabilities[$product['company_id']]);
}
}
}
if (!empty($params['is_vendor_products_list'])){
$default_payments = fn_get_payments();
foreach ($products as &$product) {
$shippings = fn_get_available_shippings($product['company_id']);
$payments = fn_get_payments(['company_ids' => [$product['company_id']]]);
$product['company_data'] = [
'shippings' => $shippings,
'payments' => !empty($payments) ? $payments : $default_payments,
];
}
}
}

function fn__abt__ut2_mv_is_company_reviews_available($company_id = null, $check_reviews_count = YesNo::NO)
{
static $availability = [];
$company_id = $company_id ?? (int)fn_abt__ut2_mv_get_vendor_id();
if (!isset($availability[$company_id])) {
$availability[$company_id] = Registry::get('addons.discussion.status') === ObjectStatuses::ACTIVE;
if ($availability[$company_id]) {
$discussion = fn_get_discussion($company_id, DiscussionObjectTypes::COMPANY, YesNo::isTrue($check_reviews_count));
$availability[$company_id] = $discussion['type'] !== DiscussionTypes::TYPE_DISABLED;
if ($availability[$company_id] && YesNo::isTrue($check_reviews_count)) {
$availability[$company_id] = count($discussion['posts']);
}
}
}
return $availability[$company_id];
}

function fn__abt__ut2_mv_get_company_microstore_homepage_blocks($company_id = null, $params = [])
{
$company_id = $company_id ?? (int)fn_abt__ut2_mv_get_vendor_id();
$params = array_merge([
'abt__ut2_mv_is_vendor_block' => true
], $params);
ksort($params);
$hash = md5($company_id . serialize($params));
static $blocks = [];
if (!isset($blocks[$hash])) {
list($blocks[$hash]) = Block::instance($company_id)->find($params, 0, DESCR_SL);
}
return $blocks[$hash];
}
