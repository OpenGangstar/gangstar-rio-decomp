/* _ZN4Boat3NewEb
 * Boat::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1349
 * Address: 0x004d7a60  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 1349
 * Status: analysis listing
 */

004d7a60 <_ZN4Boat3NewEb>:
  4d7a60:	e59f102c 	ldr	r1, [pc, #44]	; 4d7a94 <_ZN4Boat3NewEb+0x34>
  4d7a64:	e3a020e3 	mov	r2, #227	; 0xe3
  4d7a68:	e92d4070 	push	{r4, r5, r6, lr}
  4d7a6c:	e3a03001 	mov	r3, #1	; 0x1
  4d7a70:	e1a04000 	mov	r4, r0
  4d7a74:	e08f1001 	add	r1, pc, r1
  4d7a78:	e3a00d22 	mov	r0, #2176	; 0x880
  4d7a7c:	ebfad20a 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4d7a80:	e1a01004 	mov	r1, r4
  4d7a84:	e1a05000 	mov	r5, r0
  4d7a88:	eb00012a 	bl	4d7f38 <_ZN4BoatC1Eb>
  4d7a8c:	e1a00005 	mov	r0, r5
  4d7a90:	e8bd8070 	pop	{r4, r5, r6, pc}
  4d7a94:	00855e38 	.word	0x00855e38
