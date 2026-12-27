/* _ZN11HealthSkill14SetHealthBonusEii
 * HealthSkill::SetHealthBonus(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33575
 * Address: 0x004ca008  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthSkill
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33575
 * Status: analysis listing
 */

004ca008 <_ZN11HealthSkill14SetHealthBonusEii>:
  4ca008:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4ca00c:	ed2d8b02 	vstmdb	sp!, {d8}
  4ca010:	e1a05000 	mov	r5, r0
  4ca014:	e5900024 	ldr	r0, [r0, #36]
  4ca018:	e1a06001 	mov	r6, r1
  4ca01c:	e59f40a4 	ldr	r4, [pc, #164]	; 4ca0c8 <_ZN11HealthSkill14SetHealthBonusEii+0xc0>
  4ca020:	e1a08002 	mov	r8, r2
  4ca024:	e3500000 	cmp	r0, #0	; 0x0
  4ca028:	e08f4004 	add	r4, pc, r4
  4ca02c:	0a000019 	beq	4ca098 <_ZN11HealthSkill14SetHealthBonusEii+0x90>
  4ca030:	e59f7094 	ldr	r7, [pc, #148]	; 4ca0cc <_ZN11HealthSkill14SetHealthBonusEii+0xc4>
  4ca034:	e0080896 	mul	r8, r6, r8
  4ca038:	ee058a10 	fmsr	s10, r8
  4ca03c:	eeb85bc5 	fsitod	d5, s10
  4ca040:	ee070a10 	fmsr	s14, r0
  4ca044:	ed9f6b1d 	vldr	d6, [pc, #116]	; 4ca0c0 <_ZN11HealthSkill14SetHealthBonusEii+0xb8>
  4ca048:	e7943007 	ldr	r3, [r4, r7]
  4ca04c:	e5933000 	ldr	r3, [r3]
  4ca050:	ee258b06 	fmuld	d8, d5, d6
  4ca054:	eef87ac7 	fsitos	s15, s14
  4ca058:	eeb78bc8 	fcvtsd	s16, d8
  4ca05c:	ee477a88 	fmacs	s15, s15, s16
  4ca060:	eefd7ae7 	ftosizs	s15, s15
  4ca064:	ee172a90 	fmrs	r2, s15
  4ca068:	e5832894 	str	r2, [r3, #2196]
  4ca06c:	ebfb02a1 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4ca070:	eef77a00 	fconsts	s15, #112
  4ca074:	ee787a27 	fadds	s15, s16, s15
  4ca078:	ee171a90 	fmrs	r1, s15
  4ca07c:	e59000cc 	ldr	r0, [r0, #204]
  4ca080:	ebfd81a4 	bl	42a718 <_ZN5Gauge16setBarWidthScaleEf>
  4ca084:	ebfb029b 	bl	38aaf8 <_ZN11CHudManager11getInstanceEv>
  4ca088:	e3a01000 	mov	r1, #0	; 0x0
  4ca08c:	ecbd8b02 	vldmia	sp!, {d8}
  4ca090:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  4ca094:	eafd69c0 	b	42479c <_ZN11CHudManager13pokeHealthBarEb>
  4ca098:	e59f702c 	ldr	r7, [pc, #44]	; 4ca0cc <_ZN11HealthSkill14SetHealthBonusEii+0xc4>
  4ca09c:	e7943007 	ldr	r3, [r4, r7]
  4ca0a0:	e5933000 	ldr	r3, [r3]
  4ca0a4:	e1a00003 	mov	r0, r3
  4ca0a8:	e5933000 	ldr	r3, [r3]
  4ca0ac:	e1a0e00f 	mov	lr, pc
  4ca0b0:	e593f090 	ldr	pc, [r3, #144]
  4ca0b4:	e5850024 	str	r0, [r5, #36]
  4ca0b8:	eaffffdd 	b	4ca034 <_ZN11HealthSkill14SetHealthBonusEii+0x2c>
  4ca0bc:	e320f000 	nop	{0}
  4ca0c0:	47ae147b 	.word	0x47ae147b
  4ca0c4:	3f847ae1 	.word	0x3f847ae1
  4ca0c8:	009bb47c 	.word	0x009bb47c
  4ca0cc:	00003748 	.word	0x00003748
