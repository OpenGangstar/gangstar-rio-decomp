/* _ZN7Vehicle13LightNodeInfoC2Ev
 * Vehicle::LightNodeInfo::LightNodeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32462
 * Address: 0x006197a4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 32462
 * Status: analysis listing
 */

006197a4 <_ZN7Vehicle13LightNodeInfoC2Ev>:
  6197a4:	e3a02000 	mov	r2, #0	; 0x0
  6197a8:	e3e01000 	mvn	r1, #0	; 0x0
  6197ac:	e3a0c001 	mov	ip, #1	; 0x1
  6197b0:	e5801000 	str	r1, [r0]
  6197b4:	e5c0c021 	strb	ip, [r0, #33]
  6197b8:	e3a0c004 	mov	ip, #4	; 0x4
  6197bc:	e5802014 	str	r2, [r0, #20]
  6197c0:	e580c02c 	str	ip, [r0, #44]
  6197c4:	e5c02020 	strb	r2, [r0, #32]
  6197c8:	e5802024 	str	r2, [r0, #36]
  6197cc:	e5801028 	str	r1, [r0, #40]
  6197d0:	e5802004 	str	r2, [r0, #4]
  6197d4:	e580200c 	str	r2, [r0, #12]
  6197d8:	e5802010 	str	r2, [r0, #16]
  6197dc:	e5802008 	str	r2, [r0, #8]
  6197e0:	e5802018 	str	r2, [r0, #24]
  6197e4:	e580201c 	str	r2, [r0, #28]
  6197e8:	e12fff1e 	bx	lr
