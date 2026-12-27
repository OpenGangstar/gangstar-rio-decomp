/* _Z12infiniteAmmob
 * infiniteAmmo(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27560
 * Address: 0x003baa00  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:infiniteAmmo
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 27560
 * Status: analysis listing
 */

003baa00 <_Z12infiniteAmmob>:
  3baa00:	e92d4010 	push	{r4, lr}
  3baa04:	e1a04000 	mov	r4, r0
  3baa08:	ebff5905 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  3baa0c:	e59f3014 	ldr	r3, [pc, #20]	; 3baa28 <_Z12infiniteAmmob+0x28>
  3baa10:	e1a02004 	mov	r2, r4
  3baa14:	e79f3003 	ldr	r3, [pc, r3]
  3baa18:	e5933000 	ldr	r3, [r3]
  3baa1c:	e5931700 	ldr	r1, [r3, #1792]
  3baa20:	e8bd4010 	pop	{r4, lr}
  3baa24:	ea02433e 	b	44b724 <_ZN13WeaponManager13unlimitedAmmoER11WeaponInfosb>
  3baa28:	00ace1d8 	.word	0x00ace1d8
