/* _ZNK11TriangleUID16getNeighborsFlagEv
 * TriangleUID::getNeighborsFlag() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24462
 * Address: 0x0039feb8  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TriangleUID
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 24462
 * Status: analysis listing
 */

0039feb8 <_ZNK11TriangleUID16getNeighborsFlagEv>:
  39feb8:	e52d4004 	push	{r4}		; (str r4, [sp, #-4]!)
  39febc:	e1d010b2 	ldrh	r1, [r0, #2]
  39fec0:	e59f3048 	ldr	r3, [pc, #72]	; 39ff10 <_ZNK11TriangleUID16getNeighborsFlagEv+0x58>
  39fec4:	e1d0c0b0 	ldrh	ip, [r0]
  39fec8:	e79f2003 	ldr	r2, [pc, r3]
  39fecc:	e1a011a1 	lsr	r1, r1, #3
  39fed0:	e5d03002 	ldrb	r3, [r0, #2]
  39fed4:	e592400c 	ldr	r4, [r2, #12]
  39fed8:	e0811181 	add	r1, r1, r1, lsl #3
  39fedc:	e2033007 	and	r3, r3, #7	; 0x7
  39fee0:	e592202c 	ldr	r2, [r2, #44]
  39fee4:	e0841101 	add	r1, r4, r1, lsl #2
  39fee8:	e1a00283 	lsl	r0, r3, #5
  39feec:	e5911008 	ldr	r1, [r1, #8]
  39fef0:	e0400103 	sub	r0, r0, r3, lsl #2
  39fef4:	e1a030ac 	lsr	r3, ip, #1
  39fef8:	e7911000 	ldr	r1, [r1, r0]
  39fefc:	e0813283 	add	r3, r1, r3, lsl #5
  39ff00:	e5930014 	ldr	r0, [r3, #20]
  39ff04:	e0820080 	add	r0, r2, r0, lsl #1
  39ff08:	e8bd0010 	pop	{r4}
  39ff0c:	e12fff1e 	bx	lr
  39ff10:	00ae9c5c 	.word	0x00ae9c5c
