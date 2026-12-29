--select 'debug' as component, $todo_id, $asset;
select 'title' as component, 'Todo closer' as contents;

select 'form' as component, 
	'closer' as id,
	'Mark as Done' as validate,
	'todo_done_act.sql' as action
;


select 'hidden' as type,
	'id' as name,
	$todo_id as value
;

select 'text' as type,
	'tag' as name,
	'Tag' as label,
	3 as width,
	TRUE AS readonly,
	case when $todo_id is null then
		$asset 
	else
		(select asset from Log_M WHERE ID=$todo_id)
	end
		as value

;

select 'text' as type,
	'description' as name,
	'Description' as label,
	6 as width,
	TRUE AS readonly,
	case when $todo_id is null then
		(select description from asset_list where tag = $asset )
	else
		(select description from asset_list INNER JOIN log_M on (asset_list.tag=log_M.asset) WHERE Log_M.ID=$todo_id)
	end
		as value

;



select 'select' as type,
	'action' as name,
	'Action' as label,
	3 as width,
--	TRUE AS readonly,
	(select action from Log_M WHERE ID=$todo_id) as value,
	(SELECT json_group_array( json_object( 'value', tag, 'label', Short_desc ) )  FROM Actions ORDER BY tag) as options

;

select 'text' as type,
	'subaction' as name,
	'Sub Action' as label,
	3 as width,
--	TRUE AS readonly,
	(select SubAction from Log_M WHERE ID=$todo_id) as value
;

select 	'select' as type,
	'user' as name,
	'Executor' as label,
	4 as width,
	(SELECT json_group_array( json_object( 'value', ID, 'label', Name ) )  FROM People) as options
;

select 'date' as type,
	'Date' as name,
	date('now') as value,
	3 as width
;

select 'textarea' as type,
	'comment' as name,
	'Comment' as label,
	3 as rows
;

SELECT 'button' as component,
	'closer' as form;
SELECT 
    'Annuler'        AS title,
    'sub_todos.sql'      AS link,     -- URL de redirection au clic
    'secondary'      AS color    -- Couleur grise standard pour une annulation
;
