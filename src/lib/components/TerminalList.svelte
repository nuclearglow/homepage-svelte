<script lang="ts">
  import Terminal from '$lib/components/Terminal.svelte';
  import type { LinkItem } from '$lib/types';

  type Props = {
    start?: boolean;
    list: LinkItem[];
    completed?: boolean;
  };

  let { start = false, list, completed = $bindable(false) }: Props = $props();

  let completedItem = 0;

  $effect(() => {
    if (completedItem === list.length) {
      completed = true;
      console.log('completed');
    }
  });
</script>

{#if start}
  <span class="list">
    {#each list as item}
      <a target="_blank" rel="noopener noreferrer" href={item.link}>
        <Terminal start={true} message={item.text} />
      </a>
    {/each}
  </span>
{/if}
