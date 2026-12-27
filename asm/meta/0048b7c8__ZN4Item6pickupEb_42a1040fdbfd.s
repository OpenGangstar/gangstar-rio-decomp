/* _ZN4Item6pickupEb
 * Item::pickup(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23443
 * Address: 0x0048b7c8  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23443
 * Status: analysis listing
 */

0048b7c8 <_ZN4Item6pickupEb>:
  48b7c8:	e92d4070 	push	{r4, r5, r6, lr}
  48b7cc:	e1a05001 	mov	r5, r1
  48b7d0:	e1a04000 	mov	r4, r0
  48b7d4:	ebfffff3 	bl	48b7a8 <_ZNK4Item8unlockedEv>
  48b7d8:	e3500000 	cmp	r0, #0	; 0x0
  48b7dc:	08bd8070 	popeq	{r4, r5, r6, pc}
  48b7e0:	e1a00004 	mov	r0, r4
  48b7e4:	eb00000b 	bl	48b818 <_ZN4Item8isUsableEv>
  48b7e8:	e3500000 	cmp	r0, #0	; 0x0
  48b7ec:	08bd8070 	popeq	{r4, r5, r6, pc}
  48b7f0:	e1a01005 	mov	r1, r5
  48b7f4:	e1a00004 	mov	r0, r4
  48b7f8:	eb000091 	bl	48ba44 <_ZN4Item3addEb>
  48b7fc:	e1a00004 	mov	r0, r4
  48b800:	eb00007d 	bl	48b9fc <_ZN4Item15playPickupSoundEv>
  48b804:	e1a00004 	mov	r0, r4
  48b808:	ebffff13 	bl	48b45c <_ZN4Item14displayCounterEv>
  48b80c:	e1a00004 	mov	r0, r4
  48b810:	e8bd4070 	pop	{r4, r5, r6, lr}
  48b814:	eaffffca 	b	48b744 <_ZN4Item4lockEv>
