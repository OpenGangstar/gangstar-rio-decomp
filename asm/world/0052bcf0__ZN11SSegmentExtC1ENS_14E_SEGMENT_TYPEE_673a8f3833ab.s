/* _ZN11SSegmentExtC1ENS_14E_SEGMENT_TYPEE
 * SSegmentExt::SSegmentExt(SSegmentExt::E_SEGMENT_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14415
 * Address: 0x0052bcf0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14415
 * Status: analysis listing
 */

0052bcf0 <_ZN11SSegmentExtC1ENS_14E_SEGMENT_TYPEE>:
  52bcf0:	e92d4070 	push	{r4, r5, r6, lr}
  52bcf4:	e1a04000 	mov	r4, r0
  52bcf8:	e3a05000 	mov	r5, #0	; 0x0
  52bcfc:	e2800010 	add	r0, r0, #16	; 0x10
  52bd00:	e1c410b0 	strh	r1, [r4]
  52bd04:	e1c450b2 	strh	r5, [r4, #2]
  52bd08:	e5845004 	str	r5, [r4, #4]
  52bd0c:	e5845008 	str	r5, [r4, #8]
  52bd10:	e584500c 	str	r5, [r4, #12]
  52bd14:	eb0009a0 	bl	52e39c <_ZN13SegmentHandleC1Ev>
  52bd18:	e3043745 	movw	r3, #18245	; 0x4745
  52bd1c:	e3453345 	movt	r3, #21317	; 0x5345
  52bd20:	e5845020 	str	r5, [r4, #32]
  52bd24:	e5843028 	str	r3, [r4, #40]
  52bd28:	e1a00004 	mov	r0, r4
  52bd2c:	e3e03000 	mvn	r3, #0	; 0x0
  52bd30:	e5845018 	str	r5, [r4, #24]
  52bd34:	e584501c 	str	r5, [r4, #28]
  52bd38:	e5843024 	str	r3, [r4, #36]
  52bd3c:	e8bd8070 	pop	{r4, r5, r6, pc}
