/* _ZN16InGameTextLayout8setTimerEbiii
 * InGameTextLayout::setTimer(bool, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 21501
 * Address: 0x005bd3d0  Size: 0x100
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 21501
 * Status: analysis listing
 */

005bd3d0 <_ZN16InGameTextLayout8setTimerEbiii>:
  5bd3d0:	ee052a90 	fmsr	s11, r2
  5bd3d4:	eeb87be5 	fsitod	d7, s11
  5bd3d8:	e59f20e8 	ldr	r2, [pc, #232]	; 5bd4c8 <_ZN16InGameTextLayout8setTimerEbiii+0xf8>
  5bd3dc:	ee053a90 	fmsr	s11, r3
  5bd3e0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5bd3e4:	e79f6002 	ldr	r6, [pc, r2]
  5bd3e8:	e24dd064 	sub	sp, sp, #100	; 0x64
  5bd3ec:	e3a0e002 	mov	lr, #2	; 0x2
  5bd3f0:	e28dc060 	add	ip, sp, #96	; 0x60
  5bd3f4:	e3a02000 	mov	r2, #0	; 0x0
  5bd3f8:	e5cd1004 	strb	r1, [sp, #4]
  5bd3fc:	e1a07000 	mov	r7, r0
  5bd400:	eeb86be5 	fsitod	d6, s11
  5bd404:	e5961000 	ldr	r1, [r6]
  5bd408:	ed8d7b04 	vstr	d7, [sp, #16]
  5bd40c:	ed9d7a1e 	flds	s14, [sp, #120]
  5bd410:	e5cde00c 	strb	lr, [sp, #12]
  5bd414:	e3a03001 	mov	r3, #1	; 0x1
  5bd418:	e5cde018 	strb	lr, [sp, #24]
  5bd41c:	e28d5038 	add	r5, sp, #56	; 0x38
  5bd420:	e5cd2001 	strb	r2, [sp, #1]
  5bd424:	e1a0400d 	mov	r4, sp
  5bd428:	e5cd200d 	strb	r2, [sp, #13]
  5bd42c:	e58d105c 	str	r1, [sp, #92]
  5bd430:	eeb87bc7 	fsitod	d7, s14
  5bd434:	ec510b16 	vmov	r0, r1, d6
  5bd438:	e5cd3000 	strb	r3, [sp]
  5bd43c:	e28d301c 	add	r3, sp, #28	; 0x1c
  5bd440:	e5cd2019 	strb	r2, [sp, #25]
  5bd444:	e16c03f0 	strd	r0, [ip, #-48]!
  5bd448:	e89c0003 	ldm	ip, {r0, r1}
  5bd44c:	e5cde024 	strb	lr, [sp, #36]
  5bd450:	e5cd2025 	strb	r2, [sp, #37]
  5bd454:	e8830003 	stm	r3, {r0, r1}
  5bd458:	e1a00005 	mov	r0, r5
  5bd45c:	e5971004 	ldr	r1, [r7, #4]
  5bd460:	ed8d7b0a 	vstr	d7, [sp, #40]
  5bd464:	ed8d7b0c 	vstr	d7, [sp, #48]
  5bd468:	eb1183e6 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5bd46c:	e59f1058 	ldr	r1, [pc, #88]	; 5bd4cc <_ZN16InGameTextLayout8setTimerEbiii+0xfc>
  5bd470:	e1a0200d 	mov	r2, sp
  5bd474:	e3a03004 	mov	r3, #4	; 0x4
  5bd478:	e1a00005 	mov	r0, r5
  5bd47c:	e08f1001 	add	r1, pc, r1
  5bd480:	eb0f75a9 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bd484:	e1a00005 	mov	r0, r5
  5bd488:	eb0f7156 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bd48c:	e28d0024 	add	r0, sp, #36	; 0x24
  5bd490:	eb116d0c 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd494:	e28d0018 	add	r0, sp, #24	; 0x18
  5bd498:	eb116d0a 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd49c:	e28d000c 	add	r0, sp, #12	; 0xc
  5bd4a0:	eb116d08 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd4a4:	e1a0000d 	mov	r0, sp
  5bd4a8:	eb116d06 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bd4ac:	e59d205c 	ldr	r2, [sp, #92]
  5bd4b0:	e5963000 	ldr	r3, [r6]
  5bd4b4:	e1520003 	cmp	r2, r3
  5bd4b8:	1a000001 	bne	5bd4c4 <_ZN16InGameTextLayout8setTimerEbiii+0xf4>
  5bd4bc:	e28dd064 	add	sp, sp, #100	; 0x64
  5bd4c0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5bd4c4:	ebf6cd58 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5bd4c8:	008cc0f8 	.word	0x008cc0f8
  5bd4cc:	00794500 	.word	0x00794500
