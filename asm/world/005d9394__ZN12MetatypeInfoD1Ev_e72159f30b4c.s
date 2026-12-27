/* _ZN12MetatypeInfoD1Ev
 * MetatypeInfo::~MetatypeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35389
 * Address: 0x005d9394  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetatypeInfo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 35389
 * Status: analysis listing
 */

005d9394 <_ZN12MetatypeInfoD1Ev>:
  5d9394:	e92d4010 	push	{r4, lr}
  5d9398:	e1a04000 	mov	r4, r0
  5d939c:	e5900008 	ldr	r0, [r0, #8]
  5d93a0:	e3500000 	cmp	r0, #0	; 0x0
  5d93a4:	0a000000 	beq	5d93ac <_ZN12MetatypeInfoD1Ev+0x18>
  5d93a8:	ebf6ccaf 	bl	38c66c <_ZdaPv>
  5d93ac:	e5940024 	ldr	r0, [r4, #36]
  5d93b0:	e3500000 	cmp	r0, #0	; 0x0
  5d93b4:	0a000001 	beq	5d93c0 <_ZN12MetatypeInfoD1Ev+0x2c>
  5d93b8:	e3a01000 	mov	r1, #0	; 0x0
  5d93bc:	ebf6cbef 	bl	38c380 <_Z10CustomFreePvi>
  5d93c0:	e1a00004 	mov	r0, r4
  5d93c4:	e8bd8010 	pop	{r4, pc}
