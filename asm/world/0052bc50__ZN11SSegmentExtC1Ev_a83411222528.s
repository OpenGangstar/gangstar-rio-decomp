/* _ZN11SSegmentExtC1Ev
 * SSegmentExt::SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27416
 * Address: 0x0052bc50  Size: 0x50
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27416
 * Status: analysis listing
 */

0052bc50 <_ZN11SSegmentExtC1Ev>:
  52bc50:	e92d4070 	push	{r4, r5, r6, lr}
  52bc54:	e1a04000 	mov	r4, r0
  52bc58:	e3a05000 	mov	r5, #0	; 0x0
  52bc5c:	e3e06000 	mvn	r6, #0	; 0x0
  52bc60:	e1c450b2 	strh	r5, [r4, #2]
  52bc64:	e2800010 	add	r0, r0, #16	; 0x10
  52bc68:	e1c460b0 	strh	r6, [r4]
  52bc6c:	e5845004 	str	r5, [r4, #4]
  52bc70:	e5845008 	str	r5, [r4, #8]
  52bc74:	e584500c 	str	r5, [r4, #12]
  52bc78:	eb0009c7 	bl	52e39c <_ZN13SegmentHandleC1Ev>
  52bc7c:	e3043745 	movw	r3, #18245	; 0x4745
  52bc80:	e3453345 	movt	r3, #21317	; 0x5345
  52bc84:	e5845020 	str	r5, [r4, #32]
  52bc88:	e5843028 	str	r3, [r4, #40]
  52bc8c:	e1a00004 	mov	r0, r4
  52bc90:	e5846024 	str	r6, [r4, #36]
  52bc94:	e5845018 	str	r5, [r4, #24]
  52bc98:	e584501c 	str	r5, [r4, #28]
  52bc9c:	e8bd8070 	pop	{r4, r5, r6, pc}
