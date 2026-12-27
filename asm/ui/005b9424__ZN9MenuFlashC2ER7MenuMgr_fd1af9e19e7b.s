/* _ZN9MenuFlashC2ER7MenuMgr
 * MenuFlash::MenuFlash(MenuMgr&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29688
 * Address: 0x005b9424  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFlash
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 29688
 * Status: analysis listing
 */

005b9424 <_ZN9MenuFlashC2ER7MenuMgr>:
  5b9424:	e92d4070 	push	{r4, r5, r6, lr}
  5b9428:	e59f4030 	ldr	r4, [pc, #48]	; 5b9460 <_ZN9MenuFlashC2ER7MenuMgr+0x3c>
  5b942c:	e1a05000 	mov	r5, r0
  5b9430:	e1a06001 	mov	r6, r1
  5b9434:	eb11882f 	bl	a1b4f8 <_ZN7gameswf7FlashFXC2Ev>
  5b9438:	e59f3024 	ldr	r3, [pc, #36]	; 5b9464 <_ZN9MenuFlashC2ER7MenuMgr+0x40>
  5b943c:	e08f4004 	add	r4, pc, r4
  5b9440:	e5856110 	str	r6, [r5, #272]
  5b9444:	e1a00005 	mov	r0, r5
  5b9448:	e7943003 	ldr	r3, [r4, r3]
  5b944c:	e2832070 	add	r2, r3, #112	; 0x70
  5b9450:	e2833008 	add	r3, r3, #8	; 0x8
  5b9454:	e58520ec 	str	r2, [r5, #236]
  5b9458:	e5853000 	str	r3, [r5]
  5b945c:	e8bd8070 	pop	{r4, r5, r6, pc}
  5b9460:	008cc068 	.word	0x008cc068
  5b9464:	0000189c 	.word	0x0000189c
