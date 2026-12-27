/* _ZN10DataStream9ReadInt64Ev
 * DataStream::ReadInt64()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28681
 * Address: 0x00535440  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 28681
 * Status: analysis listing
 */

00535440 <_ZN10DataStream9ReadInt64Ev>:
  535440:	e92d4030 	push	{r4, r5, lr}
  535444:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535448:	e28d1008 	add	r1, sp, #8	; 0x8
  53544c:	e3a02008 	mov	r2, #8	; 0x8
  535450:	e3a04000 	mov	r4, #0	; 0x0
  535454:	e3a05000 	mov	r5, #0	; 0x0
  535458:	e16140f8 	strd	r4, [r1, #-8]!
  53545c:	e1a0100d 	mov	r1, sp
  535460:	e5903000 	ldr	r3, [r0]
  535464:	e1a0e00f 	mov	lr, pc
  535468:	e593f00c 	ldr	pc, [r3, #12]
  53546c:	e89d0003 	ldm	sp, {r0, r1}
  535470:	e28dd00c 	add	sp, sp, #12	; 0xc
  535474:	e8bd8030 	pop	{r4, r5, pc}
