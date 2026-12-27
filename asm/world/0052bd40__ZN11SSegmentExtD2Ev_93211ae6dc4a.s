/* _ZN11SSegmentExtD2Ev
 * SSegmentExt::~SSegmentExt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33690
 * Address: 0x0052bd40  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33690
 * Status: analysis listing
 */

0052bd40 <_ZN11SSegmentExtD2Ev>:
  52bd40:	e92d4010 	push	{r4, lr}
  52bd44:	e1a04000 	mov	r4, r0
  52bd48:	eb0007c7 	bl	52dc6c <_ZN11SSegmentExt6UnloadEv>
  52bd4c:	e3043c53 	movw	r3, #19539	; 0x4c53
  52bd50:	e5940004 	ldr	r0, [r4, #4]
  52bd54:	e3443445 	movt	r3, #17477	; 0x4445
  52bd58:	e5843028 	str	r3, [r4, #40]
  52bd5c:	e3500000 	cmp	r0, #0	; 0x0
  52bd60:	0a000001 	beq	52bd6c <_ZN11SSegmentExtD2Ev+0x2c>
  52bd64:	e3a01000 	mov	r1, #0	; 0x0
  52bd68:	ebf98184 	bl	38c380 <_Z10CustomFreePvi>
  52bd6c:	e1a00004 	mov	r0, r4
  52bd70:	e8bd8010 	pop	{r4, pc}
