/* _ZN8TombDoor3NewEb
 * TombDoor::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25552
 * Address: 0x004f8e2c  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:TombDoor
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25552
 * Status: analysis listing
 */

004f8e2c <_ZN8TombDoor3NewEb>:
  4f8e2c:	e59f102c 	ldr	r1, [pc, #44]	; 4f8e60 <_ZN8TombDoor3NewEb+0x34>
  4f8e30:	e3a020e3 	mov	r2, #227	; 0xe3
  4f8e34:	e92d4070 	push	{r4, r5, r6, lr}
  4f8e38:	e3a03001 	mov	r3, #1	; 0x1
  4f8e3c:	e1a04000 	mov	r4, r0
  4f8e40:	e08f1001 	add	r1, pc, r1
  4f8e44:	e3a00f42 	mov	r0, #264	; 0x108
  4f8e48:	ebfa4d17 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f8e4c:	e1a01004 	mov	r1, r4
  4f8e50:	e1a05000 	mov	r5, r0
  4f8e54:	eb000040 	bl	4f8f5c <_ZN8TombDoorC1Eb>
  4f8e58:	e1a00005 	mov	r0, r5
  4f8e5c:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f8e60:	00834a6c 	.word	0x00834a6c
