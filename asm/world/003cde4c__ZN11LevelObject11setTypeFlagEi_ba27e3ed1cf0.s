/* _ZN11LevelObject11setTypeFlagEi
 * LevelObject::setTypeFlag(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23478
 * Address: 0x003cde4c  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 23478
 * Status: analysis listing
 */

003cde4c <_ZN11LevelObject11setTypeFlagEi>:
  3cde4c:	e92d00f0 	push	{r4, r5, r6, r7}
  3cde50:	e5904050 	ldr	r4, [r0, #80]
  3cde54:	e3a0c001 	mov	ip, #1	; 0x1
  3cde58:	e590000c 	ldr	r0, [r0, #12]
  3cde5c:	e2615020 	rsb	r5, r1, #32	; 0x20
  3cde60:	e2516020 	subs	r6, r1, #32	; 0x20
  3cde64:	e1a0353c 	lsr	r3, ip, r5
  3cde68:	e1a05304 	lsl	r5, r4, #6
  3cde6c:	e5900010 	ldr	r0, [r0, #16]
  3cde70:	e1a0211c 	lsl	r2, ip, r1
  3cde74:	e0454184 	sub	r4, r5, r4, lsl #3
  3cde78:	51a0361c 	lslpl	r3, ip, r6
  3cde7c:	e0801004 	add	r1, r0, r4
  3cde80:	e1c161d8 	ldrd	r6, [r1, #24]
  3cde84:	e1864002 	orr	r4, r6, r2
  3cde88:	e1875003 	orr	r5, r7, r3
  3cde8c:	e1c141f8 	strd	r4, [r1, #24]
  3cde90:	e8bd00f0 	pop	{r4, r5, r6, r7}
  3cde94:	e12fff1e 	bx	lr
