/* _ZN7GasTank3NewEb
 * GasTank::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6027
 * Address: 0x004f7a98  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GasTank
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6027
 * Status: analysis listing
 */

004f7a98 <_ZN7GasTank3NewEb>:
  4f7a98:	e59f102c 	ldr	r1, [pc, #44]	; 4f7acc <_ZN7GasTank3NewEb+0x34>
  4f7a9c:	e3a020e3 	mov	r2, #227	; 0xe3
  4f7aa0:	e92d4070 	push	{r4, r5, r6, lr}
  4f7aa4:	e3a03001 	mov	r3, #1	; 0x1
  4f7aa8:	e1a04000 	mov	r4, r0
  4f7aac:	e08f1001 	add	r1, pc, r1
  4f7ab0:	e3a00e11 	mov	r0, #272	; 0x110
  4f7ab4:	ebfa51fc 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4f7ab8:	e1a01004 	mov	r1, r4
  4f7abc:	e1a05000 	mov	r5, r0
  4f7ac0:	eb000043 	bl	4f7bd4 <_ZN7GasTankC1Eb>
  4f7ac4:	e1a00005 	mov	r0, r5
  4f7ac8:	e8bd8070 	pop	{r4, r5, r6, pc}
  4f7acc:	00835e00 	.word	0x00835e00
