/* _ZN6Weapon3NewEb
 * Weapon::New(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17262
 * Address: 0x004450f4  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 17262
 * Status: analysis listing
 */

004450f4 <_ZN6Weapon3NewEb>:
  4450f4:	e59f102c 	ldr	r1, [pc, #44]	; 445128 <_ZN6Weapon3NewEb+0x34>
  4450f8:	e3a020e3 	mov	r2, #227	; 0xe3
  4450fc:	e92d4070 	push	{r4, r5, r6, lr}
  445100:	e3a03001 	mov	r3, #1	; 0x1
  445104:	e1a04000 	mov	r4, r0
  445108:	e08f1001 	add	r1, pc, r1
  44510c:	e3a00e1a 	mov	r0, #416	; 0x1a0
  445110:	ebfd1c65 	bl	38c2ac <_Z11CustomAllocjPKcii>
  445114:	e1a01004 	mov	r1, r4
  445118:	e1a05000 	mov	r5, r0
  44511c:	eb00010a 	bl	44554c <_ZN6WeaponC1Eb>
  445120:	e1a00005 	mov	r0, r5
  445124:	e8bd8070 	pop	{r4, r5, r6, pc}
  445128:	008e87a4 	.word	0x008e87a4
