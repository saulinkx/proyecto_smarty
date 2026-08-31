{* Página principal - hereda el layout *}
{extends file="layout.tpl"}

{block name="content"}
    <h1>{$title}</h1>
    <p>{$message}</p>

    <h2>Lista de elementos</h2>
    <ul>
        {foreach $items as $item}
            <li>{$item}</li>
        {foreachelse}
            <li>No hay elementos</li>
        {/foreach}
    </ul>
{/block}
