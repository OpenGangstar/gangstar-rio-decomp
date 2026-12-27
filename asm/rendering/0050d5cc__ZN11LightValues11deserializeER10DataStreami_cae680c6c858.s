/* _ZN11LightValues11deserializeER10DataStreami
 * LightValues::deserialize(DataStream&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35123
 * Address: 0x0050d5cc  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35123
 * Status: analysis listing
 */

0050d5cc <_ZN11LightValues11deserializeER10DataStreami>:
  50d5cc:	e92d4070 	push	{r4, r5, r6, lr}
  50d5d0:	e1a04000 	mov	r4, r0
  50d5d4:	e1a00001 	mov	r0, r1
  50d5d8:	e1a05001 	mov	r5, r1
  50d5dc:	e1a06002 	mov	r6, r2
  50d5e0:	eb009f5b 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  50d5e4:	e5c40000 	strb	r0, [r4]
  50d5e8:	e1a00005 	mov	r0, r5
  50d5ec:	eb009f5f 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d5f0:	e5c40004 	strb	r0, [r4, #4]
  50d5f4:	e1a00005 	mov	r0, r5
  50d5f8:	eb009f5c 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d5fc:	e5c40005 	strb	r0, [r4, #5]
  50d600:	e1a00005 	mov	r0, r5
  50d604:	eb009f59 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d608:	e5c40006 	strb	r0, [r4, #6]
  50d60c:	e1a00005 	mov	r0, r5
  50d610:	eb009f56 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d614:	e5c40008 	strb	r0, [r4, #8]
  50d618:	e1a00005 	mov	r0, r5
  50d61c:	eb009f53 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d620:	e5c40009 	strb	r0, [r4, #9]
  50d624:	e1a00005 	mov	r0, r5
  50d628:	eb009f50 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d62c:	e3560004 	cmp	r6, #4	; 0x4
  50d630:	e5c4000a 	strb	r0, [r4, #10]
  50d634:	ca00000b 	bgt	50d668 <_ZN11LightValues11deserializeER10DataStreami+0x9c>
  50d638:	e5943008 	ldr	r3, [r4, #8]
  50d63c:	e584300c 	str	r3, [r4, #12]
  50d640:	e1a00005 	mov	r0, r5
  50d644:	eb009f8b 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50d648:	e5840010 	str	r0, [r4, #16]
  50d64c:	e1a00005 	mov	r0, r5
  50d650:	eb009f88 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50d654:	e5840014 	str	r0, [r4, #20]
  50d658:	e1a00005 	mov	r0, r5
  50d65c:	eb009f85 	bl	535478 <_ZN10DataStream9ReadFloatEv>
  50d660:	e5840018 	str	r0, [r4, #24]
  50d664:	e8bd8070 	pop	{r4, r5, r6, pc}
  50d668:	e1a00005 	mov	r0, r5
  50d66c:	eb009f3f 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d670:	e5c4000c 	strb	r0, [r4, #12]
  50d674:	e1a00005 	mov	r0, r5
  50d678:	eb009f3c 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d67c:	e5c4000d 	strb	r0, [r4, #13]
  50d680:	e1a00005 	mov	r0, r5
  50d684:	eb009f39 	bl	535370 <_ZN10DataStream8ReadByteEv>
  50d688:	e5c4000e 	strb	r0, [r4, #14]
  50d68c:	eaffffeb 	b	50d640 <_ZN11LightValues11deserializeER10DataStreami+0x74>
