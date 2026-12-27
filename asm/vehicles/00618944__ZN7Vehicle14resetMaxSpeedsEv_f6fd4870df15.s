/* _ZN7Vehicle14resetMaxSpeedsEv
 * Vehicle::resetMaxSpeeds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16431
 * Address: 0x00618944  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 16431
 * Status: analysis listing
 */

00618944 <_ZN7Vehicle14resetMaxSpeedsEv>:
  618944:	e59010f8 	ldr	r1, [r0, #248]
  618948:	e280ce5a 	add	ip, r0, #1440	; 0x5a0
  61894c:	e28cc00c 	add	ip, ip, #12	; 0xc
  618950:	e3a02001 	mov	r2, #1	; 0x1
  618954:	e58010f4 	str	r1, [r0, #244]
  618958:	eddc7a00 	flds	s15, [ip]
  61895c:	ee17ca90 	fmrs	ip, s15
  618960:	e580c5a8 	str	ip, [r0, #1448]
  618964:	ea00522c 	b	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
