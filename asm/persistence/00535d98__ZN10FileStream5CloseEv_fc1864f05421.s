/* _ZN10FileStream5CloseEv
 * FileStream::Close()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11644
 * Address: 0x00535d98  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11644
 * Status: analysis listing
 */

00535d98 <_ZN10FileStream5CloseEv>:
  535d98:	e92d4010 	push	{r4, lr}
  535d9c:	e5d03004 	ldrb	r3, [r0, #4]
  535da0:	e1a04000 	mov	r4, r0
  535da4:	e3530000 	cmp	r3, #0	; 0x0
  535da8:	0a000005 	beq	535dc4 <_ZN10FileStream5CloseEv+0x2c>
  535dac:	e5900578 	ldr	r0, [r0, #1400]
  535db0:	e3500000 	cmp	r0, #0	; 0x0
  535db4:	0a000002 	beq	535dc4 <_ZN10FileStream5CloseEv+0x2c>
  535db8:	e3a03000 	mov	r3, #0	; 0x0
  535dbc:	e5843578 	str	r3, [r4, #1400]
  535dc0:	ebf94e05 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  535dc4:	e2840008 	add	r0, r4, #8	; 0x8
  535dc8:	eb0f5e7f 	bl	90d7cc <_ZN3glf10FileStream5CloseEv>
  535dcc:	e3a03000 	mov	r3, #0	; 0x0
  535dd0:	e5c43004 	strb	r3, [r4, #4]
  535dd4:	e8bd8010 	pop	{r4, pc}
