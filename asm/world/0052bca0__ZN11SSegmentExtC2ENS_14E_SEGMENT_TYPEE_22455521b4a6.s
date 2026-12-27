/* _ZN11SSegmentExtC2ENS_14E_SEGMENT_TYPEE
 * SSegmentExt::SSegmentExt(SSegmentExt::E_SEGMENT_TYPE)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4893
 * Address: 0x0052bca0  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4893
 * Status: analysis listing
 */

0052bca0 <_ZN11SSegmentExtC2ENS_14E_SEGMENT_TYPEE>:
  52bca0:	e92d4070 	push	{r4, r5, r6, lr}
  52bca4:	e1a04000 	mov	r4, r0
  52bca8:	e3a05000 	mov	r5, #0	; 0x0
  52bcac:	e2800010 	add	r0, r0, #16	; 0x10
  52bcb0:	e1c410b0 	strh	r1, [r4]
  52bcb4:	e1c450b2 	strh	r5, [r4, #2]
  52bcb8:	e5845004 	str	r5, [r4, #4]
  52bcbc:	e5845008 	str	r5, [r4, #8]
  52bcc0:	e584500c 	str	r5, [r4, #12]
  52bcc4:	eb0009b4 	bl	52e39c <_ZN13SegmentHandleC1Ev>
  52bcc8:	e3043745 	movw	r3, #18245	; 0x4745
  52bccc:	e3453345 	movt	r3, #21317	; 0x5345
  52bcd0:	e5845020 	str	r5, [r4, #32]
  52bcd4:	e5843028 	str	r3, [r4, #40]
  52bcd8:	e1a00004 	mov	r0, r4
  52bcdc:	e3e03000 	mvn	r3, #0	; 0x0
  52bce0:	e5845018 	str	r5, [r4, #24]
  52bce4:	e584501c 	str	r5, [r4, #28]
  52bce8:	e5843024 	str	r3, [r4, #36]
  52bcec:	e8bd8070 	pop	{r4, r5, r6, pc}
