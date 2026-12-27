/* _ZN6Parrot3NewEb
 * Parrot::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20740
 * Address: 0x004f90cc  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Parrot
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20740
 * Status: analysis listing
 */

004f90cc <_ZN6Parrot3NewEb>:
  4f90cc:	e59f102c 	ldr	r1, [pc, #44]	; 4f9100 <_ZN6Parrot3NewEb+0x34>
  4f90d0:	e3a020e3 	mov	r2, #227	; 0xe3
  4f90d4:	e92d4070 	push	{r4, r5, r6, lr}
  4f90d8:	e3a03001 	mov	r3, #1	; 0x1
  4f90dc:	e1a04000 	mov	r4, r0
  4f90e0:	e08f1001 	add	r1, pc, r1
  4f90e4:	e3a00d05 	mov	r0, #320	; 0x140
  4f90e8:	ebfa4c6f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f90ec:	e1a01004 	mov	r1, r4
  4f90f0:	e1a05000 	mov	r5, r0
  4f90f4:	eb000054 	bl	4f924c <_ZN6ParrotC1Eb>
  4f90f8:	e1a00005 	mov	r0, r5
  4f90fc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f9100:	008347cc 	.word	0x008347cc
