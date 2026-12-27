/* _ZN7Vehicle8setSpeedEv
 * Vehicle::setSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13887
 * Address: 0x00628aa8  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 13887
 * Status: analysis listing
 */

00628aa8 <_ZN7Vehicle8setSpeedEv>:
  628aa8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  628aac:	ed2d8b02 	vstmdb	sp!, {d8}
  628ab0:	e5d036d0 	ldrb	r3, [r0, #1744]
  628ab4:	e24dd014 	sub	sp, sp, #20	; 0x14
  628ab8:	e1a04000 	mov	r4, r0
  628abc:	e3530000 	cmp	r3, #0	; 0x0
  628ac0:	0a000002 	beq	628ad0 <_ZN7Vehicle8setSpeedEv+0x28>
  628ac4:	e28dd014 	add	sp, sp, #20	; 0x14
  628ac8:	ecbd8b02 	vldmia	sp!, {d8}
  628acc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  628ad0:	e5903000 	ldr	r3, [r0]
  628ad4:	e1a01004 	mov	r1, r4
  628ad8:	e1a0000d 	mov	r0, sp
  628adc:	e1a0e00f 	mov	lr, pc
  628ae0:	e593f078 	ldr	pc, [r3, #120]
  628ae4:	e594302c 	ldr	r3, [r4, #44]
  628ae8:	e5930094 	ldr	r0, [r3, #148]
  628aec:	e5903000 	ldr	r3, [r0]
  628af0:	e3730001 	cmn	r3, #1	; 0x1
  628af4:	0a000056 	beq	628c54 <_ZN7Vehicle8setSpeedEv+0x1ac>
  628af8:	e59427d0 	ldr	r2, [r4, #2000]
  628afc:	e3520000 	cmp	r2, #0	; 0x0
  628b00:	da00000b 	ble	628b34 <_ZN7Vehicle8setSpeedEv+0x8c>
  628b04:	e59427dc 	ldr	r2, [r4, #2012]
  628b08:	e5922000 	ldr	r2, [r2]
  628b0c:	e3520000 	cmp	r2, #0	; 0x0
  628b10:	0a000007 	beq	628b34 <_ZN7Vehicle8setSpeedEv+0x8c>
  628b14:	e30018b8 	movw	r1, #2232	; 0x8b8
  628b18:	e3a08004 	mov	r8, #4	; 0x4
  628b1c:	e3a09000 	mov	r9, #0	; 0x0
  628b20:	e182a0d1 	ldrd	sl, [r2, r1]
  628b24:	e00a6008 	and	r6, sl, r8
  628b28:	e00b7009 	and	r7, fp, r9
  628b2c:	e3560004 	cmp	r6, #4	; 0x4
  628b30:	0a000039 	beq	628c1c <_ZN7Vehicle8setSpeedEv+0x174>
  628b34:	e7e22853 	ubfx	r2, r3, #16, #3
  628b38:	e58d300c 	str	r3, [sp, #12]
  628b3c:	e1a019a3 	lsr	r1, r3, #19
  628b40:	e59f311c 	ldr	r3, [pc, #284]	; 628c64 <_ZN7Vehicle8setSpeedEv+0x1bc>
  628b44:	e1a0c282 	lsl	ip, r2, #5
  628b48:	e79f3003 	ldr	r3, [pc, r3]
  628b4c:	e0811181 	add	r1, r1, r1, lsl #3
  628b50:	e04c2102 	sub	r2, ip, r2, lsl #2
  628b54:	e593300c 	ldr	r3, [r3, #12]
  628b58:	e0831101 	add	r1, r3, r1, lsl #2
  628b5c:	e5911008 	ldr	r1, [r1, #8]
  628b60:	e0813002 	add	r3, r1, r2
  628b64:	e5d35018 	ldrb	r5, [r3, #24]
  628b68:	e3550000 	cmp	r5, #0	; 0x0
  628b6c:	0a00002d 	beq	628c28 <_ZN7Vehicle8setSpeedEv+0x180>
  628b70:	e1dd30bc 	ldrh	r3, [sp, #12]
  628b74:	edd47a3d 	flds	s15, [r4, #244]
  628b78:	e7911002 	ldr	r1, [r1, r2]
  628b7c:	eefd7ae7 	ftosizs	s15, s15
  628b80:	e1d005b8 	ldrh	r0, [r0, #88]
  628b84:	e1a030a3 	lsr	r3, r3, #1
  628b88:	e0813283 	add	r3, r1, r3, lsl #5
  628b8c:	e5d31012 	ldrb	r1, [r3, #18]
  628b90:	ee172a90 	fmrs	r2, s15
  628b94:	e1a01321 	lsr	r1, r1, #6
  628b98:	ebffffa3 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  628b9c:	e3a02000 	mov	r2, #0	; 0x0
  628ba0:	e1a01000 	mov	r1, r0
  628ba4:	e1a00004 	mov	r0, r4
  628ba8:	eb00119b 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  628bac:	e1a00004 	mov	r0, r4
  628bb0:	eb0011a0 	bl	62d238 <_ZNK7Vehicle14getTargetSpeedEv>
  628bb4:	e5945184 	ldr	r5, [r4, #388]
  628bb8:	e5840098 	str	r0, [r4, #152]
  628bbc:	ee070a90 	fmsr	s15, r0
  628bc0:	e5953000 	ldr	r3, [r5]
  628bc4:	ed9d7a00 	flds	s14, [sp]
  628bc8:	eddd6a01 	flds	s13, [sp, #4]
  628bcc:	e3530000 	cmp	r3, #0	; 0x0
  628bd0:	0a000009 	beq	628bfc <_ZN7Vehicle8setSpeedEv+0x154>
  628bd4:	ee678aa6 	fmuls	s17, s15, s13
  628bd8:	ee278a87 	fmuls	s16, s15, s14
  628bdc:	ee687aa8 	fmuls	s15, s17, s17
  628be0:	ee487a08 	fmacs	s15, s16, s16
  628be4:	eef57ac0 	fcmpezs	s15
  628be8:	eef1fa10 	fmstat
  628bec:	ca000007 	bgt	628c10 <_ZN7Vehicle8setSpeedEv+0x168>
  628bf0:	ed858a15 	fsts	s16, [r5, #84]
  628bf4:	edc58a16 	fsts	s17, [r5, #88]
  628bf8:	e5945184 	ldr	r5, [r4, #388]
  628bfc:	ed957a16 	flds	s14, [r5, #88]
  628c00:	edd57a15 	flds	s15, [r5, #84]
  628c04:	ed847a52 	fsts	s14, [r4, #328]
  628c08:	edc47a51 	fsts	s15, [r4, #324]
  628c0c:	eaffffac 	b	628ac4 <_ZN7Vehicle8setSpeedEv+0x1c>
  628c10:	e1a00005 	mov	r0, r5
  628c14:	eb001909 	bl	62f040 <_ZN10VehicleTabD0Ev+0xc70>
  628c18:	eafffff4 	b	628bf0 <_ZN7Vehicle8setSpeedEv+0x148>
  628c1c:	e3570000 	cmp	r7, #0	; 0x0
  628c20:	0affffe1 	beq	628bac <_ZN7Vehicle8setSpeedEv+0x104>
  628c24:	eaffffc2 	b	628b34 <_ZN7Vehicle8setSpeedEv+0x8c>
  628c28:	edd47a3d 	flds	s15, [r4, #244]
  628c2c:	eefd7ae7 	ftosizs	s15, s15
  628c30:	e3a01001 	mov	r1, #1	; 0x1
  628c34:	e1d005b8 	ldrh	r0, [r0, #88]
  628c38:	ee172a90 	fmrs	r2, s15
  628c3c:	ebffff7a 	bl	628a2c <_ZN7Vehicle20getSpawnInitialSpeedEiii>
  628c40:	e1a02005 	mov	r2, r5
  628c44:	e1a01000 	mov	r1, r0
  628c48:	e1a00004 	mov	r0, r4
  628c4c:	eb001172 	bl	62d21c <_ZN7Vehicle14setTargetSpeedEfb>
  628c50:	eaffffd5 	b	628bac <_ZN7Vehicle8setSpeedEv+0x104>
  628c54:	e59f000c 	ldr	r0, [pc, #12]	; 628c68 <_ZN7Vehicle8setSpeedEv+0x1c0>
  628c58:	e08f0000 	add	r0, pc, r0
  628c5c:	eb0b70a9 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  628c60:	eaffff97 	b	628ac4 <_ZN7Vehicle8setSpeedEv+0x1c>
  628c64:	00860fdc 	.word	0x00860fdc
  628c68:	0072c768 	.word	0x0072c768
