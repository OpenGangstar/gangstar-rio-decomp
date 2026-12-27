/* _ZN15TouchScreenBase14touchCancelledERKN3glf5PointIsEEli
 * TouchScreenBase::touchCancelled(glf::Point<short> const&, long, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9739
 * Address: 0x00530658  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9739
 * Status: analysis listing
 */

00530658 <_ZN15TouchScreenBase14touchCancelledERKN3glf5PointIsEEli>:
  530658:	e59f1050 	ldr	r1, [pc, #80]	; 5306b0 <_ZN15TouchScreenBase14touchCancelledERKN3glf5PointIsEEli+0x58>
  53065c:	e92d4070 	push	{r4, r5, r6, lr}
  530660:	e1a04002 	mov	r4, r2
  530664:	e08f1001 	add	r1, pc, r1
  530668:	e1a05000 	mov	r5, r0
  53066c:	ebfffbc8 	bl	52f594 <_ZNK15TouchScreenBase6_traceEPKc>
  530670:	e2843001 	add	r3, r4, #1	; 0x1
  530674:	e1a02304 	lsl	r2, r4, #6
  530678:	e1a01303 	lsl	r1, r3, #6
  53067c:	e0422184 	sub	r2, r2, r4, lsl #3
  530680:	e0852002 	add	r2, r5, r2
  530684:	e0413183 	sub	r3, r1, r3, lsl #3
  530688:	e2822030 	add	r2, r2, #48	; 0x30
  53068c:	e3a01000 	mov	r1, #0	; 0x0
  530690:	e5c21004 	strb	r1, [r2, #4]
  530694:	e3e02000 	mvn	r2, #0	; 0x0
  530698:	e7852003 	str	r2, [r5, r3]
  53069c:	e59531d4 	ldr	r3, [r5, #468]
  5306a0:	e0833002 	add	r3, r3, r2
  5306a4:	e1530004 	cmp	r3, r4
  5306a8:	058531d4 	streq	r3, [r5, #468]
  5306ac:	e8bd8070 	pop	{r4, r5, r6, pc}
  5306b0:	00815b98 	.word	0x00815b98
