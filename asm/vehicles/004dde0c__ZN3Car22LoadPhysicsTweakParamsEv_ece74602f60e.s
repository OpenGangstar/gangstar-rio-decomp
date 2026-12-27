/* _ZN3Car22LoadPhysicsTweakParamsEv
 * Car::LoadPhysicsTweakParams()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4760
 * Address: 0x004dde0c  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 4760
 * Status: analysis listing
 */

004dde0c <_ZN3Car22LoadPhysicsTweakParamsEv>:
  4dde0c:	e59f3080 	ldr	r3, [pc, #128]	; 4dde94 <_ZN3Car22LoadPhysicsTweakParamsEv+0x88>
  4dde10:	e3a0c000 	mov	ip, #0	; 0x0
  4dde14:	e59f207c 	ldr	r2, [pc, #124]	; 4dde98 <_ZN3Car22LoadPhysicsTweakParamsEv+0x8c>
  4dde18:	e08f3003 	add	r3, pc, r3
  4dde1c:	e7931002 	ldr	r1, [r3, r2]
  4dde20:	e59f2074 	ldr	r2, [pc, #116]	; 4dde9c <_ZN3Car22LoadPhysicsTweakParamsEv+0x90>
  4dde24:	e5c1c000 	strb	ip, [r1]
  4dde28:	edd07ac2 	flds	s15, [r0, #776]
  4dde2c:	e7932002 	ldr	r2, [r3, r2]
  4dde30:	edc27a00 	fsts	s15, [r2]
  4dde34:	e59f2064 	ldr	r2, [pc, #100]	; 4ddea0 <_ZN3Car22LoadPhysicsTweakParamsEv+0x94>
  4dde38:	edd07ac3 	flds	s15, [r0, #780]
  4dde3c:	e59fc060 	ldr	ip, [pc, #96]	; 4ddea4 <_ZN3Car22LoadPhysicsTweakParamsEv+0x98>
  4dde40:	e7931002 	ldr	r1, [r3, r2]
  4dde44:	edc17a00 	fsts	s15, [r1]
  4dde48:	e59f2058 	ldr	r2, [pc, #88]	; 4ddea8 <_ZN3Car22LoadPhysicsTweakParamsEv+0x9c>
  4dde4c:	edd07ac4 	flds	s15, [r0, #784]
  4dde50:	e7932002 	ldr	r2, [r3, r2]
  4dde54:	edc27a00 	fsts	s15, [r2]
  4dde58:	edd07abc 	flds	s15, [r0, #752]
  4dde5c:	eef87a67 	fuitos	s15, s15
  4dde60:	e59f2044 	ldr	r2, [pc, #68]	; 4ddeac <_ZN3Car22LoadPhysicsTweakParamsEv+0xa0>
  4dde64:	e7931002 	ldr	r1, [r3, r2]
  4dde68:	e59f2040 	ldr	r2, [pc, #64]	; 4ddeb0 <_ZN3Car22LoadPhysicsTweakParamsEv+0xa4>
  4dde6c:	edc17a00 	fsts	s15, [r1]
  4dde70:	edd07ac0 	flds	s15, [r0, #768]
  4dde74:	e7932002 	ldr	r2, [r3, r2]
  4dde78:	edc27a00 	fsts	s15, [r2]
  4dde7c:	eef77a02 	fconsts	s15, #114
  4dde80:	ed907abb 	flds	s14, [r0, #748]
  4dde84:	e793300c 	ldr	r3, [r3, ip]
  4dde88:	eec77a27 	fdivs	s15, s14, s15
  4dde8c:	edc37a00 	fsts	s15, [r3]
  4dde90:	e12fff1e 	bx	lr
  4dde94:	009a768c 	.word	0x009a768c
  4dde98:	000006ac 	.word	0x000006ac
  4dde9c:	000047f0 	.word	0x000047f0
  4ddea0:	00004b18 	.word	0x00004b18
  4ddea4:	00002d80 	.word	0x00002d80
  4ddea8:	000006cc 	.word	0x000006cc
  4ddeac:	00002f9c 	.word	0x00002f9c
  4ddeb0:	00001ac4 	.word	0x00001ac4
