/* _ZN9MenuFlashC1ER7MenuMgr
 * MenuFlash::MenuFlash(MenuMgr&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19598
 * Address: 0x005b9468  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19598
 * Status: analysis listing
 */

005b9468 <_ZN9MenuFlashC1ER7MenuMgr>:
  5b9468:	e92d4070 	push	{r4, r5, r6, lr}
  5b946c:	e59f4030 	ldr	r4, [pc, #48]	; 5b94a4 <_ZN9MenuFlashC1ER7MenuMgr+0x3c>
  5b9470:	e1a05000 	mov	r5, r0
  5b9474:	e1a06001 	mov	r6, r1
  5b9478:	eb11881e 	bl	a1b4f8 <_ZN7gameswf7FlashFXC2Ev>
  5b947c:	e59f3024 	ldr	r3, [pc, #36]	; 5b94a8 <_ZN9MenuFlashC1ER7MenuMgr+0x40>
  5b9480:	e08f4004 	add	r4, pc, r4
  5b9484:	e5856110 	str	r6, [r5, #272]
  5b9488:	e1a00005 	mov	r0, r5
  5b948c:	e7943003 	ldr	r3, [r4, r3]
  5b9490:	e2832070 	add	r2, r3, #112	; 0x70
  5b9494:	e2833008 	add	r3, r3, #8	; 0x8
  5b9498:	e58520ec 	str	r2, [r5, #236]
  5b949c:	e5853000 	str	r3, [r5]
  5b94a0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b94a4:	008cc024 	.word	0x008cc024
  5b94a8:	0000189c 	.word	0x0000189c
