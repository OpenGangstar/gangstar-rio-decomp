/* _ZN11LightValues9serializeER10DataStream
 * LightValues::serialize(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3536
 * Address: 0x0050d520  Size: 0xac
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:LightValues
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 3536
 * Status: analysis listing
 */

0050d520 <_ZN11LightValues9serializeER10DataStream>:
  50d520:	e92d4070 	push	{r4, r5, r6, lr}
  50d524:	e1a04000 	mov	r4, r0
  50d528:	e1a05001 	mov	r5, r1
  50d52c:	e1a00001 	mov	r0, r1
  50d530:	e5d41000 	ldrb	r1, [r4]
  50d534:	eb00a086 	bl	535754 <_ZN10DataStream12WriteBooleanEb>
  50d538:	e1a00005 	mov	r0, r5
  50d53c:	e5d41004 	ldrb	r1, [r4, #4]
  50d540:	eb00a086 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d544:	e1a00005 	mov	r0, r5
  50d548:	e5d41005 	ldrb	r1, [r4, #5]
  50d54c:	eb00a083 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d550:	e1a00005 	mov	r0, r5
  50d554:	e5d41006 	ldrb	r1, [r4, #6]
  50d558:	eb00a080 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d55c:	e1a00005 	mov	r0, r5
  50d560:	e5d41008 	ldrb	r1, [r4, #8]
  50d564:	eb00a07d 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d568:	e1a00005 	mov	r0, r5
  50d56c:	e5d41009 	ldrb	r1, [r4, #9]
  50d570:	eb00a07a 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d574:	e1a00005 	mov	r0, r5
  50d578:	e5d4100a 	ldrb	r1, [r4, #10]
  50d57c:	eb00a077 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d580:	e1a00005 	mov	r0, r5
  50d584:	e5d4100c 	ldrb	r1, [r4, #12]
  50d588:	eb00a074 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d58c:	e1a00005 	mov	r0, r5
  50d590:	e5d4100d 	ldrb	r1, [r4, #13]
  50d594:	eb00a071 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d598:	e1a00005 	mov	r0, r5
  50d59c:	e5d4100e 	ldrb	r1, [r4, #14]
  50d5a0:	eb00a06e 	bl	535760 <_ZN10DataStream9WriteByteEi>
  50d5a4:	e1a00005 	mov	r0, r5
  50d5a8:	e5941010 	ldr	r1, [r4, #16]
  50d5ac:	eb00a094 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50d5b0:	e1a00005 	mov	r0, r5
  50d5b4:	e5941014 	ldr	r1, [r4, #20]
  50d5b8:	eb00a091 	bl	535804 <_ZN10DataStream10WriteFloatEf>
  50d5bc:	e1a00005 	mov	r0, r5
  50d5c0:	e5941018 	ldr	r1, [r4, #24]
  50d5c4:	e8bd4070 	pop	{r4, r5, r6, lr}
  50d5c8:	ea00a08d 	b	535804 <_ZN10DataStream10WriteFloatEf>
