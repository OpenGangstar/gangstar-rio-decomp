/* _ZN12MetatypeInfoD2Ev
 * MetatypeInfo::~MetatypeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24339
 * Address: 0x005d9360  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetatypeInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24339
 * Status: analysis listing
 */

005d9360 <_ZN12MetatypeInfoD2Ev>:
  5d9360:	e92d4010 	push	{r4, lr}
  5d9364:	e1a04000 	mov	r4, r0
  5d9368:	e5900008 	ldr	r0, [r0, #8]
  5d936c:	e3500000 	cmp	r0, #0	; 0x0
  5d9370:	0a000000 	beq	5d9378 <_ZN12MetatypeInfoD2Ev+0x18>
  5d9374:	ebf6ccbc 	bl	38c66c <_ZdaPv>
  5d9378:	e5940024 	ldr	r0, [r4, #36]
  5d937c:	e3500000 	cmp	r0, #0	; 0x0
  5d9380:	0a000001 	beq	5d938c <_ZN12MetatypeInfoD2Ev+0x2c>
  5d9384:	e3a01000 	mov	r1, #0	; 0x0
  5d9388:	ebf6cbfc 	bl	38c380 <_Z10CustomFreePvi>
  5d938c:	e1a00004 	mov	r0, r4
  5d9390:	e8bd8010 	pop	{r4, pc}
