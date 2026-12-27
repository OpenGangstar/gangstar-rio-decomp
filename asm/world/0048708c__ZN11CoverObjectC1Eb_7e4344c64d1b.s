/* _ZN11CoverObjectC1Eb
 * CoverObject::CoverObject(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1791
 * Address: 0x0048708c  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 1791
 * Status: analysis listing
 */

0048708c <_ZN11CoverObjectC1Eb>:
  48708c:	e92d4070 	push	{r4, r5, r6, lr}
  487090:	e59f5030 	ldr	r5, [pc, #48]	; 4870c8 <_ZN11CoverObjectC1Eb+0x3c>
  487094:	e1a04000 	mov	r4, r0
  487098:	ebfd0dd3 	bl	3ca7ec <_ZN11LevelObjectC2Eb>
  48709c:	e59f3028 	ldr	r3, [pc, #40]	; 4870cc <_ZN11CoverObjectC1Eb+0x40>
  4870a0:	e08f5005 	add	r5, pc, r5
  4870a4:	e3a02000 	mov	r2, #0	; 0x0
  4870a8:	e1a00004 	mov	r0, r4
  4870ac:	e584206c 	str	r2, [r4, #108]
  4870b0:	e7953003 	ldr	r3, [r5, r3]
  4870b4:	e2832f45 	add	r2, r3, #276	; 0x114
  4870b8:	e2833008 	add	r3, r3, #8	; 0x8
  4870bc:	e5842004 	str	r2, [r4, #4]
  4870c0:	e5843000 	str	r3, [r4]
  4870c4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4870c8:	009fe404 	.word	0x009fe404
  4870cc:	00003148 	.word	0x00003148
