/* _ZN8SpawnMgr18UpdateSpawnCentersEi
 * SpawnMgr::UpdateSpawnCenters(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20601
 * Address: 0x004bf938  Size: 0x60c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 20601
 * Status: analysis listing
 */

004bf938 <_ZN8SpawnMgr18UpdateSpawnCentersEi>:
  4bf938:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  4bf93c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  4bf940:	e24dd028 	sub	sp, sp, #40	; 0x28
  4bf944:	e1a06000 	mov	r6, r0
  4bf948:	e1a08001 	mov	r8, r1
  4bf94c:	ebfb4715 	bl	3915a8 <_Z9GetDevicev>
  4bf950:	e59f4494 	ldr	r4, [pc, #1172]	; 4bfdec <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4b4>
  4bf954:	e08f4004 	add	r4, pc, r4
  4bf958:	e5903018 	ldr	r3, [r0, #24]
  4bf95c:	e59350d8 	ldr	r5, [r3, #216]
  4bf960:	e3550000 	cmp	r5, #0	; 0x0
  4bf964:	0a00015b 	beq	4bfed8 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x5a0>
  4bf968:	e5953000 	ldr	r3, [r5]
  4bf96c:	e3a01001 	mov	r1, #1	; 0x1
  4bf970:	e513000c 	ldr	r0, [r3, #-12]
  4bf974:	e2800004 	add	r0, r0, #4	; 0x4
  4bf978:	e0850000 	add	r0, r5, r0
  4bf97c:	ebfb1caf 	bl	386c40 <__aeabi_uwrite8+0x610>
  4bf980:	e28d001c 	add	r0, sp, #28	; 0x1c
  4bf984:	e1a01005 	mov	r1, r5
  4bf988:	eb0763d4 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4bf98c:	e5953000 	ldr	r3, [r5]
  4bf990:	e1a00005 	mov	r0, r5
  4bf994:	e1a0e00f 	mov	lr, pc
  4bf998:	e593f104 	ldr	pc, [r3, #260]
  4bf99c:	eddd7a08 	flds	s15, [sp, #32]
  4bf9a0:	ed9d7a07 	flds	s14, [sp, #28]
  4bf9a4:	edd08a01 	flds	s17, [r0, #4]
  4bf9a8:	ee788ae7 	fsubs	s17, s17, s15
  4bf9ac:	ed908a00 	flds	s16, [r0]
  4bf9b0:	ed909a02 	flds	s18, [r0, #8]
  4bf9b4:	ee687aa8 	fmuls	s15, s17, s17
  4bf9b8:	ee388a47 	fsubs	s16, s16, s14
  4bf9bc:	ed9d7a09 	flds	s14, [sp, #36]
  4bf9c0:	ee487a08 	fmacs	s15, s16, s16
  4bf9c4:	ee399a47 	fsubs	s18, s18, s14
  4bf9c8:	ee497a09 	fmacs	s15, s18, s18
  4bf9cc:	eef57a40 	fcmpzs	s15
  4bf9d0:	eef1fa10 	fmstat
  4bf9d4:	1a00012c 	bne	4bfe8c <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x554>
  4bf9d8:	e5963098 	ldr	r3, [r6, #152]
  4bf9dc:	e3530000 	cmp	r3, #0	; 0x0
  4bf9e0:	c0688003 	rsbgt	r8, r8, r3
  4bf9e4:	c5868098 	strgt	r8, [r6, #152]
  4bf9e8:	e59f6400 	ldr	r6, [pc, #1024]	; 4bfdf0 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4b8>
  4bf9ec:	e7943006 	ldr	r3, [r4, r6]
  4bf9f0:	e5933000 	ldr	r3, [r3]
  4bf9f4:	e1a00003 	mov	r0, r3
  4bf9f8:	e5933000 	ldr	r3, [r3]
  4bf9fc:	e1a0e00f 	mov	lr, pc
  4bfa00:	e593f140 	ldr	pc, [r3, #320]
  4bfa04:	e2507000 	subs	r7, r0, #0	; 0x0
  4bfa08:	0a000007 	beq	4bfa2c <_ZN8SpawnMgr18UpdateSpawnCentersEi+0xf4>
  4bfa0c:	e5973000 	ldr	r3, [r7]
  4bfa10:	eddf9af4 	flds	s19, [pc, #976]
  4bfa14:	e1a0e00f 	mov	lr, pc
  4bfa18:	e593f0a0 	ldr	pc, [r3, #160]
  4bfa1c:	ee070a90 	fmsr	s15, r0
  4bfa20:	eef47a69 	fcmps	s15, s19
  4bfa24:	eef1fa10 	fmstat
  4bfa28:	aa000101 	bge	4bfe34 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4fc>
  4bfa2c:	eddf9af5 	flds	s19, [pc, #980]
  4bfa30:	eeb0aa69 	fcpys	s20, s19
  4bfa34:	e7943006 	ldr	r3, [r4, r6]
  4bfa38:	e5936000 	ldr	r6, [r3]
  4bfa3c:	e1a00006 	mov	r0, r6
  4bfa40:	e5963000 	ldr	r3, [r6]
  4bfa44:	e1a0e00f 	mov	lr, pc
  4bfa48:	e593f140 	ldr	pc, [r3, #320]
  4bfa4c:	e3500000 	cmp	r0, #0	; 0x0
  4bfa50:	0a000134 	beq	4bff28 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x5f0>
  4bfa54:	e1a01000 	mov	r1, r0
  4bfa58:	e5903000 	ldr	r3, [r0]
  4bfa5c:	e28d0010 	add	r0, sp, #16	; 0x10
  4bfa60:	e1a0e00f 	mov	lr, pc
  4bfa64:	e593f06c 	ldr	pc, [r3, #108]
  4bfa68:	eddd7a06 	flds	s15, [sp, #24]
  4bfa6c:	e59f2380 	ldr	r2, [pc, #896]	; 4bfdf4 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4bc>
  4bfa70:	eddd6a07 	flds	s13, [sp, #28]
  4bfa74:	ed9d7a08 	flds	s14, [sp, #32]
  4bfa78:	ed9d6a09 	flds	s12, [sp, #36]
  4bfa7c:	eef03a66 	fcpys	s7, s13
  4bfa80:	e7943002 	ldr	r3, [r4, r2]
  4bfa84:	e5931008 	ldr	r1, [r3, #8]
  4bfa88:	edd15a03 	flds	s11, [r1, #12]
  4bfa8c:	eef85ae5 	fsitos	s11, s11
  4bfa90:	eeb05a46 	fcpys	s10, s12
  4bfa94:	eeb04a47 	fcpys	s8, s14
  4bfa98:	ee055a89 	fmacs	s10, s11, s18
  4bfa9c:	ee483a25 	fmacs	s7, s16, s11
  4bfaa0:	ed835a09 	fsts	s10, [r3, #36]
  4bfaa4:	ee054aa8 	fmacs	s8, s11, s17
  4bfaa8:	edc33a07 	fsts	s7, [r3, #28]
  4bfaac:	ed834a08 	fsts	s8, [r3, #32]
  4bfab0:	edd15a05 	flds	s11, [r1, #20]
  4bfab4:	eef85ae5 	fsitos	s11, s11
  4bfab8:	eeb05a46 	fcpys	s10, s12
  4bfabc:	ee055a89 	fmacs	s10, s11, s18
  4bfac0:	eef04a66 	fcpys	s9, s13
  4bfac4:	ed835a0c 	fsts	s10, [r3, #48]
  4bfac8:	eeb05a47 	fcpys	s10, s14
  4bfacc:	ee484a25 	fmacs	s9, s16, s11
  4bfad0:	ee055aa8 	fmacs	s10, s11, s17
  4bfad4:	edc34a0a 	fsts	s9, [r3, #40]
  4bfad8:	ed835a0b 	fsts	s10, [r3, #44]
  4bfadc:	e5d11004 	ldrb	r1, [r1, #4]
  4bfae0:	e3510000 	cmp	r1, #0	; 0x0
  4bfae4:	0a000008 	beq	4bfb0c <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x1d4>
  4bfae8:	ee793aa3 	fadds	s7, s19, s7
  4bfaec:	ee3a4a04 	fadds	s8, s20, s8
  4bfaf0:	edc33a07 	fsts	s7, [r3, #28]
  4bfaf4:	ee794aa4 	fadds	s9, s19, s9
  4bfaf8:	ed834a08 	fsts	s8, [r3, #32]
  4bfafc:	ee3a5a05 	fadds	s10, s20, s10
  4bfb00:	edc34a0a 	fsts	s9, [r3, #40]
  4bfb04:	ed835a0b 	fsts	s10, [r3, #44]
  4bfb08:	e7943002 	ldr	r3, [r4, r2]
  4bfb0c:	edc37a09 	fsts	s15, [r3, #36]
  4bfb10:	edc37a0c 	fsts	s15, [r3, #48]
  4bfb14:	e593103c 	ldr	r1, [r3, #60]
  4bfb18:	edd15a03 	flds	s11, [r1, #12]
  4bfb1c:	eef85ae5 	fsitos	s11, s11
  4bfb20:	eeb05a46 	fcpys	s10, s12
  4bfb24:	eef03a66 	fcpys	s7, s13
  4bfb28:	eeb04a47 	fcpys	s8, s14
  4bfb2c:	ee055a89 	fmacs	s10, s11, s18
  4bfb30:	ee483a25 	fmacs	s7, s16, s11
  4bfb34:	ed835a16 	fsts	s10, [r3, #88]
  4bfb38:	ee054aa8 	fmacs	s8, s11, s17
  4bfb3c:	edc33a14 	fsts	s7, [r3, #80]
  4bfb40:	ed834a15 	fsts	s8, [r3, #84]
  4bfb44:	edd15a05 	flds	s11, [r1, #20]
  4bfb48:	eef85ae5 	fsitos	s11, s11
  4bfb4c:	eeb05a46 	fcpys	s10, s12
  4bfb50:	ee055a89 	fmacs	s10, s11, s18
  4bfb54:	eef04a66 	fcpys	s9, s13
  4bfb58:	ed835a19 	fsts	s10, [r3, #100]
  4bfb5c:	eeb05a47 	fcpys	s10, s14
  4bfb60:	ee484a25 	fmacs	s9, s16, s11
  4bfb64:	ee055aa8 	fmacs	s10, s11, s17
  4bfb68:	edc34a17 	fsts	s9, [r3, #92]
  4bfb6c:	ed835a18 	fsts	s10, [r3, #96]
  4bfb70:	e5d11004 	ldrb	r1, [r1, #4]
  4bfb74:	e3510000 	cmp	r1, #0	; 0x0
  4bfb78:	0a000008 	beq	4bfba0 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x268>
  4bfb7c:	ee793aa3 	fadds	s7, s19, s7
  4bfb80:	ee3a4a04 	fadds	s8, s20, s8
  4bfb84:	edc33a14 	fsts	s7, [r3, #80]
  4bfb88:	ee794aa4 	fadds	s9, s19, s9
  4bfb8c:	ed834a15 	fsts	s8, [r3, #84]
  4bfb90:	ee3a5a05 	fadds	s10, s20, s10
  4bfb94:	edc34a17 	fsts	s9, [r3, #92]
  4bfb98:	ed835a18 	fsts	s10, [r3, #96]
  4bfb9c:	e7943002 	ldr	r3, [r4, r2]
  4bfba0:	edc37a16 	fsts	s15, [r3, #88]
  4bfba4:	edc37a19 	fsts	s15, [r3, #100]
  4bfba8:	e5931070 	ldr	r1, [r3, #112]
  4bfbac:	edd15a03 	flds	s11, [r1, #12]
  4bfbb0:	eef85ae5 	fsitos	s11, s11
  4bfbb4:	eeb05a46 	fcpys	s10, s12
  4bfbb8:	eef03a66 	fcpys	s7, s13
  4bfbbc:	eeb04a47 	fcpys	s8, s14
  4bfbc0:	ee055a89 	fmacs	s10, s11, s18
  4bfbc4:	ee483a25 	fmacs	s7, s16, s11
  4bfbc8:	ed835a23 	fsts	s10, [r3, #140]
  4bfbcc:	ee054aa8 	fmacs	s8, s11, s17
  4bfbd0:	edc33a21 	fsts	s7, [r3, #132]
  4bfbd4:	ed834a22 	fsts	s8, [r3, #136]
  4bfbd8:	edd15a05 	flds	s11, [r1, #20]
  4bfbdc:	eef85ae5 	fsitos	s11, s11
  4bfbe0:	eeb05a46 	fcpys	s10, s12
  4bfbe4:	ee055a89 	fmacs	s10, s11, s18
  4bfbe8:	eef04a66 	fcpys	s9, s13
  4bfbec:	ed835a26 	fsts	s10, [r3, #152]
  4bfbf0:	eeb05a47 	fcpys	s10, s14
  4bfbf4:	ee484a25 	fmacs	s9, s16, s11
  4bfbf8:	ee055aa8 	fmacs	s10, s11, s17
  4bfbfc:	edc34a24 	fsts	s9, [r3, #144]
  4bfc00:	ed835a25 	fsts	s10, [r3, #148]
  4bfc04:	e5d11004 	ldrb	r1, [r1, #4]
  4bfc08:	e3510000 	cmp	r1, #0	; 0x0
  4bfc0c:	0a000008 	beq	4bfc34 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x2fc>
  4bfc10:	ee793aa3 	fadds	s7, s19, s7
  4bfc14:	ee3a4a04 	fadds	s8, s20, s8
  4bfc18:	edc33a21 	fsts	s7, [r3, #132]
  4bfc1c:	ee794aa4 	fadds	s9, s19, s9
  4bfc20:	ed834a22 	fsts	s8, [r3, #136]
  4bfc24:	ee3a5a05 	fadds	s10, s20, s10
  4bfc28:	edc34a24 	fsts	s9, [r3, #144]
  4bfc2c:	ed835a25 	fsts	s10, [r3, #148]
  4bfc30:	e7943002 	ldr	r3, [r4, r2]
  4bfc34:	edc37a23 	fsts	s15, [r3, #140]
  4bfc38:	edc37a26 	fsts	s15, [r3, #152]
  4bfc3c:	e59310a4 	ldr	r1, [r3, #164]
  4bfc40:	edd15a03 	flds	s11, [r1, #12]
  4bfc44:	eef85ae5 	fsitos	s11, s11
  4bfc48:	eeb05a46 	fcpys	s10, s12
  4bfc4c:	eef03a66 	fcpys	s7, s13
  4bfc50:	eeb04a47 	fcpys	s8, s14
  4bfc54:	ee055a89 	fmacs	s10, s11, s18
  4bfc58:	ee483a25 	fmacs	s7, s16, s11
  4bfc5c:	ed835a30 	fsts	s10, [r3, #192]
  4bfc60:	ee054aa8 	fmacs	s8, s11, s17
  4bfc64:	edc33a2e 	fsts	s7, [r3, #184]
  4bfc68:	ed834a2f 	fsts	s8, [r3, #188]
  4bfc6c:	edd15a05 	flds	s11, [r1, #20]
  4bfc70:	eef85ae5 	fsitos	s11, s11
  4bfc74:	eeb05a46 	fcpys	s10, s12
  4bfc78:	ee055a89 	fmacs	s10, s11, s18
  4bfc7c:	eef04a66 	fcpys	s9, s13
  4bfc80:	ed835a33 	fsts	s10, [r3, #204]
  4bfc84:	eeb05a47 	fcpys	s10, s14
  4bfc88:	ee484a25 	fmacs	s9, s16, s11
  4bfc8c:	ee055aa8 	fmacs	s10, s11, s17
  4bfc90:	edc34a31 	fsts	s9, [r3, #196]
  4bfc94:	ed835a32 	fsts	s10, [r3, #200]
  4bfc98:	e5d11004 	ldrb	r1, [r1, #4]
  4bfc9c:	e3510000 	cmp	r1, #0	; 0x0
  4bfca0:	0a000008 	beq	4bfcc8 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x390>
  4bfca4:	ee793aa3 	fadds	s7, s19, s7
  4bfca8:	ee3a4a04 	fadds	s8, s20, s8
  4bfcac:	edc33a2e 	fsts	s7, [r3, #184]
  4bfcb0:	ee794aa4 	fadds	s9, s19, s9
  4bfcb4:	ed834a2f 	fsts	s8, [r3, #188]
  4bfcb8:	ee3a5a05 	fadds	s10, s20, s10
  4bfcbc:	edc34a31 	fsts	s9, [r3, #196]
  4bfcc0:	ed835a32 	fsts	s10, [r3, #200]
  4bfcc4:	e7943002 	ldr	r3, [r4, r2]
  4bfcc8:	edc37a30 	fsts	s15, [r3, #192]
  4bfccc:	edc37a33 	fsts	s15, [r3, #204]
  4bfcd0:	e59310d8 	ldr	r1, [r3, #216]
  4bfcd4:	edd15a03 	flds	s11, [r1, #12]
  4bfcd8:	eef85ae5 	fsitos	s11, s11
  4bfcdc:	eeb05a46 	fcpys	s10, s12
  4bfce0:	eef03a66 	fcpys	s7, s13
  4bfce4:	eeb04a47 	fcpys	s8, s14
  4bfce8:	ee055a89 	fmacs	s10, s11, s18
  4bfcec:	ee483a25 	fmacs	s7, s16, s11
  4bfcf0:	ed835a3d 	fsts	s10, [r3, #244]
  4bfcf4:	ee054aa8 	fmacs	s8, s11, s17
  4bfcf8:	edc33a3b 	fsts	s7, [r3, #236]
  4bfcfc:	ed834a3c 	fsts	s8, [r3, #240]
  4bfd00:	edd15a05 	flds	s11, [r1, #20]
  4bfd04:	eef85ae5 	fsitos	s11, s11
  4bfd08:	eeb05a46 	fcpys	s10, s12
  4bfd0c:	ee055a89 	fmacs	s10, s11, s18
  4bfd10:	eef04a66 	fcpys	s9, s13
  4bfd14:	ed835a40 	fsts	s10, [r3, #256]
  4bfd18:	eeb05a47 	fcpys	s10, s14
  4bfd1c:	ee484a25 	fmacs	s9, s16, s11
  4bfd20:	ee055aa8 	fmacs	s10, s11, s17
  4bfd24:	edc34a3e 	fsts	s9, [r3, #248]
  4bfd28:	ed835a3f 	fsts	s10, [r3, #252]
  4bfd2c:	e5d11004 	ldrb	r1, [r1, #4]
  4bfd30:	e3510000 	cmp	r1, #0	; 0x0
  4bfd34:	0a000008 	beq	4bfd5c <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x424>
  4bfd38:	ee793aa3 	fadds	s7, s19, s7
  4bfd3c:	ee3a4a04 	fadds	s8, s20, s8
  4bfd40:	edc33a3b 	fsts	s7, [r3, #236]
  4bfd44:	ee794aa4 	fadds	s9, s19, s9
  4bfd48:	ed834a3c 	fsts	s8, [r3, #240]
  4bfd4c:	ee3a5a05 	fadds	s10, s20, s10
  4bfd50:	edc34a3e 	fsts	s9, [r3, #248]
  4bfd54:	ed835a3f 	fsts	s10, [r3, #252]
  4bfd58:	e7943002 	ldr	r3, [r4, r2]
  4bfd5c:	edc37a3d 	fsts	s15, [r3, #244]
  4bfd60:	edc37a40 	fsts	s15, [r3, #256]
  4bfd64:	e593110c 	ldr	r1, [r3, #268]
  4bfd68:	edd15a03 	flds	s11, [r1, #12]
  4bfd6c:	eef85ae5 	fsitos	s11, s11
  4bfd70:	eeb05a46 	fcpys	s10, s12
  4bfd74:	ee055a89 	fmacs	s10, s11, s18
  4bfd78:	eef04a66 	fcpys	s9, s13
  4bfd7c:	ed835a4a 	fsts	s10, [r3, #296]
  4bfd80:	eeb05a47 	fcpys	s10, s14
  4bfd84:	ee484a25 	fmacs	s9, s16, s11
  4bfd88:	ee055aa8 	fmacs	s10, s11, s17
  4bfd8c:	edc34a48 	fsts	s9, [r3, #288]
  4bfd90:	ed835a49 	fsts	s10, [r3, #292]
  4bfd94:	edd15a05 	flds	s11, [r1, #20]
  4bfd98:	eef85ae5 	fsitos	s11, s11
  4bfd9c:	ee056a89 	fmacs	s12, s11, s18
  4bfda0:	ee486a25 	fmacs	s13, s16, s11
  4bfda4:	ed836a4d 	fsts	s12, [r3, #308]
  4bfda8:	ee057aa8 	fmacs	s14, s11, s17
  4bfdac:	edc36a4b 	fsts	s13, [r3, #300]
  4bfdb0:	ed837a4c 	fsts	s14, [r3, #304]
  4bfdb4:	e5d11004 	ldrb	r1, [r1, #4]
  4bfdb8:	e3510000 	cmp	r1, #0	; 0x0
  4bfdbc:	0a000013 	beq	4bfe10 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4d8>
  4bfdc0:	ee796aa6 	fadds	s13, s19, s13
  4bfdc4:	ee3a7a07 	fadds	s14, s20, s14
  4bfdc8:	edc36a4b 	fsts	s13, [r3, #300]
  4bfdcc:	ee799aa4 	fadds	s19, s19, s9
  4bfdd0:	ed837a4c 	fsts	s14, [r3, #304]
  4bfdd4:	ee3aaa05 	fadds	s20, s20, s10
  4bfdd8:	edc39a48 	fsts	s19, [r3, #288]
  4bfddc:	ed83aa49 	fsts	s20, [r3, #292]
  4bfde0:	e7943002 	ldr	r3, [r4, r2]
  4bfde4:	ea000009 	b	4bfe10 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4d8>
  4bfde8:	42960000 	.word	0x42960000
  4bfdec:	009c5b50 	.word	0x009c5b50
  4bfdf0:	00003748 	.word	0x00003748
  4bfdf4:	000049e8 	.word	0x000049e8
  4bfdf8:	00869eac 	.word	0x00869eac
  4bfdfc:	0088516c 	.word	0x0088516c
  4bfe00:	00869edc 	.word	0x00869edc
  4bfe04:	42480000 	.word	0x42480000
  4bfe08:	00000000 	.word	0x00000000
  4bfe0c:	44bb8000 	.word	0x44bb8000
  4bfe10:	edc37a4d 	fsts	s15, [r3, #308]
  4bfe14:	edc37a4a 	fsts	s15, [r3, #296]
  4bfe18:	e5953000 	ldr	r3, [r5]
  4bfe1c:	e513000c 	ldr	r0, [r3, #-12]
  4bfe20:	e0850000 	add	r0, r5, r0
  4bfe24:	ebfb25ec 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  4bfe28:	e28dd028 	add	sp, sp, #40	; 0x28
  4bfe2c:	ecbd8b06 	vldmia	sp!, {d8-d10}
  4bfe30:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  4bfe34:	e1a00007 	mov	r0, r7
  4bfe38:	e5973000 	ldr	r3, [r7]
  4bfe3c:	e1a0e00f 	mov	lr, pc
  4bfe40:	e593f0a0 	ldr	pc, [r3, #160]
  4bfe44:	eeb77a00 	fconsts	s14, #112
  4bfe48:	ee070a90 	fmsr	s15, r0
  4bfe4c:	ee779ae9 	fsubs	s19, s15, s19
  4bfe50:	ed5f7a15 	flds	s15, [pc, #-84]
  4bfe54:	eec97aa7 	fdivs	s15, s19, s15
  4bfe58:	eef47ac7 	fcmpes	s15, s14
  4bfe5c:	eef1fa10 	fmstat
  4bfe60:	cef07a47 	fcpysgt	s15, s14
  4bfe64:	ca000003 	bgt	4bfe78 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x540>
  4bfe68:	eef57a40 	fcmpzs	s15
  4bfe6c:	ed1f7a1b 	flds	s14, [pc, #-108]
  4bfe70:	eef1fa10 	fmstat
  4bfe74:	4ef07a47 	fcpysmi	s15, s14
  4bfe78:	ed1f7a1d 	flds	s14, [pc, #-116]
  4bfe7c:	ee677a87 	fmuls	s15, s15, s14
  4bfe80:	ee27aaa8 	fmuls	s20, s15, s17
  4bfe84:	ee689a27 	fmuls	s19, s16, s15
  4bfe88:	eafffee9 	b	4bfa34 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0xfc>
  4bfe8c:	eeb17ae7 	fsqrts	s14, s15
  4bfe90:	eeb47a47 	fcmps	s14, s14
  4bfe94:	eef1fa10 	fmstat
  4bfe98:	1a000005 	bne	4bfeb4 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x57c>
  4bfe9c:	eef77a00 	fconsts	s15, #112
  4bfea0:	eec77a87 	fdivs	s15, s15, s14
  4bfea4:	ee299a27 	fmuls	s18, s18, s15
  4bfea8:	ee288a27 	fmuls	s16, s16, s15
  4bfeac:	ee688aa7 	fmuls	s17, s17, s15
  4bfeb0:	eafffec8 	b	4bf9d8 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0xa0>
  4bfeb4:	ee170a90 	fmrs	r0, s15
  4bfeb8:	ebfac25a 	bl	370828 <_ZN3glf11GlobalsBaseD1Ev-0xd20>
  4bfebc:	eef77a00 	fconsts	s15, #112
  4bfec0:	ee070a10 	fmsr	s14, r0
  4bfec4:	eec77a87 	fdivs	s15, s15, s14
  4bfec8:	ee299a27 	fmuls	s18, s18, s15
  4bfecc:	ee288a27 	fmuls	s16, s16, s15
  4bfed0:	ee688aa7 	fmuls	s17, s17, s15
  4bfed4:	eafffebf 	b	4bf9d8 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0xa0>
  4bfed8:	e51fa0e8 	ldr	sl, [pc, #-232]	; 4bfdf8 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4c0>
  4bfedc:	e3a010a6 	mov	r1, #166	; 0xa6
  4bfee0:	e51f90ec 	ldr	r9, [pc, #-236]	; 4bfdfc <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4c4>
  4bfee4:	e51f70ec 	ldr	r7, [pc, #-236]	; 4bfe00 <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x4c8>
  4bfee8:	e08fa00a 	add	sl, pc, sl
  4bfeec:	e08f9009 	add	r9, pc, r9
  4bfef0:	e1a0000a 	mov	r0, sl
  4bfef4:	e08f7007 	add	r7, pc, r7
  4bfef8:	e1a02009 	mov	r2, r9
  4bfefc:	e1a03007 	mov	r3, r7
  4bff00:	ebfac51e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4bff04:	e1a01005 	mov	r1, r5
  4bff08:	e28d001c 	add	r0, sp, #28	; 0x1c
  4bff0c:	eb076273 	bl	6988e0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  4bff10:	e1a0000a 	mov	r0, sl
  4bff14:	e1a02009 	mov	r2, r9
  4bff18:	e1a03007 	mov	r3, r7
  4bff1c:	e3a010a6 	mov	r1, #166	; 0xa6
  4bff20:	ebfac516 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4bff24:	eafffe98 	b	4bf98c <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x54>
  4bff28:	e1a01006 	mov	r1, r6
  4bff2c:	e5963000 	ldr	r3, [r6]
  4bff30:	e28d0004 	add	r0, sp, #4	; 0x4
  4bff34:	e1a0e00f 	mov	lr, pc
  4bff38:	e593f06c 	ldr	pc, [r3, #108]
  4bff3c:	eddd7a03 	flds	s15, [sp, #12]
  4bff40:	eafffec9 	b	4bfa6c <_ZN8SpawnMgr18UpdateSpawnCentersEi+0x134>
