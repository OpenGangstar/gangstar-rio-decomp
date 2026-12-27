/* _ZN11SSegmentExtC2Ev
 * SSegmentExt::SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22670
 * Address: 0x0052bc00  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22670
 * Status: analysis listing
 */

0052bc00 <_ZN11SSegmentExtC2Ev>:
  52bc00:	e92d4070 	push	{r4, r5, r6, lr}
  52bc04:	e1a04000 	mov	r4, r0
  52bc08:	e3a05000 	mov	r5, #0	; 0x0
  52bc0c:	e3e06000 	mvn	r6, #0	; 0x0
  52bc10:	e1c450b2 	strh	r5, [r4, #2]
  52bc14:	e2800010 	add	r0, r0, #16	; 0x10
  52bc18:	e1c460b0 	strh	r6, [r4]
  52bc1c:	e5845004 	str	r5, [r4, #4]
  52bc20:	e5845008 	str	r5, [r4, #8]
  52bc24:	e584500c 	str	r5, [r4, #12]
  52bc28:	eb0009db 	bl	52e39c <_ZN13SegmentHandleC1Ev>
  52bc2c:	e3043745 	movw	r3, #18245	; 0x4745
  52bc30:	e3453345 	movt	r3, #21317	; 0x5345
  52bc34:	e5845020 	str	r5, [r4, #32]
  52bc38:	e5843028 	str	r3, [r4, #40]
  52bc3c:	e1a00004 	mov	r0, r4
  52bc40:	e5846024 	str	r6, [r4, #36]
  52bc44:	e5845018 	str	r5, [r4, #24]
  52bc48:	e584501c 	str	r5, [r4, #28]
  52bc4c:	e8bd8070 	pop	{r4, r5, r6, pc}
