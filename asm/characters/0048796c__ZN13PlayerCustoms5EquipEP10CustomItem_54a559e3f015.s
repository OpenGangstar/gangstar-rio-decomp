/* _ZN13PlayerCustoms5EquipEP10CustomItem
 * PlayerCustoms::Equip(CustomItem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2584
 * Address: 0x0048796c  Size: 0x1d0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2584
 * Status: analysis listing
 */

0048796c <_ZN13PlayerCustoms5EquipEP10CustomItem>:
  48796c:	e92d4070 	push	{r4, r5, r6, lr}
  487970:	e2515000 	subs	r5, r1, #0	; 0x0
  487974:	e24dd020 	sub	sp, sp, #32	; 0x20
  487978:	e1a04000 	mov	r4, r0
  48797c:	0a00006a 	beq	487b2c <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1c0>
  487980:	e5903010 	ldr	r3, [r0, #16]
  487984:	e1550003 	cmp	r5, r3
  487988:	0a000067 	beq	487b2c <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1c0>
  48798c:	e5903014 	ldr	r3, [r0, #20]
  487990:	e1550003 	cmp	r5, r3
  487994:	0a000064 	beq	487b2c <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1c0>
  487998:	e5903018 	ldr	r3, [r0, #24]
  48799c:	e1550003 	cmp	r5, r3
  4879a0:	0a000061 	beq	487b2c <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1c0>
  4879a4:	e1a00005 	mov	r0, r5
  4879a8:	e5941034 	ldr	r1, [r4, #52]
  4879ac:	eb00ccf9 	bl	4bad98 <_ZN10CustomItem15EquipSkinModuleEP6Player>
  4879b0:	e2851040 	add	r1, r5, #64	; 0x40
  4879b4:	e28d0004 	add	r0, sp, #4	; 0x4
  4879b8:	e28d6020 	add	r6, sp, #32	; 0x20
  4879bc:	ebfdb749 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  4879c0:	e5943004 	ldr	r3, [r4, #4]
  4879c4:	e59d0004 	ldr	r0, [sp, #4]
  4879c8:	e28d2018 	add	r2, sp, #24	; 0x18
  4879cc:	e28d1014 	add	r1, sp, #20	; 0x14
  4879d0:	e593c000 	ldr	ip, [r3]
  4879d4:	e5900000 	ldr	r0, [r0]
  4879d8:	e08c0000 	add	r0, ip, r0
  4879dc:	e5830000 	str	r0, [r3]
  4879e0:	e59d0004 	ldr	r0, [sp, #4]
  4879e4:	e5943004 	ldr	r3, [r4, #4]
  4879e8:	e5900004 	ldr	r0, [r0, #4]
  4879ec:	e593c004 	ldr	ip, [r3, #4]
  4879f0:	e08c0000 	add	r0, ip, r0
  4879f4:	e5830004 	str	r0, [r3, #4]
  4879f8:	e59d0004 	ldr	r0, [sp, #4]
  4879fc:	e5943004 	ldr	r3, [r4, #4]
  487a00:	e5900008 	ldr	r0, [r0, #8]
  487a04:	e593c008 	ldr	ip, [r3, #8]
  487a08:	e08c0000 	add	r0, ip, r0
  487a0c:	e5830008 	str	r0, [r3, #8]
  487a10:	e59d0004 	ldr	r0, [sp, #4]
  487a14:	e5943004 	ldr	r3, [r4, #4]
  487a18:	e590000c 	ldr	r0, [r0, #12]
  487a1c:	e593c00c 	ldr	ip, [r3, #12]
  487a20:	e08c0000 	add	r0, ip, r0
  487a24:	e583000c 	str	r0, [r3, #12]
  487a28:	e595003c 	ldr	r0, [r5, #60]
  487a2c:	e240000c 	sub	r0, r0, #12	; 0xc
  487a30:	ebfdf59a 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  487a34:	e5941030 	ldr	r1, [r4, #48]
  487a38:	e2811054 	add	r1, r1, #84	; 0x54
  487a3c:	e5260010 	str	r0, [r6, #-16]!
  487a40:	e1a00006 	mov	r0, r6
  487a44:	eb001399 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487a48:	e5941030 	ldr	r1, [r4, #48]
  487a4c:	e281105c 	add	r1, r1, #92	; 0x5c
  487a50:	e3500000 	cmp	r0, #0	; 0x0
  487a54:	e1a00006 	mov	r0, r6
  487a58:	05845010 	streq	r5, [r4, #16]
  487a5c:	eb001393 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487a60:	e5941030 	ldr	r1, [r4, #48]
  487a64:	e2811058 	add	r1, r1, #88	; 0x58
  487a68:	e3500000 	cmp	r0, #0	; 0x0
  487a6c:	e1a00006 	mov	r0, r6
  487a70:	05845014 	streq	r5, [r4, #20]
  487a74:	eb00138d 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487a78:	e59f20b4 	ldr	r2, [pc, #180]	; 487b34 <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1c8>
  487a7c:	e3073aec 	movw	r3, #31468	; 0x7aec
  487a80:	e79f2002 	ldr	r2, [pc, r2]
  487a84:	e3403001 	movt	r3, #1	; 0x1
  487a88:	e3500000 	cmp	r0, #0	; 0x0
  487a8c:	05845018 	streq	r5, [r4, #24]
  487a90:	e5922000 	ldr	r2, [r2]
  487a94:	e7925003 	ldr	r5, [r2, r3]
  487a98:	ebfc2531 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  487a9c:	e5943004 	ldr	r3, [r4, #4]
  487aa0:	e5951070 	ldr	r1, [r5, #112]
  487aa4:	e593300c 	ldr	r3, [r3, #12]
  487aa8:	e0010391 	mul	r1, r1, r3
  487aac:	ebff260f 	bl	4512f0 <_ZN18WantedLevelManager14setWantedBonusEi>
  487ab0:	e5943004 	ldr	r3, [r4, #4]
  487ab4:	e5952068 	ldr	r2, [r5, #104]
  487ab8:	e59f1078 	ldr	r1, [pc, #120]	; 487b38 <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1cc>
  487abc:	e5933000 	ldr	r3, [r3]
  487ac0:	e79f6001 	ldr	r6, [pc, r1]
  487ac4:	e0020392 	mul	r2, r2, r3
  487ac8:	ee072a90 	fmsr	s15, r2
  487acc:	eef87ae7 	fsitos	s15, s15
  487ad0:	e5963000 	ldr	r3, [r6]
  487ad4:	ee172a90 	fmrs	r2, s15
  487ad8:	e5832608 	str	r2, [r3, #1544]
  487adc:	ebfc24d0 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  487ae0:	e5943004 	ldr	r3, [r4, #4]
  487ae4:	e5952060 	ldr	r2, [r5, #96]
  487ae8:	e5961000 	ldr	r1, [r6]
  487aec:	e5933008 	ldr	r3, [r3, #8]
  487af0:	e5911700 	ldr	r1, [r1, #1792]
  487af4:	e0020392 	mul	r2, r2, r3
  487af8:	ee072a90 	fmsr	s15, r2
  487afc:	eef87ae7 	fsitos	s15, s15
  487b00:	ee172a90 	fmrs	r2, s15
  487b04:	ebff0f08 	bl	44b72c <_ZN13WeaponManager12setClipBonusER11WeaponInfosf>
  487b08:	e59d0010 	ldr	r0, [sp, #16]
  487b0c:	e28d101c 	add	r1, sp, #28	; 0x1c
  487b10:	e240000c 	sub	r0, r0, #12	; 0xc
  487b14:	ebfdf551 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  487b18:	e59d0004 	ldr	r0, [sp, #4]
  487b1c:	e3500000 	cmp	r0, #0	; 0x0
  487b20:	0a000001 	beq	487b2c <_ZN13PlayerCustoms5EquipEP10CustomItem+0x1c0>
  487b24:	e3a01000 	mov	r1, #0	; 0x0
  487b28:	ebfc1214 	bl	38c380 <_Z10CustomFreePvi>
  487b2c:	e28dd020 	add	sp, sp, #32	; 0x20
  487b30:	e8bd8070 	pop	{r4, r5, r6, pc}
  487b34:	00a02204 	.word	0x00a02204
  487b38:	00a0112c 	.word	0x00a0112c
