/* _ZN13CarRentalItem12ClearPreviewEP6Player
 * CarRentalItem::ClearPreview(Player*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34182
 * Address: 0x004ba670  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:CarRentalItem
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34182
 * Status: analysis listing
 */

004ba670 <_ZN13CarRentalItem12ClearPreviewEP6Player>:
  4ba670:	e59f2058 	ldr	r2, [pc, #88]	; 4ba6d0 <_ZN13CarRentalItem12ClearPreviewEP6Player+0x60>
  4ba674:	e3073af0 	movw	r3, #31472	; 0x7af0
  4ba678:	e92d4010 	push	{r4, lr}
  4ba67c:	e79f2002 	ldr	r2, [pc, r2]
  4ba680:	e3403001 	movt	r3, #1	; 0x1
  4ba684:	e5922000 	ldr	r2, [r2]
  4ba688:	e7923003 	ldr	r3, [r2, r3]
  4ba68c:	e5934010 	ldr	r4, [r3, #16]
  4ba690:	e5943018 	ldr	r3, [r4, #24]
  4ba694:	e3530000 	cmp	r3, #0	; 0x0
  4ba698:	08bd8010 	popeq	{r4, pc}
  4ba69c:	e5933024 	ldr	r3, [r3, #36]
  4ba6a0:	e1a00003 	mov	r0, r3
  4ba6a4:	e5933000 	ldr	r3, [r3]
  4ba6a8:	e1a0e00f 	mov	lr, pc
  4ba6ac:	e593f07c 	ldr	pc, [r3, #124]
  4ba6b0:	e59f301c 	ldr	r3, [pc, #28]	; 4ba6d4 <_ZN13CarRentalItem12ClearPreviewEP6Player+0x64>
  4ba6b4:	e5941018 	ldr	r1, [r4, #24]
  4ba6b8:	e3a02001 	mov	r2, #1	; 0x1
  4ba6bc:	e79f0003 	ldr	r0, [pc, r3]
  4ba6c0:	eb04925b 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  4ba6c4:	e3a03000 	mov	r3, #0	; 0x0
  4ba6c8:	e5843018 	str	r3, [r4, #24]
  4ba6cc:	e8bd8010 	pop	{r4, pc}
  4ba6d0:	009cf608 	.word	0x009cf608
  4ba6d4:	009ce3e8 	.word	0x009ce3e8
