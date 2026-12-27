/* _ZN16InGameTextLayout14showConfirmBoxEi
 * InGameTextLayout::showConfirmBox(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 812
 * Address: 0x005be630  Size: 0xe8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 812
 * Status: analysis listing
 */

005be630 <_ZN16InGameTextLayout14showConfirmBoxEi>:
  5be630:	e59f30d4 	ldr	r3, [pc, #212]	; 5be70c <_ZN16InGameTextLayout14showConfirmBoxEi+0xdc>
  5be634:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5be638:	e79f6003 	ldr	r6, [pc, r3]
  5be63c:	e24dd048 	sub	sp, sp, #72	; 0x48
  5be640:	e1a0a000 	mov	sl, r0
  5be644:	e5963000 	ldr	r3, [r6]
  5be648:	e1a09001 	mov	r9, r1
  5be64c:	e3a07000 	mov	r7, #0	; 0x0
  5be650:	e28d5020 	add	r5, sp, #32	; 0x20
  5be654:	e3a08002 	mov	r8, #2	; 0x2
  5be658:	e1a0400d 	mov	r4, sp
  5be65c:	e58d3044 	str	r3, [sp, #68]
  5be660:	ebf748e9 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  5be664:	e3a02001 	mov	r2, #1	; 0x1
  5be668:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5be66c:	e3403001 	movt	r3, #1	; 0x1
  5be670:	e1a01009 	mov	r1, r9
  5be674:	e5c020f8 	strb	r2, [r0, #248]
  5be678:	e59f2090 	ldr	r2, [pc, #144]	; 5be710 <_ZN16InGameTextLayout14showConfirmBoxEi+0xe0>
  5be67c:	e79f2002 	ldr	r2, [pc, r2]
  5be680:	e5922000 	ldr	r2, [r2]
  5be684:	e7920003 	ldr	r0, [r2, r3]
  5be688:	ebfd97ae 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be68c:	e5cd7000 	strb	r7, [sp]
  5be690:	e5cd7001 	strb	r7, [sp, #1]
  5be694:	e1a01000 	mov	r1, r0
  5be698:	e1a0000d 	mov	r0, sp
  5be69c:	eb116b02 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be6a0:	eeb27b0e 	fconstd	d7, #46
  5be6a4:	e59a1004 	ldr	r1, [sl, #4]
  5be6a8:	e1a00005 	mov	r0, r5
  5be6ac:	e5cd700d 	strb	r7, [sp, #13]
  5be6b0:	e5cd800c 	strb	r8, [sp, #12]
  5be6b4:	ed8d7b04 	vstr	d7, [sp, #16]
  5be6b8:	ed8d7b06 	vstr	d7, [sp, #24]
  5be6bc:	eb117f51 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5be6c0:	e59f104c 	ldr	r1, [pc, #76]	; 5be714 <_ZN16InGameTextLayout14showConfirmBoxEi+0xe4>
  5be6c4:	e1a03008 	mov	r3, r8
  5be6c8:	e1a0200d 	mov	r2, sp
  5be6cc:	e1a00005 	mov	r0, r5
  5be6d0:	e08f1001 	add	r1, pc, r1
  5be6d4:	eb0f7114 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5be6d8:	e1a00005 	mov	r0, r5
  5be6dc:	eb0f6cc1 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5be6e0:	e28d000c 	add	r0, sp, #12	; 0xc
  5be6e4:	eb116877 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be6e8:	e1a0000d 	mov	r0, sp
  5be6ec:	eb116875 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5be6f0:	e59d2044 	ldr	r2, [sp, #68]
  5be6f4:	e5963000 	ldr	r3, [r6]
  5be6f8:	e1520003 	cmp	r2, r3
  5be6fc:	1a000001 	bne	5be708 <_ZN16InGameTextLayout14showConfirmBoxEi+0xd8>
  5be700:	e28dd048 	add	sp, sp, #72	; 0x48
  5be704:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5be708:	ebf6c8c7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5be70c:	008caea4 	.word	0x008caea4
  5be710:	008cb608 	.word	0x008cb608
  5be714:	00793278 	.word	0x00793278
