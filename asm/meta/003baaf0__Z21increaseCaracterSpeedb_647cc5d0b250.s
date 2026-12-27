/* _Z21increaseCaracterSpeedb
 * increaseCaracterSpeed(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19196
 * Address: 0x003baaf0  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:increaseCaracterSpeed
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19196
 * Status: analysis listing
 */

003baaf0 <_Z21increaseCaracterSpeedb>:
  3baaf0:	eef77a00 	fconsts	s15, #112
  3baaf4:	e59f3034 	ldr	r3, [pc, #52]	; 3bab30 <_Z21increaseCaracterSpeedb+0x40>
  3baaf8:	ed9f7a0b 	flds	s14, [pc, #44]
  3baafc:	e79f3003 	ldr	r3, [pc, r3]
  3bab00:	e5933000 	ldr	r3, [r3]
  3bab04:	e2832e52 	add	r2, r3, #1312	; 0x520
  3bab08:	e2822008 	add	r2, r2, #8	; 0x8
  3bab0c:	edd26a00 	flds	s13, [r2]
  3bab10:	ee767aa7 	fadds	s15, s13, s15
  3bab14:	eef47a47 	fcmps	s15, s14
  3bab18:	eef1fa10 	fmstat
  3bab1c:	cef07a47 	fcpysgt	s15, s14
  3bab20:	ee172a90 	fmrs	r2, s15
  3bab24:	e5832528 	str	r2, [r3, #1320]
  3bab28:	e12fff1e 	bx	lr
  3bab2c:	42480000 	.word	0x42480000
  3bab30:	00ace0f0 	.word	0x00ace0f0
