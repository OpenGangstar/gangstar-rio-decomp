/* _ZN18TurboSoundSettingsC2Ei
 * TurboSoundSettings::TurboSoundSettings(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31677
 * Address: 0x00536c24  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:TurboSoundSettings
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 31677
 * Status: analysis listing
 */

00536c24 <_ZN18TurboSoundSettingsC2Ei>:
  536c24:	eef77a00 	fconsts	s15, #112
  536c28:	e59f30f0 	ldr	r3, [pc, #240]	; 536d20 <_ZN18TurboSoundSettingsC2Ei+0xfc>
  536c2c:	e59f20f0 	ldr	r2, [pc, #240]	; 536d24 <_ZN18TurboSoundSettingsC2Ei+0x100>
  536c30:	e280c0a8 	add	ip, r0, #168	; 0xa8
  536c34:	e08f3003 	add	r3, pc, r3
  536c38:	e3510000 	cmp	r1, #0	; 0x0
  536c3c:	e92d40d0 	push	{r4, r6, r7, lr}
  536c40:	e1a04000 	mov	r4, r0
  536c44:	e7932002 	ldr	r2, [r3, r2]
  536c48:	e28000d0 	add	r0, r0, #208	; 0xd0
  536c4c:	e3a03000 	mov	r3, #0	; 0x0
  536c50:	e3e06000 	mvn	r6, #0	; 0x0
  536c54:	e5843018 	str	r3, [r4, #24]
  536c58:	e2822008 	add	r2, r2, #8	; 0x8
  536c5c:	e584301c 	str	r3, [r4, #28]
  536c60:	e3e07000 	mvn	r7, #0	; 0x0
  536c64:	e5843020 	str	r3, [r4, #32]
  536c68:	e5843024 	str	r3, [r4, #36]
  536c6c:	e1c461f0 	strd	r6, [r4, #16]
  536c70:	e5843028 	str	r3, [r4, #40]
  536c74:	e5842008 	str	r2, [r4, #8]
  536c78:	e1c465f0 	strd	r6, [r4, #80]
  536c7c:	e5843058 	str	r3, [r4, #88]
  536c80:	e584305c 	str	r3, [r4, #92]
  536c84:	e5843060 	str	r3, [r4, #96]
  536c88:	e5843064 	str	r3, [r4, #100]
  536c8c:	e5843068 	str	r3, [r4, #104]
  536c90:	e5842048 	str	r2, [r4, #72]
  536c94:	e1c468f8 	strd	r6, [r4, #136]
  536c98:	e5843090 	str	r3, [r4, #144]
  536c9c:	e5843094 	str	r3, [r4, #148]
  536ca0:	e5843098 	str	r3, [r4, #152]
  536ca4:	e584309c 	str	r3, [r4, #156]
  536ca8:	e58430a0 	str	r3, [r4, #160]
  536cac:	e5842080 	str	r2, [r4, #128]
  536cb0:	e58c3020 	str	r3, [ip, #32]
  536cb4:	e1cc60f8 	strd	r6, [ip, #8]
  536cb8:	e58c3010 	str	r3, [ip, #16]
  536cbc:	e58c3014 	str	r3, [ip, #20]
  536cc0:	e58c3018 	str	r3, [ip, #24]
  536cc4:	e58c301c 	str	r3, [ip, #28]
  536cc8:	e58420a8 	str	r2, [r4, #168]
  536ccc:	e1c060f8 	strd	r6, [r0, #8]
  536cd0:	e5803010 	str	r3, [r0, #16]
  536cd4:	e5803014 	str	r3, [r0, #20]
  536cd8:	e5803018 	str	r3, [r0, #24]
  536cdc:	e580301c 	str	r3, [r0, #28]
  536ce0:	e5803020 	str	r3, [r0, #32]
  536ce4:	edc47a0c 	fsts	s15, [r4, #48]
  536ce8:	e58420d0 	str	r2, [r4, #208]
  536cec:	e584107c 	str	r1, [r4, #124]
  536cf0:	d58430f8 	strle	r3, [r4, #248]
  536cf4:	da000005 	ble	536d10 <_ZN18TurboSoundSettingsC2Ei+0xec>
  536cf8:	e2811001 	add	r1, r1, #1	; 0x1
  536cfc:	e1a00101 	lsl	r0, r1, #2
  536d00:	ebf95632 	bl	38c5d0 <_Z8VoxAllocj>
  536d04:	eef67a00 	fconsts	s15, #96
  536d08:	edc47a40 	fsts	s15, [r4, #256]
  536d0c:	e58400f8 	str	r0, [r4, #248]
  536d10:	e3a03000 	mov	r3, #0	; 0x0
  536d14:	e1a00004 	mov	r0, r4
  536d18:	e5c43044 	strb	r3, [r4, #68]
  536d1c:	e8bd80d0 	pop	{r4, r6, r7, pc}
  536d20:	0094e870 	.word	0x0094e870
  536d24:	00001950 	.word	0x00001950
