/* _ZN7Vehicle20getSpawnInitialSpeedEiii
 * Vehicle::getSpawnInitialSpeed(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10362
 * Address: 0x00628a2c  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 10362
 * Status: analysis listing
 */

00628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>:
  628a2c:	e2411001 	sub	r1, r1, #1	; 0x1
  628a30:	e3510002 	cmp	r1, #2	; 0x2
  628a34:	8eb37a04 	fconstshi	s14, #52
  628a38:	959f3064 	ldrls	r3, [pc, #100]	; 628aa4 <_ZN7Vehicle20getSpawnInitialSpeedEiii+0x78>
  628a3c:	908f3003 	addls	r3, pc, r3
  628a40:	90833101 	addls	r3, r3, r1, lsl #2
  628a44:	9d937a00 	fldsls	s14, [r3]
  628a48:	eef77a00 	fconsts	s15, #112
  628a4c:	e2400001 	sub	r0, r0, #1	; 0x1
  628a50:	ee050a90 	fmsr	s11, r0
  628a54:	ed9f6a0e 	flds	s12, [pc, #56]
  628a58:	e0822082 	add	r2, r2, r2, lsl #1
  628a5c:	ee062a90 	fmsr	s13, r2
  628a60:	eef85ae5 	fsitos	s11, s11
  628a64:	ee457a86 	fmacs	s15, s11, s12
  628a68:	ee277a87 	fmuls	s14, s15, s14
  628a6c:	eddf7a09 	flds	s15, [pc, #36]
  628a70:	ee277a27 	fmuls	s14, s14, s15
  628a74:	eddf7a08 	flds	s15, [pc, #32]
  628a78:	eef86ae6 	fsitos	s13, s13
  628a7c:	ee877a27 	fdivs	s14, s14, s15
  628a80:	eddf7a06 	flds	s15, [pc, #24]
  628a84:	eec67aa7 	fdivs	s15, s13, s15
  628a88:	ee777a27 	fadds	s15, s14, s15
  628a8c:	ee170a90 	fmrs	r0, s15
  628a90:	e12fff1e 	bx	lr
  628a94:	3dcccccd 	.word	0x3dcccccd
  628a98:	447a0000 	.word	0x447a0000
  628a9c:	45610000 	.word	0x45610000
  628aa0:	42c80000 	.word	0x42c80000
  628aa4:	0072d66c 	.word	0x0072d66c
