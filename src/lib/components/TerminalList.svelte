<script lang="ts">
  import Terminal from '$lib/components/Terminal.svelte';
  import type { LinkItem } from '$lib/types';
  import { untrack } from 'svelte';

  type Props = {
    start?: boolean;
    list: LinkItem[];
    completed?: boolean;
  };

  let { start = false, list, completed = $bindable(false) }: Props = $props();

  let completedItems = $state(untrack(() => list.map(() => false)));

  $effect(() => {
    if (start && completedItems.every(Boolean)) {
      completed = true;
    }
  });
</script>

{#if start}
  <span class="list">
    {#each list as item, index}
      <a target="_blank" rel="noopener noreferrer" href={item.link}>
        <Terminal start={true} message={item.text} bind:completed={completedItems[index]} />
      </a>
    {/each}
  </span>
{/if}
