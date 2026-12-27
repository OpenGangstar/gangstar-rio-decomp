/* _ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton
 * FlyingControlHandler::handleRadioToggleButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33031
 * Address: 0x00440538  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33031
 * Status: analysis listing
 */

00440538 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>:
  440538:	e92d4010 	push	{r4, lr}
  44053c:	e5913008 	ldr	r3, [r1, #8]
  440540:	e59f4090 	ldr	r4, [pc, #144]	; 4405d8 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa0>
  440544:	e3530002 	cmp	r3, #2	; 0x2
  440548:	e08f4004 	add	r4, pc, r4
  44054c:	18bd8010 	popne	{r4, pc}
  440550:	ebfd2968 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  440554:	e59030a4 	ldr	r3, [r0, #164]
  440558:	e59330c0 	ldr	r3, [r3, #192]
  44055c:	e3130001 	tst	r3, #1	; 0x1
  440560:	0a00000d 	beq	44059c <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0x64>
  440564:	ebfd41f1 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  440568:	eb040c4e 	bl	5436a8 <_ZN12SoundManager9stopRadioEv>
  44056c:	e59f3068 	ldr	r3, [pc, #104]	; 4405dc <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa4>
  440570:	e7943003 	ldr	r3, [r4, r3]
  440574:	e5933000 	ldr	r3, [r3]
  440578:	e1a00003 	mov	r0, r3
  44057c:	e5933000 	ldr	r3, [r3]
  440580:	e1a0e00f 	mov	lr, pc
  440584:	e593f140 	ldr	pc, [r3, #320]
  440588:	e59f3050 	ldr	r3, [pc, #80]	; 4405e0 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa8>
  44058c:	e3a02000 	mov	r2, #0	; 0x0
  440590:	e7943003 	ldr	r3, [r4, r3]
  440594:	e5c32000 	strb	r2, [r3]
  440598:	e8bd8010 	pop	{r4, pc}
  44059c:	ebfd41e3 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  4405a0:	e3e01000 	mvn	r1, #0	; 0x0
  4405a4:	eb040c04 	bl	5435bc <_ZN12SoundManager9playRadioEi>
  4405a8:	e59f302c 	ldr	r3, [pc, #44]	; 4405dc <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa4>
  4405ac:	e7943003 	ldr	r3, [r4, r3]
  4405b0:	e5933000 	ldr	r3, [r3]
  4405b4:	e1a00003 	mov	r0, r3
  4405b8:	e5933000 	ldr	r3, [r3]
  4405bc:	e1a0e00f 	mov	lr, pc
  4405c0:	e593f140 	ldr	pc, [r3, #320]
  4405c4:	e59f3014 	ldr	r3, [pc, #20]	; 4405e0 <_ZN20FlyingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton+0xa8>
  4405c8:	e3a02001 	mov	r2, #1	; 0x1
  4405cc:	e7943003 	ldr	r3, [r4, r3]
  4405d0:	e5c32000 	strb	r2, [r3]
  4405d4:	e8bd8010 	pop	{r4, pc}
  4405d8:	00a44f5c 	.word	0x00a44f5c
  4405dc:	00003748 	.word	0x00003748
  4405e0:	000005b8 	.word	0x000005b8
