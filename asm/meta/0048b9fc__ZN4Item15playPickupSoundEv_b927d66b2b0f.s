/* _ZN4Item15playPickupSoundEv
 * Item::playPickupSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3257
 * Address: 0x0048b9fc  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3257
 * Status: analysis listing
 */

0048b9fc <_ZN4Item15playPickupSoundEv>:
  48b9fc:	e92d4030 	push	{r4, r5, lr}
  48ba00:	e59030a0 	ldr	r3, [r0, #160]
  48ba04:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  48ba08:	e1a05000 	mov	r5, r0
  48ba0c:	e513300c 	ldr	r3, [r3, #-12]
  48ba10:	e3530000 	cmp	r3, #0	; 0x0
  48ba14:	0a000008 	beq	48ba3c <_ZN4Item15playPickupSoundEv+0x40>
  48ba18:	ebfc14c4 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  48ba1c:	e59520a0 	ldr	r2, [r5, #160]
  48ba20:	e3a03000 	mov	r3, #0	; 0x0
  48ba24:	e1a0400d 	mov	r4, sp
  48ba28:	e1a01000 	mov	r1, r0
  48ba2c:	e1a0000d 	mov	r0, sp
  48ba30:	eb004c19 	bl	49ea9c <_ZN6glitch5scene10CBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyE6SBatchaSERKS5_+0xffc>
  48ba34:	e1a0000d 	mov	r0, sp
  48ba38:	eb12336e 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  48ba3c:	e28dd02c 	add	sp, sp, #44	; 0x2c
  48ba40:	e8bd8030 	pop	{r4, r5, pc}
