/* _ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE
 * InGameTextLayout::showAchievementCompleted(AchievementManager::Achievement const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8828
 * Address: 0x005be8dc  Size: 0x254
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:InGameTextLayout
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8828
 * Status: analysis listing
 */

005be8dc <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE>:
  5be8dc:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  5be8e0:	e59f4228 	ldr	r4, [pc, #552]	; 5beb10 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x234>
  5be8e4:	e59f7228 	ldr	r7, [pc, #552]	; 5beb14 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x238>
  5be8e8:	e1a08000 	mov	r8, r0
  5be8ec:	e59f0224 	ldr	r0, [pc, #548]	; 5beb18 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x23c>
  5be8f0:	e08f4004 	add	r4, pc, r4
  5be8f4:	e1a06001 	mov	r6, r1
  5be8f8:	e5911018 	ldr	r1, [r1, #24]
  5be8fc:	e7942007 	ldr	r2, [r4, r7]
  5be900:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  5be904:	e794c000 	ldr	ip, [r4, r0]
  5be908:	e24dd094 	sub	sp, sp, #148	; 0x94
  5be90c:	e3403001 	movt	r3, #1	; 0x1
  5be910:	e3710001 	cmn	r1, #1	; 0x1
  5be914:	e5920000 	ldr	r0, [r2]
  5be918:	e59c2000 	ldr	r2, [ip]
  5be91c:	e58d008c 	str	r0, [sp, #140]
  5be920:	e7925003 	ldr	r5, [r2, r3]
  5be924:	0a00004e 	beq	5bea64 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x188>
  5be928:	e1a00005 	mov	r0, r5
  5be92c:	ebfd9705 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be930:	e28d2040 	add	r2, sp, #64	; 0x40
  5be934:	e1a01000 	mov	r1, r0
  5be938:	e28d0038 	add	r0, sp, #56	; 0x38
  5be93c:	ebf8d9c1 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5be940:	e5961014 	ldr	r1, [r6, #20]
  5be944:	e3710001 	cmn	r1, #1	; 0x1
  5be948:	0a00004d 	beq	5bea84 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x1a8>
  5be94c:	e1a00005 	mov	r0, r5
  5be950:	ebfd96fc 	bl	524548 <_ZNK13StringManager9getStringEi>
  5be954:	e1a01000 	mov	r1, r0
  5be958:	e28d203c 	add	r2, sp, #60	; 0x3c
  5be95c:	e28d5004 	add	r5, sp, #4	; 0x4
  5be960:	e28d0034 	add	r0, sp, #52	; 0x34
  5be964:	e3a0a000 	mov	sl, #0	; 0x0
  5be968:	ebf8d9b6 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5be96c:	e1a00005 	mov	r0, r5
  5be970:	e59d1038 	ldr	r1, [sp, #56]
  5be974:	e5cda004 	strb	sl, [sp, #4]
  5be978:	e5cda005 	strb	sl, [sp, #5]
  5be97c:	eb116a4a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be980:	e285000c 	add	r0, r5, #12	; 0xc
  5be984:	e59d1034 	ldr	r1, [sp, #52]
  5be988:	e5cda010 	strb	sl, [sp, #16]
  5be98c:	e5cda011 	strb	sl, [sp, #17]
  5be990:	eb116a45 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  5be994:	ed967a01 	flds	s14, [r6, #4]
  5be998:	eeb87bc7 	fsitod	d7, s14
  5be99c:	e28d2090 	add	r2, sp, #144	; 0x90
  5be9a0:	e5963018 	ldr	r3, [r6, #24]
  5be9a4:	e3a01002 	mov	r1, #2	; 0x2
  5be9a8:	e5cda01d 	strb	sl, [sp, #29]
  5be9ac:	e5cd101c 	strb	r1, [sp, #28]
  5be9b0:	e153000a 	cmp	r3, sl
  5be9b4:	e285301c 	add	r3, r5, #28	; 0x1c
  5be9b8:	ec510b17 	vmov	r0, r1, d7
  5be9bc:	e16206f8 	strd	r0, [r2, #-104]!
  5be9c0:	e8920003 	ldm	r2, {r0, r1}
  5be9c4:	e8830003 	stm	r3, {r0, r1}
  5be9c8:	0a000002 	beq	5be9d8 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0xfc>
  5be9cc:	e5963014 	ldr	r3, [r6, #20]
  5be9d0:	e153000a 	cmp	r3, sl
  5be9d4:	1a00002d 	bne	5bea90 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x1b4>
  5be9d8:	e28d6044 	add	r6, sp, #68	; 0x44
  5be9dc:	e5981004 	ldr	r1, [r8, #4]
  5be9e0:	e1a00006 	mov	r0, r6
  5be9e4:	eb117e87 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5be9e8:	e59f112c 	ldr	r1, [pc, #300]	; 5beb1c <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x240>
  5be9ec:	e3a02000 	mov	r2, #0	; 0x0
  5be9f0:	e1a00006 	mov	r0, r6
  5be9f4:	e08f1001 	add	r1, pc, r1
  5be9f8:	e1a03002 	mov	r3, r2
  5be9fc:	eb0f704a 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5bea00:	e1a00006 	mov	r0, r6
  5bea04:	eb0f6bf7 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5bea08:	e2850018 	add	r0, r5, #24	; 0x18
  5bea0c:	eb1167ad 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bea10:	e285000c 	add	r0, r5, #12	; 0xc
  5bea14:	eb1167ab 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bea18:	e1a00005 	mov	r0, r5
  5bea1c:	eb1167a9 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  5bea20:	e59f30f8 	ldr	r3, [pc, #248]	; 5beb20 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x244>
  5bea24:	e59d6034 	ldr	r6, [sp, #52]
  5bea28:	e7945003 	ldr	r5, [r4, r3]
  5bea2c:	e246600c 	sub	r6, r6, #12	; 0xc
  5bea30:	e1560005 	cmp	r6, r5
  5bea34:	1a00002c 	bne	5beaec <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x210>
  5bea38:	e59d6038 	ldr	r6, [sp, #56]
  5bea3c:	e246600c 	sub	r6, r6, #12	; 0xc
  5bea40:	e1560005 	cmp	r6, r5
  5bea44:	1a00001f 	bne	5beac8 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x1ec>
  5bea48:	e7943007 	ldr	r3, [r4, r7]
  5bea4c:	e59d208c 	ldr	r2, [sp, #140]
  5bea50:	e5933000 	ldr	r3, [r3]
  5bea54:	e1520003 	cmp	r2, r3
  5bea58:	1a000019 	bne	5beac4 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x1e8>
  5bea5c:	e28dd094 	add	sp, sp, #148	; 0x94
  5bea60:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  5bea64:	e59f10b8 	ldr	r1, [pc, #184]	; 5beb24 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x248>
  5bea68:	e28d0038 	add	r0, sp, #56	; 0x38
  5bea6c:	e28d2040 	add	r2, sp, #64	; 0x40
  5bea70:	e08f1001 	add	r1, pc, r1
  5bea74:	ebf8d973 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  5bea78:	e5961014 	ldr	r1, [r6, #20]
  5bea7c:	e3710001 	cmn	r1, #1	; 0x1
  5bea80:	1affffb1 	bne	5be94c <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x70>
  5bea84:	e59f109c 	ldr	r1, [pc, #156]	; 5beb28 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x24c>
  5bea88:	e08f1001 	add	r1, pc, r1
  5bea8c:	eaffffb1 	b	5be958 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x7c>
  5bea90:	e28d6068 	add	r6, sp, #104	; 0x68
  5bea94:	e5981004 	ldr	r1, [r8, #4]
  5bea98:	e1a00006 	mov	r0, r6
  5bea9c:	eb117e59 	bl	a1e408 <_ZNK7gameswf8RenderFX13getRootHandleEv>
  5beaa0:	e59f1084 	ldr	r1, [pc, #132]	; 5beb2c <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x250>
  5beaa4:	e1a00006 	mov	r0, r6
  5beaa8:	e1a02005 	mov	r2, r5
  5beaac:	e08f1001 	add	r1, pc, r1
  5beab0:	e3a03003 	mov	r3, #3	; 0x3
  5beab4:	eb0f701c 	bl	99ab2c <_ZN7gameswf15CharacterHandle12invokeMethodEPKcPKNS_7ASValueEi>
  5beab8:	e1a00006 	mov	r0, r6
  5beabc:	eb0f6bc9 	bl	9999e8 <_ZN7gameswf15CharacterHandleD1Ev>
  5beac0:	eaffffd0 	b	5bea08 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x12c>
  5beac4:	ebf6c7d8 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  5beac8:	e2860008 	add	r0, r6, #8	; 0x8
  5beacc:	e3e01000 	mvn	r1, #0	; 0x0
  5bead0:	eb1b1502 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5bead4:	e3500000 	cmp	r0, #0	; 0x0
  5bead8:	caffffda 	bgt	5bea48 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x16c>
  5beadc:	e1a00006 	mov	r0, r6
  5beae0:	e3a01000 	mov	r1, #0	; 0x0
  5beae4:	ebf73625 	bl	38c380 <_Z10CustomFreePvi>
  5beae8:	eaffffd6 	b	5bea48 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x16c>
  5beaec:	e2860008 	add	r0, r6, #8	; 0x8
  5beaf0:	e3e01000 	mvn	r1, #0	; 0x0
  5beaf4:	eb1b14f9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  5beaf8:	e3500000 	cmp	r0, #0	; 0x0
  5beafc:	caffffcd 	bgt	5bea38 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x15c>
  5beb00:	e1a00006 	mov	r0, r6
  5beb04:	e3a01000 	mov	r1, #0	; 0x0
  5beb08:	ebf7361c 	bl	38c380 <_Z10CustomFreePvi>
  5beb0c:	eaffffc9 	b	5bea38 <_ZN16InGameTextLayout24showAchievementCompletedEPKN18AchievementManager11AchievementE+0x15c>
  5beb10:	008c6bb4 	.word	0x008c6bb4
  5beb14:	00004038 	.word	0x00004038
  5beb18:	000047e0 	.word	0x000047e0
  5beb1c:	00793004 	.word	0x00793004
  5beb20:	000041b8 	.word	0x000041b8
  5beb24:	007b5a74 	.word	0x007b5a74
  5beb28:	007b5a5c 	.word	0x007b5a5c
  5beb2c:	00792f38 	.word	0x00792f38
