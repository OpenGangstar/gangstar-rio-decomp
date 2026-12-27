/* _ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject
 * Character::getMaxSweetSpotWeaponRange(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17326
 * Address: 0x00580044  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 17326
 * Status: analysis listing
 */

00580044 <_ZNK9Character26getMaxSweetSpotWeaponRangeEP11LevelObject>:
  580044:	e92d4010 	push	{r4, lr}
  580048:	ed2d8b02 	vstmdb	sp!, {d8}
  58004c:	e5902894 	ldr	r2, [r0, #2196]
  580050:	ee072a10 	fmsr	s14, r2
  580054:	e590289c 	ldr	r2, [r0, #2204]
  580058:	eeb87ac7 	fsitos	s14, s14
  58005c:	ee062a90 	fmsr	s13, r2
  580060:	e2803d29 	add	r3, r0, #2624	; 0xa40
  580064:	ed938a00 	flds	s16, [r3]
  580068:	eef86ae6 	fsitos	s13, s13
  58006c:	ee867a87 	fdivs	s14, s13, s14
  580070:	eef77a00 	fconsts	s15, #112
  580074:	ee377ac7 	fsubs	s14, s15, s14
  580078:	ee088a07 	fmacs	s16, s16, s14
  58007c:	eeb48a67 	fcmps	s16, s15
  580080:	eef1fa10 	fmstat
  580084:	ceb08a67 	fcpysgt	s16, s15
  580088:	ebffffc3 	bl	57ff9c <_ZNK9Character14getWeaponRangeEP11LevelObject>
  58008c:	ee070a10 	fmsr	s14, r0
  580090:	eef87ac7 	fsitos	s15, s14
  580094:	ee277a88 	fmuls	s14, s15, s16
  580098:	ee170a10 	fmrs	r0, s14
  58009c:	ecbd8b02 	vldmia	sp!, {d8}
  5800a0:	e8bd8010 	pop	{r4, pc}
