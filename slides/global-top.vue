<!-- Numéro de slide en bas à droite, masqué sur la slide de titre. -->
<template>
  <div v-if="$nav.currentPage > 1" class="absolute bottom-5 right-8 mono muted" style="font-size:.75rem">
    {{ $nav.currentPage }} / {{ $nav.total }}
  </div>
</template>
