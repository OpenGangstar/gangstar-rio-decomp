/* _ZN14MainMenuLayout16popConfirmScreenEv
 * MainMenuLayout::popConfirmScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26610
 * Address: 0x005c0558  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26610
 * Status: analysis listing
 */

005c0558 <_ZN14MainMenuLayout16popConfirmScreenEv>:
  5c0558:	e92d4070 	push	{r4, r5, r6, lr}
  5c055c:	e59f40b8 	ldr	r4, [pc, #184]	; 5c061c <_ZN14MainMenuLayout16popConfirmScreenEv+0xc4>
  5c0560:	e59f30b8 	ldr	r3, [pc, #184]	; 5c0620 <_ZN14MainMenuLayout16popConfirmScreenEv+0xc8>
  5c0564:	e24dd050 	sub	sp, sp, #80	; 0x50
  5c0568:	e08f4004 	add	r4, pc, r4
  5c056c:	e59f60b0 	ldr	r6, [pc, #176]	; 5c0624 <_ZN14MainMenuLayout16popConfirmScreenEv+0xcc>
  5c0570:	e7942003 	ldr	r2, [r4, r3]
  5c0574:	e7943006 	ldr	r3, [r4, r6]
  5c0578:	e5922000 	ldr	r2, [r2]
  5c057c:	e5933000 	ldr	r3, [r3]
  5c0580:	e3520001 	cmp	r2, #1	; 0x1
  5c0584:	e58d304c 	str	r3, [sp, #76]
  5c0588:	0a000015 	beq	5c05e4 <_ZN14MainMenuLayout16popConfirmScreenEv+0x8c>
  5c058c:	e28d5004 	add	r5, sp, #4	; 0x4
  5c0590:	e5901004 	ldr	r1, [r0, #4]
  5c0594:	e1a00005 	mov	r0, r5
  5c0598:	eb11779a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c059c:	e59f1084 	ldr	r1, [pc, #132]	; 5c0628 <_ZN14MainMenuLayout16popConfirmScreenEv+0xd0>
  5c05a0:	e3a02000 	mov	r2, #0	; 0x0
  5c05a4:	e1a00005 	mov	r0, r5
  5c05a8:	e08f1001 	add	r1, pc, r1
  5c05ac:	e1a03002 	mov	r3, r2
  5c05b0:	eb0f695d 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c05b4:	e1a00005 	mov	r0, r5
  5c05b8:	eb0f650a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c05bc:	ebf74112 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5c05c0:	e7943006 	ldr	r3, [r4, r6]
  5c05c4:	e3a02001 	mov	r2, #1	; 0x1
  5c05c8:	e5c020f8 	strb	r2, [r0, #248]
  5c05cc:	e59d204c 	ldr	r2, [sp, #76]
  5c05d0:	e5933000 	ldr	r3, [r3]
  5c05d4:	e1520003 	cmp	r2, r3
  5c05d8:	1a00000e 	bne	5c0618 <_ZN14MainMenuLayout16popConfirmScreenEv+0xc0>
  5c05dc:	e28dd050 	add	sp, sp, #80	; 0x50
  5c05e0:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c05e4:	e28d5028 	add	r5, sp, #40	; 0x28
  5c05e8:	e5901004 	ldr	r1, [r0, #4]
  5c05ec:	e1a00005 	mov	r0, r5
  5c05f0:	eb117784 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c05f4:	e59f1030 	ldr	r1, [pc, #48]	; 5c062c <_ZN14MainMenuLayout16popConfirmScreenEv+0xd4>
  5c05f8:	e3a02000 	mov	r2, #0	; 0x0
  5c05fc:	e1a00005 	mov	r0, r5
  5c0600:	e08f1001 	add	r1, pc, r1
  5c0604:	e1a03002 	mov	r3, r2
  5c0608:	eb0f6947 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c060c:	e1a00005 	mov	r0, r5
  5c0610:	eb0f64f4 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c0614:	eaffffe8 	b	5c05bc <_ZN14MainMenuLayout16popConfirmScreenEv+0x64>
  5c0618:	ebf6c103 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c061c:	008c4f3c 	.word	0x008c4f3c
  5c0620:	00002ec0 	.word	0x00002ec0
  5c0624:	00004038 	.word	0x00004038
  5c0628:	0076a110 	.word	0x0076a110
  5c062c:	0076a0d0 	.word	0x0076a0d0
