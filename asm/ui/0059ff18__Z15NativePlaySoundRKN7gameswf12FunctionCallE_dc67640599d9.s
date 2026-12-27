/* _Z15NativePlaySoundRKN7gameswf12FunctionCallE
 * NativePlaySound(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20939
 * Address: 0x0059ff18  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20939
 * Status: analysis listing
 */

0059ff18 <_Z15NativePlaySoundRKN7gameswf12FunctionCallE>:
  59ff18:	e92d4030 	push	{r4, r5, lr}
  59ff1c:	e590300c 	ldr	r3, [r0, #12]
  59ff20:	e1a04000 	mov	r4, r0
  59ff24:	e5900014 	ldr	r0, [r0, #20]
  59ff28:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  59ff2c:	e5933000 	ldr	r3, [r3]
  59ff30:	e0800080 	add	r0, r0, r0, lsl #1
  59ff34:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  59ff38:	e0830100 	add	r0, r3, r0, lsl #2
  59ff3c:	e2422003 	sub	r2, r2, #3	; 0x3
  59ff40:	e6ef2072 	uxtb	r2, r2
  59ff44:	e3520001 	cmp	r2, #1	; 0x1
  59ff48:	83a05000 	movhi	r5, #0	; 0x0
  59ff4c:	9a00000d 	bls	59ff88 <_Z15NativePlaySoundRKN7gameswf12FunctionCallE+0x70>
  59ff50:	ebf7c376 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59ff54:	e1a01005 	mov	r1, r5
  59ff58:	e3a02000 	mov	r2, #0	; 0x0
  59ff5c:	e1a0400d 	mov	r4, sp
  59ff60:	ebfe8567 	bl	541504 <_ZN12SoundManager4stopEPKcf>
  59ff64:	ebf7c371 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  59ff68:	e1a02005 	mov	r2, r5
  59ff6c:	e1a01000 	mov	r1, r0
  59ff70:	e1a0000d 	mov	r0, sp
  59ff74:	eb0056df 	bl	5b5af8 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x2bd4>
  59ff78:	e1a0000d 	mov	r0, sp
  59ff7c:	eb0de21d 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  59ff80:	e28dd02c 	add	sp, sp, #44	; 0x2c
  59ff84:	e8bd8030 	pop	{r4, r5, pc}
  59ff88:	eb11df61 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59ff8c:	e594300c 	ldr	r3, [r4, #12]
  59ff90:	e5933000 	ldr	r3, [r3]
  59ff94:	e1a05000 	mov	r5, r0
  59ff98:	e5940014 	ldr	r0, [r4, #20]
  59ff9c:	e0800080 	add	r0, r0, r0, lsl #1
  59ffa0:	e7d32100 	ldrb	r2, [r3, r0, lsl #2]
  59ffa4:	e0830100 	add	r0, r3, r0, lsl #2
  59ffa8:	e2423003 	sub	r3, r2, #3	; 0x3
  59ffac:	e6ef3073 	uxtb	r3, r3
  59ffb0:	e3530001 	cmp	r3, #1	; 0x1
  59ffb4:	8affffe5 	bhi	59ff50 <_Z15NativePlaySoundRKN7gameswf12FunctionCallE+0x38>
  59ffb8:	eb11df55 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  59ffbc:	eaffffe3 	b	59ff50 <_Z15NativePlaySoundRKN7gameswf12FunctionCallE+0x38>
