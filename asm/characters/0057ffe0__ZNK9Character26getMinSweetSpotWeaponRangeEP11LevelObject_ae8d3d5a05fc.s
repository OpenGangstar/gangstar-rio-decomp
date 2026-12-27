/* _ZNK9Character26getMinSweetSpotWeaponRangeEP11LevelObject
 * Character::getMinSweetSpotWeaponRange(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35990
 * Address: 0x0057ffe0  Size: 0x64
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 35990
 * Status: analysis listing
 */

0057ffe0 <_ZNK9Character26getMinSweetSpotWeaponRangeEP11LevelObject>:
  57ffe0:	e92d4010 	push	{r4, lr}
  57ffe4:	ed2d8b02 	vstmdb	sp!, {d8}
  57ffe8:	e5902894 	ldr	r2, [r0, #2196]
  57ffec:	ee072a10 	fmsr	s14, r2
  57fff0:	e590289c 	ldr	r2, [r0, #2204]
  57fff4:	eeb87ac7 	fsitos	s14, s14
  57fff8:	ee062a90 	fmsr	s13, r2
  57fffc:	e2803ea3 	add	r3, r0, #2608	; 0xa30
  580000:	e283300c 	add	r3, r3, #12	; 0xc
  580004:	ed938a00 	flds	s16, [r3]
  580008:	eef86ae6 	fsitos	s13, s13
  58000c:	ee867a87 	fdivs	s14, s13, s14
  580010:	eef77a00 	fconsts	s15, #112
  580014:	ee377ac7 	fsubs	s14, s15, s14
  580018:	ee088a07 	fmacs	s16, s16, s14
  58001c:	eeb48a67 	fcmps	s16, s15
  580020:	eef1fa10 	fmstat
  580024:	ceb08a67 	fcpysgt	s16, s15
  580028:	ebffffdb 	bl	57ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>
  58002c:	ee070a10 	fmsr	s14, r0
  580030:	eef87ac7 	fsitos	s15, s14
  580034:	ee277a88 	fmuls	s14, s15, s16
  580038:	ee170a10 	fmrs	r0, s14
  58003c:	ecbd8b02 	vldmia	sp!, {d8}
  580040:	e8bd8010 	pop	{r4, pc}
