/* _ZN8CargoCar3NewEb
 * CargoCar::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22541
 * Address: 0x004fd188  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CargoCar
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22541
 * Status: analysis listing
 */

004fd188 <_ZN8CargoCar3NewEb>:
  4fd188:	e59f102c 	ldr	r1, [pc, #44]	; 4fd1bc <_ZN8CargoCar3NewEb+0x34>
  4fd18c:	e3a020e3 	mov	r2, #227	; 0xe3
  4fd190:	e92d4070 	push	{r4, r5, r6, lr}
  4fd194:	e3a03001 	mov	r3, #1	; 0x1
  4fd198:	e1a04000 	mov	r4, r0
  4fd19c:	e08f1001 	add	r1, pc, r1
  4fd1a0:	e3a00f56 	mov	r0, #344	; 0x158
  4fd1a4:	ebfa3c40 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4fd1a8:	e1a01004 	mov	r1, r4
  4fd1ac:	e1a05000 	mov	r5, r0
  4fd1b0:	eb00003d 	bl	4fd2ac <_ZN8CargoCarC1Eb>
  4fd1b4:	e1a00005 	mov	r0, r5
  4fd1b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4fd1bc:	00830710 	.word	0x00830710
