/* _ZN13GhettoBlaster3NewEb
 * GhettoBlaster::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9557
 * Address: 0x004f7eb8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GhettoBlaster
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 9557
 * Status: analysis listing
 */

004f7eb8 <_ZN13GhettoBlaster3NewEb>:
  4f7eb8:	e59f102c 	ldr	r1, [pc, #44]	; 4f7eec <_ZN13GhettoBlaster3NewEb+0x34>
  4f7ebc:	e3a020e3 	mov	r2, #227	; 0xe3
  4f7ec0:	e92d4070 	push	{r4, r5, r6, lr}
  4f7ec4:	e3a03001 	mov	r3, #1	; 0x1
  4f7ec8:	e1a04000 	mov	r4, r0
  4f7ecc:	e08f1001 	add	r1, pc, r1
  4f7ed0:	e3a00e19 	mov	r0, #400	; 0x190
  4f7ed4:	ebfa50f4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f7ed8:	e1a01004 	mov	r1, r4
  4f7edc:	e1a05000 	mov	r5, r0
  4f7ee0:	eb000060 	bl	4f8068 <_ZN13GhettoBlasterC1Eb>
  4f7ee4:	e1a00005 	mov	r0, r5
  4f7ee8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f7eec:	008359e0 	.word	0x008359e0
