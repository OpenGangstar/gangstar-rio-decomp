/* _ZN7Vehicle13LightNodeInfoC1Ev
 * Vehicle::LightNodeInfo::LightNodeInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7540
 * Address: 0x006197ec  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 7540
 * Status: analysis listing
 */

006197ec <_ZN7Vehicle13LightNodeInfoC1Ev>:
  6197ec:	e3a02000 	mov	r2, #0	; 0x0
  6197f0:	e3e01000 	mvn	r1, #0	; 0x0
  6197f4:	e3a0c001 	mov	ip, #1	; 0x1
  6197f8:	e5801000 	str	r1, [r0]
  6197fc:	e5c0c021 	strb	ip, [r0, #33]
  619800:	e3a0c004 	mov	ip, #4	; 0x4
  619804:	e5802014 	str	r2, [r0, #20]
  619808:	e580c02c 	str	ip, [r0, #44]
  61980c:	e5c02020 	strb	r2, [r0, #32]
  619810:	e5802024 	str	r2, [r0, #36]
  619814:	e5801028 	str	r1, [r0, #40]
  619818:	e5802004 	str	r2, [r0, #4]
  61981c:	e580200c 	str	r2, [r0, #12]
  619820:	e5802010 	str	r2, [r0, #16]
  619824:	e5802008 	str	r2, [r0, #8]
  619828:	e5802018 	str	r2, [r0, #24]
  61982c:	e580201c 	str	r2, [r0, #28]
  619830:	e12fff1e 	bx	lr
