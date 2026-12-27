/* _ZN13StrengthSkill19SetBonusMeleeDamageEii
 * StrengthSkill::SetBonusMeleeDamage(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1388
 * Address: 0x004ca158  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:StrengthSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1388
 * Status: analysis listing
 */

004ca158 <_ZN13StrengthSkill19SetBonusMeleeDamageEii>:
  4ca158:	e92d4070 	push	{r4, r5, r6, lr}
  4ca15c:	e1a04001 	mov	r4, r1
  4ca160:	e1a05002 	mov	r5, r2
  4ca164:	ebfb1b2e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4ca168:	eeb77b00 	fconstd	d7, #112
  4ca16c:	ed9f6b0b 	vldr	d6, [pc, #44]	; 4ca1a0 <_ZN13StrengthSkill19SetBonusMeleeDamageEii+0x48>
  4ca170:	e0050594 	mul	r5, r4, r5
  4ca174:	ee055a10 	fmsr	s10, r5
  4ca178:	e59f3028 	ldr	r3, [pc, #40]	; 4ca1a8 <_ZN13StrengthSkill19SetBonusMeleeDamageEii+0x50>
  4ca17c:	e79f3003 	ldr	r3, [pc, r3]
  4ca180:	e5933000 	ldr	r3, [r3]
  4ca184:	e5932700 	ldr	r2, [r3, #1792]
  4ca188:	eeb85bc5 	fsitod	d5, s10
  4ca18c:	ee057b06 	fmacd	d7, d5, d6
  4ca190:	eef76bc7 	fcvtsd	s13, d7
  4ca194:	ee161a90 	fmrs	r1, s13
  4ca198:	e8bd4070 	pop	{r4, r5, r6, lr}
  4ca19c:	eafe066f 	b	44bb60 <_ZN13WeaponManager19setBonusMeleeDamageEfR11WeaponInfos>
  4ca1a0:	47ae147b 	.word	0x47ae147b
  4ca1a4:	3f847ae1 	.word	0x3f847ae1
  4ca1a8:	009bea70 	.word	0x009bea70
