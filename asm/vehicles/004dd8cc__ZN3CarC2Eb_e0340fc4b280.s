/* _ZN3CarC2Eb
 * Car::Car(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27800
 * Address: 0x004dd8cc  Size: 0x2a0
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car; source candidate from embedded path
 * Source file candidate: Car.cpp
 * Section: .text
 * Alias symbol indices: 27800
 * Status: analysis listing
 */

004dd8cc <_ZN3CarC2Eb>:
  4dd8cc:	e92d4370 	push	{r4, r5, r6, r8, r9, lr}
  4dd8d0:	ed2d8b02 	vstmdb	sp!, {d8}
  4dd8d4:	e59f6280 	ldr	r6, [pc, #640]	; 4ddb5c <_ZN3CarC2Eb+0x290>
  4dd8d8:	ed9f8a9e 	flds	s16, [pc, #632]
  4dd8dc:	e1a04000 	mov	r4, r0
  4dd8e0:	eb04f139 	bl	619dcc <_ZN7VehicleC2Eb>
  4dd8e4:	e59f3274 	ldr	r3, [pc, #628]	; 4ddb60 <_ZN3CarC2Eb+0x294>
  4dd8e8:	e08f6006 	add	r6, pc, r6
  4dd8ec:	e59f2270 	ldr	r2, [pc, #624]	; 4ddb64 <_ZN3CarC2Eb+0x298>
  4dd8f0:	e3a05000 	mov	r5, #0	; 0x0
  4dd8f4:	e59f126c 	ldr	r1, [pc, #620]	; 4ddb68 <_ZN3CarC2Eb+0x29c>
  4dd8f8:	e3e08000 	mvn	r8, #0	; 0x0
  4dd8fc:	e7963003 	ldr	r3, [r6, r3]
  4dd900:	e3e09000 	mvn	r9, #0	; 0x0
  4dd904:	e7962002 	ldr	r2, [r6, r2]
  4dd908:	e08f1001 	add	r1, pc, r1
  4dd90c:	e2830e1e 	add	r0, r3, #480	; 0x1e0
  4dd910:	e2833008 	add	r3, r3, #8	; 0x8
  4dd914:	e5843000 	str	r3, [r4]
  4dd918:	e3e03000 	mvn	r3, #0	; 0x0
  4dd91c:	e584381c 	str	r3, [r4, #2076]
  4dd920:	e3a03d21 	mov	r3, #2112	; 0x840
  4dd924:	e5840004 	str	r0, [r4, #4]
  4dd928:	e2822008 	add	r2, r2, #8	; 0x8
  4dd92c:	e5845820 	str	r5, [r4, #2080]
  4dd930:	e3a00d05 	mov	r0, #320	; 0x140
  4dd934:	e5842838 	str	r2, [r4, #2104]
  4dd938:	ee182a10 	fmrs	r2, s16
  4dd93c:	e5842834 	str	r2, [r4, #2100]
  4dd940:	e3a0202e 	mov	r2, #46	; 0x2e
  4dd944:	e18480f3 	strd	r8, [r4, r3]
  4dd948:	e3a03004 	mov	r3, #4	; 0x4
  4dd94c:	e5845824 	str	r5, [r4, #2084]
  4dd950:	e58432dc 	str	r3, [r4, #732]
  4dd954:	e3a03002 	mov	r3, #2	; 0x2
  4dd958:	e5845828 	str	r5, [r4, #2088]
  4dd95c:	e584582c 	str	r5, [r4, #2092]
  4dd960:	e5845848 	str	r5, [r4, #2120]
  4dd964:	e584584c 	str	r5, [r4, #2124]
  4dd968:	e5845850 	str	r5, [r4, #2128]
  4dd96c:	e5845854 	str	r5, [r4, #2132]
  4dd970:	e5845858 	str	r5, [r4, #2136]
  4dd974:	ebfaba4c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4dd978:	e28030f0 	add	r3, r0, #240	; 0xf0
  4dd97c:	e2801050 	add	r1, r0, #80	; 0x50
  4dd980:	e28020a0 	add	r2, r0, #160	; 0xa0
  4dd984:	e5805000 	str	r5, [r0]
  4dd988:	e5805004 	str	r5, [r0, #4]
  4dd98c:	ed808a03 	fsts	s16, [r0, #12]
  4dd990:	e5c05008 	strb	r5, [r0, #8]
  4dd994:	ed808a04 	fsts	s16, [r0, #16]
  4dd998:	ed808a05 	fsts	s16, [r0, #20]
  4dd99c:	ed808a06 	fsts	s16, [r0, #24]
  4dd9a0:	ed808a07 	fsts	s16, [r0, #28]
  4dd9a4:	ed808a08 	fsts	s16, [r0, #32]
  4dd9a8:	ed808a09 	fsts	s16, [r0, #36]
  4dd9ac:	ed808a0a 	fsts	s16, [r0, #40]
  4dd9b0:	ed808a0b 	fsts	s16, [r0, #44]
  4dd9b4:	ed808a0c 	fsts	s16, [r0, #48]
  4dd9b8:	e5c05034 	strb	r5, [r0, #52]
  4dd9bc:	ed808a0e 	fsts	s16, [r0, #56]
  4dd9c0:	ed808a0f 	fsts	s16, [r0, #60]
  4dd9c4:	ed808a10 	fsts	s16, [r0, #64]
  4dd9c8:	e5805044 	str	r5, [r0, #68]
  4dd9cc:	ed808a13 	fsts	s16, [r0, #76]
  4dd9d0:	e5c05048 	strb	r5, [r0, #72]
  4dd9d4:	e5805050 	str	r5, [r0, #80]
  4dd9d8:	ed818a03 	fsts	s16, [r1, #12]
  4dd9dc:	e5815004 	str	r5, [r1, #4]
  4dd9e0:	ed818a04 	fsts	s16, [r1, #16]
  4dd9e4:	e5c15008 	strb	r5, [r1, #8]
  4dd9e8:	ed818a05 	fsts	s16, [r1, #20]
  4dd9ec:	ed818a06 	fsts	s16, [r1, #24]
  4dd9f0:	ed818a07 	fsts	s16, [r1, #28]
  4dd9f4:	ed818a08 	fsts	s16, [r1, #32]
  4dd9f8:	ed818a09 	fsts	s16, [r1, #36]
  4dd9fc:	ed818a0a 	fsts	s16, [r1, #40]
  4dda00:	ed818a0b 	fsts	s16, [r1, #44]
  4dda04:	ed818a0c 	fsts	s16, [r1, #48]
  4dda08:	e5c15034 	strb	r5, [r1, #52]
  4dda0c:	ed818a13 	fsts	s16, [r1, #76]
  4dda10:	ed818a0e 	fsts	s16, [r1, #56]
  4dda14:	ed818a0f 	fsts	s16, [r1, #60]
  4dda18:	ed818a10 	fsts	s16, [r1, #64]
  4dda1c:	e5815044 	str	r5, [r1, #68]
  4dda20:	e5c15048 	strb	r5, [r1, #72]
  4dda24:	e58050a0 	str	r5, [r0, #160]
  4dda28:	ed828a13 	fsts	s16, [r2, #76]
  4dda2c:	e5825004 	str	r5, [r2, #4]
  4dda30:	ed828a03 	fsts	s16, [r2, #12]
  4dda34:	e5c25008 	strb	r5, [r2, #8]
  4dda38:	ed828a04 	fsts	s16, [r2, #16]
  4dda3c:	ed828a05 	fsts	s16, [r2, #20]
  4dda40:	ed828a06 	fsts	s16, [r2, #24]
  4dda44:	ed828a07 	fsts	s16, [r2, #28]
  4dda48:	ed828a08 	fsts	s16, [r2, #32]
  4dda4c:	ed828a09 	fsts	s16, [r2, #36]
  4dda50:	ed828a0a 	fsts	s16, [r2, #40]
  4dda54:	ed828a0b 	fsts	s16, [r2, #44]
  4dda58:	ed828a0c 	fsts	s16, [r2, #48]
  4dda5c:	e5c25034 	strb	r5, [r2, #52]
  4dda60:	ed828a0e 	fsts	s16, [r2, #56]
  4dda64:	ed828a0f 	fsts	s16, [r2, #60]
  4dda68:	ed828a10 	fsts	s16, [r2, #64]
  4dda6c:	e5825044 	str	r5, [r2, #68]
  4dda70:	e5c25048 	strb	r5, [r2, #72]
  4dda74:	e58050f0 	str	r5, [r0, #240]
  4dda78:	ed838a03 	fsts	s16, [r3, #12]
  4dda7c:	e5835004 	str	r5, [r3, #4]
  4dda80:	ed838a04 	fsts	s16, [r3, #16]
  4dda84:	e5c35008 	strb	r5, [r3, #8]
  4dda88:	ed838a05 	fsts	s16, [r3, #20]
  4dda8c:	ed838a06 	fsts	s16, [r3, #24]
  4dda90:	ed838a07 	fsts	s16, [r3, #28]
  4dda94:	ed838a13 	fsts	s16, [r3, #76]
  4dda98:	ed838a08 	fsts	s16, [r3, #32]
  4dda9c:	ed838a09 	fsts	s16, [r3, #36]
  4ddaa0:	ed838a0a 	fsts	s16, [r3, #40]
  4ddaa4:	ed838a0b 	fsts	s16, [r3, #44]
  4ddaa8:	ed838a0c 	fsts	s16, [r3, #48]
  4ddaac:	e5c35034 	strb	r5, [r3, #52]
  4ddab0:	ed838a0e 	fsts	s16, [r3, #56]
  4ddab4:	ed838a0f 	fsts	s16, [r3, #60]
  4ddab8:	ed838a10 	fsts	s16, [r3, #64]
  4ddabc:	e5835044 	str	r5, [r3, #68]
  4ddac0:	e5c35048 	strb	r5, [r3, #72]
  4ddac4:	e59432dc 	ldr	r3, [r4, #732]
  4ddac8:	e58402e0 	str	r0, [r4, #736]
  4ddacc:	e1530005 	cmp	r3, r5
  4ddad0:	da00001d 	ble	4ddb4c <_ZN3CarC2Eb+0x280>
  4ddad4:	e1a01005 	mov	r1, r5
  4ddad8:	e1a02005 	mov	r2, r5
  4ddadc:	ea000000 	b	4ddae4 <_ZN3CarC2Eb+0x218>
  4ddae0:	e59402e0 	ldr	r0, [r4, #736]
  4ddae4:	e0803005 	add	r3, r0, r5
  4ddae8:	e7802005 	str	r2, [r0, r5]
  4ddaec:	ed838a13 	fsts	s16, [r3, #76]
  4ddaf0:	ed838a03 	fsts	s16, [r3, #12]
  4ddaf4:	e5832004 	str	r2, [r3, #4]
  4ddaf8:	ed838a04 	fsts	s16, [r3, #16]
  4ddafc:	e5c32008 	strb	r2, [r3, #8]
  4ddb00:	ed838a05 	fsts	s16, [r3, #20]
  4ddb04:	ed838a06 	fsts	s16, [r3, #24]
  4ddb08:	ed838a07 	fsts	s16, [r3, #28]
  4ddb0c:	ed838a08 	fsts	s16, [r3, #32]
  4ddb10:	ed838a09 	fsts	s16, [r3, #36]
  4ddb14:	ed838a0a 	fsts	s16, [r3, #40]
  4ddb18:	ed838a0b 	fsts	s16, [r3, #44]
  4ddb1c:	ed838a0c 	fsts	s16, [r3, #48]
  4ddb20:	e5c32034 	strb	r2, [r3, #52]
  4ddb24:	ed838a10 	fsts	s16, [r3, #64]
  4ddb28:	ed838a0f 	fsts	s16, [r3, #60]
  4ddb2c:	ed838a0e 	fsts	s16, [r3, #56]
  4ddb30:	e5832044 	str	r2, [r3, #68]
  4ddb34:	e5c32048 	strb	r2, [r3, #72]
  4ddb38:	e2811001 	add	r1, r1, #1	; 0x1
  4ddb3c:	e59432dc 	ldr	r3, [r4, #732]
  4ddb40:	e2855050 	add	r5, r5, #80	; 0x50
  4ddb44:	e1530001 	cmp	r3, r1
  4ddb48:	caffffe4 	bgt	4ddae0 <_ZN3CarC2Eb+0x214>
  4ddb4c:	e1a00004 	mov	r0, r4
  4ddb50:	ecbd8b02 	vldmia	sp!, {d8}
  4ddb54:	e8bd8370 	pop	{r4, r5, r6, r8, r9, pc}
  4ddb58:	00000000 	.word	0x00000000
  4ddb5c:	009a7bbc 	.word	0x009a7bbc
  4ddb60:	00001ee8 	.word	0x00001ee8
  4ddb64:	00002e28 	.word	0x00002e28
  4ddb68:	00865ef4 	.word	0x00865ef4
