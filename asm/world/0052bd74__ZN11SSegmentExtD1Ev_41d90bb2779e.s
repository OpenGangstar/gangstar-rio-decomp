/* _ZN11SSegmentExtD1Ev
 * SSegmentExt::~SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4401
 * Address: 0x0052bd74  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 4401
 * Status: analysis listing
 */

0052bd74 <_ZN11SSegmentExtD1Ev>:
  52bd74:	e92d4010 	push	{r4, lr}
  52bd78:	e1a04000 	mov	r4, r0
  52bd7c:	eb0007ba 	bl	52dc6c <_ZN11SSegmentExt6UnloadEv>
  52bd80:	e3043c53 	movw	r3, #19539	; 0x4c53
  52bd84:	e5940004 	ldr	r0, [r4, #4]
  52bd88:	e3443445 	movt	r3, #17477	; 0x4445
  52bd8c:	e5843028 	str	r3, [r4, #40]
  52bd90:	e3500000 	cmp	r0, #0	; 0x0
  52bd94:	0a000001 	beq	52bda0 <_ZN11SSegmentExtD1Ev+0x2c>
  52bd98:	e3a01000 	mov	r1, #0	; 0x0
  52bd9c:	ebf98177 	bl	38c380 <_Z10CustomFreePvi>
  52bda0:	e1a00004 	mov	r0, r4
  52bda4:	e8bd8010 	pop	{r4, pc}
