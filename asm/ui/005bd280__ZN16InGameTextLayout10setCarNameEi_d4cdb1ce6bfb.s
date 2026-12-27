/* _ZN16InGameTextLayout10setCarNameEi
 * InGameTextLayout::setCarName(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21332
 * Address: 0x005bd280  Size: 0x150
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21332
 * Status: analysis listing
 */

005bd280 <_ZN16InGameTextLayout10setCarNameEi>:
  5bd280:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5bd284:	e59f412c 	ldr	r4, [pc, #300]	; 5bd3b8 <_ZN16InGameTextLayout10setCarNameEi+0x138>
  5bd288:	e59f812c 	ldr	r8, [pc, #300]	; 5bd3bc <_ZN16InGameTextLayout10setCarNameEi+0x13c>
  5bd28c:	e24dd050 	sub	sp, sp, #80	; 0x50
  5bd290:	e08f4004 	add	r4, pc, r4
  5bd294:	e3710001 	cmn	r1, #1	; 0x1
  5bd298:	e1a0a000 	mov	sl, r0
  5bd29c:	e7943008 	ldr	r3, [r4, r8]
  5bd2a0:	e5933000 	ldr	r3, [r3]
  5bd2a4:	e58d304c 	str	r3, [sp, #76]
  5bd2a8:	0a000033 	beq	5bd37c <_ZN16InGameTextLayout10setCarNameEi+0xfc>
  5bd2ac:	e59f210c 	ldr	r2, [pc, #268]	; 5bd3c0 <_ZN16InGameTextLayout10setCarNameEi+0x140>
  5bd2b0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5bd2b4:	e3403001 	movt	r3, #1	; 0x1
  5bd2b8:	e7942002 	ldr	r2, [r4, r2]
  5bd2bc:	e5922000 	ldr	r2, [r2]
  5bd2c0:	e7920003 	ldr	r0, [r2, r3]
  5bd2c4:	ebfd9c9f 	bl	524548 <_ZNK13StringManager9getStringEi>
  5bd2c8:	e1a01000 	mov	r1, r0
  5bd2cc:	e28d2024 	add	r2, sp, #36	; 0x24
  5bd2d0:	e28d0020 	add	r0, sp, #32	; 0x20
  5bd2d4:	ebf8df5b 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bd2d8:	e1a0000d 	mov	r0, sp
  5bd2dc:	e59d1020 	ldr	r1, [sp, #32]
  5bd2e0:	e3a06000 	mov	r6, #0	; 0x0
  5bd2e4:	e5cd6000 	strb	r6, [sp]
  5bd2e8:	e28d7028 	add	r7, sp, #40	; 0x28
  5bd2ec:	e5cd6001 	strb	r6, [sp, #1]
  5bd2f0:	eb116fed 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5bd2f4:	ed9f7b2d 	vldr	d7, [pc, #180]	; 5bd3b0 <_ZN16InGameTextLayout10setCarNameEi+0x130>
  5bd2f8:	e1a00007 	mov	r0, r7
  5bd2fc:	e59a1004 	ldr	r1, [sl, #4]
  5bd300:	e3a09002 	mov	r9, #2	; 0x2
  5bd304:	e5cd600d 	strb	r6, [sp, #13]
  5bd308:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd30c:	ed8d7b06 	vstr	d7, [sp, #24]
  5bd310:	e5cd900c 	strb	r9, [sp, #12]
  5bd314:	eb11843b 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd318:	e59f10a4 	ldr	r1, [pc, #164]	; 5bd3c4 <_ZN16InGameTextLayout10setCarNameEi+0x144>
  5bd31c:	e1a03009 	mov	r3, r9
  5bd320:	e1a0200d 	mov	r2, sp
  5bd324:	e1a00007 	mov	r0, r7
  5bd328:	e08f1001 	add	r1, pc, r1
  5bd32c:	eb0f75fe 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd330:	e1a00007 	mov	r0, r7
  5bd334:	eb0f71ab 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd338:	e28d000c 	add	r0, sp, #12	; 0xc
  5bd33c:	eb116d61 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd340:	e1a0000d 	mov	r0, sp
  5bd344:	eb116d5f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd348:	e59f3078 	ldr	r3, [pc, #120]	; 5bd3c8 <_ZN16InGameTextLayout10setCarNameEi+0x148>
  5bd34c:	e59d5020 	ldr	r5, [sp, #32]
  5bd350:	e7943003 	ldr	r3, [r4, r3]
  5bd354:	e245500c 	sub	r5, r5, #12	; 0xc
  5bd358:	e1550003 	cmp	r5, r3
  5bd35c:	1a00000a 	bne	5bd38c <_ZN16InGameTextLayout10setCarNameEi+0x10c>
  5bd360:	e7943008 	ldr	r3, [r4, r8]
  5bd364:	e59d204c 	ldr	r2, [sp, #76]
  5bd368:	e5933000 	ldr	r3, [r3]
  5bd36c:	e1520003 	cmp	r2, r3
  5bd370:	1a000004 	bne	5bd388 <_ZN16InGameTextLayout10setCarNameEi+0x108>
  5bd374:	e28dd050 	add	sp, sp, #80	; 0x50
  5bd378:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5bd37c:	e59f1048 	ldr	r1, [pc, #72]	; 5bd3cc <_ZN16InGameTextLayout10setCarNameEi+0x14c>
  5bd380:	e08f1001 	add	r1, pc, r1
  5bd384:	eaffffd0 	b	5bd2cc <_ZN16InGameTextLayout10setCarNameEi+0x4c>
  5bd388:	ebf6cda7 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd38c:	e2850008 	add	r0, r5, #8	; 0x8
  5bd390:	e3e01000 	mvn	r1, #0	; 0x0
  5bd394:	eb1b1ad1 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bd398:	e1500006 	cmp	r0, r6
  5bd39c:	caffffef 	bgt	5bd360 <_ZN16InGameTextLayout10setCarNameEi+0xe0>
  5bd3a0:	e1a00005 	mov	r0, r5
  5bd3a4:	e1a01006 	mov	r1, r6
  5bd3a8:	ebf73bf4 	bl	38c380 <_Z10CustomFreePvi>
  5bd3ac:	eaffffeb 	b	5bd360 <_ZN16InGameTextLayout10setCarNameEi+0xe0>
  5bd3b0:	00000000 	.word	0x00000000
  5bd3b4:	00000000 	.word	0x00000000
  5bd3b8:	008c8214 	.word	0x008c8214
  5bd3bc:	00004038 	.word	0x00004038
  5bd3c0:	000047e0 	.word	0x000047e0
  5bd3c4:	00794620 	.word	0x00794620
  5bd3c8:	000041b8 	.word	0x000041b8
  5bd3cc:	007b7164 	.word	0x007b7164
