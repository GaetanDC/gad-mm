 select 'dynamic' as component, sqlpage.run_sql('shell.sql') as properties;

select 
    'hero'    as component,
    'GAD Maintenance Manager' as title,
    'version 29 DEC 2026 (devel)' as description;

select
	'Todos' as title,
	'List of running tasks' as description,
	'check' as icon,
	'green' as color,
	'sub_todos.sql' as link;
select
	'Assets' as title,
	'List of assets' as description,
	'car' as icon,
	'red' as color,
	'sub_assets.sql' as link;
select
	'Templates' as title,
	'Manage templates' as description,
	'sofa' as icon,
	'blue' as color,
	'/' as link;

