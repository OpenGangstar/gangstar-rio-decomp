/* _ZN16PhysicAttributes16GetNeighborsFlagEiii
 * PhysicAttributes::GetNeighborsFlag(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11788
 * Address: 0x003de568  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 11788
 * Status: analysis listing
 */

003de568 <_ZN16PhysicAttributes16GetNeighborsFlagEiii>:
  3de568:	e1a00980 	lsl	r0, r0, #19
  3de56c:	e59f3048 	ldr	r3, [pc, #72]	; 3de5bc <_ZN16PhysicAttributes16GetNeighborsFlagEiii+0x54>
  3de570:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  3de574:	e79f3003 	ldr	r3, [pc, r3]
  3de578:	e1a009a0 	lsr	r0, r0, #19
  3de57c:	e2011007 	and	r1, r1, #7	; 0x7
  3de580:	e593c00c 	ldr	ip, [r3, #12]
  3de584:	e1a02882 	lsl	r2, r2, #17
  3de588:	e0800180 	add	r0, r0, r0, lsl #3
  3de58c:	e1a04281 	lsl	r4, r1, #5
  3de590:	e1a028a2 	lsr	r2, r2, #17
  3de594:	e593302c 	ldr	r3, [r3, #44]
  3de598:	e08c0100 	add	r0, ip, r0, lsl #2
  3de59c:	e0441101 	sub	r1, r4, r1, lsl #2
  3de5a0:	e5900008 	ldr	r0, [r0, #8]
  3de5a4:	e7901001 	ldr	r1, [r0, r1]
  3de5a8:	e0812282 	add	r2, r1, r2, lsl #5
  3de5ac:	e5920014 	ldr	r0, [r2, #20]
  3de5b0:	e0830080 	add	r0, r3, r0, lsl #1
  3de5b4:	e8bd0010 	pop	{r4}
  3de5b8:	e12fff1e 	bx	lr
  3de5bc:	00aab5b0 	.word	0x00aab5b0
