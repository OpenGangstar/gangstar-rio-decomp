/* _ZN18TurboSoundSettingsC1Ei
 * TurboSoundSettings::TurboSoundSettings(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14455
 * Address: 0x00536d28  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:TurboSoundSettings
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14455
 * Status: analysis listing
 */

00536d28 <_ZN18TurboSoundSettingsC1Ei>:
  536d28:	eef77a00 	fconsts	s15, #112
  536d2c:	e59f30f0 	ldr	r3, [pc, #240]	; 536e24 <_ZN18TurboSoundSettingsC1Ei+0xfc>
  536d30:	e59f20f0 	ldr	r2, [pc, #240]	; 536e28 <_ZN18TurboSoundSettingsC1Ei+0x100>
  536d34:	e280c0a8 	add	ip, r0, #168	; 0xa8
  536d38:	e08f3003 	add	r3, pc, r3
  536d3c:	e3510000 	cmp	r1, #0	; 0x0
  536d40:	e92d40d0 	push	{r4, r6, r7, lr}
  536d44:	e1a04000 	mov	r4, r0
  536d48:	e7932002 	ldr	r2, [r3, r2]
  536d4c:	e28000d0 	add	r0, r0, #208	; 0xd0
  536d50:	e3a03000 	mov	r3, #0	; 0x0
  536d54:	e3e06000 	mvn	r6, #0	; 0x0
  536d58:	e5843018 	str	r3, [r4, #24]
  536d5c:	e2822008 	add	r2, r2, #8	; 0x8
  536d60:	e584301c 	str	r3, [r4, #28]
  536d64:	e3e07000 	mvn	r7, #0	; 0x0
  536d68:	e5843020 	str	r3, [r4, #32]
  536d6c:	e5843024 	str	r3, [r4, #36]
  536d70:	e1c461f0 	strd	r6, [r4, #16]
  536d74:	e5843028 	str	r3, [r4, #40]
  536d78:	e5842008 	str	r2, [r4, #8]
  536d7c:	e1c465f0 	strd	r6, [r4, #80]
  536d80:	e5843058 	str	r3, [r4, #88]
  536d84:	e584305c 	str	r3, [r4, #92]
  536d88:	e5843060 	str	r3, [r4, #96]
  536d8c:	e5843064 	str	r3, [r4, #100]
  536d90:	e5843068 	str	r3, [r4, #104]
  536d94:	e5842048 	str	r2, [r4, #72]
  536d98:	e1c468f8 	strd	r6, [r4, #136]
  536d9c:	e5843090 	str	r3, [r4, #144]
  536da0:	e5843094 	str	r3, [r4, #148]
  536da4:	e5843098 	str	r3, [r4, #152]
  536da8:	e584309c 	str	r3, [r4, #156]
  536dac:	e58430a0 	str	r3, [r4, #160]
  536db0:	e5842080 	str	r2, [r4, #128]
  536db4:	e58c3020 	str	r3, [ip, #32]
  536db8:	e1cc60f8 	strd	r6, [ip, #8]
  536dbc:	e58c3010 	str	r3, [ip, #16]
  536dc0:	e58c3014 	str	r3, [ip, #20]
  536dc4:	e58c3018 	str	r3, [ip, #24]
  536dc8:	e58c301c 	str	r3, [ip, #28]
  536dcc:	e58420a8 	str	r2, [r4, #168]
  536dd0:	e1c060f8 	strd	r6, [r0, #8]
  536dd4:	e5803010 	str	r3, [r0, #16]
  536dd8:	e5803014 	str	r3, [r0, #20]
  536ddc:	e5803018 	str	r3, [r0, #24]
  536de0:	e580301c 	str	r3, [r0, #28]
  536de4:	e5803020 	str	r3, [r0, #32]
  536de8:	edc47a0c 	fsts	s15, [r4, #48]
  536dec:	e58420d0 	str	r2, [r4, #208]
  536df0:	e584107c 	str	r1, [r4, #124]
  536df4:	d58430f8 	strle	r3, [r4, #248]
  536df8:	da000005 	ble	536e14 <_ZN18TurboSoundSettingsC1Ei+0xec>
  536dfc:	e2811001 	add	r1, r1, #1	; 0x1
  536e00:	e1a00101 	lsl	r0, r1, #2
  536e04:	ebf955f1 	bl	38c5d0 <_Z8VoxAllocj>
  536e08:	eef67a00 	fconsts	s15, #96
  536e0c:	edc47a40 	fsts	s15, [r4, #256]
  536e10:	e58400f8 	str	r0, [r4, #248]
  536e14:	e3a03000 	mov	r3, #0	; 0x0
  536e18:	e1a00004 	mov	r0, r4
  536e1c:	e5c43044 	strb	r3, [r4, #68]
  536e20:	e8bd80d0 	pop	{r4, r6, r7, pc}
  536e24:	0094e76c 	.word	0x0094e76c
  536e28:	00001950 	.word	0x00001950
