/* _Z21decreaseCaracterSpeedb
 * decreaseCaracterSpeed(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34017
 * Address: 0x003bab34  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:decreaseCaracterSpeed
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34017
 * Status: analysis listing
 */

003bab34 <_Z21decreaseCaracterSpeedb>:
  3bab34:	eeb77a00 	fconsts	s14, #112
  3bab38:	e59f302c 	ldr	r3, [pc, #44]	; 3bab6c <_Z21decreaseCaracterSpeedb+0x38>
  3bab3c:	e79f3003 	ldr	r3, [pc, r3]
  3bab40:	e5933000 	ldr	r3, [r3]
  3bab44:	e2832e52 	add	r2, r3, #1312	; 0x520
  3bab48:	e2822008 	add	r2, r2, #8	; 0x8
  3bab4c:	edd27a00 	flds	s15, [r2]
  3bab50:	ee777ac7 	fsubs	s15, s15, s14
  3bab54:	eef47a47 	fcmps	s15, s14
  3bab58:	eef1fa10 	fmstat
  3bab5c:	4ef07a47 	fcpysmi	s15, s14
  3bab60:	ee172a90 	fmrs	r2, s15
  3bab64:	e5832528 	str	r2, [r3, #1320]
  3bab68:	e12fff1e 	bx	lr
  3bab6c:	00ace0b0 	.word	0x00ace0b0
