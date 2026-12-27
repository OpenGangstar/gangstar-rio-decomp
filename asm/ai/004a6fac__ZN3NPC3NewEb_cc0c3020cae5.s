/* _ZN3NPC3NewEb
 * NPC::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7075
 * Address: 0x004a6fac  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 7075
 * Status: analysis listing
 */

004a6fac <_ZN3NPC3NewEb>:
  4a6fac:	e59f102c 	ldr	r1, [pc, #44]	; 4a6fe0 <_ZN3NPC3NewEb+0x34>
  4a6fb0:	e3a020e3 	mov	r2, #227	; 0xe3
  4a6fb4:	e92d4070 	push	{r4, r5, r6, lr}
  4a6fb8:	e3a03001 	mov	r3, #1	; 0x1
  4a6fbc:	e1a04000 	mov	r4, r0
  4a6fc0:	e08f1001 	add	r1, pc, r1
  4a6fc4:	e3000b48 	movw	r0, #2888	; 0xb48
  4a6fc8:	ebfb94b7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4a6fcc:	e1a01004 	mov	r1, r4
  4a6fd0:	e1a05000 	mov	r5, r0
  4a6fd4:	eb00006f 	bl	4a7198 <_ZN3NPCC1Eb>
  4a6fd8:	e1a00005 	mov	r0, r5
  4a6fdc:	e8bd8070 	pop	{r4, r5, r6, pc}
  4a6fe0:	008868ec 	.word	0x008868ec
