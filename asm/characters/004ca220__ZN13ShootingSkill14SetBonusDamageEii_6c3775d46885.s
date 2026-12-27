/* _ZN13ShootingSkill14SetBonusDamageEii
 * ShootingSkill::SetBonusDamage(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32331
 * Address: 0x004ca220  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:ShootingSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32331
 * Status: analysis listing
 */

004ca220 <_ZN13ShootingSkill14SetBonusDamageEii>:
  4ca220:	e92d4070 	push	{r4, r5, r6, lr}
  4ca224:	e1a04001 	mov	r4, r1
  4ca228:	e1a05002 	mov	r5, r2
  4ca22c:	ebfb1afc 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4ca230:	eeb77b00 	fconstd	d7, #112
  4ca234:	ed9f6b0b 	vldr	d6, [pc, #44]	; 4ca268 <_ZN13ShootingSkill14SetBonusDamageEii+0x48>
  4ca238:	e0050594 	mul	r5, r4, r5
  4ca23c:	ee055a10 	fmsr	s10, r5
  4ca240:	e59f3028 	ldr	r3, [pc, #40]	; 4ca270 <_ZN13ShootingSkill14SetBonusDamageEii+0x50>
  4ca244:	e79f3003 	ldr	r3, [pc, r3]
  4ca248:	e5933000 	ldr	r3, [r3]
  4ca24c:	e5932700 	ldr	r2, [r3, #1792]
  4ca250:	eeb85bc5 	fsitod	d5, s10
  4ca254:	ee057b06 	fmacd	d7, d5, d6
  4ca258:	eef76bc7 	fcvtsd	s13, d7
  4ca25c:	ee161a90 	fmrs	r1, s13
  4ca260:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ca264:	eafe0602 	b	44ba74 <_ZN13WeaponManager14setBonusDamageEfR11WeaponInfos>
  4ca268:	47ae147b 	.word	0x47ae147b
  4ca26c:	3f847ae1 	.word	0x3f847ae1
  4ca270:	009be9a8 	.word	0x009be9a8
