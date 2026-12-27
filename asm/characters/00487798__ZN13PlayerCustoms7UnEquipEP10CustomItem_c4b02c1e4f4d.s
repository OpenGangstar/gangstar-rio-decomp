/* _ZN13PlayerCustoms7UnEquipEP10CustomItem
 * PlayerCustoms::UnEquip(CustomItem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23974
 * Address: 0x00487798  Size: 0x1d4
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23974
 * Status: analysis listing
 */

00487798 <_ZN13PlayerCustoms7UnEquipEP10CustomItem>:
  487798:	e92d4070 	push	{r4, r5, r6, lr}
  48779c:	e2515000 	subs	r5, r1, #0	; 0x0
  4877a0:	e24dd020 	sub	sp, sp, #32	; 0x20
  4877a4:	e1a04000 	mov	r4, r0
  4877a8:	0a000008 	beq	4877d0 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x38>
  4877ac:	e5903010 	ldr	r3, [r0, #16]
  4877b0:	e1550003 	cmp	r5, r3
  4877b4:	0a000007 	beq	4877d8 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x40>
  4877b8:	e5903014 	ldr	r3, [r0, #20]
  4877bc:	e1550003 	cmp	r5, r3
  4877c0:	0a000004 	beq	4877d8 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x40>
  4877c4:	e5903018 	ldr	r3, [r0, #24]
  4877c8:	e1550003 	cmp	r5, r3
  4877cc:	0a000001 	beq	4877d8 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x40>
  4877d0:	e28dd020 	add	sp, sp, #32	; 0x20
  4877d4:	e8bd8070 	pop	{r4, r5, r6, pc}
  4877d8:	e1a00005 	mov	r0, r5
  4877dc:	e5941034 	ldr	r1, [r4, #52]
  4877e0:	eb00cd9f 	bl	4bae64 <_ZN10CustomItem17UnEquipSkinModuleEP6Player>
  4877e4:	e2851040 	add	r1, r5, #64	; 0x40
  4877e8:	e28d0004 	add	r0, sp, #4	; 0x4
  4877ec:	ebfdb7bd 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  4877f0:	e5943004 	ldr	r3, [r4, #4]
  4877f4:	e59d0004 	ldr	r0, [sp, #4]
  4877f8:	e28d2018 	add	r2, sp, #24	; 0x18
  4877fc:	e28d1014 	add	r1, sp, #20	; 0x14
  487800:	e593c000 	ldr	ip, [r3]
  487804:	e5900000 	ldr	r0, [r0]
  487808:	e060000c 	rsb	r0, r0, ip
  48780c:	e5830000 	str	r0, [r3]
  487810:	e59d0004 	ldr	r0, [sp, #4]
  487814:	e5943004 	ldr	r3, [r4, #4]
  487818:	e5900004 	ldr	r0, [r0, #4]
  48781c:	e593c004 	ldr	ip, [r3, #4]
  487820:	e060000c 	rsb	r0, r0, ip
  487824:	e5830004 	str	r0, [r3, #4]
  487828:	e59d0004 	ldr	r0, [sp, #4]
  48782c:	e5943004 	ldr	r3, [r4, #4]
  487830:	e5900008 	ldr	r0, [r0, #8]
  487834:	e593c008 	ldr	ip, [r3, #8]
  487838:	e060000c 	rsb	r0, r0, ip
  48783c:	e5830008 	str	r0, [r3, #8]
  487840:	e59d0004 	ldr	r0, [sp, #4]
  487844:	e5943004 	ldr	r3, [r4, #4]
  487848:	e590000c 	ldr	r0, [r0, #12]
  48784c:	e593c00c 	ldr	ip, [r3, #12]
  487850:	e060000c 	rsb	r0, r0, ip
  487854:	e583000c 	str	r0, [r3, #12]
  487858:	e595003c 	ldr	r0, [r5, #60]
  48785c:	e28d5020 	add	r5, sp, #32	; 0x20
  487860:	e240000c 	sub	r0, r0, #12	; 0xc
  487864:	ebfdf60d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  487868:	e5941030 	ldr	r1, [r4, #48]
  48786c:	e2811054 	add	r1, r1, #84	; 0x54
  487870:	e5250010 	str	r0, [r5, #-16]!
  487874:	e1a00005 	mov	r0, r5
  487878:	eb00140c 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  48787c:	e5941030 	ldr	r1, [r4, #48]
  487880:	e281105c 	add	r1, r1, #92	; 0x5c
  487884:	e3500000 	cmp	r0, #0	; 0x0
  487888:	05840010 	streq	r0, [r4, #16]
  48788c:	e1a00005 	mov	r0, r5
  487890:	eb001406 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487894:	e5941030 	ldr	r1, [r4, #48]
  487898:	e2811058 	add	r1, r1, #88	; 0x58
  48789c:	e3500000 	cmp	r0, #0	; 0x0
  4878a0:	05840014 	streq	r0, [r4, #20]
  4878a4:	e1a00005 	mov	r0, r5
  4878a8:	eb001400 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  4878ac:	e59f20b0 	ldr	r2, [pc, #176]	; 487964 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x1cc>
  4878b0:	e3073aec 	movw	r3, #31468	; 0x7aec
  4878b4:	e79f2002 	ldr	r2, [pc, r2]
  4878b8:	e3403001 	movt	r3, #1	; 0x1
  4878bc:	e3500000 	cmp	r0, #0	; 0x0
  4878c0:	05840018 	streq	r0, [r4, #24]
  4878c4:	e5922000 	ldr	r2, [r2]
  4878c8:	e7925003 	ldr	r5, [r2, r3]
  4878cc:	ebfc25a4 	bl	390f64 <_ZN18WantedLevelManager11getInstanceEv>
  4878d0:	e5943004 	ldr	r3, [r4, #4]
  4878d4:	e5951070 	ldr	r1, [r5, #112]
  4878d8:	e593300c 	ldr	r3, [r3, #12]
  4878dc:	e0010391 	mul	r1, r1, r3
  4878e0:	ebff2682 	bl	4512f0 <_ZN18WantedLevelManager14setWantedBonusEi>
  4878e4:	ebfc254e 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  4878e8:	e5943004 	ldr	r3, [r4, #4]
  4878ec:	e5952060 	ldr	r2, [r5, #96]
  4878f0:	e59f1070 	ldr	r1, [pc, #112]	; 487968 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x1d0>
  4878f4:	e5933008 	ldr	r3, [r3, #8]
  4878f8:	e79f6001 	ldr	r6, [pc, r1]
  4878fc:	e0020392 	mul	r2, r2, r3
  487900:	ee072a90 	fmsr	s15, r2
  487904:	eef87ae7 	fsitos	s15, s15
  487908:	e5963000 	ldr	r3, [r6]
  48790c:	e5931700 	ldr	r1, [r3, #1792]
  487910:	ee172a90 	fmrs	r2, s15
  487914:	ebff0f84 	bl	44b72c <_ZN13WeaponManager12setClipBonusER11WeaponInfosf>
  487918:	e5942004 	ldr	r2, [r4, #4]
  48791c:	e5950068 	ldr	r0, [r5, #104]
  487920:	e28d101c 	add	r1, sp, #28	; 0x1c
  487924:	e5963000 	ldr	r3, [r6]
  487928:	e5922000 	ldr	r2, [r2]
  48792c:	e0000290 	mul	r0, r0, r2
  487930:	ee070a90 	fmsr	s15, r0
  487934:	eef87ae7 	fsitos	s15, s15
  487938:	ee172a90 	fmrs	r2, s15
  48793c:	e5832608 	str	r2, [r3, #1544]
  487940:	e59d0010 	ldr	r0, [sp, #16]
  487944:	e240000c 	sub	r0, r0, #12	; 0xc
  487948:	ebfdf5c4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  48794c:	e59d0004 	ldr	r0, [sp, #4]
  487950:	e3500000 	cmp	r0, #0	; 0x0
  487954:	0affff9d 	beq	4877d0 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x38>
  487958:	e3a01000 	mov	r1, #0	; 0x0
  48795c:	ebfc1287 	bl	38c380 <_Z10CustomFreePvi>
  487960:	eaffff9a 	b	4877d0 <_ZN13PlayerCustoms7UnEquipEP10CustomItem+0x38>
  487964:	00a023d0 	.word	0x00a023d0
  487968:	00a012f4 	.word	0x00a012f4
