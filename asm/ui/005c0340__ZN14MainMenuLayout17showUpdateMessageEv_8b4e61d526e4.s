/* _ZN14MainMenuLayout17showUpdateMessageEv
 * MainMenuLayout::showUpdateMessage()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9312
 * Address: 0x005c0340  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MainMenuLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9312
 * Status: analysis listing
 */

005c0340 <_ZN14MainMenuLayout17showUpdateMessageEv>:
  5c0340:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5c0344:	e59f4124 	ldr	r4, [pc, #292]	; 5c0470 <_ZN14MainMenuLayout17showUpdateMessageEv+0x130>
  5c0348:	e59f9124 	ldr	r9, [pc, #292]	; 5c0474 <_ZN14MainMenuLayout17showUpdateMessageEv+0x134>
  5c034c:	e1a0a000 	mov	sl, r0
  5c0350:	e59f2120 	ldr	r2, [pc, #288]	; 5c0478 <_ZN14MainMenuLayout17showUpdateMessageEv+0x138>
  5c0354:	e08f4004 	add	r4, pc, r4
  5c0358:	e3a0c001 	mov	ip, #1	; 0x1
  5c035c:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5c0360:	e7940009 	ldr	r0, [r4, r9]
  5c0364:	e24dd058 	sub	sp, sp, #88	; 0x58
  5c0368:	e7942002 	ldr	r2, [r4, r2]
  5c036c:	e3403001 	movt	r3, #1	; 0x1
  5c0370:	e3041006 	movw	r1, #16390	; 0x4006
  5c0374:	e3a07000 	mov	r7, #0	; 0x0
  5c0378:	e5900000 	ldr	r0, [r0]
  5c037c:	e28d6030 	add	r6, sp, #48	; 0x30
  5c0380:	e5cac009 	strb	ip, [sl, #9]
  5c0384:	e3a08002 	mov	r8, #2	; 0x2
  5c0388:	e5922000 	ldr	r2, [r2]
  5c038c:	e58d0054 	str	r0, [sp, #84]
  5c0390:	e7920003 	ldr	r0, [r2, r3]
  5c0394:	ebfd906b 	bl	524548 <_ZNK13StringManager9getStringEi>
  5c0398:	e28d202c 	add	r2, sp, #44	; 0x2c
  5c039c:	e1a01000 	mov	r1, r0
  5c03a0:	e28d0024 	add	r0, sp, #36	; 0x24
  5c03a4:	eb1ab95c 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  5c03a8:	e1a0000d 	mov	r0, sp
  5c03ac:	e59d1024 	ldr	r1, [sp, #36]
  5c03b0:	e5cd7000 	strb	r7, [sp]
  5c03b4:	e5cd7001 	strb	r7, [sp, #1]
  5c03b8:	eb1163bb 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5c03bc:	ed9f7b29 	vldr	d7, [pc, #164]	; 5c0468 <_ZN14MainMenuLayout17showUpdateMessageEv+0x128>
  5c03c0:	e1a00006 	mov	r0, r6
  5c03c4:	e59a1004 	ldr	r1, [sl, #4]
  5c03c8:	e5cd700d 	strb	r7, [sp, #13]
  5c03cc:	ed8d7b04 	vstr	d7, [sp, #16]
  5c03d0:	ed8d7b06 	vstr	d7, [sp, #24]
  5c03d4:	e5cd800c 	strb	r8, [sp, #12]
  5c03d8:	eb11780a 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5c03dc:	e59f1098 	ldr	r1, [pc, #152]	; 5c047c <_ZN14MainMenuLayout17showUpdateMessageEv+0x13c>
  5c03e0:	e1a03008 	mov	r3, r8
  5c03e4:	e1a0200d 	mov	r2, sp
  5c03e8:	e1a00006 	mov	r0, r6
  5c03ec:	e08f1001 	add	r1, pc, r1
  5c03f0:	eb0f69cd 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5c03f4:	e1a00006 	mov	r0, r6
  5c03f8:	eb0f657a 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5c03fc:	e28d000c 	add	r0, sp, #12	; 0xc
  5c0400:	eb116130 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c0404:	e1a0000d 	mov	r0, sp
  5c0408:	eb11612e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5c040c:	e59f306c 	ldr	r3, [pc, #108]	; 5c0480 <_ZN14MainMenuLayout17showUpdateMessageEv+0x140>
  5c0410:	e59d5024 	ldr	r5, [sp, #36]
  5c0414:	e7943003 	ldr	r3, [r4, r3]
  5c0418:	e245500c 	sub	r5, r5, #12	; 0xc
  5c041c:	e1550003 	cmp	r5, r3
  5c0420:	1a000006 	bne	5c0440 <_ZN14MainMenuLayout17showUpdateMessageEv+0x100>
  5c0424:	e7943009 	ldr	r3, [r4, r9]
  5c0428:	e59d2054 	ldr	r2, [sp, #84]
  5c042c:	e5933000 	ldr	r3, [r3]
  5c0430:	e1520003 	cmp	r2, r3
  5c0434:	1a00000a 	bne	5c0464 <_ZN14MainMenuLayout17showUpdateMessageEv+0x124>
  5c0438:	e28dd058 	add	sp, sp, #88	; 0x58
  5c043c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  5c0440:	e2850008 	add	r0, r5, #8	; 0x8
  5c0444:	e3e01000 	mvn	r1, #0	; 0x0
  5c0448:	eb1b0ea4 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5c044c:	e1500007 	cmp	r0, r7
  5c0450:	cafffff3 	bgt	5c0424 <_ZN14MainMenuLayout17showUpdateMessageEv+0xe4>
  5c0454:	e1a00005 	mov	r0, r5
  5c0458:	e28d1028 	add	r1, sp, #40	; 0x28
  5c045c:	eb1ab6c4 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  5c0460:	eaffffef 	b	5c0424 <_ZN14MainMenuLayout17showUpdateMessageEv+0xe4>
  5c0464:	ebf6c170 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5c0468:	00000000 	.word	0x00000000
  5c046c:	00000000 	.word	0x00000000
  5c0470:	008c5150 	.word	0x008c5150
  5c0474:	00004038 	.word	0x00004038
  5c0478:	000047e0 	.word	0x000047e0
  5c047c:	00791798 	.word	0x00791798
  5c0480:	00004b4c 	.word	0x00004b4c
