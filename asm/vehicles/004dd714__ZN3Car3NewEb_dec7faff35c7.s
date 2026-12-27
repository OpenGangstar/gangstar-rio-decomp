/* _ZN3Car3NewEb
 * Car::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9845
 * Address: 0x004dd714  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 9845
 * Status: analysis listing
 */

004dd714 <_ZN3Car3NewEb>:
  4dd714:	e59f102c 	ldr	r1, [pc, #44]	; 4dd748 <_ZN3Car3NewEb+0x34>
  4dd718:	e3a020e3 	mov	r2, #227	; 0xe3
  4dd71c:	e92d4070 	push	{r4, r5, r6, lr}
  4dd720:	e3a03001 	mov	r3, #1	; 0x1
  4dd724:	e1a04000 	mov	r4, r0
  4dd728:	e08f1001 	add	r1, pc, r1
  4dd72c:	e3a00e86 	mov	r0, #2144	; 0x860
  4dd730:	ebfabadd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4dd734:	e1a01004 	mov	r1, r4
  4dd738:	e1a05000 	mov	r5, r0
  4dd73c:	eb00010a 	bl	4ddb6c <_ZN3CarC1Eb>
  4dd740:	e1a00005 	mov	r0, r5
  4dd744:	e8bd8070 	pop	{r4, r5, r6, pc}
  4dd748:	00850184 	.word	0x00850184
