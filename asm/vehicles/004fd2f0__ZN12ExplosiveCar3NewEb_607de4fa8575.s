/* _ZN12ExplosiveCar3NewEb
 * ExplosiveCar::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32546
 * Address: 0x004fd2f0  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:ExplosiveCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32546
 * Status: analysis listing
 */

004fd2f0 <_ZN12ExplosiveCar3NewEb>:
  4fd2f0:	e59f102c 	ldr	r1, [pc, #44]	; 4fd324 <_ZN12ExplosiveCar3NewEb+0x34>
  4fd2f4:	e3a020e3 	mov	r2, #227	; 0xe3
  4fd2f8:	e92d4070 	push	{r4, r5, r6, lr}
  4fd2fc:	e3a03001 	mov	r3, #1	; 0x1
  4fd300:	e1a04000 	mov	r4, r0
  4fd304:	e08f1001 	add	r1, pc, r1
  4fd308:	e3a00e1d 	mov	r0, #464	; 0x1d0
  4fd30c:	ebfa3be6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4fd310:	e1a01004 	mov	r1, r4
  4fd314:	e1a05000 	mov	r5, r0
  4fd318:	eb00005e 	bl	4fd498 <_ZN12ExplosiveCarC1Eb>
  4fd31c:	e1a00005 	mov	r0, r5
  4fd320:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd324:	008305a8 	.word	0x008305a8
