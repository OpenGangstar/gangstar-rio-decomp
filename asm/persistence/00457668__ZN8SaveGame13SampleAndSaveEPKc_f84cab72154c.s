/* _ZN8SaveGame13SampleAndSaveEPKc
 * SaveGame::SampleAndSave(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5859
 * Address: 0x00457668  Size: 0x1790
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5859
 * Status: analysis listing
 */

00457668 <_ZN8SaveGame13SampleAndSaveEPKc>:
  457668:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  45766c:	e59f4f28 	ldr	r4, [pc, #3880]	; 45859c <_ZN8SaveGame13SampleAndSaveEPKc+0xf34>
  457670:	e59f2f28 	ldr	r2, [pc, #3880]	; 4585a0 <_ZN8SaveGame13SampleAndSaveEPKc+0xf38>
  457674:	e24ddedb 	sub	sp, sp, #3504	; 0xdb0
  457678:	e24dd004 	sub	sp, sp, #4	; 0x4
  45767c:	e08f4004 	add	r4, pc, r4
  457680:	e59f3f1c 	ldr	r3, [pc, #3868]	; 4585a4 <_ZN8SaveGame13SampleAndSaveEPKc+0xf3c>
  457684:	e3a07001 	mov	r7, #1	; 0x1
  457688:	e58d201c 	str	r2, [sp, #28]
  45768c:	e1a05000 	mov	r5, r0
  457690:	e7942002 	ldr	r2, [r4, r2]
  457694:	e08f3003 	add	r3, pc, r3
  457698:	e58d1044 	str	r1, [sp, #68]
  45769c:	e5c37000 	strb	r7, [r3]
  4576a0:	e5923000 	ldr	r3, [r2]
  4576a4:	e58d3dac 	str	r3, [sp, #3500]
  4576a8:	ebfce7ce 	bl	3915e8 <_ZN11Application12isGameLoadedEv>
  4576ac:	e2506000 	subs	r6, r0, #0	; 0x0
  4576b0:	1a000009 	bne	4576dc <_ZN8SaveGame13SampleAndSaveEPKc+0x74>
  4576b4:	e59d201c 	ldr	r2, [sp, #28]
  4576b8:	e1a00006 	mov	r0, r6
  4576bc:	e7943002 	ldr	r3, [r4, r2]
  4576c0:	e59d2dac 	ldr	r2, [sp, #3500]
  4576c4:	e5933000 	ldr	r3, [r3]
  4576c8:	e1520003 	cmp	r2, r3
  4576cc:	1a0005c8 	bne	458df4 <_ZN8SaveGame13SampleAndSaveEPKc+0x178c>
  4576d0:	e28ddf6d 	add	sp, sp, #436	; 0x1b4
  4576d4:	e28ddb03 	add	sp, sp, #3072	; 0xc00
  4576d8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4576dc:	e59f3ec4 	ldr	r3, [pc, #3780]	; 4585a8 <_ZN8SaveGame13SampleAndSaveEPKc+0xf40>
  4576e0:	e28d8e36 	add	r8, sp, #864	; 0x360
  4576e4:	e248100c 	sub	r1, r8, #12	; 0xc
  4576e8:	e58d102c 	str	r1, [sp, #44]
  4576ec:	e1a00001 	mov	r0, r1
  4576f0:	e58d304c 	str	r3, [sp, #76]
  4576f4:	ebffeaab 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  4576f8:	e59d102c 	ldr	r1, [sp, #44]
  4576fc:	e1a00005 	mov	r0, r5
  457700:	eb0015ec 	bl	45ceb8 <_ZN8SaveGame11GetDeviceIdERN11Persistence11BlockStringE>
  457704:	e28d2e96 	add	r2, sp, #2400	; 0x960
  457708:	e2422008 	sub	r2, r2, #8	; 0x8
  45770c:	e58d203c 	str	r2, [sp, #60]
  457710:	e3a03000 	mov	r3, #0	; 0x0
  457714:	e3a01003 	mov	r1, #3	; 0x3
  457718:	e3a02a01 	mov	r2, #4096	; 0x1000
  45771c:	e1a0a000 	mov	sl, r0
  457720:	e59d003c 	ldr	r0, [sp, #60]
  457724:	eb036ba2 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  457728:	e28d3e35 	add	r3, sp, #848	; 0x350
  45772c:	e243300c 	sub	r3, r3, #12	; 0xc
  457730:	e3a02000 	mov	r2, #0	; 0x0
  457734:	e1a00003 	mov	r0, r3
  457738:	e59d103c 	ldr	r1, [sp, #60]
  45773c:	e58d3048 	str	r3, [sp, #72]
  457740:	eb0376c9 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  457744:	e59d1048 	ldr	r1, [sp, #72]
  457748:	e1a00005 	mov	r0, r5
  45774c:	ebffeb5b 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  457750:	ebfce5b3 	bl	390e24 <_ZN13WeaponManager11getInstanceEv>
  457754:	e59f3e50 	ldr	r3, [pc, #3664]	; 4585ac <_ZN8SaveGame13SampleAndSaveEPKc+0xf44>
  457758:	e3002530 	movw	r2, #1328	; 0x530
  45775c:	e58d7d88 	str	r7, [sp, #3464]
  457760:	e3402101 	movt	r2, #257	; 0x101
  457764:	e58d2d84 	str	r2, [sp, #3460]
  457768:	e7943003 	ldr	r3, [r4, r3]
  45776c:	e3e02002 	mvn	r2, #2	; 0x2
  457770:	e58d2d7c 	str	r2, [sp, #3452]
  457774:	e2833008 	add	r3, r3, #8	; 0x8
  457778:	e58d3d78 	str	r3, [sp, #3448]
  45777c:	e1a06000 	mov	r6, r0
  457780:	eb12b459 	bl	9048ec <_ZN3glf8GetTicksEv>
  457784:	e59d204c 	ldr	r2, [sp, #76]
  457788:	e28dced9 	add	ip, sp, #3472	; 0xd90
  45778c:	e28cc008 	add	ip, ip, #8	; 0x8
  457790:	e7943002 	ldr	r3, [r4, r2]
  457794:	e28d2ed9 	add	r2, sp, #3472	; 0xd90
  457798:	e1c200f0 	strd	r0, [r2]
  45779c:	e893000f 	ldm	r3, {r0, r1, r2, r3}
  4577a0:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  4577a4:	e28d1ed7 	add	r1, sp, #3440	; 0xd70
  4577a8:	e2811008 	add	r1, r1, #8	; 0x8
  4577ac:	e1a00005 	mov	r0, r5
  4577b0:	ebffeb44 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4577b4:	e59d1d70 	ldr	r1, [sp, #3440]
  4577b8:	e35a0000 	cmp	sl, #0	; 0x0
  4577bc:	e3053620 	movw	r3, #22048	; 0x5620
  4577c0:	e3443446 	movt	r3, #17478	; 0x4446
  4577c4:	e58d3358 	str	r3, [sp, #856]
  4577c8:	e58d1038 	str	r1, [sp, #56]
  4577cc:	0a00057b 	beq	458dc0 <_ZN8SaveGame13SampleAndSaveEPKc+0x1758>
  4577d0:	e59f2dd8 	ldr	r2, [pc, #3544]	; 4585b0 <_ZN8SaveGame13SampleAndSaveEPKc+0xf48>
  4577d4:	e1a00005 	mov	r0, r5
  4577d8:	e59f3dd4 	ldr	r3, [pc, #3540]	; 4585b4 <_ZN8SaveGame13SampleAndSaveEPKc+0xf4c>
  4577dc:	e28dae3a 	add	sl, sp, #928	; 0x3a0
  4577e0:	e59d102c 	ldr	r1, [sp, #44]
  4577e4:	e3a09000 	mov	r9, #0	; 0x0
  4577e8:	e58d2018 	str	r2, [sp, #24]
  4577ec:	e3048c54 	movw	r8, #19540	; 0x4c54
  4577f0:	e58d300c 	str	r3, [sp, #12]
  4577f4:	ebffeb33 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4577f8:	e59d1018 	ldr	r1, [sp, #24]
  4577fc:	e3053348 	movw	r3, #21320	; 0x5348
  457800:	e3443341 	movt	r3, #17217	; 0x4341
  457804:	e58d3338 	str	r3, [sp, #824]
  457808:	e3448f43 	movt	r8, #20291	; 0x4f43
  45780c:	e7947001 	ldr	r7, [r4, r1]
  457810:	e59d100c 	ldr	r1, [sp, #12]
  457814:	e5970000 	ldr	r0, [r7]
  457818:	e7942001 	ldr	r2, [r4, r1]
  45781c:	e2822008 	add	r2, r2, #8	; 0x8
  457820:	e58d2334 	str	r2, [sp, #820]
  457824:	e58d2000 	str	r2, [sp]
  457828:	eb0176c1 	bl	4b5334 <_ZN6Player7getCashEv>
  45782c:	e59f3d84 	ldr	r3, [pc, #3460]	; 4585b8 <_ZN8SaveGame13SampleAndSaveEPKc+0xf50>
  457830:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457834:	e58d3054 	str	r3, [sp, #84]
  457838:	e28d3e3e 	add	r3, sp, #992	; 0x3e0
  45783c:	e58d3040 	str	r3, [sp, #64]
  457840:	e28d3d0f 	add	r3, sp, #960	; 0x3c0
  457844:	e58d3024 	str	r3, [sp, #36]
  457848:	e24a3004 	sub	r3, sl, #4	; 0x4
  45784c:	e58d3020 	str	r3, [sp, #32]
  457850:	e24a3008 	sub	r3, sl, #8	; 0x8
  457854:	e58d3028 	str	r3, [sp, #40]
  457858:	e28d3e3d 	add	r3, sp, #976	; 0x3d0
  45785c:	e58d3010 	str	r3, [sp, #16]
  457860:	e24a300c 	sub	r3, sl, #12	; 0xc
  457864:	e58d3034 	str	r3, [sp, #52]
  457868:	e28d3e3b 	add	r3, sp, #944	; 0x3b0
  45786c:	e58d3014 	str	r3, [sp, #20]
  457870:	e59f3d44 	ldr	r3, [pc, #3396]	; 4585bc <_ZN8SaveGame13SampleAndSaveEPKc+0xf54>
  457874:	e58d3008 	str	r3, [sp, #8]
  457878:	e28d3e37 	add	r3, sp, #880	; 0x370
  45787c:	e58d3050 	str	r3, [sp, #80]
  457880:	e59f3d38 	ldr	r3, [pc, #3384]	; 4585c0 <_ZN8SaveGame13SampleAndSaveEPKc+0xf58>
  457884:	e58d3030 	str	r3, [sp, #48]
  457888:	e5210a70 	str	r0, [r1, #-2672]!
  45788c:	e1a00005 	mov	r0, r5
  457890:	e241100c 	sub	r1, r1, #12	; 0xc
  457894:	ebffeb0b 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457898:	e59d1054 	ldr	r1, [sp, #84]
  45789c:	e5973000 	ldr	r3, [r7]
  4578a0:	e58d912c 	str	r9, [sp, #300]
  4578a4:	e7940001 	ldr	r0, [r4, r1]
  4578a8:	e3041d52 	movw	r1, #19794	; 0x4d52
  4578ac:	e3441152 	movt	r1, #16722	; 0x4152
  4578b0:	e58d1124 	str	r1, [sp, #292]
  4578b4:	e2800008 	add	r0, r0, #8	; 0x8
  4578b8:	e58d0120 	str	r0, [sp, #288]
  4578bc:	e59338a0 	ldr	r3, [r3, #2208]
  4578c0:	e28d1e12 	add	r1, sp, #288	; 0x120
  4578c4:	e1a00005 	mov	r0, r5
  4578c8:	e58d3130 	str	r3, [sp, #304]
  4578cc:	ebffeafd 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4578d0:	e59f3cec 	ldr	r3, [pc, #3308]	; 4585c4 <_ZN8SaveGame13SampleAndSaveEPKc+0xf5c>
  4578d4:	e3041f53 	movw	r1, #20307	; 0x4f53
  4578d8:	e597c000 	ldr	ip, [r7]
  4578dc:	e28d0d0e 	add	r0, sp, #896	; 0x380
  4578e0:	e3451050 	movt	r1, #20560	; 0x5050
  4578e4:	e2400004 	sub	r0, r0, #4	; 0x4
  4578e8:	e7943003 	ldr	r3, [r4, r3]
  4578ec:	e58d10d0 	str	r1, [sp, #208]
  4578f0:	e1a0100c 	mov	r1, ip
  4578f4:	e2833008 	add	r3, r3, #8	; 0x8
  4578f8:	e58d30cc 	str	r3, [sp, #204]
  4578fc:	e59c3000 	ldr	r3, [ip]
  457900:	e1a0e00f 	mov	lr, pc
  457904:	e593f06c 	ldr	pc, [r3, #108]
  457908:	e28d10d0 	add	r1, sp, #208	; 0xd0
  45790c:	e2411004 	sub	r1, r1, #4	; 0x4
  457910:	e1a00005 	mov	r0, r5
  457914:	eddd7adf 	flds	s15, [sp, #892]
  457918:	edcd7a36 	fsts	s15, [sp, #216]
  45791c:	eddd7ae0 	flds	s15, [sp, #896]
  457920:	edcd7a37 	fsts	s15, [sp, #220]
  457924:	eddd7ae1 	flds	s15, [sp, #900]
  457928:	edcd7a38 	fsts	s15, [sp, #224]
  45792c:	ebffeae5 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457930:	e59d2000 	ldr	r2, [sp]
  457934:	e3043950 	movw	r3, #18768	; 0x4950
  457938:	e345334b 	movt	r3, #21323	; 0x534b
  45793c:	e58d3328 	str	r3, [sp, #808]
  457940:	e58d2324 	str	r2, [sp, #804]
  457944:	eb002554 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  457948:	e590b004 	ldr	fp, [r0, #4]
  45794c:	e1a0000b 	mov	r0, fp
  457950:	ebfce415 	bl	3909ac <_ZN7Mission6decodeEv>
  457954:	e59b3038 	ldr	r3, [fp, #56]
  457958:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  45795c:	e1a00005 	mov	r0, r5
  457960:	e5213a80 	str	r3, [r1, #-2688]!
  457964:	e241100c 	sub	r1, r1, #12	; 0xc
  457968:	ebffead6 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45796c:	e5971000 	ldr	r1, [r7]
  457970:	e59d2000 	ldr	r2, [sp]
  457974:	e3043c20 	movw	r3, #19488	; 0x4c20
  457978:	e3443c56 	movt	r3, #19542	; 0x4c56
  45797c:	e58d3318 	str	r3, [sp, #792]
  457980:	e1a00005 	mov	r0, r5
  457984:	e58d2314 	str	r2, [sp, #788]
  457988:	e591367c 	ldr	r3, [r1, #1660]
  45798c:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457990:	e5213a90 	str	r3, [r1, #-2704]!
  457994:	e241100c 	sub	r1, r1, #12	; 0xc
  457998:	ebffeaca 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45799c:	e59f3c24 	ldr	r3, [pc, #3108]	; 4585c8 <_ZN8SaveGame13SampleAndSaveEPKc+0xf60>
  4579a0:	e5970000 	ldr	r0, [r7]
  4579a4:	e3052553 	movw	r2, #21843	; 0x5553
  4579a8:	e3452043 	movt	r2, #20547	; 0x5043
  4579ac:	e58d20b8 	str	r2, [sp, #184]
  4579b0:	e7943003 	ldr	r3, [r4, r3]
  4579b4:	e2833008 	add	r3, r3, #8	; 0x8
  4579b8:	e58d30b4 	str	r3, [sp, #180]
  4579bc:	eb017e1e 	bl	4b723c <_ZNK6Player10getCustomsEv>
  4579c0:	e5903010 	ldr	r3, [r0, #16]
  4579c4:	e5970000 	ldr	r0, [r7]
  4579c8:	e5933004 	ldr	r3, [r3, #4]
  4579cc:	e58d30c0 	str	r3, [sp, #192]
  4579d0:	eb017e19 	bl	4b723c <_ZNK6Player10getCustomsEv>
  4579d4:	e5903014 	ldr	r3, [r0, #20]
  4579d8:	e5970000 	ldr	r0, [r7]
  4579dc:	e5933004 	ldr	r3, [r3, #4]
  4579e0:	e58d30c4 	str	r3, [sp, #196]
  4579e4:	eb017e14 	bl	4b723c <_ZNK6Player10getCustomsEv>
  4579e8:	e28d10c0 	add	r1, sp, #192	; 0xc0
  4579ec:	e241100c 	sub	r1, r1, #12	; 0xc
  4579f0:	e5903018 	ldr	r3, [r0, #24]
  4579f4:	e1a00005 	mov	r0, r5
  4579f8:	e5933004 	ldr	r3, [r3, #4]
  4579fc:	e58d30c8 	str	r3, [sp, #200]
  457a00:	ebffeab0 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457a04:	e59f3bc0 	ldr	r3, [pc, #3008]	; 4585cc <_ZN8SaveGame13SampleAndSaveEPKc+0xf64>
  457a08:	e3042b49 	movw	r2, #19273	; 0x4b49
  457a0c:	e5970000 	ldr	r0, [r7]
  457a10:	e3452053 	movt	r2, #20563	; 0x5053
  457a14:	e58d205c 	str	r2, [sp, #92]
  457a18:	e7943003 	ldr	r3, [r4, r3]
  457a1c:	e2833008 	add	r3, r3, #8	; 0x8
  457a20:	e58d3058 	str	r3, [sp, #88]
  457a24:	eb017f28 	bl	4b76cc <_ZN6Player13getReputationEv>
  457a28:	e5973000 	ldr	r3, [r7]
  457a2c:	e58d0078 	str	r0, [sp, #120]
  457a30:	e2830eb1 	add	r0, r3, #2832	; 0xb10
  457a34:	eb01c92a 	bl	4c9ee4 <_ZN6Skills23GetAvailableSkillPointsEv>
  457a38:	e59d1040 	ldr	r1, [sp, #64]
  457a3c:	e5973000 	ldr	r3, [r7]
  457a40:	e2412008 	sub	r2, r1, #8	; 0x8
  457a44:	e59f1b84 	ldr	r1, [pc, #2948]	; 4585d0 <_ZN8SaveGame13SampleAndSaveEPKc+0xf68>
  457a48:	e283beb1 	add	fp, r3, #2832	; 0xb10
  457a4c:	e08f1001 	add	r1, pc, r1
  457a50:	e58d0074 	str	r0, [sp, #116]
  457a54:	e1a0000a 	mov	r0, sl
  457a58:	ebfe757a 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  457a5c:	e1a0100a 	mov	r1, sl
  457a60:	e1a0000b 	mov	r0, fp
  457a64:	eb01c6d9 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  457a68:	e59d2024 	ldr	r2, [sp, #36]
  457a6c:	e2421004 	sub	r1, r2, #4	; 0x4
  457a70:	e5903004 	ldr	r3, [r0, #4]
  457a74:	e59d03a0 	ldr	r0, [sp, #928]
  457a78:	e240000c 	sub	r0, r0, #12	; 0xc
  457a7c:	e58d3064 	str	r3, [sp, #100]
  457a80:	ebfeb576 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  457a84:	e59d3040 	ldr	r3, [sp, #64]
  457a88:	e597a000 	ldr	sl, [r7]
  457a8c:	e59f1b40 	ldr	r1, [pc, #2880]	; 4585d4 <_ZN8SaveGame13SampleAndSaveEPKc+0xf6c>
  457a90:	e243200c 	sub	r2, r3, #12	; 0xc
  457a94:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  457a98:	e59d0020 	ldr	r0, [sp, #32]
  457a9c:	e08f1001 	add	r1, pc, r1
  457aa0:	ebfe7568 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  457aa4:	e1a0000a 	mov	r0, sl
  457aa8:	e59d1020 	ldr	r1, [sp, #32]
  457aac:	eb01c6c7 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  457ab0:	e59d2024 	ldr	r2, [sp, #36]
  457ab4:	e2421008 	sub	r1, r2, #8	; 0x8
  457ab8:	e5903004 	ldr	r3, [r0, #4]
  457abc:	e59d039c 	ldr	r0, [sp, #924]
  457ac0:	e240000c 	sub	r0, r0, #12	; 0xc
  457ac4:	e58d3068 	str	r3, [sp, #104]
  457ac8:	ebfeb564 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  457acc:	e597a000 	ldr	sl, [r7]
  457ad0:	e59f1b00 	ldr	r1, [pc, #2816]	; 4585d8 <_ZN8SaveGame13SampleAndSaveEPKc+0xf70>
  457ad4:	e59d2010 	ldr	r2, [sp, #16]
  457ad8:	e28aaeb1 	add	sl, sl, #2832	; 0xb10
  457adc:	e08f1001 	add	r1, pc, r1
  457ae0:	e59d0028 	ldr	r0, [sp, #40]
  457ae4:	ebfe7557 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  457ae8:	e1a0000a 	mov	r0, sl
  457aec:	e59d1028 	ldr	r1, [sp, #40]
  457af0:	e28dae31 	add	sl, sp, #784	; 0x310
  457af4:	eb01c6b5 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  457af8:	e59d3024 	ldr	r3, [sp, #36]
  457afc:	e24aa00c 	sub	sl, sl, #12	; 0xc
  457b00:	e243100c 	sub	r1, r3, #12	; 0xc
  457b04:	e5903004 	ldr	r3, [r0, #4]
  457b08:	e59d0398 	ldr	r0, [sp, #920]
  457b0c:	e240000c 	sub	r0, r0, #12	; 0xc
  457b10:	e58d306c 	str	r3, [sp, #108]
  457b14:	ebfeb551 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  457b18:	e59d1010 	ldr	r1, [sp, #16]
  457b1c:	e5977000 	ldr	r7, [r7]
  457b20:	e2412004 	sub	r2, r1, #4	; 0x4
  457b24:	e59f1ab0 	ldr	r1, [pc, #2736]	; 4585dc <_ZN8SaveGame13SampleAndSaveEPKc+0xf74>
  457b28:	e2877eb1 	add	r7, r7, #2832	; 0xb10
  457b2c:	e59d0034 	ldr	r0, [sp, #52]
  457b30:	e08f1001 	add	r1, pc, r1
  457b34:	ebfe7543 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  457b38:	e1a00007 	mov	r0, r7
  457b3c:	e59d1034 	ldr	r1, [sp, #52]
  457b40:	eb01c6a2 	bl	4c95d0 <_ZNK6Skills8GetSkillERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  457b44:	e59d1014 	ldr	r1, [sp, #20]
  457b48:	e5903004 	ldr	r3, [r0, #4]
  457b4c:	e59d0394 	ldr	r0, [sp, #916]
  457b50:	e240000c 	sub	r0, r0, #12	; 0xc
  457b54:	e58d3070 	str	r3, [sp, #112]
  457b58:	ebfeb540 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  457b5c:	e28d1060 	add	r1, sp, #96	; 0x60
  457b60:	e2411008 	sub	r1, r1, #8	; 0x8
  457b64:	e1a00005 	mov	r0, r5
  457b68:	ebffea56 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457b6c:	e59d3008 	ldr	r3, [sp, #8]
  457b70:	e58d9378 	str	r9, [sp, #888]
  457b74:	e58d9370 	str	r9, [sp, #880]
  457b78:	e7942003 	ldr	r2, [r4, r3]
  457b7c:	e3073aec 	movw	r3, #31468	; 0x7aec
  457b80:	e3403001 	movt	r3, #1	; 0x1
  457b84:	e58d9374 	str	r9, [sp, #884]
  457b88:	e59d1050 	ldr	r1, [sp, #80]
  457b8c:	e5922000 	ldr	r2, [r2]
  457b90:	e7920003 	ldr	r0, [r2, r3]
  457b94:	ebfe4969 	bl	3ea140 <_ZN15ShopItemManager18GetAllOwnedClothesERSt6vectorIP10CustomItem13GameAllocatorIS2_EE>
  457b98:	e59d7370 	ldr	r7, [sp, #880]
  457b9c:	e59d900c 	ldr	r9, [sp, #12]
  457ba0:	e59db030 	ldr	fp, [sp, #48]
  457ba4:	ea00000c 	b	457bdc <_ZN8SaveGame13SampleAndSaveEPKc+0x574>
  457ba8:	e7943009 	ldr	r3, [r4, r9]
  457bac:	e1a00005 	mov	r0, r5
  457bb0:	e58d8308 	str	r8, [sp, #776]
  457bb4:	e1a0100a 	mov	r1, sl
  457bb8:	e2833008 	add	r3, r3, #8	; 0x8
  457bbc:	e58d3304 	str	r3, [sp, #772]
  457bc0:	e4973004 	ldr	r3, [r7], #4
  457bc4:	e593300c 	ldr	r3, [r3, #12]
  457bc8:	e58d3310 	str	r3, [sp, #784]
  457bcc:	ebffea3d 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457bd0:	e794300b 	ldr	r3, [r4, fp]
  457bd4:	e2833008 	add	r3, r3, #8	; 0x8
  457bd8:	e58d3304 	str	r3, [sp, #772]
  457bdc:	e59d3374 	ldr	r3, [sp, #884]
  457be0:	e1570003 	cmp	r7, r3
  457be4:	1affffef 	bne	457ba8 <_ZN8SaveGame13SampleAndSaveEPKc+0x540>
  457be8:	e59d1008 	ldr	r1, [sp, #8]
  457bec:	e3073aec 	movw	r3, #31468	; 0x7aec
  457bf0:	e59d2050 	ldr	r2, [sp, #80]
  457bf4:	e3403001 	movt	r3, #1	; 0x1
  457bf8:	e3048152 	movw	r8, #16722	; 0x4152
  457bfc:	e28dae31 	add	sl, sp, #784	; 0x310
  457c00:	e7940001 	ldr	r0, [r4, r1]
  457c04:	e242100c 	sub	r1, r2, #12	; 0xc
  457c08:	e3a02000 	mov	r2, #0	; 0x0
  457c0c:	e58d236c 	str	r2, [sp, #876]
  457c10:	e58d2364 	str	r2, [sp, #868]
  457c14:	e3458243 	movt	r8, #21059	; 0x5243
  457c18:	e5900000 	ldr	r0, [r0]
  457c1c:	e24aa00c 	sub	sl, sl, #12	; 0xc
  457c20:	e58d2368 	str	r2, [sp, #872]
  457c24:	e7900003 	ldr	r0, [r0, r3]
  457c28:	ebfe4904 	bl	3ea040 <_ZN15ShopItemManager19GetAllOwnedVehiclesERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EE>
  457c2c:	e59d7364 	ldr	r7, [sp, #868]
  457c30:	e59d900c 	ldr	r9, [sp, #12]
  457c34:	e59db030 	ldr	fp, [sp, #48]
  457c38:	ea00000c 	b	457c70 <_ZN8SaveGame13SampleAndSaveEPKc+0x608>
  457c3c:	e7943009 	ldr	r3, [r4, r9]
  457c40:	e1a00005 	mov	r0, r5
  457c44:	e58d8308 	str	r8, [sp, #776]
  457c48:	e1a0100a 	mov	r1, sl
  457c4c:	e2833008 	add	r3, r3, #8	; 0x8
  457c50:	e58d3304 	str	r3, [sp, #772]
  457c54:	e4973004 	ldr	r3, [r7], #4
  457c58:	e593300c 	ldr	r3, [r3, #12]
  457c5c:	e58d3310 	str	r3, [sp, #784]
  457c60:	ebffea18 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457c64:	e794300b 	ldr	r3, [r4, fp]
  457c68:	e2833008 	add	r3, r3, #8	; 0x8
  457c6c:	e58d3304 	str	r3, [sp, #772]
  457c70:	e59d3368 	ldr	r3, [sp, #872]
  457c74:	e1570003 	cmp	r7, r3
  457c78:	1affffef 	bne	457c3c <_ZN8SaveGame13SampleAndSaveEPKc+0x5d4>
  457c7c:	e59d3008 	ldr	r3, [sp, #8]
  457c80:	e3077aec 	movw	r7, #31468	; 0x7aec
  457c84:	e59d100c 	ldr	r1, [sp, #12]
  457c88:	e3407001 	movt	r7, #1	; 0x1
  457c8c:	e7948003 	ldr	r8, [r4, r3]
  457c90:	e7942001 	ldr	r2, [r4, r1]
  457c94:	e5983000 	ldr	r3, [r8]
  457c98:	e2822008 	add	r2, r2, #8	; 0x8
  457c9c:	e58d22f4 	str	r2, [sp, #756]
  457ca0:	e7930007 	ldr	r0, [r3, r7]
  457ca4:	ebfe4638 	bl	3e958c <_ZN15ShopItemManager12GetRentedCarEv>
  457ca8:	e3500000 	cmp	r0, #0	; 0x0
  457cac:	0a00000b 	beq	457ce0 <_ZN8SaveGame13SampleAndSaveEPKc+0x678>
  457cb0:	e5982000 	ldr	r2, [r8]
  457cb4:	e3043152 	movw	r3, #16722	; 0x4152
  457cb8:	e3443543 	movt	r3, #17731	; 0x4543
  457cbc:	e58d32f8 	str	r3, [sp, #760]
  457cc0:	e7920007 	ldr	r0, [r2, r7]
  457cc4:	ebfe4630 	bl	3e958c <_ZN15ShopItemManager12GetRentedCarEv>
  457cc8:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457ccc:	e590300c 	ldr	r3, [r0, #12]
  457cd0:	e1a00005 	mov	r0, r5
  457cd4:	e5213ab0 	str	r3, [r1, #-2736]!
  457cd8:	e241100c 	sub	r1, r1, #12	; 0xc
  457cdc:	ebffe9f9 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457ce0:	e59d2008 	ldr	r2, [sp, #8]
  457ce4:	e3077aec 	movw	r7, #31468	; 0x7aec
  457ce8:	e3407001 	movt	r7, #1	; 0x1
  457cec:	e7948002 	ldr	r8, [r4, r2]
  457cf0:	e5983000 	ldr	r3, [r8]
  457cf4:	e7930007 	ldr	r0, [r3, r7]
  457cf8:	ebfe46a7 	bl	3e979c <_ZN15ShopItemManager13GetRentedBoatEv>
  457cfc:	e3500000 	cmp	r0, #0	; 0x0
  457d00:	0a00000b 	beq	457d34 <_ZN8SaveGame13SampleAndSaveEPKc+0x6cc>
  457d04:	e5982000 	ldr	r2, [r8]
  457d08:	e3043152 	movw	r3, #16722	; 0x4152
  457d0c:	e3443543 	movt	r3, #17731	; 0x4543
  457d10:	e58d32f8 	str	r3, [sp, #760]
  457d14:	e7920007 	ldr	r0, [r2, r7]
  457d18:	ebfe469f 	bl	3e979c <_ZN15ShopItemManager13GetRentedBoatEv>
  457d1c:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457d20:	e590300c 	ldr	r3, [r0, #12]
  457d24:	e1a00005 	mov	r0, r5
  457d28:	e5213ab0 	str	r3, [r1, #-2736]!
  457d2c:	e241100c 	sub	r1, r1, #12	; 0xc
  457d30:	ebffe9e4 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457d34:	e59d3008 	ldr	r3, [sp, #8]
  457d38:	e3077aec 	movw	r7, #31468	; 0x7aec
  457d3c:	e3407001 	movt	r7, #1	; 0x1
  457d40:	e7948003 	ldr	r8, [r4, r3]
  457d44:	e5983000 	ldr	r3, [r8]
  457d48:	e7930007 	ldr	r0, [r3, r7]
  457d4c:	ebfe4716 	bl	3e99ac <_ZN15ShopItemManager12GetRentedAirEv>
  457d50:	e3500000 	cmp	r0, #0	; 0x0
  457d54:	0a00000b 	beq	457d88 <_ZN8SaveGame13SampleAndSaveEPKc+0x720>
  457d58:	e5982000 	ldr	r2, [r8]
  457d5c:	e3043152 	movw	r3, #16722	; 0x4152
  457d60:	e3443543 	movt	r3, #17731	; 0x4543
  457d64:	e58d32f8 	str	r3, [sp, #760]
  457d68:	e7920007 	ldr	r0, [r2, r7]
  457d6c:	ebfe470e 	bl	3e99ac <_ZN15ShopItemManager12GetRentedAirEv>
  457d70:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457d74:	e590300c 	ldr	r3, [r0, #12]
  457d78:	e1a00005 	mov	r0, r5
  457d7c:	e5213ab0 	str	r3, [r1, #-2736]!
  457d80:	e241100c 	sub	r1, r1, #12	; 0xc
  457d84:	ebffe9cf 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457d88:	e59d200c 	ldr	r2, [sp, #12]
  457d8c:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  457d90:	e3453443 	movt	r3, #21571	; 0x5443
  457d94:	e58d32e8 	str	r3, [sp, #744]
  457d98:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457d9c:	e1a00005 	mov	r0, r5
  457da0:	e7947002 	ldr	r7, [r4, r2]
  457da4:	e59f2834 	ldr	r2, [pc, #2100]	; 4585e0 <_ZN8SaveGame13SampleAndSaveEPKc+0xf78>
  457da8:	e2877008 	add	r7, r7, #8	; 0x8
  457dac:	e58d72e4 	str	r7, [sp, #740]
  457db0:	e7942002 	ldr	r2, [r4, r2]
  457db4:	e5d23000 	ldrb	r3, [r2]
  457db8:	e5213ac0 	str	r3, [r1, #-2752]!
  457dbc:	e241100c 	sub	r1, r1, #12	; 0xc
  457dc0:	ebffe9c0 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457dc4:	e59f2818 	ldr	r2, [pc, #2072]	; 4585e4 <_ZN8SaveGame13SampleAndSaveEPKc+0xf7c>
  457dc8:	e304314e 	movw	r3, #16718	; 0x414e
  457dcc:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457dd0:	e3453457 	movt	r3, #21591	; 0x5457
  457dd4:	e58d32d8 	str	r3, [sp, #728]
  457dd8:	e7942002 	ldr	r2, [r4, r2]
  457ddc:	e1a00005 	mov	r0, r5
  457de0:	e58d72d4 	str	r7, [sp, #724]
  457de4:	e5d23000 	ldrb	r3, [r2]
  457de8:	e5213ad0 	str	r3, [r1, #-2768]!
  457dec:	e241100c 	sub	r1, r1, #12	; 0xc
  457df0:	ebffe9b4 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457df4:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  457df8:	e3443d44 	movt	r3, #19780	; 0x4d44
  457dfc:	e58d72c4 	str	r7, [sp, #708]
  457e00:	e58d32c8 	str	r3, [sp, #712]
  457e04:	eb002424 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  457e08:	e5908004 	ldr	r8, [r0, #4]
  457e0c:	e1a00008 	mov	r0, r8
  457e10:	ebfce2e5 	bl	3909ac <_ZN7Mission6decodeEv>
  457e14:	e598302c 	ldr	r3, [r8, #44]
  457e18:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457e1c:	e1a00005 	mov	r0, r5
  457e20:	e5213ae0 	str	r3, [r1, #-2784]!
  457e24:	e241100c 	sub	r1, r1, #12	; 0xc
  457e28:	ebffe9a6 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457e2c:	e304344e 	movw	r3, #17486	; 0x444e
  457e30:	e345334d 	movt	r3, #21325	; 0x534d
  457e34:	e58d72b4 	str	r7, [sp, #692]
  457e38:	e58d32b8 	str	r3, [sp, #696]
  457e3c:	eb002416 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  457e40:	e5908004 	ldr	r8, [r0, #4]
  457e44:	e1a00008 	mov	r0, r8
  457e48:	ebfce2d7 	bl	3909ac <_ZN7Mission6decodeEv>
  457e4c:	e5983034 	ldr	r3, [r8, #52]
  457e50:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457e54:	e1a00005 	mov	r0, r5
  457e58:	e5213af0 	str	r3, [r1, #-2800]!
  457e5c:	e241100c 	sub	r1, r1, #12	; 0xc
  457e60:	ebffe998 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457e64:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  457e68:	e3453244 	movt	r3, #21060	; 0x5244
  457e6c:	e58d72a4 	str	r7, [sp, #676]
  457e70:	e58d32a8 	str	r3, [sp, #680]
  457e74:	eb002408 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  457e78:	e5907008 	ldr	r7, [r0, #8]
  457e7c:	e597102c 	ldr	r1, [r7, #44]
  457e80:	e5970030 	ldr	r0, [r7, #48]
  457e84:	ebfca5a9 	bl	381530 <__aeabi_idiv>
  457e88:	e5972028 	ldr	r2, [r7, #40]
  457e8c:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  457e90:	e1500002 	cmp	r0, r2
  457e94:	e1a03000 	mov	r3, r0
  457e98:	15870028 	strne	r0, [r7, #40]
  457e9c:	e1a00005 	mov	r0, r5
  457ea0:	e5213b00 	str	r3, [r1, #-2816]!
  457ea4:	e241100c 	sub	r1, r1, #12	; 0xc
  457ea8:	ebffe986 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457eac:	e59d3054 	ldr	r3, [sp, #84]
  457eb0:	e7942003 	ldr	r2, [r4, r3]
  457eb4:	e3043154 	movw	r3, #16724	; 0x4154
  457eb8:	e3453354 	movt	r3, #21332	; 0x5354
  457ebc:	e58d3110 	str	r3, [sp, #272]
  457ec0:	e59f3720 	ldr	r3, [pc, #1824]	; 4585e8 <_ZN8SaveGame13SampleAndSaveEPKc+0xf80>
  457ec4:	e2822008 	add	r2, r2, #8	; 0x8
  457ec8:	e58d210c 	str	r2, [sp, #268]
  457ecc:	e7943003 	ldr	r3, [r4, r3]
  457ed0:	e5939000 	ldr	r9, [r3]
  457ed4:	e3590000 	cmp	r9, #0	; 0x0
  457ed8:	da000011 	ble	457f24 <_ZN8SaveGame13SampleAndSaveEPKc+0x8bc>
  457edc:	e59f3708 	ldr	r3, [pc, #1800]	; 4585ec <_ZN8SaveGame13SampleAndSaveEPKc+0xf84>
  457ee0:	e3a08000 	mov	r8, #0	; 0x0
  457ee4:	e28dae11 	add	sl, sp, #272	; 0x110
  457ee8:	e1a07008 	mov	r7, r8
  457eec:	e24aa004 	sub	sl, sl, #4	; 0x4
  457ef0:	e794b003 	ldr	fp, [r4, r3]
  457ef4:	e59b0000 	ldr	r0, [fp]
  457ef8:	e58d7118 	str	r7, [sp, #280]
  457efc:	e2877001 	add	r7, r7, #1	; 0x1
  457f00:	e0800008 	add	r0, r0, r8
  457f04:	e2888024 	add	r8, r8, #36	; 0x24
  457f08:	eb0016b2 	bl	45d9d8 <_ZN18AchievementManager4Stat8getValueEv>
  457f0c:	e1a0100a 	mov	r1, sl
  457f10:	e58d011c 	str	r0, [sp, #284]
  457f14:	e1a00005 	mov	r0, r5
  457f18:	ebffe96a 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  457f1c:	e1570009 	cmp	r7, r9
  457f20:	1afffff3 	bne	457ef4 <_ZN8SaveGame13SampleAndSaveEPKc+0x88c>
  457f24:	e28dbe2a 	add	fp, sp, #672	; 0x2a0
  457f28:	e59fa6c0 	ldr	sl, [pc, #1728]	; 4585f0 <_ZN8SaveGame13SampleAndSaveEPKc+0xf88>
  457f2c:	e24b100c 	sub	r1, fp, #12	; 0xc
  457f30:	e58d1020 	str	r1, [sp, #32]
  457f34:	e1a00001 	mov	r0, r1
  457f38:	ebffe89a 	bl	4521a8 <_ZN11Persistence11BlockStringC1Ev>
  457f3c:	e304374f 	movw	r3, #18255	; 0x474f
  457f40:	e794000a 	ldr	r0, [r4, sl]
  457f44:	e3a01000 	mov	r1, #0	; 0x0
  457f48:	e3453045 	movt	r3, #20549	; 0x5045
  457f4c:	e58d3298 	str	r3, [sp, #664]
  457f50:	eb061762 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  457f54:	e2507000 	subs	r7, r0, #0	; 0x0
  457f58:	0a000034 	beq	458030 <_ZN8SaveGame13SampleAndSaveEPKc+0x9c8>
  457f5c:	e59d3010 	ldr	r3, [sp, #16]
  457f60:	e28d2e39 	add	r2, sp, #912	; 0x390
  457f64:	e59d1014 	ldr	r1, [sp, #20]
  457f68:	e3a08008 	mov	r8, #8	; 0x8
  457f6c:	e2433008 	sub	r3, r3, #8	; 0x8
  457f70:	e3a09000 	mov	r9, #0	; 0x0
  457f74:	e2411004 	sub	r1, r1, #4	; 0x4
  457f78:	e58d2008 	str	r2, [sp, #8]
  457f7c:	e58d3028 	str	r3, [sp, #40]
  457f80:	e58d1034 	str	r1, [sp, #52]
  457f84:	ea000002 	b	457f94 <_ZN8SaveGame13SampleAndSaveEPKc+0x92c>
  457f88:	e5977014 	ldr	r7, [r7, #20]
  457f8c:	e3570000 	cmp	r7, #0	; 0x0
  457f90:	0a000026 	beq	458030 <_ZN8SaveGame13SampleAndSaveEPKc+0x9c8>
  457f94:	e597304c 	ldr	r3, [r7, #76]
  457f98:	e1c301d8 	ldrd	r0, [r3, #24]
  457f9c:	e0002008 	and	r2, r0, r8
  457fa0:	e0013009 	and	r3, r1, r9
  457fa4:	e1921003 	orrs	r1, r2, r3
  457fa8:	0afffff6 	beq	457f88 <_ZN8SaveGame13SampleAndSaveEPKc+0x920>
  457fac:	e5973000 	ldr	r3, [r7]
  457fb0:	e1a00007 	mov	r0, r7
  457fb4:	e1a0e00f 	mov	lr, pc
  457fb8:	e593f11c 	ldr	pc, [r3, #284]
  457fbc:	ee070a90 	fmsr	s15, r0
  457fc0:	eef57a40 	fcmpzs	s15
  457fc4:	eef1fa10 	fmstat
  457fc8:	0affffee 	beq	457f88 <_ZN8SaveGame13SampleAndSaveEPKc+0x920>
  457fcc:	e5973000 	ldr	r3, [r7]
  457fd0:	e1a00007 	mov	r0, r7
  457fd4:	e1a0e00f 	mov	lr, pc
  457fd8:	e593f118 	ldr	pc, [r3, #280]
  457fdc:	ee070a90 	fmsr	s15, r0
  457fe0:	eef57a40 	fcmpzs	s15
  457fe4:	eef1fa10 	fmstat
  457fe8:	0affffe6 	beq	457f88 <_ZN8SaveGame13SampleAndSaveEPKc+0x920>
  457fec:	e59d2028 	ldr	r2, [sp, #40]
  457ff0:	e5971030 	ldr	r1, [r7, #48]
  457ff4:	e59d0008 	ldr	r0, [sp, #8]
  457ff8:	ebfe7412 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  457ffc:	e59d1008 	ldr	r1, [sp, #8]
  458000:	e1a0000b 	mov	r0, fp
  458004:	eb00d214 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  458008:	e59d0390 	ldr	r0, [sp, #912]
  45800c:	e59d1034 	ldr	r1, [sp, #52]
  458010:	e240000c 	sub	r0, r0, #12	; 0xc
  458014:	ebfeb411 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  458018:	e1a00005 	mov	r0, r5
  45801c:	e59d1020 	ldr	r1, [sp, #32]
  458020:	ebffe928 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458024:	e5977014 	ldr	r7, [r7, #20]
  458028:	e3570000 	cmp	r7, #0	; 0x0
  45802c:	1affffd8 	bne	457f94 <_ZN8SaveGame13SampleAndSaveEPKc+0x92c>
  458030:	e794000a 	ldr	r0, [r4, sl]
  458034:	e3a01001 	mov	r1, #1	; 0x1
  458038:	eb061728 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  45803c:	e2507000 	subs	r7, r0, #0	; 0x0
  458040:	0a000035 	beq	45811c <_ZN8SaveGame13SampleAndSaveEPKc+0xab4>
  458044:	e59d1010 	ldr	r1, [sp, #16]
  458048:	e28d3e39 	add	r3, sp, #912	; 0x390
  45804c:	e59d2014 	ldr	r2, [sp, #20]
  458050:	e2433004 	sub	r3, r3, #4	; 0x4
  458054:	e241100c 	sub	r1, r1, #12	; 0xc
  458058:	e58d3008 	str	r3, [sp, #8]
  45805c:	e2422008 	sub	r2, r2, #8	; 0x8
  458060:	e58d1010 	str	r1, [sp, #16]
  458064:	e3a08008 	mov	r8, #8	; 0x8
  458068:	e3a09000 	mov	r9, #0	; 0x0
  45806c:	e58d2028 	str	r2, [sp, #40]
  458070:	ea000002 	b	458080 <_ZN8SaveGame13SampleAndSaveEPKc+0xa18>
  458074:	e5977014 	ldr	r7, [r7, #20]
  458078:	e3570000 	cmp	r7, #0	; 0x0
  45807c:	0a000026 	beq	45811c <_ZN8SaveGame13SampleAndSaveEPKc+0xab4>
  458080:	e597304c 	ldr	r3, [r7, #76]
  458084:	e1c301d8 	ldrd	r0, [r3, #24]
  458088:	e0002008 	and	r2, r0, r8
  45808c:	e0013009 	and	r3, r1, r9
  458090:	e1921003 	orrs	r1, r2, r3
  458094:	0afffff6 	beq	458074 <_ZN8SaveGame13SampleAndSaveEPKc+0xa0c>
  458098:	e5973000 	ldr	r3, [r7]
  45809c:	e1a00007 	mov	r0, r7
  4580a0:	e1a0e00f 	mov	lr, pc
  4580a4:	e593f11c 	ldr	pc, [r3, #284]
  4580a8:	ee070a90 	fmsr	s15, r0
  4580ac:	eef57a40 	fcmpzs	s15
  4580b0:	eef1fa10 	fmstat
  4580b4:	0affffee 	beq	458074 <_ZN8SaveGame13SampleAndSaveEPKc+0xa0c>
  4580b8:	e5973000 	ldr	r3, [r7]
  4580bc:	e1a00007 	mov	r0, r7
  4580c0:	e1a0e00f 	mov	lr, pc
  4580c4:	e593f118 	ldr	pc, [r3, #280]
  4580c8:	ee070a90 	fmsr	s15, r0
  4580cc:	eef57a40 	fcmpzs	s15
  4580d0:	eef1fa10 	fmstat
  4580d4:	0affffe6 	beq	458074 <_ZN8SaveGame13SampleAndSaveEPKc+0xa0c>
  4580d8:	e59d2010 	ldr	r2, [sp, #16]
  4580dc:	e5971030 	ldr	r1, [r7, #48]
  4580e0:	e59d0008 	ldr	r0, [sp, #8]
  4580e4:	ebfe73d7 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4580e8:	e59d1008 	ldr	r1, [sp, #8]
  4580ec:	e1a0000b 	mov	r0, fp
  4580f0:	eb00d1d9 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  4580f4:	e59d038c 	ldr	r0, [sp, #908]
  4580f8:	e59d1028 	ldr	r1, [sp, #40]
  4580fc:	e240000c 	sub	r0, r0, #12	; 0xc
  458100:	ebfeb3d6 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  458104:	e1a00005 	mov	r0, r5
  458108:	e59d1020 	ldr	r1, [sp, #32]
  45810c:	ebffe8ed 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458110:	e5977014 	ldr	r7, [r7, #20]
  458114:	e3570000 	cmp	r7, #0	; 0x0
  458118:	1affffd8 	bne	458080 <_ZN8SaveGame13SampleAndSaveEPKc+0xa18>
  45811c:	e794000a 	ldr	r0, [r4, sl]
  458120:	e3a01002 	mov	r1, #2	; 0x2
  458124:	eb0616ed 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  458128:	e2507000 	subs	r7, r0, #0	; 0x0
  45812c:	0a000031 	beq	4581f8 <_ZN8SaveGame13SampleAndSaveEPKc+0xb90>
  458130:	e59d1014 	ldr	r1, [sp, #20]
  458134:	e28dae39 	add	sl, sp, #912	; 0x390
  458138:	e24aa008 	sub	sl, sl, #8	; 0x8
  45813c:	e3a08008 	mov	r8, #8	; 0x8
  458140:	e241100c 	sub	r1, r1, #12	; 0xc
  458144:	e3a09000 	mov	r9, #0	; 0x0
  458148:	e58d1008 	str	r1, [sp, #8]
  45814c:	ea000002 	b	45815c <_ZN8SaveGame13SampleAndSaveEPKc+0xaf4>
  458150:	e5977014 	ldr	r7, [r7, #20]
  458154:	e3570000 	cmp	r7, #0	; 0x0
  458158:	0a000026 	beq	4581f8 <_ZN8SaveGame13SampleAndSaveEPKc+0xb90>
  45815c:	e597304c 	ldr	r3, [r7, #76]
  458160:	e1c301d8 	ldrd	r0, [r3, #24]
  458164:	e0002008 	and	r2, r0, r8
  458168:	e0013009 	and	r3, r1, r9
  45816c:	e1921003 	orrs	r1, r2, r3
  458170:	0afffff6 	beq	458150 <_ZN8SaveGame13SampleAndSaveEPKc+0xae8>
  458174:	e5973000 	ldr	r3, [r7]
  458178:	e1a00007 	mov	r0, r7
  45817c:	e1a0e00f 	mov	lr, pc
  458180:	e593f11c 	ldr	pc, [r3, #284]
  458184:	ee070a90 	fmsr	s15, r0
  458188:	eef57a40 	fcmpzs	s15
  45818c:	eef1fa10 	fmstat
  458190:	0affffee 	beq	458150 <_ZN8SaveGame13SampleAndSaveEPKc+0xae8>
  458194:	e5973000 	ldr	r3, [r7]
  458198:	e1a00007 	mov	r0, r7
  45819c:	e1a0e00f 	mov	lr, pc
  4581a0:	e593f118 	ldr	pc, [r3, #280]
  4581a4:	ee070a90 	fmsr	s15, r0
  4581a8:	eef57a40 	fcmpzs	s15
  4581ac:	eef1fa10 	fmstat
  4581b0:	0affffe6 	beq	458150 <_ZN8SaveGame13SampleAndSaveEPKc+0xae8>
  4581b4:	e59d2024 	ldr	r2, [sp, #36]
  4581b8:	e1a0000a 	mov	r0, sl
  4581bc:	e5971030 	ldr	r1, [r7, #48]
  4581c0:	ebfe73a0 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  4581c4:	e1a0100a 	mov	r1, sl
  4581c8:	e1a0000b 	mov	r0, fp
  4581cc:	eb00d1a2 	bl	48c85c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSERKS3_>
  4581d0:	e59d0388 	ldr	r0, [sp, #904]
  4581d4:	e59d1008 	ldr	r1, [sp, #8]
  4581d8:	e240000c 	sub	r0, r0, #12	; 0xc
  4581dc:	ebfeb39f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  4581e0:	e1a00005 	mov	r0, r5
  4581e4:	e59d1020 	ldr	r1, [sp, #32]
  4581e8:	ebffe8b6 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4581ec:	e5977014 	ldr	r7, [r7, #20]
  4581f0:	e3570000 	cmp	r7, #0	; 0x0
  4581f4:	1affffd8 	bne	45815c <_ZN8SaveGame13SampleAndSaveEPKc+0xaf4>
  4581f8:	e59f33f4 	ldr	r3, [pc, #1012]	; 4585f4 <_ZN8SaveGame13SampleAndSaveEPKc+0xf8c>
  4581fc:	e28dbedb 	add	fp, sp, #3504	; 0xdb0
  458200:	e59d100c 	ldr	r1, [sp, #12]
  458204:	e3a0c000 	mov	ip, #0	; 0x0
  458208:	e3042945 	movw	r2, #18757	; 0x4945
  45820c:	e1a00005 	mov	r0, r5
  458210:	e7943003 	ldr	r3, [r4, r3]
  458214:	e1a0800c 	mov	r8, ip
  458218:	e7949001 	ldr	r9, [r4, r1]
  45821c:	e1a0700c 	mov	r7, ip
  458220:	e3442344 	movt	r2, #17220	; 0x4344
  458224:	e58d2288 	str	r2, [sp, #648]
  458228:	e5d33000 	ldrb	r3, [r3]
  45822c:	e2899008 	add	r9, r9, #8	; 0x8
  458230:	e58d9284 	str	r9, [sp, #644]
  458234:	e28da0a0 	add	sl, sp, #160	; 0xa0
  458238:	e24aa004 	sub	sl, sl, #4	; 0x4
  45823c:	e52b3b20 	str	r3, [fp, #-2848]!
  458240:	e24bb00c 	sub	fp, fp, #12	; 0xc
  458244:	e1a0100b 	mov	r1, fp
  458248:	e58dc004 	str	ip, [sp, #4]
  45824c:	ebffe89d 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458250:	e59f33a0 	ldr	r3, [pc, #928]	; 4585f8 <_ZN8SaveGame13SampleAndSaveEPKc+0xf90>
  458254:	e1a0100b 	mov	r1, fp
  458258:	e3052553 	movw	r2, #21843	; 0x5553
  45825c:	e1a00005 	mov	r0, r5
  458260:	e3442342 	movt	r2, #17218	; 0x4342
  458264:	e7943003 	ldr	r3, [r4, r3]
  458268:	e58d2288 	str	r2, [sp, #648]
  45826c:	e5d33000 	ldrb	r3, [r3]
  458270:	e58d3290 	str	r3, [sp, #656]
  458274:	ebffe893 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458278:	e304314c 	movw	r3, #16716	; 0x414c
  45827c:	e1a0100b 	mov	r1, fp
  458280:	e3443346 	movt	r3, #17222	; 0x4346
  458284:	e58d3288 	str	r3, [sp, #648]
  458288:	e59f336c 	ldr	r3, [pc, #876]	; 4585fc <_ZN8SaveGame13SampleAndSaveEPKc+0xf94>
  45828c:	e1a00005 	mov	r0, r5
  458290:	e7943003 	ldr	r3, [r4, r3]
  458294:	e5d33000 	ldrb	r3, [r3]
  458298:	e58d3290 	str	r3, [sp, #656]
  45829c:	ebffe889 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4582a0:	e59d2018 	ldr	r2, [sp, #24]
  4582a4:	e3043f4e 	movw	r3, #20302	; 0x4f4e
  4582a8:	e3453043 	movt	r3, #20547	; 0x5043
  4582ac:	e58d3278 	str	r3, [sp, #632]
  4582b0:	e58d9274 	str	r9, [sp, #628]
  4582b4:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  4582b8:	e794b002 	ldr	fp, [r4, r2]
  4582bc:	e1a00005 	mov	r0, r5
  4582c0:	e59b3000 	ldr	r3, [fp]
  4582c4:	e5933c14 	ldr	r3, [r3, #3092]
  4582c8:	e5213b30 	str	r3, [r1, #-2864]!
  4582cc:	e241100c 	sub	r1, r1, #12	; 0xc
  4582d0:	ebffe87c 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4582d4:	e59dc004 	ldr	ip, [sp, #4]
  4582d8:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  4582dc:	e304394d 	movw	r3, #18765	; 0x494d
  4582e0:	e1a00005 	mov	r0, r5
  4582e4:	e345374c 	movt	r3, #22348	; 0x574c
  4582e8:	e521cb40 	str	ip, [r1, #-2880]!
  4582ec:	e241100c 	sub	r1, r1, #12	; 0xc
  4582f0:	e58d3268 	str	r3, [sp, #616]
  4582f4:	e58d9264 	str	r9, [sp, #612]
  4582f8:	ebffe872 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4582fc:	e3043550 	movw	r3, #17744	; 0x4550
  458300:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458304:	e3453457 	movt	r3, #21591	; 0x5457
  458308:	e58d3258 	str	r3, [sp, #600]
  45830c:	e59f32ec 	ldr	r3, [pc, #748]	; 458600 <_ZN8SaveGame13SampleAndSaveEPKc+0xf98>
  458310:	e1a00005 	mov	r0, r5
  458314:	e58d9254 	str	r9, [sp, #596]
  458318:	e7943003 	ldr	r3, [r4, r3]
  45831c:	e5d33000 	ldrb	r3, [r3]
  458320:	e5213b50 	str	r3, [r1, #-2896]!
  458324:	e241100c 	sub	r1, r1, #12	; 0xc
  458328:	ebffe866 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45832c:	e59f22d0 	ldr	r2, [pc, #720]	; 458604 <_ZN8SaveGame13SampleAndSaveEPKc+0xf9c>
  458330:	e3043156 	movw	r3, #16726	; 0x4156
  458334:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458338:	e3453453 	movt	r3, #21587	; 0x5453
  45833c:	e58d3248 	str	r3, [sp, #584]
  458340:	e7942002 	ldr	r2, [r4, r2]
  458344:	e1a00005 	mov	r0, r5
  458348:	e58d9244 	str	r9, [sp, #580]
  45834c:	e5d23000 	ldrb	r3, [r2]
  458350:	e5213b60 	str	r3, [r1, #-2912]!
  458354:	e241100c 	sub	r1, r1, #12	; 0xc
  458358:	ebffe85a 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45835c:	e59f22a4 	ldr	r2, [pc, #676]	; 458608 <_ZN8SaveGame13SampleAndSaveEPKc+0xfa0>
  458360:	e304314d 	movw	r3, #16717	; 0x414d
  458364:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458368:	e3453443 	movt	r3, #21571	; 0x5443
  45836c:	e58d3238 	str	r3, [sp, #568]
  458370:	e7942002 	ldr	r2, [r4, r2]
  458374:	e1a00005 	mov	r0, r5
  458378:	e58d9234 	str	r9, [sp, #564]
  45837c:	e5d23000 	ldrb	r3, [r2]
  458380:	e5213b70 	str	r3, [r1, #-2928]!
  458384:	e241100c 	sub	r1, r1, #12	; 0xc
  458388:	ebffe84e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45838c:	e59f2278 	ldr	r2, [pc, #632]	; 45860c <_ZN8SaveGame13SampleAndSaveEPKc+0xfa4>
  458390:	e3043e49 	movw	r3, #20041	; 0x4e49
  458394:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458398:	e3453453 	movt	r3, #21587	; 0x5453
  45839c:	e58d3228 	str	r3, [sp, #552]
  4583a0:	e7942002 	ldr	r2, [r4, r2]
  4583a4:	e1a00005 	mov	r0, r5
  4583a8:	e58d9224 	str	r9, [sp, #548]
  4583ac:	e5d23000 	ldrb	r3, [r2]
  4583b0:	e5213b80 	str	r3, [r1, #-2944]!
  4583b4:	e241100c 	sub	r1, r1, #12	; 0xc
  4583b8:	ebffe842 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4583bc:	e59f224c 	ldr	r2, [pc, #588]	; 458610 <_ZN8SaveGame13SampleAndSaveEPKc+0xfa8>
  4583c0:	e3043f54 	movw	r3, #20308	; 0x4f54
  4583c4:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  4583c8:	e345344d 	movt	r3, #21581	; 0x544d
  4583cc:	e58d3218 	str	r3, [sp, #536]
  4583d0:	e7942002 	ldr	r2, [r4, r2]
  4583d4:	e1a00005 	mov	r0, r5
  4583d8:	e58d9214 	str	r9, [sp, #532]
  4583dc:	e5d23000 	ldrb	r3, [r2]
  4583e0:	e5213b90 	str	r3, [r1, #-2960]!
  4583e4:	e241100c 	sub	r1, r1, #12	; 0xc
  4583e8:	ebffe836 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4583ec:	e59f2220 	ldr	r2, [pc, #544]	; 458614 <_ZN8SaveGame13SampleAndSaveEPKc+0xfac>
  4583f0:	e304354c 	movw	r3, #17740	; 0x454c
  4583f4:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  4583f8:	e3453448 	movt	r3, #21576	; 0x5448
  4583fc:	e58d3208 	str	r3, [sp, #520]
  458400:	e7942002 	ldr	r2, [r4, r2]
  458404:	e1a00005 	mov	r0, r5
  458408:	e58d9204 	str	r9, [sp, #516]
  45840c:	e5d23000 	ldrb	r3, [r2]
  458410:	e5213ba0 	str	r3, [r1, #-2976]!
  458414:	e241100c 	sub	r1, r1, #12	; 0xc
  458418:	ebffe82a 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45841c:	e59f21f4 	ldr	r2, [pc, #500]	; 458618 <_ZN8SaveGame13SampleAndSaveEPKc+0xfb0>
  458420:	e3043f56 	movw	r3, #20310	; 0x4f56
  458424:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458428:	e3453443 	movt	r3, #21571	; 0x5443
  45842c:	e58d31f8 	str	r3, [sp, #504]
  458430:	e7942002 	ldr	r2, [r4, r2]
  458434:	e1a00005 	mov	r0, r5
  458438:	e58d91f4 	str	r9, [sp, #500]
  45843c:	e5d23000 	ldrb	r3, [r2]
  458440:	e5213bb0 	str	r3, [r1, #-2992]!
  458444:	e241100c 	sub	r1, r1, #12	; 0xc
  458448:	ebffe81e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45844c:	e59f21c8 	ldr	r2, [pc, #456]	; 45861c <_ZN8SaveGame13SampleAndSaveEPKc+0xfb4>
  458450:	e59f31c8 	ldr	r3, [pc, #456]	; 458620 <_ZN8SaveGame13SampleAndSaveEPKc+0xfb8>
  458454:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458458:	e305c645 	movw	ip, #22085	; 0x5645
  45845c:	e1a00005 	mov	r0, r5
  458460:	e794e002 	ldr	lr, [r4, r2]
  458464:	e345c245 	movt	ip, #21061	; 0x5245
  458468:	e59f21b4 	ldr	r2, [pc, #436]	; 458624 <_ZN8SaveGame13SampleAndSaveEPKc+0xfbc>
  45846c:	e7943003 	ldr	r3, [r4, r3]
  458470:	e5dee000 	ldrb	lr, [lr]
  458474:	e7942002 	ldr	r2, [r4, r2]
  458478:	e2833008 	add	r3, r3, #8	; 0x8
  45847c:	e58dc1e8 	str	ip, [sp, #488]
  458480:	e58d31e4 	str	r3, [sp, #484]
  458484:	e5d22000 	ldrb	r2, [r2]
  458488:	e18e2002 	orr	r2, lr, r2
  45848c:	e5612bc0 	strb	r2, [r1, #-3008]!
  458490:	e241100c 	sub	r1, r1, #12	; 0xc
  458494:	ebffe80b 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458498:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  45849c:	e3a02002 	mov	r2, #2	; 0x2
  4584a0:	e3053056 	movw	r3, #20566	; 0x5056
  4584a4:	e5212bd0 	str	r2, [r1, #-3024]!
  4584a8:	e1a00005 	mov	r0, r5
  4584ac:	e241100c 	sub	r1, r1, #12	; 0xc
  4584b0:	e3453745 	movt	r3, #22341	; 0x5745
  4584b4:	e58d91d4 	str	r9, [sp, #468]
  4584b8:	e3059155 	movw	r9, #20821	; 0x5155
  4584bc:	e58d31d8 	str	r3, [sp, #472]
  4584c0:	ebffe800 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4584c4:	e59fe15c 	ldr	lr, [pc, #348]	; 458628 <_ZN8SaveGame13SampleAndSaveEPKc+0xfc0>
  4584c8:	e304cd4f 	movw	ip, #19791	; 0x4d4f
  4584cc:	e59f0158 	ldr	r0, [pc, #344]	; 45862c <_ZN8SaveGame13SampleAndSaveEPKc+0xfc4>
  4584d0:	e305204e 	movw	r2, #20558	; 0x504e
  4584d4:	e59f1154 	ldr	r1, [pc, #340]	; 458630 <_ZN8SaveGame13SampleAndSaveEPKc+0xfc8>
  4584d8:	e3459745 	movt	r9, #22341	; 0x5745
  4584dc:	e59b3000 	ldr	r3, [fp]
  4584e0:	e344c14d 	movt	ip, #16717	; 0x414d
  4584e4:	e794e00e 	ldr	lr, [r4, lr]
  4584e8:	e3452745 	movt	r2, #22341	; 0x5745
  4584ec:	e7940000 	ldr	r0, [r4, r0]
  4584f0:	e7941001 	ldr	r1, [r4, r1]
  4584f4:	e28ee008 	add	lr, lr, #8	; 0x8
  4584f8:	e58d90fc 	str	r9, [sp, #252]
  4584fc:	e2800008 	add	r0, r0, #8	; 0x8
  458500:	e2811008 	add	r1, r1, #8	; 0x8
  458504:	e58dc0a0 	str	ip, [sp, #160]
  458508:	e58de09c 	str	lr, [sp, #156]
  45850c:	e58d007c 	str	r0, [sp, #124]
  458510:	e58d2080 	str	r2, [sp, #128]
  458514:	e58d10f8 	str	r1, [sp, #248]
  458518:	e5931700 	ldr	r1, [r3, #1792]
  45851c:	e59d9018 	ldr	r9, [sp, #24]
  458520:	e58d1024 	str	r1, [sp, #36]
  458524:	ea000001 	b	458530 <_ZN8SaveGame13SampleAndSaveEPKc+0xec8>
  458528:	e7943009 	ldr	r3, [r4, r9]
  45852c:	e5933000 	ldr	r3, [r3]
  458530:	e58d80a8 	str	r8, [sp, #168]
  458534:	e1a01008 	mov	r1, r8
  458538:	e58d70ac 	str	r7, [sp, #172]
  45853c:	e1a00006 	mov	r0, r6
  458540:	e5932700 	ldr	r2, [r3, #1792]
  458544:	e2888001 	add	r8, r8, #1	; 0x1
  458548:	ebffcd06 	bl	44b968 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  45854c:	e1a0100a 	mov	r1, sl
  458550:	e58d00b0 	str	r0, [sp, #176]
  458554:	e1a00005 	mov	r0, r5
  458558:	ebffe7da 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45855c:	e3580017 	cmp	r8, #23	; 0x17
  458560:	1afffff0 	bne	458528 <_ZN8SaveGame13SampleAndSaveEPKc+0xec0>
  458564:	e28d3080 	add	r3, sp, #128	; 0x80
  458568:	e59d2018 	ldr	r2, [sp, #24]
  45856c:	e2433004 	sub	r3, r3, #4	; 0x4
  458570:	e59f10bc 	ldr	r1, [pc, #188]	; 458634 <_ZN8SaveGame13SampleAndSaveEPKc+0xfcc>
  458574:	e58d3008 	str	r3, [sp, #8]
  458578:	e3a07001 	mov	r7, #1	; 0x1
  45857c:	e59f30b4 	ldr	r3, [pc, #180]	; 458638 <_ZN8SaveGame13SampleAndSaveEPKc+0xfd0>
  458580:	e1a08005 	mov	r8, r5
  458584:	e794a002 	ldr	sl, [r4, r2]
  458588:	e59fb0ac 	ldr	fp, [pc, #172]	; 45863c <_ZN8SaveGame13SampleAndSaveEPKc+0xfd4>
  45858c:	e59f90ac 	ldr	r9, [pc, #172]	; 458640 <_ZN8SaveGame13SampleAndSaveEPKc+0xfd8>
  458590:	e58d3010 	str	r3, [sp, #16]
  458594:	e58d1014 	str	r1, [sp, #20]
  458598:	ea000042 	b	4586a8 <_ZN8SaveGame13SampleAndSaveEPKc+0x1040>
  45859c:	00a2de28 	.word	0x00a2de28
  4585a0:	00004038 	.word	0x00004038
  4585a4:	00bc82f9 	.word	0x00bc82f9
  4585a8:	000040f0 	.word	0x000040f0
  4585ac:	00002f78 	.word	0x00002f78
  4585b0:	00003748 	.word	0x00003748
  4585b4:	000009d8 	.word	0x000009d8
  4585b8:	00004aa8 	.word	0x00004aa8
  4585bc:	000047e0 	.word	0x000047e0
  4585c0:	00003e40 	.word	0x00003e40
  4585c4:	00004b3c 	.word	0x00004b3c
  4585c8:	00002c28 	.word	0x00002c28
  4585cc:	00002424 	.word	0x00002424
  4585d0:	008d5ca4 	.word	0x008d5ca4
  4585d4:	008d5c5c 	.word	0x008d5c5c
  4585d8:	008d5c28 	.word	0x008d5c28
  4585dc:	008d5bdc 	.word	0x008d5bdc
  4585e0:	00003dfc 	.word	0x00003dfc
  4585e4:	00002c14 	.word	0x00002c14
  4585e8:	000048f4 	.word	0x000048f4
  4585ec:	00002504 	.word	0x00002504
  4585f0:	00003600 	.word	0x00003600
  4585f4:	000049c0 	.word	0x000049c0
  4585f8:	00004aa0 	.word	0x00004aa0
  4585fc:	000042a4 	.word	0x000042a4
  458600:	000038b0 	.word	0x000038b0
  458604:	00002348 	.word	0x00002348
  458608:	00000968 	.word	0x00000968
  45860c:	00002100 	.word	0x00002100
  458610:	00001d1c 	.word	0x00001d1c
  458614:	0000086c 	.word	0x0000086c
  458618:	00002d44 	.word	0x00002d44
  45861c:	00001214 	.word	0x00001214
  458620:	0000216c 	.word	0x0000216c
  458624:	0000421c 	.word	0x0000421c
  458628:	00002328 	.word	0x00002328
  45862c:	00000638 	.word	0x00000638
  458630:	00001bcc 	.word	0x00001bcc
  458634:	00001838 	.word	0x00001838
  458638:	00001e00 	.word	0x00001e00
  45863c:	000021d8 	.word	0x000021d8
  458640:	000020f0 	.word	0x000020f0
  458644:	0000294c 	.word	0x0000294c
  458648:	00004b34 	.word	0x00004b34
  45864c:	00002cac 	.word	0x00002cac
  458650:	000005a4 	.word	0x000005a4
  458654:	00001480 	.word	0x00001480
  458658:	000045dc 	.word	0x000045dc
  45865c:	00003130 	.word	0x00003130
  458660:	00003058 	.word	0x00003058
  458664:	e1a01005 	mov	r1, r5
  458668:	e7940009 	ldr	r0, [r4, r9]
  45866c:	ebffd5a8 	bl	44dd14 <_ZNK13WeaponManager11getWeaponIDERK6Weapon>
  458670:	e3a01000 	mov	r1, #0	; 0x0
  458674:	e58d108c 	str	r1, [sp, #140]
  458678:	e58d0088 	str	r0, [sp, #136]
  45867c:	e1a00005 	mov	r0, r5
  458680:	e595309c 	ldr	r3, [r5, #156]
  458684:	e58d3094 	str	r3, [sp, #148]
  458688:	ebffc5a9 	bl	449d34 <_ZNK6Weapon11getClipSizeEv>
  45868c:	e59d1008 	ldr	r1, [sp, #8]
  458690:	e58d0090 	str	r0, [sp, #144]
  458694:	e1a00008 	mov	r0, r8
  458698:	ebffe78a 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  45869c:	e2877001 	add	r7, r7, #1	; 0x1
  4586a0:	e357002c 	cmp	r7, #44	; 0x2c
  4586a4:	0a000020 	beq	45872c <_ZN8SaveGame13SampleAndSaveEPKc+0x10c4>
  4586a8:	e59a3000 	ldr	r3, [sl]
  4586ac:	e1a00006 	mov	r0, r6
  4586b0:	e1a01007 	mov	r1, r7
  4586b4:	e5932700 	ldr	r2, [r3, #1792]
  4586b8:	ebffce6a 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  4586bc:	e2505000 	subs	r5, r0, #0	; 0x0
  4586c0:	0afffff5 	beq	45869c <_ZN8SaveGame13SampleAndSaveEPKc+0x1034>
  4586c4:	ebffc5bb 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  4586c8:	e794300b 	ldr	r3, [r4, fp]
  4586cc:	e5932000 	ldr	r2, [r3]
  4586d0:	e3120001 	tst	r2, #1	; 0x1
  4586d4:	e5cd0098 	strb	r0, [sp, #152]
  4586d8:	1affffe1 	bne	458664 <_ZN8SaveGame13SampleAndSaveEPKc+0xffc>
  4586dc:	e1a00003 	mov	r0, r3
  4586e0:	e58d3004 	str	r3, [sp, #4]
  4586e4:	ebfc61f3 	bl	370eb8 <_ZN3glf11GlobalsBaseD1Ev-0x690>
  4586e8:	e3500000 	cmp	r0, #0	; 0x0
  4586ec:	0affffdc 	beq	458664 <_ZN8SaveGame13SampleAndSaveEPKc+0xffc>
  4586f0:	e7942009 	ldr	r2, [r4, r9]
  4586f4:	e1a00002 	mov	r0, r2
  4586f8:	e58d2000 	str	r2, [sp]
  4586fc:	ebffca40 	bl	44b004 <_ZN13WeaponManagerC1Ev>
  458700:	e59d3004 	ldr	r3, [sp, #4]
  458704:	e1a00003 	mov	r0, r3
  458708:	ebfc6298 	bl	371170 <_ZN3glf11GlobalsBaseD1Ev-0x3d8>
  45870c:	e59d2000 	ldr	r2, [sp]
  458710:	e59d3014 	ldr	r3, [sp, #20]
  458714:	e1a00002 	mov	r0, r2
  458718:	e59d2010 	ldr	r2, [sp, #16]
  45871c:	e7941002 	ldr	r1, [r4, r2]
  458720:	e7942003 	ldr	r2, [r4, r3]
  458724:	ebfc60bd 	bl	370a20 <_ZN3glf11GlobalsBaseD1Ev-0xb28>
  458728:	eaffffcd 	b	458664 <_ZN8SaveGame13SampleAndSaveEPKc+0xffc>
  45872c:	e59d2018 	ldr	r2, [sp, #24]
  458730:	e1a05008 	mov	r5, r8
  458734:	e7947002 	ldr	r7, [r4, r2]
  458738:	e5973000 	ldr	r3, [r7]
  45873c:	e1a00003 	mov	r0, r3
  458740:	e5933000 	ldr	r3, [r3]
  458744:	e1a0e00f 	mov	lr, pc
  458748:	e593f164 	ldr	pc, [r3, #356]
  45874c:	e3500000 	cmp	r0, #0	; 0x0
  458750:	03a09001 	moveq	r9, #1	; 0x1
  458754:	0a000006 	beq	458774 <_ZN8SaveGame13SampleAndSaveEPKc+0x110c>
  458758:	e5973000 	ldr	r3, [r7]
  45875c:	e1a00003 	mov	r0, r3
  458760:	e5933000 	ldr	r3, [r3]
  458764:	e1a0e00f 	mov	lr, pc
  458768:	e593f164 	ldr	pc, [r3, #356]
  45876c:	ebffc56a 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  458770:	e1a09000 	mov	r9, r0
  458774:	e59d3018 	ldr	r3, [sp, #24]
  458778:	e28dac01 	add	sl, sp, #256	; 0x100
  45877c:	e1a0b004 	mov	fp, r4
  458780:	e24aa008 	sub	sl, sl, #8	; 0x8
  458784:	e3a07001 	mov	r7, #1	; 0x1
  458788:	e7948003 	ldr	r8, [r4, r3]
  45878c:	e59d4024 	ldr	r4, [sp, #36]
  458790:	e5983000 	ldr	r3, [r8]
  458794:	e1a01007 	mov	r1, r7
  458798:	e1a00006 	mov	r0, r6
  45879c:	e5932700 	ldr	r2, [r3, #1792]
  4587a0:	ebffce30 	bl	44c068 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  4587a4:	e2501000 	subs	r1, r0, #0	; 0x0
  4587a8:	0a000013 	beq	4587fc <_ZN8SaveGame13SampleAndSaveEPKc+0x1194>
  4587ac:	e58d1004 	str	r1, [sp, #4]
  4587b0:	ebffc580 	bl	449db8 <_ZNK6Weapon8isLockedEv>
  4587b4:	e59d1004 	ldr	r1, [sp, #4]
  4587b8:	e3500000 	cmp	r0, #0	; 0x0
  4587bc:	1a00000e 	bne	4587fc <_ZN8SaveGame13SampleAndSaveEPKc+0x1194>
  4587c0:	e1a00006 	mov	r0, r6
  4587c4:	ebffd552 	bl	44dd14 <_ZNK13WeaponManager11getWeaponIDERK6Weapon>
  4587c8:	e1a01007 	mov	r1, r7
  4587cc:	e1a02004 	mov	r2, r4
  4587d0:	e58d0104 	str	r0, [sp, #260]
  4587d4:	e1a00006 	mov	r0, r6
  4587d8:	ebffd40c 	bl	44d810 <_ZNK13WeaponManager9hasWeaponEiR11WeaponInfos>
  4587dc:	e1a0100a 	mov	r1, sl
  4587e0:	e1570009 	cmp	r7, r9
  4587e4:	13a03000 	movne	r3, #0	; 0x0
  4587e8:	03a03001 	moveq	r3, #1	; 0x1
  4587ec:	e5cd3109 	strb	r3, [sp, #265]
  4587f0:	e5cd0108 	strb	r0, [sp, #264]
  4587f4:	e1a00005 	mov	r0, r5
  4587f8:	ebffe732 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4587fc:	e2877001 	add	r7, r7, #1	; 0x1
  458800:	e357002c 	cmp	r7, #44	; 0x2c
  458804:	1affffe1 	bne	458790 <_ZN8SaveGame13SampleAndSaveEPKc+0x1128>
  458808:	e51f81cc 	ldr	r8, [pc, #-460]	; 458644 <_ZN8SaveGame13SampleAndSaveEPKc+0xfdc>
  45880c:	e3042d50 	movw	r2, #19792	; 0x4d50
  458810:	e3442a55 	movt	r2, #19029	; 0x4a55
  458814:	e58d20e8 	str	r2, [sp, #232]
  458818:	e51f31d8 	ldr	r3, [pc, #-472]	; 458648 <_ZN8SaveGame13SampleAndSaveEPKc+0xfe0>
  45881c:	e1a0400b 	mov	r4, fp
  458820:	e79b2008 	ldr	r2, [fp, r8]
  458824:	e79b3003 	ldr	r3, [fp, r3]
  458828:	e5922000 	ldr	r2, [r2]
  45882c:	e2833008 	add	r3, r3, #8	; 0x8
  458830:	e58d30e4 	str	r3, [sp, #228]
  458834:	e3520000 	cmp	r2, #0	; 0x0
  458838:	da000010 	ble	458880 <_ZN8SaveGame13SampleAndSaveEPKc+0x1218>
  45883c:	e51f31f8 	ldr	r3, [pc, #-504]	; 45864c <_ZN8SaveGame13SampleAndSaveEPKc+0xfe4>
  458840:	e28d70f0 	add	r7, sp, #240	; 0xf0
  458844:	e247700c 	sub	r7, r7, #12	; 0xc
  458848:	e3a06000 	mov	r6, #0	; 0x0
  45884c:	e79ba003 	ldr	sl, [fp, r3]
  458850:	e59a3000 	ldr	r3, [sl]
  458854:	e1a00005 	mov	r0, r5
  458858:	e58d60f0 	str	r6, [sp, #240]
  45885c:	e1a01007 	mov	r1, r7
  458860:	e7d33006 	ldrb	r3, [r3, r6]
  458864:	e2866001 	add	r6, r6, #1	; 0x1
  458868:	e5cd30f4 	strb	r3, [sp, #244]
  45886c:	ebffe715 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458870:	e7943008 	ldr	r3, [r4, r8]
  458874:	e5933000 	ldr	r3, [r3]
  458878:	e1530006 	cmp	r3, r6
  45887c:	cafffff3 	bgt	458850 <_ZN8SaveGame13SampleAndSaveEPKc+0x11e8>
  458880:	e3042f4c 	movw	r2, #20300	; 0x4f4c
  458884:	e59d100c 	ldr	r1, [sp, #12]
  458888:	e3442243 	movt	r2, #16963	; 0x4243
  45888c:	e58d21c8 	str	r2, [sp, #456]
  458890:	e51f2248 	ldr	r2, [pc, #-584]	; 458650 <_ZN8SaveGame13SampleAndSaveEPKc+0xfe8>
  458894:	e7943001 	ldr	r3, [r4, r1]
  458898:	e7946002 	ldr	r6, [r4, r2]
  45889c:	e2833008 	add	r3, r3, #8	; 0x8
  4588a0:	e58d31c4 	str	r3, [sp, #452]
  4588a4:	e1a00006 	mov	r0, r6
  4588a8:	eb00d00e 	bl	48c8e8 <_ZNKSt6vectorIP4Item13GameAllocatorIS1_EE4sizeEv>
  4588ac:	e3500000 	cmp	r0, #0	; 0x0
  4588b0:	0a000010 	beq	4588f8 <_ZN8SaveGame13SampleAndSaveEPKc+0x1290>
  4588b4:	e28d8e1d 	add	r8, sp, #464	; 0x1d0
  4588b8:	e1a07006 	mov	r7, r6
  4588bc:	e248800c 	sub	r8, r8, #12	; 0xc
  4588c0:	e5966000 	ldr	r6, [r6]
  4588c4:	ea000008 	b	4588ec <_ZN8SaveGame13SampleAndSaveEPKc+0x1284>
  4588c8:	e5960000 	ldr	r0, [r6]
  4588cc:	eb00ce3b 	bl	48c1c0 <_ZNK4Item5getIdEv>
  4588d0:	e4963004 	ldr	r3, [r6], #4
  4588d4:	e1a01008 	mov	r1, r8
  4588d8:	e5d3309c 	ldrb	r3, [r3, #156]
  4588dc:	e0833200 	add	r3, r3, r0, lsl #4
  4588e0:	e1a00005 	mov	r0, r5
  4588e4:	e58d31d0 	str	r3, [sp, #464]
  4588e8:	ebffe6f6 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4588ec:	e5973004 	ldr	r3, [r7, #4]
  4588f0:	e1560003 	cmp	r6, r3
  4588f4:	1afffff3 	bne	4588c8 <_ZN8SaveGame13SampleAndSaveEPKc+0x1260>
  4588f8:	e3042f4c 	movw	r2, #20300	; 0x4f4c
  4588fc:	e59d100c 	ldr	r1, [sp, #12]
  458900:	e3442343 	movt	r2, #17219	; 0x4343
  458904:	e58d21b8 	str	r2, [sp, #440]
  458908:	e51f22bc 	ldr	r2, [pc, #-700]	; 458654 <_ZN8SaveGame13SampleAndSaveEPKc+0xfec>
  45890c:	e7943001 	ldr	r3, [r4, r1]
  458910:	e7946002 	ldr	r6, [r4, r2]
  458914:	e2833008 	add	r3, r3, #8	; 0x8
  458918:	e58d31b4 	str	r3, [sp, #436]
  45891c:	e1a00006 	mov	r0, r6
  458920:	eb00cff0 	bl	48c8e8 <_ZNKSt6vectorIP4Item13GameAllocatorIS1_EE4sizeEv>
  458924:	e3500000 	cmp	r0, #0	; 0x0
  458928:	0a000010 	beq	458970 <_ZN8SaveGame13SampleAndSaveEPKc+0x1308>
  45892c:	e28d8d07 	add	r8, sp, #448	; 0x1c0
  458930:	e1a07006 	mov	r7, r6
  458934:	e248800c 	sub	r8, r8, #12	; 0xc
  458938:	e5966000 	ldr	r6, [r6]
  45893c:	ea000008 	b	458964 <_ZN8SaveGame13SampleAndSaveEPKc+0x12fc>
  458940:	e5960000 	ldr	r0, [r6]
  458944:	eb00ce1d 	bl	48c1c0 <_ZNK4Item5getIdEv>
  458948:	e4963004 	ldr	r3, [r6], #4
  45894c:	e1a01008 	mov	r1, r8
  458950:	e5d3309c 	ldrb	r3, [r3, #156]
  458954:	e0833200 	add	r3, r3, r0, lsl #4
  458958:	e1a00005 	mov	r0, r5
  45895c:	e58d31c0 	str	r3, [sp, #448]
  458960:	ebffe6d8 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458964:	e5973004 	ldr	r3, [r7, #4]
  458968:	e1560003 	cmp	r6, r3
  45896c:	1afffff3 	bne	458940 <_ZN8SaveGame13SampleAndSaveEPKc+0x12d8>
  458970:	e304234f 	movw	r2, #17231	; 0x434f
  458974:	e59d100c 	ldr	r1, [sp, #12]
  458978:	e3442341 	movt	r2, #17217	; 0x4341
  45897c:	e58d21a8 	str	r2, [sp, #424]
  458980:	e51f2330 	ldr	r2, [pc, #-816]	; 458658 <_ZN8SaveGame13SampleAndSaveEPKc+0xff0>
  458984:	e7943001 	ldr	r3, [r4, r1]
  458988:	e7946002 	ldr	r6, [r4, r2]
  45898c:	e2833008 	add	r3, r3, #8	; 0x8
  458990:	e58d31a4 	str	r3, [sp, #420]
  458994:	e1a00006 	mov	r0, r6
  458998:	eb00cfd2 	bl	48c8e8 <_ZNKSt6vectorIP4Item13GameAllocatorIS1_EE4sizeEv>
  45899c:	e3500000 	cmp	r0, #0	; 0x0
  4589a0:	0a000010 	beq	4589e8 <_ZN8SaveGame13SampleAndSaveEPKc+0x1380>
  4589a4:	e28d8e1b 	add	r8, sp, #432	; 0x1b0
  4589a8:	e1a07006 	mov	r7, r6
  4589ac:	e248800c 	sub	r8, r8, #12	; 0xc
  4589b0:	e5966000 	ldr	r6, [r6]
  4589b4:	ea000008 	b	4589dc <_ZN8SaveGame13SampleAndSaveEPKc+0x1374>
  4589b8:	e5960000 	ldr	r0, [r6]
  4589bc:	eb00cdff 	bl	48c1c0 <_ZNK4Item5getIdEv>
  4589c0:	e4963004 	ldr	r3, [r6], #4
  4589c4:	e1a01008 	mov	r1, r8
  4589c8:	e5d3309c 	ldrb	r3, [r3, #156]
  4589cc:	e0833200 	add	r3, r3, r0, lsl #4
  4589d0:	e1a00005 	mov	r0, r5
  4589d4:	e58d31b0 	str	r3, [sp, #432]
  4589d8:	ebffe6ba 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  4589dc:	e5973004 	ldr	r3, [r7, #4]
  4589e0:	e1560003 	cmp	r6, r3
  4589e4:	1afffff3 	bne	4589b8 <_ZN8SaveGame13SampleAndSaveEPKc+0x1350>
  4589e8:	e51f7394 	ldr	r7, [pc, #-916]	; 45865c <_ZN8SaveGame13SampleAndSaveEPKc+0xff4>
  4589ec:	e3043f4c 	movw	r3, #20300	; 0x4f4c
  4589f0:	e3453043 	movt	r3, #20547	; 0x5043
  4589f4:	e59d100c 	ldr	r1, [sp, #12]
  4589f8:	e58d3198 	str	r3, [sp, #408]
  4589fc:	e7943007 	ldr	r3, [r4, r7]
  458a00:	e7942001 	ldr	r2, [r4, r1]
  458a04:	e5936000 	ldr	r6, [r3]
  458a08:	e2822008 	add	r2, r2, #8	; 0x8
  458a0c:	e5933004 	ldr	r3, [r3, #4]
  458a10:	e58d2194 	str	r2, [sp, #404]
  458a14:	e0662003 	rsb	r2, r6, r3
  458a18:	e1b02122 	lsrs	r2, r2, #2
  458a1c:	128d8e1a 	addne	r8, sp, #416	; 0x1a0
  458a20:	1248800c 	subne	r8, r8, #12	; 0xc
  458a24:	1a0000d2 	bne	458d74 <_ZN8SaveGame13SampleAndSaveEPKc+0x170c>
  458a28:	e59d2018 	ldr	r2, [sp, #24]
  458a2c:	e3043944 	movw	r3, #18756	; 0x4944
  458a30:	e59d100c 	ldr	r1, [sp, #12]
  458a34:	e345304e 	movt	r3, #20558	; 0x504e
  458a38:	e58d3188 	str	r3, [sp, #392]
  458a3c:	e7947002 	ldr	r7, [r4, r2]
  458a40:	e7946001 	ldr	r6, [r4, r1]
  458a44:	e5970000 	ldr	r0, [r7]
  458a48:	e2866008 	add	r6, r6, #8	; 0x8
  458a4c:	e58d6184 	str	r6, [sp, #388]
  458a50:	eb04a181 	bl	58105c <_ZNK9Character12getNameStrIDEv>
  458a54:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458a58:	e5210c20 	str	r0, [r1, #-3104]!
  458a5c:	e1a00005 	mov	r0, r5
  458a60:	e241100c 	sub	r1, r1, #12	; 0xc
  458a64:	ebffe697 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458a68:	e5972000 	ldr	r2, [r7]
  458a6c:	e3043142 	movw	r3, #16706	; 0x4142
  458a70:	e58d6174 	str	r6, [sp, #372]
  458a74:	e3443152 	movt	r3, #16722	; 0x4152
  458a78:	e58d3178 	str	r3, [sp, #376]
  458a7c:	e592360c 	ldr	r3, [r2, #1548]
  458a80:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458a84:	e1a00005 	mov	r0, r5
  458a88:	e5213c30 	str	r3, [r1, #-3120]!
  458a8c:	e241100c 	sub	r1, r1, #12	; 0xc
  458a90:	ebffe68c 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458a94:	e5978000 	ldr	r8, [r7]
  458a98:	e3053452 	movw	r3, #21586	; 0x5452
  458a9c:	e58d6164 	str	r6, [sp, #356]
  458aa0:	e1a00008 	mov	r0, r8
  458aa4:	e3443e49 	movt	r3, #20041	; 0x4e49
  458aa8:	e58d3168 	str	r3, [sp, #360]
  458aac:	eb017248 	bl	4b53d4 <_ZN6Player6decodeEv>
  458ab0:	e5983b3c 	ldr	r3, [r8, #2876]
  458ab4:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458ab8:	e1a00005 	mov	r0, r5
  458abc:	e28d8edb 	add	r8, sp, #3504	; 0xdb0
  458ac0:	e5213c40 	str	r3, [r1, #-3136]!
  458ac4:	e241100c 	sub	r1, r1, #12	; 0xc
  458ac8:	ebffe67e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458acc:	e5972000 	ldr	r2, [r7]
  458ad0:	e3043d42 	movw	r3, #19778	; 0x4d42
  458ad4:	e58d6154 	str	r6, [sp, #340]
  458ad8:	e3443353 	movt	r3, #17235	; 0x4353
  458adc:	e58d3158 	str	r3, [sp, #344]
  458ae0:	e5920b54 	ldr	r0, [r2, #2900]
  458ae4:	eb00b8bf 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  458ae8:	e1a00800 	lsl	r0, r0, #16
  458aec:	e5280c50 	str	r0, [r8, #-3152]!
  458af0:	e248800c 	sub	r8, r8, #12	; 0xc
  458af4:	e1a00005 	mov	r0, r5
  458af8:	e1a01008 	mov	r1, r8
  458afc:	ebffe671 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458b00:	e5973000 	ldr	r3, [r7]
  458b04:	e5930b58 	ldr	r0, [r3, #2904]
  458b08:	eb00b8b6 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  458b0c:	e1a01008 	mov	r1, r8
  458b10:	e1a03800 	lsl	r3, r0, #16
  458b14:	e1a00005 	mov	r0, r5
  458b18:	e3833001 	orr	r3, r3, #1	; 0x1
  458b1c:	e58d3160 	str	r3, [sp, #352]
  458b20:	ebffe668 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458b24:	e5973000 	ldr	r3, [r7]
  458b28:	e5930b5c 	ldr	r0, [r3, #2908]
  458b2c:	eb00b8ad 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  458b30:	e1a01008 	mov	r1, r8
  458b34:	e1a03800 	lsl	r3, r0, #16
  458b38:	e1a00005 	mov	r0, r5
  458b3c:	e3833002 	orr	r3, r3, #2	; 0x2
  458b40:	e58d3160 	str	r3, [sp, #352]
  458b44:	ebffe65f 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458b48:	e5973000 	ldr	r3, [r7]
  458b4c:	e5930b60 	ldr	r0, [r3, #2912]
  458b50:	eb00b8a4 	bl	486de8 <_ZN14ConsumableItem9getAmountEv>
  458b54:	e1a01008 	mov	r1, r8
  458b58:	e1a03800 	lsl	r3, r0, #16
  458b5c:	e1a00005 	mov	r0, r5
  458b60:	e3833003 	orr	r3, r3, #3	; 0x3
  458b64:	e58d3160 	str	r3, [sp, #352]
  458b68:	ebffe656 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458b6c:	e3053645 	movw	r3, #22085	; 0x5645
  458b70:	e3453741 	movt	r3, #22337	; 0x5741
  458b74:	e58d6144 	str	r6, [sp, #324]
  458b78:	e58d3148 	str	r3, [sp, #328]
  458b7c:	eb0020c6 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  458b80:	eb002646 	bl	4624a0 <_ZNK12StoryManager20getBestWavesSurvivedEv>
  458b84:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458b88:	e5210c60 	str	r0, [r1, #-3168]!
  458b8c:	e1a00005 	mov	r0, r5
  458b90:	e241100c 	sub	r1, r1, #12	; 0xc
  458b94:	ebffe64b 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458b98:	e3a02000 	mov	r2, #0	; 0x0
  458b9c:	e59d1d70 	ldr	r1, [sp, #3440]
  458ba0:	e3043458 	movw	r3, #17496	; 0x4458
  458ba4:	e59d0d64 	ldr	r0, [sp, #3428]
  458ba8:	e344354e 	movt	r3, #17742	; 0x454e
  458bac:	e58d6134 	str	r6, [sp, #308]
  458bb0:	e58d3138 	str	r3, [sp, #312]
  458bb4:	eb03652c 	bl	53206c <_Z4HashPKvii>
  458bb8:	e28d1edb 	add	r1, sp, #3504	; 0xdb0
  458bbc:	e5210c70 	str	r0, [r1, #-3184]!
  458bc0:	e1a00005 	mov	r0, r5
  458bc4:	e241100c 	sub	r1, r1, #12	; 0xc
  458bc8:	ebffe63e 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458bcc:	e59d8d70 	ldr	r8, [sp, #3440]
  458bd0:	e59d2038 	ldr	r2, [sp, #56]
  458bd4:	e0588002 	subs	r8, r8, r2
  458bd8:	01a06008 	moveq	r6, r8
  458bdc:	1a000067 	bne	458d80 <_ZN8SaveGame13SampleAndSaveEPKc+0x1718>
  458be0:	e1a00005 	mov	r0, r5
  458be4:	e3a01000 	mov	r1, #0	; 0x0
  458be8:	ebffe634 	bl	4524c0 <_ZN11Persistence13SetDataStreamEP10DataStream>
  458bec:	e59d2038 	ldr	r2, [sp, #56]
  458bf0:	e59d0d64 	ldr	r0, [sp, #3428]
  458bf4:	e59d104c 	ldr	r1, [sp, #76]
  458bf8:	e0800002 	add	r0, r0, r2
  458bfc:	e59d2040 	ldr	r2, [sp, #64]
  458c00:	e7943001 	ldr	r3, [r4, r1]
  458c04:	e2425004 	sub	r5, r2, #4	; 0x4
  458c08:	e1a01006 	mov	r1, r6
  458c0c:	e59d2d88 	ldr	r2, [sp, #3464]
  458c10:	eb036533 	bl	5320e4 <_Z7EncryptPciiPh>
  458c14:	e59d1044 	ldr	r1, [sp, #68]
  458c18:	e3a020b0 	mov	r2, #176	; 0xb0
  458c1c:	e1a00005 	mov	r0, r5
  458c20:	eb0373c6 	bl	535b40 <_ZN10FileStreamC1EPKci>
  458c24:	e1a00005 	mov	r0, r5
  458c28:	eb03749d 	bl	535ea4 <_ZNK10FileStream7IsValidEv>
  458c2c:	e2506000 	subs	r6, r0, #0	; 0x0
  458c30:	1a000067 	bne	458dd4 <_ZN8SaveGame13SampleAndSaveEPKc+0x176c>
  458c34:	e1a00005 	mov	r0, r5
  458c38:	eb0373ea 	bl	535be8 <_ZN10FileStreamD1Ev>
  458c3c:	e59d3030 	ldr	r3, [sp, #48]
  458c40:	e59d0020 	ldr	r0, [sp, #32]
  458c44:	e7945003 	ldr	r5, [r4, r3]
  458c48:	e2855008 	add	r5, r5, #8	; 0x8
  458c4c:	e58d5134 	str	r5, [sp, #308]
  458c50:	e58d5144 	str	r5, [sp, #324]
  458c54:	e58d5154 	str	r5, [sp, #340]
  458c58:	e58d5164 	str	r5, [sp, #356]
  458c5c:	e58d5174 	str	r5, [sp, #372]
  458c60:	e58d5184 	str	r5, [sp, #388]
  458c64:	e58d5194 	str	r5, [sp, #404]
  458c68:	e58d51a4 	str	r5, [sp, #420]
  458c6c:	e58d51b4 	str	r5, [sp, #436]
  458c70:	e58d51c4 	str	r5, [sp, #452]
  458c74:	e58d50e4 	str	r5, [sp, #228]
  458c78:	e58d50f8 	str	r5, [sp, #248]
  458c7c:	e58d507c 	str	r5, [sp, #124]
  458c80:	e58d509c 	str	r5, [sp, #156]
  458c84:	e58d51d4 	str	r5, [sp, #468]
  458c88:	e58d51e4 	str	r5, [sp, #484]
  458c8c:	e58d51f4 	str	r5, [sp, #500]
  458c90:	e58d5204 	str	r5, [sp, #516]
  458c94:	e58d5214 	str	r5, [sp, #532]
  458c98:	e58d5224 	str	r5, [sp, #548]
  458c9c:	e58d5234 	str	r5, [sp, #564]
  458ca0:	e58d5244 	str	r5, [sp, #580]
  458ca4:	e58d5254 	str	r5, [sp, #596]
  458ca8:	e58d5264 	str	r5, [sp, #612]
  458cac:	e58d5274 	str	r5, [sp, #628]
  458cb0:	e58d5284 	str	r5, [sp, #644]
  458cb4:	ebffe565 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  458cb8:	e59d0364 	ldr	r0, [sp, #868]
  458cbc:	e58d52f4 	str	r5, [sp, #756]
  458cc0:	e3500000 	cmp	r0, #0	; 0x0
  458cc4:	e58d510c 	str	r5, [sp, #268]
  458cc8:	e58d52a4 	str	r5, [sp, #676]
  458ccc:	e58d52b4 	str	r5, [sp, #692]
  458cd0:	e58d52c4 	str	r5, [sp, #708]
  458cd4:	e58d52d4 	str	r5, [sp, #724]
  458cd8:	e58d52e4 	str	r5, [sp, #740]
  458cdc:	0a000001 	beq	458ce8 <_ZN8SaveGame13SampleAndSaveEPKc+0x1680>
  458ce0:	e3a01000 	mov	r1, #0	; 0x0
  458ce4:	ebfccda5 	bl	38c380 <_Z10CustomFreePvi>
  458ce8:	e59d0370 	ldr	r0, [sp, #880]
  458cec:	e3500000 	cmp	r0, #0	; 0x0
  458cf0:	0a000001 	beq	458cfc <_ZN8SaveGame13SampleAndSaveEPKc+0x1694>
  458cf4:	e3a01000 	mov	r1, #0	; 0x0
  458cf8:	ebfccda0 	bl	38c380 <_Z10CustomFreePvi>
  458cfc:	e59d1030 	ldr	r1, [sp, #48]
  458d00:	e51f26a8 	ldr	r2, [pc, #-1704]	; 458660 <_ZN8SaveGame13SampleAndSaveEPKc+0xff8>
  458d04:	e59d003c 	ldr	r0, [sp, #60]
  458d08:	e7943001 	ldr	r3, [r4, r1]
  458d0c:	e7942002 	ldr	r2, [r4, r2]
  458d10:	e2833008 	add	r3, r3, #8	; 0x8
  458d14:	e58d3d78 	str	r3, [sp, #3448]
  458d18:	e2822008 	add	r2, r2, #8	; 0x8
  458d1c:	e58d3058 	str	r3, [sp, #88]
  458d20:	e58d2344 	str	r2, [sp, #836]
  458d24:	e58d30b4 	str	r3, [sp, #180]
  458d28:	e58d3314 	str	r3, [sp, #788]
  458d2c:	e58d3324 	str	r3, [sp, #804]
  458d30:	e58d30cc 	str	r3, [sp, #204]
  458d34:	e58d3120 	str	r3, [sp, #288]
  458d38:	e58d3334 	str	r3, [sp, #820]
  458d3c:	eb036644 	bl	532654 <_ZN12BufferStreamD1Ev>
  458d40:	e59d002c 	ldr	r0, [sp, #44]
  458d44:	ebffe541 	bl	452250 <_ZN11Persistence11BlockStringD1Ev>
  458d48:	eafffa59 	b	4576b4 <_ZN8SaveGame13SampleAndSaveEPKc+0x4c>
  458d4c:	e4963004 	ldr	r3, [r6], #4
  458d50:	e1a00005 	mov	r0, r5
  458d54:	e1a01008 	mov	r1, r8
  458d58:	e59320f8 	ldr	r2, [r3, #248]
  458d5c:	e5d330fc 	ldrb	r3, [r3, #252]
  458d60:	e0832202 	add	r2, r3, r2, lsl #4
  458d64:	e58d21a0 	str	r2, [sp, #416]
  458d68:	ebffe5d6 	bl	4524c8 <_ZN11Persistence10WriteBlockERKNS_5BlockE>
  458d6c:	e7943007 	ldr	r3, [r4, r7]
  458d70:	e5933004 	ldr	r3, [r3, #4]
  458d74:	e1560003 	cmp	r6, r3
  458d78:	1afffff3 	bne	458d4c <_ZN8SaveGame13SampleAndSaveEPKc+0x16e4>
  458d7c:	eaffff29 	b	458a28 <_ZN8SaveGame13SampleAndSaveEPKc+0x13c0>
  458d80:	e2886007 	add	r6, r8, #7	; 0x7
  458d84:	e3c66007 	bic	r6, r6, #7	; 0x7
  458d88:	e1580006 	cmp	r8, r6
  458d8c:	0affff93 	beq	458be0 <_ZN8SaveGame13SampleAndSaveEPKc+0x1578>
  458d90:	e0688006 	rsb	r8, r8, r6
  458d94:	e3580000 	cmp	r8, #0	; 0x0
  458d98:	daffff90 	ble	458be0 <_ZN8SaveGame13SampleAndSaveEPKc+0x1578>
  458d9c:	e59da048 	ldr	sl, [sp, #72]
  458da0:	e3a07000 	mov	r7, #0	; 0x0
  458da4:	e2877001 	add	r7, r7, #1	; 0x1
  458da8:	e1a0000a 	mov	r0, sl
  458dac:	e3a01001 	mov	r1, #1	; 0x1
  458db0:	eb03726a 	bl	535760 <_ZN10DataStream9WriteByteEi>
  458db4:	e1570008 	cmp	r7, r8
  458db8:	1afffff9 	bne	458da4 <_ZN8SaveGame13SampleAndSaveEPKc+0x173c>
  458dbc:	eaffff87 	b	458be0 <_ZN8SaveGame13SampleAndSaveEPKc+0x1578>
  458dc0:	eb1f5d9c 	bl	c30438 <_ZN4glot15GetDeviceHDIDFVEv>
  458dc4:	e1a01000 	mov	r1, r0
  458dc8:	e1a00008 	mov	r0, r8
  458dcc:	ebfe74a9 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  458dd0:	eafffa7e 	b	4577d0 <_ZN8SaveGame13SampleAndSaveEPKc+0x168>
  458dd4:	e59d1d64 	ldr	r1, [sp, #3428]
  458dd8:	e1a00005 	mov	r0, r5
  458ddc:	e59d2d68 	ldr	r2, [sp, #3432]
  458de0:	e3a06001 	mov	r6, #1	; 0x1
  458de4:	eb037407 	bl	535e08 <_ZN10FileStream5WriteEPKvi>
  458de8:	e1a00005 	mov	r0, r5
  458dec:	eb0373e9 	bl	535d98 <_ZN10FileStream5CloseEv>
  458df0:	eaffff8f 	b	458c34 <_ZN8SaveGame13SampleAndSaveEPKc+0x15cc>
  458df4:	ebfc5f0c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
