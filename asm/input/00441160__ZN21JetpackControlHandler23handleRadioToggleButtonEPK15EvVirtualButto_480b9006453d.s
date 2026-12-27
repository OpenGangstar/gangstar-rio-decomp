/* _ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton
 * JetpackControlHandler::handleRadioToggleButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33281
 * Address: 0x00441160  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:JetpackControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33281
 * Status: analysis listing
 */

00441160 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>:
  441160:	e92d4010 	push	{r4, lr}
  441164:	e5913008 	ldr	r3, [r1, #8]
  441168:	e59f4090 	ldr	r4, [pc, #144]	; 441200 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa0>
  44116c:	e3530002 	cmp	r3, #2	; 0x2
  441170:	e08f4004 	add	r4, pc, r4
  441174:	18bd8010 	popne	{r4, pc}
  441178:	ebfd265e 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  44117c:	e59030a4 	ldr	r3, [r0, #164]
  441180:	e59330c0 	ldr	r3, [r3, #192]
  441184:	e3130001 	tst	r3, #1	; 0x1
  441188:	0a00000d 	beq	4411c4 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x64>
  44118c:	ebfd3ee7 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  441190:	eb040944 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  441194:	e59f3068 	ldr	r3, [pc, #104]	; 441204 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa4>
  441198:	e7943003 	ldr	r3, [r4, r3]
  44119c:	e5933000 	ldr	r3, [r3]
  4411a0:	e1a00003 	mov	r0, r3
  4411a4:	e5933000 	ldr	r3, [r3]
  4411a8:	e1a0e00f 	mov	lr, pc
  4411ac:	e593f140 	ldr	pc, [r3, #320]
  4411b0:	e59f3050 	ldr	r3, [pc, #80]	; 441208 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa8>
  4411b4:	e3a02000 	mov	r2, #0	; 0x0
  4411b8:	e7943003 	ldr	r3, [r4, r3]
  4411bc:	e5c32000 	strb	r2, [r3]
  4411c0:	e8bd8010 	pop	{r4, pc}
  4411c4:	ebfd3ed9 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4411c8:	e3e01000 	mvn	r1, #0	; 0x0
  4411cc:	eb0408fa 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  4411d0:	e59f302c 	ldr	r3, [pc, #44]	; 441204 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa4>
  4411d4:	e7943003 	ldr	r3, [r4, r3]
  4411d8:	e5933000 	ldr	r3, [r3]
  4411dc:	e1a00003 	mov	r0, r3
  4411e0:	e5933000 	ldr	r3, [r3]
  4411e4:	e1a0e00f 	mov	lr, pc
  4411e8:	e593f140 	ldr	pc, [r3, #320]
  4411ec:	e59f3014 	ldr	r3, [pc, #20]	; 441208 <_ZN21JetpackControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa8>
  4411f0:	e3a02001 	mov	r2, #1	; 0x1
  4411f4:	e7943003 	ldr	r3, [r4, r3]
  4411f8:	e5c32000 	strb	r2, [r3]
  4411fc:	e8bd8010 	pop	{r4, pc}
  441200:	00a44334 	.word	0x00a44334
  441204:	00003748 	.word	0x00003748
  441208:	000005b8 	.word	0x000005b8
