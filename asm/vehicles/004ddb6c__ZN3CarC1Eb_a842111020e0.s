/* _ZN3CarC1Eb
 * Car::Car(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11745
 * Address: 0x004ddb6c  Size: 0x2a0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 11745
 * Status: analysis listing
 */

004ddb6c <_ZN3CarC1Eb>:
  4ddb6c:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  4ddb70:	ed2d8b02 	vstmdb	sp!, {d8}
  4ddb74:	e59f6280 	ldr	r6, [pc, #640]	; 4dddfc <_ZN3CarC1Eb+0x290>
  4ddb78:	ed9f8a9e 	flds	s16, [pc, #632]
  4ddb7c:	e1a04000 	mov	r4, r0
  4ddb80:	eb04f091 	bl	619dcc <_ZN7VehicleC2Eb>
  4ddb84:	e59f3274 	ldr	r3, [pc, #628]	; 4dde00 <_ZN3CarC1Eb+0x294>
  4ddb88:	e08f6006 	add	r6, pc, r6
  4ddb8c:	e59f2270 	ldr	r2, [pc, #624]	; 4dde04 <_ZN3CarC1Eb+0x298>
  4ddb90:	e3a05000 	mov	r5, #0	; 0x0
  4ddb94:	e59f126c 	ldr	r1, [pc, #620]	; 4dde08 <_ZN3CarC1Eb+0x29c>
  4ddb98:	e3e08000 	mvn	r8, #0	; 0x0
  4ddb9c:	e7963003 	ldr	r3, [r6, r3]
  4ddba0:	e3e09000 	mvn	r9, #0	; 0x0
  4ddba4:	e7962002 	ldr	r2, [r6, r2]
  4ddba8:	e08f1001 	add	r1, pc, r1
  4ddbac:	e2830e1e 	add	r0, r3, #480	; 0x1e0
  4ddbb0:	e2833008 	add	r3, r3, #8	; 0x8
  4ddbb4:	e5843000 	str	r3, [r4]
  4ddbb8:	e3e03000 	mvn	r3, #0	; 0x0
  4ddbbc:	e584381c 	str	r3, [r4, #2076]
  4ddbc0:	e3a03d21 	mov	r3, #2112	; 0x840
  4ddbc4:	e5840004 	str	r0, [r4, #4]
  4ddbc8:	e2822008 	add	r2, r2, #8	; 0x8
  4ddbcc:	e5845820 	str	r5, [r4, #2080]
  4ddbd0:	e3a00d05 	mov	r0, #320	; 0x140
  4ddbd4:	e5842838 	str	r2, [r4, #2104]
  4ddbd8:	ee182a10 	fmrs	r2, s16
  4ddbdc:	e5842834 	str	r2, [r4, #2100]
  4ddbe0:	e3a0202e 	mov	r2, #46	; 0x2e
  4ddbe4:	e18480f3 	strd	r8, [r4, r3]
  4ddbe8:	e3a03004 	mov	r3, #4	; 0x4
  4ddbec:	e5845824 	str	r5, [r4, #2084]
  4ddbf0:	e58432dc 	str	r3, [r4, #732]
  4ddbf4:	e3a03002 	mov	r3, #2	; 0x2
  4ddbf8:	e5845828 	str	r5, [r4, #2088]
  4ddbfc:	e584582c 	str	r5, [r4, #2092]
  4ddc00:	e5845848 	str	r5, [r4, #2120]
  4ddc04:	e584584c 	str	r5, [r4, #2124]
  4ddc08:	e5845850 	str	r5, [r4, #2128]
  4ddc0c:	e5845854 	str	r5, [r4, #2132]
  4ddc10:	e5845858 	str	r5, [r4, #2136]
  4ddc14:	ebfab9a4 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4ddc18:	e28030f0 	add	r3, r0, #240	; 0xf0
  4ddc1c:	e2801050 	add	r1, r0, #80	; 0x50
  4ddc20:	e28020a0 	add	r2, r0, #160	; 0xa0
  4ddc24:	e5805000 	str	r5, [r0]
  4ddc28:	e5805004 	str	r5, [r0, #4]
  4ddc2c:	ed808a03 	fsts	s16, [r0, #12]
  4ddc30:	e5c05008 	strb	r5, [r0, #8]
  4ddc34:	ed808a04 	fsts	s16, [r0, #16]
  4ddc38:	ed808a05 	fsts	s16, [r0, #20]
  4ddc3c:	ed808a06 	fsts	s16, [r0, #24]
  4ddc40:	ed808a07 	fsts	s16, [r0, #28]
  4ddc44:	ed808a08 	fsts	s16, [r0, #32]
  4ddc48:	ed808a09 	fsts	s16, [r0, #36]
  4ddc4c:	ed808a0a 	fsts	s16, [r0, #40]
  4ddc50:	ed808a0b 	fsts	s16, [r0, #44]
  4ddc54:	ed808a0c 	fsts	s16, [r0, #48]
  4ddc58:	e5c05034 	strb	r5, [r0, #52]
  4ddc5c:	ed808a0e 	fsts	s16, [r0, #56]
  4ddc60:	ed808a0f 	fsts	s16, [r0, #60]
  4ddc64:	ed808a10 	fsts	s16, [r0, #64]
  4ddc68:	e5805044 	str	r5, [r0, #68]
  4ddc6c:	ed808a13 	fsts	s16, [r0, #76]
  4ddc70:	e5c05048 	strb	r5, [r0, #72]
  4ddc74:	e5805050 	str	r5, [r0, #80]
  4ddc78:	ed818a03 	fsts	s16, [r1, #12]
  4ddc7c:	e5815004 	str	r5, [r1, #4]
  4ddc80:	ed818a04 	fsts	s16, [r1, #16]
  4ddc84:	e5c15008 	strb	r5, [r1, #8]
  4ddc88:	ed818a05 	fsts	s16, [r1, #20]
  4ddc8c:	ed818a06 	fsts	s16, [r1, #24]
  4ddc90:	ed818a07 	fsts	s16, [r1, #28]
  4ddc94:	ed818a08 	fsts	s16, [r1, #32]
  4ddc98:	ed818a09 	fsts	s16, [r1, #36]
  4ddc9c:	ed818a0a 	fsts	s16, [r1, #40]
  4ddca0:	ed818a0b 	fsts	s16, [r1, #44]
  4ddca4:	ed818a0c 	fsts	s16, [r1, #48]
  4ddca8:	e5c15034 	strb	r5, [r1, #52]
  4ddcac:	ed818a13 	fsts	s16, [r1, #76]
  4ddcb0:	ed818a0e 	fsts	s16, [r1, #56]
  4ddcb4:	ed818a0f 	fsts	s16, [r1, #60]
  4ddcb8:	ed818a10 	fsts	s16, [r1, #64]
  4ddcbc:	e5815044 	str	r5, [r1, #68]
  4ddcc0:	e5c15048 	strb	r5, [r1, #72]
  4ddcc4:	e58050a0 	str	r5, [r0, #160]
  4ddcc8:	ed828a13 	fsts	s16, [r2, #76]
  4ddccc:	e5825004 	str	r5, [r2, #4]
  4ddcd0:	ed828a03 	fsts	s16, [r2, #12]
  4ddcd4:	e5c25008 	strb	r5, [r2, #8]
  4ddcd8:	ed828a04 	fsts	s16, [r2, #16]
  4ddcdc:	ed828a05 	fsts	s16, [r2, #20]
  4ddce0:	ed828a06 	fsts	s16, [r2, #24]
  4ddce4:	ed828a07 	fsts	s16, [r2, #28]
  4ddce8:	ed828a08 	fsts	s16, [r2, #32]
  4ddcec:	ed828a09 	fsts	s16, [r2, #36]
  4ddcf0:	ed828a0a 	fsts	s16, [r2, #40]
  4ddcf4:	ed828a0b 	fsts	s16, [r2, #44]
  4ddcf8:	ed828a0c 	fsts	s16, [r2, #48]
  4ddcfc:	e5c25034 	strb	r5, [r2, #52]
  4ddd00:	ed828a0e 	fsts	s16, [r2, #56]
  4ddd04:	ed828a0f 	fsts	s16, [r2, #60]
  4ddd08:	ed828a10 	fsts	s16, [r2, #64]
  4ddd0c:	e5825044 	str	r5, [r2, #68]
  4ddd10:	e5c25048 	strb	r5, [r2, #72]
  4ddd14:	e58050f0 	str	r5, [r0, #240]
  4ddd18:	ed838a03 	fsts	s16, [r3, #12]
  4ddd1c:	e5835004 	str	r5, [r3, #4]
  4ddd20:	ed838a04 	fsts	s16, [r3, #16]
  4ddd24:	e5c35008 	strb	r5, [r3, #8]
  4ddd28:	ed838a05 	fsts	s16, [r3, #20]
  4ddd2c:	ed838a06 	fsts	s16, [r3, #24]
  4ddd30:	ed838a07 	fsts	s16, [r3, #28]
  4ddd34:	ed838a13 	fsts	s16, [r3, #76]
  4ddd38:	ed838a08 	fsts	s16, [r3, #32]
  4ddd3c:	ed838a09 	fsts	s16, [r3, #36]
  4ddd40:	ed838a0a 	fsts	s16, [r3, #40]
  4ddd44:	ed838a0b 	fsts	s16, [r3, #44]
  4ddd48:	ed838a0c 	fsts	s16, [r3, #48]
  4ddd4c:	e5c35034 	strb	r5, [r3, #52]
  4ddd50:	ed838a0e 	fsts	s16, [r3, #56]
  4ddd54:	ed838a0f 	fsts	s16, [r3, #60]
  4ddd58:	ed838a10 	fsts	s16, [r3, #64]
  4ddd5c:	e5835044 	str	r5, [r3, #68]
  4ddd60:	e5c35048 	strb	r5, [r3, #72]
  4ddd64:	e59432dc 	ldr	r3, [r4, #732]
  4ddd68:	e58402e0 	str	r0, [r4, #736]
  4ddd6c:	e1530005 	cmp	r3, r5
  4ddd70:	da00001d 	ble	4dddec <_ZN3CarC1Eb+0x280>
  4ddd74:	e1a01005 	mov	r1, r5
  4ddd78:	e1a02005 	mov	r2, r5
  4ddd7c:	ea000000 	b	4ddd84 <_ZN3CarC1Eb+0x218>
  4ddd80:	e59402e0 	ldr	r0, [r4, #736]
  4ddd84:	e0803005 	add	r3, r0, r5
  4ddd88:	e7802005 	str	r2, [r0, r5]
  4ddd8c:	ed838a13 	fsts	s16, [r3, #76]
  4ddd90:	ed838a03 	fsts	s16, [r3, #12]
  4ddd94:	e5832004 	str	r2, [r3, #4]
  4ddd98:	ed838a04 	fsts	s16, [r3, #16]
  4ddd9c:	e5c32008 	strb	r2, [r3, #8]
  4ddda0:	ed838a05 	fsts	s16, [r3, #20]
  4ddda4:	ed838a06 	fsts	s16, [r3, #24]
  4ddda8:	ed838a07 	fsts	s16, [r3, #28]
  4dddac:	ed838a08 	fsts	s16, [r3, #32]
  4dddb0:	ed838a09 	fsts	s16, [r3, #36]
  4dddb4:	ed838a0a 	fsts	s16, [r3, #40]
  4dddb8:	ed838a0b 	fsts	s16, [r3, #44]
  4dddbc:	ed838a0c 	fsts	s16, [r3, #48]
  4dddc0:	e5c32034 	strb	r2, [r3, #52]
  4dddc4:	ed838a10 	fsts	s16, [r3, #64]
  4dddc8:	ed838a0f 	fsts	s16, [r3, #60]
  4dddcc:	ed838a0e 	fsts	s16, [r3, #56]
  4dddd0:	e5832044 	str	r2, [r3, #68]
  4dddd4:	e5c32048 	strb	r2, [r3, #72]
  4dddd8:	e2811001 	add	r1, r1, #1	; 0x1
  4ddddc:	e59432dc 	ldr	r3, [r4, #732]
  4ddde0:	e2855050 	add	r5, r5, #80	; 0x50
  4ddde4:	e1530001 	cmp	r3, r1
  4ddde8:	caffffe4 	bgt	4ddd80 <_ZN3CarC1Eb+0x214>
  4dddec:	e1a00004 	mov	r0, r4
  4dddf0:	ecbd8b02 	vldmia	sp!, {d8}
  4dddf4:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  4dddf8:	00000000 	.word	0x00000000
  4dddfc:	009a791c 	.word	0x009a791c
  4dde00:	00001ee8 	.word	0x00001ee8
  4dde04:	00002e28 	.word	0x00002e28
  4dde08:	00865c54 	.word	0x00865c54
