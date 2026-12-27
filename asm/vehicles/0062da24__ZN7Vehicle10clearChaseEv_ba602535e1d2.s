/* _ZN7Vehicle10clearChaseEv
 * Vehicle::clearChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13953
 * Address: 0x0062da24  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13953
 * Status: analysis listing
 */

0062da24 <_ZN7Vehicle10clearChaseEv>:
  62da24:	e92d4030 	push	{r4, r5, lr}
  62da28:	e1a04000 	mov	r4, r0
  62da2c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  62da30:	ebffe4c5 	bl	626d4c <_ZN7Vehicle9stopSirenEv>
  62da34:	e594302c 	ldr	r3, [r4, #44]
  62da38:	e5930094 	ldr	r0, [r3, #148]
  62da3c:	e59f30b4 	ldr	r3, [pc, #180]	; 62daf8 <_ZN7Vehicle10clearChaseEv+0xd4>
  62da40:	e79f3003 	ldr	r3, [pc, r3]
  62da44:	e593c00c 	ldr	ip, [r3, #12]
  62da48:	e5903000 	ldr	r3, [r0]
  62da4c:	e7e22853 	ubfx	r2, r3, #16, #3
  62da50:	e1a019a3 	lsr	r1, r3, #19
  62da54:	e58d3004 	str	r3, [sp, #4]
  62da58:	e1a03282 	lsl	r3, r2, #5
  62da5c:	e0811181 	add	r1, r1, r1, lsl #3
  62da60:	e0432102 	sub	r2, r3, r2, lsl #2
  62da64:	e08c1101 	add	r1, ip, r1, lsl #2
  62da68:	e5911008 	ldr	r1, [r1, #8]
  62da6c:	e0813002 	add	r3, r1, r2
  62da70:	e5d35018 	ldrb	r5, [r3, #24]
  62da74:	e3550000 	cmp	r5, #0	; 0x0
  62da78:	1a00000e 	bne	62dab8 <_ZN7Vehicle10clearChaseEv+0x94>
  62da7c:	edd47a3d 	flds	s15, [r4, #244]
  62da80:	eefd7ae7 	ftosizs	s15, s15
  62da84:	e3a01001 	mov	r1, #1	; 0x1
  62da88:	e1d005b8 	ldrh	r0, [r0, #88]
  62da8c:	ee172a90 	fmrs	r2, s15
  62da90:	ebffebe5 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  62da94:	e1a02005 	mov	r2, r5
  62da98:	e1a01000 	mov	r1, r0
  62da9c:	e1a00004 	mov	r0, r4
  62daa0:	ebfffddd 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  62daa4:	e5943518 	ldr	r3, [r4, #1304]
  62daa8:	e3c33a05 	bic	r3, r3, #20480	; 0x5000
  62daac:	e5843518 	str	r3, [r4, #1304]
  62dab0:	e28dd00c 	add	sp, sp, #12	; 0xc
  62dab4:	e8bd8030 	pop	{r4, r5, pc}
  62dab8:	e1dd30b4 	ldrh	r3, [sp, #4]
  62dabc:	edd47a3d 	flds	s15, [r4, #244]
  62dac0:	e7911002 	ldr	r1, [r1, r2]
  62dac4:	eefd7ae7 	ftosizs	s15, s15
  62dac8:	e1d005b8 	ldrh	r0, [r0, #88]
  62dacc:	e1a030a3 	lsr	r3, r3, #1
  62dad0:	e0813283 	add	r3, r1, r3, lsl #5
  62dad4:	e5d31012 	ldrb	r1, [r3, #18]
  62dad8:	ee172a90 	fmrs	r2, s15
  62dadc:	e1a01321 	lsr	r1, r1, #6
  62dae0:	ebffebd1 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  62dae4:	e3a02000 	mov	r2, #0	; 0x0
  62dae8:	e1a01000 	mov	r1, r0
  62daec:	e1a00004 	mov	r0, r4
  62daf0:	ebfffdc9 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  62daf4:	eaffffea 	b	62daa4 <_ZN7Vehicle10clearChaseEv+0x80>
  62daf8:	0085c0e4 	.word	0x0085c0e4
