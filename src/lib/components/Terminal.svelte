<script lang="ts">
  import { animationTick } from '$lib/config';
  import { linear } from 'svelte/easing';
  import { Tween } from 'svelte/motion';

  type Props = {
    start?: boolean;
    message: string;
    completed?: boolean;
  };

  let { start = false, message, completed = $bindable(false) }: Props = $props();

  const position = new Tween(0, { easing: linear });

  $effect(() => {
    if (start) {
      position.set(message.length, { duration: message.length * animationTick });
    }
  });

  $effect(() => {
    if (start && position.current === message.length) {
      completed = true;
    }
  });
</script>

<pre>{`  ${message.slice(0, position.current)}\n`}</pre>
