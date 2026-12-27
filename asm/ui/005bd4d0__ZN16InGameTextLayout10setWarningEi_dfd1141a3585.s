/* _ZN16InGameTextLayout10setWarningEi
 * InGameTextLayout::setWarning(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2683
 * Address: 0x005bd4d0  Size: 0x148
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2683
 * Status: analysis listing
 */

005bd4d0 <_ZN16InGameTextLayout10setWarningEi>:
  5bd4d0:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5bd4d4:	e59f4124 	ldr	r4, [pc, #292]	; 5bd600 <_ZN16InGameTextLayout10setWarningEi+0x130>
  5bd4d8:	e59f8124 	ldr	r8, [pc, #292]	; 5bd604 <_ZN16InGameTextLayout10setWarningEi+0x134>
  5bd4dc:	e24dd054 	sub	sp, sp, #84	; 0x54
  5bd4e0:	e08f4004 	add	r4, pc, r4
  5bd4e4:	e3710001 	cmn	r1, #1	; 0x1
  5bd4e8:	e1a0a000 	mov	sl, r0
  5bd4ec:	e7943008 	ldr	r3, [r4, r8]
  5bd4f0:	e5933000 	ldr	r3, [r3]
  5bd4f4:	e58d304c 	str	r3, [sp, #76]
  5bd4f8:	0a000033 	beq	5bd5cc <_ZN16InGameTextLayout10setWarningEi+0xfc>
  5bd4fc:	e59f2104 	ldr	r2, [pc, #260]	; 5bd608 <_ZN16InGameTextLayout10setWarningEi+0x138>
  5bd500:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bd504:	e3403001 	movt	r3, #1	; 0x1
  5bd508:	e7942002 	ldr	r2, [r4, r2]
  5bd50c:	e5922000 	ldr	r2, [r2]
  5bd510:	e7920003 	ldr	r0, [r2, r3]
  5bd514:	ebfd9c0b 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bd518:	e1a01000 	mov	r1, r0
  5bd51c:	e28d2024 	add	r2, sp, #36	; 0x24
  5bd520:	e28d0020 	add	r0, sp, #32	; 0x20
  5bd524:	ebf8dec7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bd528:	e1a0000d 	mov	r0, sp
  5bd52c:	e59d1020 	ldr	r1, [sp, #32]
  5bd530:	e3a06000 	mov	r6, #0	; 0x0
  5bd534:	e5cd6000 	strb	r6, [sp]
  5bd538:	e28d7028 	add	r7, sp, #40	; 0x28
  5bd53c:	e5cd6001 	strb	r6, [sp, #1]
  5bd540:	eb116f59 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd544:	eeb17b0c 	fconstd	d7, #28
  5bd548:	e59a1004 	ldr	r1, [sl, #4]
  5bd54c:	e1a00007 	mov	r0, r7
  5bd550:	e3a0a002 	mov	sl, #2	; 0x2
  5bd554:	e5cd600d 	strb	r6, [sp, #13]
  5bd558:	e5cda00c 	strb	sl, [sp, #12]
  5bd55c:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd560:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd564:	eb1183a7 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd568:	e59f109c 	ldr	r1, [pc, #156]	; 5bd60c <_ZN16InGameTextLayout10setWarningEi+0x13c>
  5bd56c:	e1a0300a 	mov	r3, sl
  5bd570:	e1a0200d 	mov	r2, sp
  5bd574:	e1a00007 	mov	r0, r7
  5bd578:	e08f1001 	add	r1, pc, r1
  5bd57c:	eb0f756a 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd580:	e1a00007 	mov	r0, r7
  5bd584:	eb0f7117 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd588:	e28d000c 	add	r0, sp, #12	; 0xc
  5bd58c:	eb116ccd 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd590:	e1a0000d 	mov	r0, sp
  5bd594:	eb116ccb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd598:	e59f3070 	ldr	r3, [pc, #112]	; 5bd610 <_ZN16InGameTextLayout10setWarningEi+0x140>
  5bd59c:	e59d5020 	ldr	r5, [sp, #32]
  5bd5a0:	e7943003 	ldr	r3, [r4, r3]
  5bd5a4:	e245500c 	sub	r5, r5, #12	; 0xc
  5bd5a8:	e1550003 	cmp	r5, r3
  5bd5ac:	1a00000a 	bne	5bd5dc <_ZN16InGameTextLayout10setWarningEi+0x10c>
  5bd5b0:	e7943008 	ldr	r3, [r4, r8]
  5bd5b4:	e59d204c 	ldr	r2, [sp, #76]
  5bd5b8:	e5933000 	ldr	r3, [r3]
  5bd5bc:	e1520003 	cmp	r2, r3
  5bd5c0:	1a000004 	bne	5bd5d8 <_ZN16InGameTextLayout10setWarningEi+0x108>
  5bd5c4:	e28dd054 	add	sp, sp, #84	; 0x54
  5bd5c8:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bd5cc:	e59f1040 	ldr	r1, [pc, #64]	; 5bd614 <_ZN16InGameTextLayout10setWarningEi+0x144>
  5bd5d0:	e08f1001 	add	r1, pc, r1
  5bd5d4:	eaffffd0 	b	5bd51c <_ZN16InGameTextLayout10setWarningEi+0x4c>
  5bd5d8:	ebf6cd13 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd5dc:	e2850008 	add	r0, r5, #8	; 0x8
  5bd5e0:	e3e01000 	mvn	r1, #0	; 0x0
  5bd5e4:	eb1b1a3d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bd5e8:	e1500006 	cmp	r0, r6
  5bd5ec:	caffffef 	bgt	5bd5b0 <_ZN16InGameTextLayout10setWarningEi+0xe0>
  5bd5f0:	e1a00005 	mov	r0, r5
  5bd5f4:	e1a01006 	mov	r1, r6
  5bd5f8:	ebf73b60 	bl	38c380 <_Z10CustomFreePvi>
  5bd5fc:	eaffffeb 	b	5bd5b0 <_ZN16InGameTextLayout10setWarningEi+0xe0>
  5bd600:	008c7fc4 	.word	0x008c7fc4
  5bd604:	00004038 	.word	0x00004038
  5bd608:	000047e0 	.word	0x000047e0
  5bd60c:	007943d0 	.word	0x007943d0
  5bd610:	000041b8 	.word	0x000041b8
  5bd614:	007b6f14 	.word	0x007b6f14
