/* _ZN9WorldPart16LoadGraphicalMapEv
 * WorldPart::LoadGraphicalMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34482
 * Address: 0x003eab50  Size: 0x18bc
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldPart
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 34482
 * Status: analysis listing
 */

003eab50 <_ZN9WorldPart16LoadGraphicalMapEv>:
  3eab50:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3eab54:	ed2d8b02 	vstmdb	sp!, {d8}
  3eab58:	e59fb958 	ldr	fp, [pc, #2392]	; 3eb4b8 <_ZN9WorldPart16LoadGraphicalMapEv+0x968>
  3eab5c:	e59f1958 	ldr	r1, [pc, #2392]	; 3eb4bc <_ZN9WorldPart16LoadGraphicalMapEv+0x96c>
  3eab60:	e24dde43 	sub	sp, sp, #1072	; 0x430
  3eab64:	e08fb00b 	add	fp, pc, fp
  3eab68:	e24dd00c 	sub	sp, sp, #12	; 0xc
  3eab6c:	e1a05000 	mov	r5, r0
  3eab70:	e79b3001 	ldr	r3, [fp, r1]
  3eab74:	e58d1030 	str	r1, [sp, #48]
  3eab78:	e590000c 	ldr	r0, [r0, #12]
  3eab7c:	e5933000 	ldr	r3, [r3]
  3eab80:	e58d3434 	str	r3, [sp, #1076]
  3eab84:	e510300c 	ldr	r3, [r0, #-12]
  3eab88:	e3530000 	cmp	r3, #0	; 0x0
  3eab8c:	0a000324 	beq	3eb824 <_ZN9WorldPart16LoadGraphicalMapEv+0xcd4>
  3eab90:	e59f3928 	ldr	r3, [pc, #2344]	; 3eb4c0 <_ZN9WorldPart16LoadGraphicalMapEv+0x970>
  3eab94:	e79b3003 	ldr	r3, [fp, r3]
  3eab98:	e5d33000 	ldrb	r3, [r3]
  3eab9c:	e3530000 	cmp	r3, #0	; 0x0
  3eaba0:	0285400c 	addeq	r4, r5, #12	; 0xc
  3eaba4:	0a000041 	beq	3eacb0 <_ZN9WorldPart16LoadGraphicalMapEv+0x160>
  3eaba8:	e285400c 	add	r4, r5, #12	; 0xc
  3eabac:	e1a00004 	mov	r0, r4
  3eabb0:	eb00ca5a 	bl	41d520 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x4d08>
  3eabb4:	e3700001 	cmn	r0, #1	; 0x1
  3eabb8:	0a0005dc 	beq	3ec330 <_ZN9WorldPart16LoadGraphicalMapEv+0x17e0>
  3eabbc:	e595600c 	ldr	r6, [r5, #12]
  3eabc0:	e516700c 	ldr	r7, [r6, #-12]
  3eabc4:	e1500007 	cmp	r0, r7
  3eabc8:	90860000 	addls	r0, r6, r0
  3eabcc:	80860007 	addhi	r0, r6, r7
  3eabd0:	e1560000 	cmp	r6, r0
  3eabd4:	0a0005db 	beq	3ec348 <_ZN9WorldPart16LoadGraphicalMapEv+0x17f8>
  3eabd8:	e3560000 	cmp	r6, #0	; 0x0
  3eabdc:	0a000561 	beq	3ec168 <_ZN9WorldPart16LoadGraphicalMapEv+0x1618>
  3eabe0:	e0667000 	rsb	r7, r6, r0
  3eabe4:	e3a01000 	mov	r1, #0	; 0x0
  3eabe8:	e1a00007 	mov	r0, r7
  3eabec:	e28d2f4b 	add	r2, sp, #300	; 0x12c
  3eabf0:	eb00949d 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  3eabf4:	e3570001 	cmp	r7, #1	; 0x1
  3eabf8:	e1a0a000 	mov	sl, r0
  3eabfc:	e280800c 	add	r8, r0, #12	; 0xc
  3eac00:	0a000555 	beq	3ec15c <_ZN9WorldPart16LoadGraphicalMapEv+0x160c>
  3eac04:	e1a01006 	mov	r1, r6
  3eac08:	e1a00008 	mov	r0, r8
  3eac0c:	e1a02007 	mov	r2, r7
  3eac10:	ebfe18e7 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  3eac14:	e3a03000 	mov	r3, #0	; 0x0
  3eac18:	e58a7000 	str	r7, [sl]
  3eac1c:	e58a3008 	str	r3, [sl, #8]
  3eac20:	e7c83007 	strb	r3, [r8, r7]
  3eac24:	e248800c 	sub	r8, r8, #12	; 0xc
  3eac28:	e28d1f47 	add	r1, sp, #284	; 0x11c
  3eac2c:	e28d2e12 	add	r2, sp, #288	; 0x120
  3eac30:	e1a00008 	mov	r0, r8
  3eac34:	eb006919 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3eac38:	e28d3e43 	add	r3, sp, #1072	; 0x430
  3eac3c:	e2833008 	add	r3, r3, #8	; 0x8
  3eac40:	e59f187c 	ldr	r1, [pc, #2172]	; 3eb4c4 <_ZN9WorldPart16LoadGraphicalMapEv+0x974>
  3eac44:	e08f1001 	add	r1, pc, r1
  3eac48:	e5230338 	str	r0, [r3, #-824]!
  3eac4c:	e1a00003 	mov	r0, r3
  3eac50:	eb006a7b 	bl	405644 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKc>
  3eac54:	e595300c 	ldr	r3, [r5, #12]
  3eac58:	e59d0100 	ldr	r0, [sp, #256]
  3eac5c:	e1530000 	cmp	r3, r0
  3eac60:	0a00000b 	beq	3eac94 <_ZN9WorldPart16LoadGraphicalMapEv+0x144>
  3eac64:	e28d6060 	add	r6, sp, #96	; 0x60
  3eac68:	e28d2f46 	add	r2, sp, #280	; 0x118
  3eac6c:	e1a01006 	mov	r1, r6
  3eac70:	e240000c 	sub	r0, r0, #12	; 0xc
  3eac74:	eb006909 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3eac78:	e1a01006 	mov	r1, r6
  3eac7c:	e1a07000 	mov	r7, r0
  3eac80:	e595000c 	ldr	r0, [r5, #12]
  3eac84:	e240000c 	sub	r0, r0, #12	; 0xc
  3eac88:	eb0068f4 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3eac8c:	e59d3100 	ldr	r3, [sp, #256]
  3eac90:	e585700c 	str	r7, [r5, #12]
  3eac94:	e243000c 	sub	r0, r3, #12	; 0xc
  3eac98:	e28d1f45 	add	r1, sp, #276	; 0x114
  3eac9c:	eb0068ef 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3eaca0:	e1a00008 	mov	r0, r8
  3eaca4:	e28d1e11 	add	r1, sp, #272	; 0x110
  3eaca8:	eb0068ec 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3eacac:	e595000c 	ldr	r0, [r5, #12]
  3eacb0:	e5953058 	ldr	r3, [r5, #88]
  3eacb4:	e1500003 	cmp	r0, r3
  3eacb8:	0a00000a 	beq	3eace8 <_ZN9WorldPart16LoadGraphicalMapEv+0x198>
  3eacbc:	e28d6060 	add	r6, sp, #96	; 0x60
  3eacc0:	e28d2f43 	add	r2, sp, #268	; 0x10c
  3eacc4:	e1a01006 	mov	r1, r6
  3eacc8:	e240000c 	sub	r0, r0, #12	; 0xc
  3eaccc:	eb0068f3 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  3eacd0:	e1a01006 	mov	r1, r6
  3eacd4:	e1a07000 	mov	r7, r0
  3eacd8:	e5950058 	ldr	r0, [r5, #88]
  3eacdc:	e240000c 	sub	r0, r0, #12	; 0xc
  3eace0:	eb0068de 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  3eace4:	e5857058 	str	r7, [r5, #88]
  3eace8:	e59f27d8 	ldr	r2, [pc, #2008]	; 3eb4c8 <_ZN9WorldPart16LoadGraphicalMapEv+0x978>
  3eacec:	eebf7a00 	fconsts	s14, #240
  3eacf0:	e79b3002 	ldr	r3, [fp, r2]
  3eacf4:	e58d2020 	str	r2, [sp, #32]
  3eacf8:	e5932000 	ldr	r2, [r3]
  3eacfc:	edd27a35 	flds	s15, [r2, #212]
  3ead00:	eef87ae7 	fsitos	s15, s15
  3ead04:	edc57a4b 	fsts	s15, [r5, #300]
  3ead08:	e5933000 	ldr	r3, [r3]
  3ead0c:	edd37a39 	flds	s15, [r3, #228]
  3ead10:	eef87ae7 	fsitos	s15, s15
  3ead14:	ed857a4d 	fsts	s14, [r5, #308]
  3ead18:	edc57a4c 	fsts	s15, [r5, #304]
  3ead1c:	ebfe9a29 	bl	3915c8 <_Z14GetVideoDriverv>
  3ead20:	e1a06000 	mov	r6, r0
  3ead24:	ebfe9a1f 	bl	3915a8 <_Z9GetDevicev>
  3ead28:	e1a00004 	mov	r0, r4
  3ead2c:	eb00c9fb 	bl	41d520 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x4d08>
  3ead30:	e3700001 	cmn	r0, #1	; 0x1
  3ead34:	0a0004f7 	beq	3ec118 <_ZN9WorldPart16LoadGraphicalMapEv+0x15c8>
  3ead38:	e59f178c 	ldr	r1, [pc, #1932]	; 3eb4cc <_ZN9WorldPart16LoadGraphicalMapEv+0x97c>
  3ead3c:	e28d4fcd 	add	r4, sp, #820	; 0x334
  3ead40:	e1a00004 	mov	r0, r4
  3ead44:	e595200c 	ldr	r2, [r5, #12]
  3ead48:	e08f1001 	add	r1, pc, r1
  3ead4c:	eb006269 	bl	4036f8 <_ZN3glf9Sprintf_sILj256EEEiRAT__cPKcz>
  3ead50:	e59de020 	ldr	lr, [sp, #32]
  3ead54:	e3073abc 	movw	r3, #31420	; 0x7abc
  3ead58:	e59f1770 	ldr	r1, [pc, #1904]	; 3eb4d0 <_ZN9WorldPart16LoadGraphicalMapEv+0x980>
  3ead5c:	e3403001 	movt	r3, #1	; 0x1
  3ead60:	e28d70fc 	add	r7, sp, #252	; 0xfc
  3ead64:	e1a02004 	mov	r2, r4
  3ead68:	e79bc00e 	ldr	ip, [fp, lr]
  3ead6c:	e1a00007 	mov	r0, r7
  3ead70:	e79b1001 	ldr	r1, [fp, r1]
  3ead74:	e59cc000 	ldr	ip, [ip]
  3ead78:	e5911000 	ldr	r1, [r1]
  3ead7c:	e59cc058 	ldr	ip, [ip, #88]
  3ead80:	e58dc038 	str	ip, [sp, #56]
  3ead84:	e7913003 	ldr	r3, [r1, r3]
  3ead88:	e593302c 	ldr	r3, [r3, #44]
  3ead8c:	e1a01003 	mov	r1, r3
  3ead90:	e5933000 	ldr	r3, [r3]
  3ead94:	e1a0e00f 	mov	lr, pc
  3ead98:	e593f00c 	ldr	pc, [r3, #12]
  3ead9c:	e59d30fc 	ldr	r3, [sp, #252]
  3eada0:	e3530000 	cmp	r3, #0	; 0x0
  3eada4:	0a00029e 	beq	3eb824 <_ZN9WorldPart16LoadGraphicalMapEv+0xcd4>
  3eada8:	e59f1724 	ldr	r1, [pc, #1828]	; 3eb4d4 <_ZN9WorldPart16LoadGraphicalMapEv+0x984>
  3eadac:	e28daf8d 	add	sl, sp, #564	; 0x234
  3eadb0:	e595200c 	ldr	r2, [r5, #12]
  3eadb4:	e1a0000a 	mov	r0, sl
  3eadb8:	e08f1001 	add	r1, pc, r1
  3eadbc:	ebfe1912 	bl	37120c <_ZN3glf11GlobalsBaseD1Ev-0x33c>
  3eadc0:	e59f3710 	ldr	r3, [pc, #1808]	; 3eb4d8 <_ZN9WorldPart16LoadGraphicalMapEv+0x988>
  3eadc4:	e3a01000 	mov	r1, #0	; 0x0
  3eadc8:	e3a0002c 	mov	r0, #44	; 0x2c
  3eadcc:	e1a02001 	mov	r2, r1
  3eadd0:	e08f3003 	add	r3, pc, r3
  3eadd4:	e3a0cf7a 	mov	ip, #488	; 0x1e8
  3eadd8:	e58dc000 	str	ip, [sp]
  3eaddc:	ebfe861a 	bl	38c64c <_ZnwjiiPKci>
  3eade0:	e3a0c000 	mov	ip, #0	; 0x0
  3eade4:	e3a03001 	mov	r3, #1	; 0x1
  3eade8:	e1a01007 	mov	r1, r7
  3eadec:	e1a0200c 	mov	r2, ip
  3eadf0:	e58dc000 	str	ip, [sp]
  3eadf4:	e58dc004 	str	ip, [sp, #4]
  3eadf8:	e1a04000 	mov	r4, r0
  3eadfc:	eb0bc2ec 	bl	6db9b4 <_ZN6glitch2io10CZipReaderC1ERKN5boost13intrusive_ptrINS0_9IReadFileEEEbbjb>
  3eae00:	e595301c 	ldr	r3, [r5, #28]
  3eae04:	e1540003 	cmp	r4, r3
  3eae08:	0a000006 	beq	3eae28 <_ZN9WorldPart16LoadGraphicalMapEv+0x2d8>
  3eae0c:	e3530000 	cmp	r3, #0	; 0x0
  3eae10:	0a000003 	beq	3eae24 <_ZN9WorldPart16LoadGraphicalMapEv+0x2d4>
  3eae14:	e1a00003 	mov	r0, r3
  3eae18:	e5933000 	ldr	r3, [r3]
  3eae1c:	e1a0e00f 	mov	lr, pc
  3eae20:	e593f004 	ldr	pc, [r3, #4]
  3eae24:	e585401c 	str	r4, [r5, #28]
  3eae28:	e59f26ac 	ldr	r2, [pc, #1708]	; 3eb4dc <_ZN9WorldPart16LoadGraphicalMapEv+0x98c>
  3eae2c:	e28d10f8 	add	r1, sp, #248	; 0xf8
  3eae30:	e58d1024 	str	r1, [sp, #36]
  3eae34:	e1a01004 	mov	r1, r4
  3eae38:	e5943000 	ldr	r3, [r4]
  3eae3c:	e08f2002 	add	r2, pc, r2
  3eae40:	e59d0024 	ldr	r0, [sp, #36]
  3eae44:	e28d40f0 	add	r4, sp, #240	; 0xf0
  3eae48:	e1a0e00f 	mov	lr, pc
  3eae4c:	e593f00c 	ldr	pc, [r3, #12]
  3eae50:	e595301c 	ldr	r3, [r5, #28]
  3eae54:	e59f2684 	ldr	r2, [pc, #1668]	; 3eb4e0 <_ZN9WorldPart16LoadGraphicalMapEv+0x990>
  3eae58:	e28dc0f4 	add	ip, sp, #244	; 0xf4
  3eae5c:	e1a0000c 	mov	r0, ip
  3eae60:	e1a01003 	mov	r1, r3
  3eae64:	e08f2002 	add	r2, pc, r2
  3eae68:	e5933000 	ldr	r3, [r3]
  3eae6c:	e58dc01c 	str	ip, [sp, #28]
  3eae70:	e28d90ec 	add	r9, sp, #236	; 0xec
  3eae74:	e1a0e00f 	mov	lr, pc
  3eae78:	e593f00c 	ldr	pc, [r3, #12]
  3eae7c:	e595301c 	ldr	r3, [r5, #28]
  3eae80:	e59f265c 	ldr	r2, [pc, #1628]	; 3eb4e4 <_ZN9WorldPart16LoadGraphicalMapEv+0x994>
  3eae84:	e1a00004 	mov	r0, r4
  3eae88:	e1a01003 	mov	r1, r3
  3eae8c:	e28d80e8 	add	r8, sp, #232	; 0xe8
  3eae90:	e08f2002 	add	r2, pc, r2
  3eae94:	e5933000 	ldr	r3, [r3]
  3eae98:	e1a0e00f 	mov	lr, pc
  3eae9c:	e593f00c 	ldr	pc, [r3, #12]
  3eaea0:	e595301c 	ldr	r3, [r5, #28]
  3eaea4:	e59f263c 	ldr	r2, [pc, #1596]	; 3eb4e8 <_ZN9WorldPart16LoadGraphicalMapEv+0x998>
  3eaea8:	e1a00009 	mov	r0, r9
  3eaeac:	e1a01003 	mov	r1, r3
  3eaeb0:	e08f2002 	add	r2, pc, r2
  3eaeb4:	e5933000 	ldr	r3, [r3]
  3eaeb8:	e1a0e00f 	mov	lr, pc
  3eaebc:	e593f00c 	ldr	pc, [r3, #12]
  3eaec0:	e595301c 	ldr	r3, [r5, #28]
  3eaec4:	e28de0e4 	add	lr, sp, #228	; 0xe4
  3eaec8:	e1a0200a 	mov	r2, sl
  3eaecc:	e1a01003 	mov	r1, r3
  3eaed0:	e1a00008 	mov	r0, r8
  3eaed4:	e5933000 	ldr	r3, [r3]
  3eaed8:	e58de034 	str	lr, [sp, #52]
  3eaedc:	e1a0e00f 	mov	lr, pc
  3eaee0:	e593f00c 	ldr	pc, [r3, #12]
  3eaee4:	e595301c 	ldr	r3, [r5, #28]
  3eaee8:	e28d20e0 	add	r2, sp, #224	; 0xe0
  3eaeec:	e58d202c 	str	r2, [sp, #44]
  3eaef0:	e59f25f4 	ldr	r2, [pc, #1524]	; 3eb4ec <_ZN9WorldPart16LoadGraphicalMapEv+0x99c>
  3eaef4:	e1a01003 	mov	r1, r3
  3eaef8:	e59d0034 	ldr	r0, [sp, #52]
  3eaefc:	e08f2002 	add	r2, pc, r2
  3eaf00:	e5933000 	ldr	r3, [r3]
  3eaf04:	e1a0e00f 	mov	lr, pc
  3eaf08:	e593f00c 	ldr	pc, [r3, #12]
  3eaf0c:	e595301c 	ldr	r3, [r5, #28]
  3eaf10:	e59f25d8 	ldr	r2, [pc, #1496]	; 3eb4f0 <_ZN9WorldPart16LoadGraphicalMapEv+0x9a0>
  3eaf14:	e28de0dc 	add	lr, sp, #220	; 0xdc
  3eaf18:	e1a01003 	mov	r1, r3
  3eaf1c:	e58de028 	str	lr, [sp, #40]
  3eaf20:	e59d002c 	ldr	r0, [sp, #44]
  3eaf24:	e08f2002 	add	r2, pc, r2
  3eaf28:	e5933000 	ldr	r3, [r3]
  3eaf2c:	e1a0e00f 	mov	lr, pc
  3eaf30:	e593f00c 	ldr	pc, [r3, #12]
  3eaf34:	e595301c 	ldr	r3, [r5, #28]
  3eaf38:	e59f25b4 	ldr	r2, [pc, #1460]	; 3eb4f4 <_ZN9WorldPart16LoadGraphicalMapEv+0x9a4>
  3eaf3c:	e1a01003 	mov	r1, r3
  3eaf40:	e59d0028 	ldr	r0, [sp, #40]
  3eaf44:	e08f2002 	add	r2, pc, r2
  3eaf48:	e5933000 	ldr	r3, [r3]
  3eaf4c:	e1a0e00f 	mov	lr, pc
  3eaf50:	e593f00c 	ldr	pc, [r3, #12]
  3eaf54:	e59f159c 	ldr	r1, [pc, #1436]	; 3eb4f8 <_ZN9WorldPart16LoadGraphicalMapEv+0x9a8>
  3eaf58:	e3a03001 	mov	r3, #1	; 0x1
  3eaf5c:	e30021f3 	movw	r2, #499	; 0x1f3
  3eaf60:	e08f1001 	add	r1, pc, r1
  3eaf64:	e3a000f0 	mov	r0, #240	; 0xf0
  3eaf68:	ebfe84cf 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3eaf6c:	e59dc01c 	ldr	ip, [sp, #28]
  3eaf70:	e3a03000 	mov	r3, #0	; 0x0
  3eaf74:	e1a01004 	mov	r1, r4
  3eaf78:	e1a0200c 	mov	r2, ip
  3eaf7c:	e1a07000 	mov	r7, r0
  3eaf80:	eb003650 	bl	3f88c8 <_ZN6glitch5scene21CRegularGridStreamingItEC1ERKN5boost13intrusive_ptrINS_2io9IReadFileEEES9_b>
  3eaf84:	e5953028 	ldr	r3, [r5, #40]
  3eaf88:	e1570003 	cmp	r7, r3
  3eaf8c:	0a000006 	beq	3eafac <_ZN9WorldPart16LoadGraphicalMapEv+0x45c>
  3eaf90:	e3530000 	cmp	r3, #0	; 0x0
  3eaf94:	0a000003 	beq	3eafa8 <_ZN9WorldPart16LoadGraphicalMapEv+0x458>
  3eaf98:	e1a00003 	mov	r0, r3
  3eaf9c:	e5933000 	ldr	r3, [r3]
  3eafa0:	e1a0e00f 	mov	lr, pc
  3eafa4:	e593f004 	ldr	pc, [r3, #4]
  3eafa8:	e5857028 	str	r7, [r5, #40]
  3eafac:	e3560000 	cmp	r6, #0	; 0x0
  3eafb0:	e58d60d8 	str	r6, [sp, #216]
  3eafb4:	0a000001 	beq	3eafc0 <_ZN9WorldPart16LoadGraphicalMapEv+0x470>
  3eafb8:	e2860004 	add	r0, r6, #4	; 0x4
  3eafbc:	ebfe797d 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3eafc0:	e59f3534 	ldr	r3, [pc, #1332]	; 3eb4fc <_ZN9WorldPart16LoadGraphicalMapEv+0x9ac>
  3eafc4:	e79b3003 	ldr	r3, [fp, r3]
  3eafc8:	e5930000 	ldr	r0, [r3]
  3eafcc:	e3500000 	cmp	r0, #0	; 0x0
  3eafd0:	e58d00d4 	str	r0, [sp, #212]
  3eafd4:	0a000002 	beq	3eafe4 <_ZN9WorldPart16LoadGraphicalMapEv+0x494>
  3eafd8:	e2800004 	add	r0, r0, #4	; 0x4
  3eafdc:	e3a01001 	mov	r1, #1	; 0x1
  3eafe0:	ebfe6f16 	bl	386c40 <__aeabi_uwrite8+0x610>
  3eafe4:	e59f1514 	ldr	r1, [pc, #1300]	; 3eb500 <_ZN9WorldPart16LoadGraphicalMapEv+0x9b0>
  3eafe8:	e30021f5 	movw	r2, #501	; 0x1f5
  3eafec:	e3a03001 	mov	r3, #1	; 0x1
  3eaff0:	e3a00fb2 	mov	r0, #712	; 0x2c8
  3eaff4:	e08f1001 	add	r1, pc, r1
  3eaff8:	ebfe84ab 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3eaffc:	e59dc038 	ldr	ip, [sp, #56]
  3eb000:	e59d2024 	ldr	r2, [sp, #36]
  3eb004:	e1a03009 	mov	r3, r9
  3eb008:	e28d10d8 	add	r1, sp, #216	; 0xd8
  3eb00c:	e58d8000 	str	r8, [sp]
  3eb010:	e58dc00c 	str	ip, [sp, #12]
  3eb014:	e285c030 	add	ip, r5, #48	; 0x30
  3eb018:	e58dc004 	str	ip, [sp, #4]
  3eb01c:	e3a0cb01 	mov	ip, #1024	; 0x400
  3eb020:	e58dc008 	str	ip, [sp, #8]
  3eb024:	e28dc0d4 	add	ip, sp, #212	; 0xd4
  3eb028:	e58dc010 	str	ip, [sp, #16]
  3eb02c:	e1a04000 	mov	r4, r0
  3eb030:	eb004668 	bl	3fc9d8 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEEC1EN5boost13intrusive_ptrINS_5video12IVideoDriverEEERKNS7_INS_2io9IReadFileEEESF_SF_PNS_7collada15CColladaFactoryEjjNS7_INS8_7IBufferEEE>
  3eb034:	e3540000 	cmp	r4, #0	; 0x0
  3eb038:	0a000002 	beq	3eb048 <_ZN9WorldPart16LoadGraphicalMapEv+0x4f8>
  3eb03c:	e2840004 	add	r0, r4, #4	; 0x4
  3eb040:	e3a01001 	mov	r1, #1	; 0x1
  3eb044:	ebfe6efd 	bl	386c40 <__aeabi_uwrite8+0x610>
  3eb048:	e5950020 	ldr	r0, [r5, #32]
  3eb04c:	e5854020 	str	r4, [r5, #32]
  3eb050:	e3500000 	cmp	r0, #0	; 0x0
  3eb054:	0a000000 	beq	3eb05c <_ZN9WorldPart16LoadGraphicalMapEv+0x50c>
  3eb058:	ebfe795f 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb05c:	e59d00d4 	ldr	r0, [sp, #212]
  3eb060:	e3500000 	cmp	r0, #0	; 0x0
  3eb064:	0a000000 	beq	3eb06c <_ZN9WorldPart16LoadGraphicalMapEv+0x51c>
  3eb068:	ebfe795b 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb06c:	e59d00d8 	ldr	r0, [sp, #216]
  3eb070:	e3500000 	cmp	r0, #0	; 0x0
  3eb074:	0a000000 	beq	3eb07c <_ZN9WorldPart16LoadGraphicalMapEv+0x52c>
  3eb078:	ebfe7957 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb07c:	e5953020 	ldr	r3, [r5, #32]
  3eb080:	e3530000 	cmp	r3, #0	; 0x0
  3eb084:	0a00045a 	beq	3ec1f4 <_ZN9WorldPart16LoadGraphicalMapEv+0x16a4>
  3eb088:	e3560000 	cmp	r6, #0	; 0x0
  3eb08c:	e3a02000 	mov	r2, #0	; 0x0
  3eb090:	e5c322bc 	strb	r2, [r3, #700]
  3eb094:	0a000001 	beq	3eb0a0 <_ZN9WorldPart16LoadGraphicalMapEv+0x550>
  3eb098:	e2860004 	add	r0, r6, #4	; 0x4
  3eb09c:	ebfe7945 	bl	3895b8 <_ZN6glitch21intrusive_ptr_add_refEPKNS_21IReferenceCountedBaseE>
  3eb0a0:	e59f145c 	ldr	r1, [pc, #1116]	; 3eb504 <_ZN9WorldPart16LoadGraphicalMapEv+0x9b4>
  3eb0a4:	e3a02f7f 	mov	r2, #508	; 0x1fc
  3eb0a8:	e3a03001 	mov	r3, #1	; 0x1
  3eb0ac:	e3a00f59 	mov	r0, #356	; 0x164
  3eb0b0:	e08f1001 	add	r1, pc, r1
  3eb0b4:	e3a07000 	mov	r7, #0	; 0x0
  3eb0b8:	ebfe847b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3eb0bc:	eeb78a00 	fconsts	s16, #112
  3eb0c0:	e59fe440 	ldr	lr, [pc, #1088]	; 3eb508 <_ZN9WorldPart16LoadGraphicalMapEv+0x9b8>
  3eb0c4:	e3e02000 	mvn	r2, #0	; 0x0
  3eb0c8:	eddf7af8 	flds	s15, [pc, #992]
  3eb0cc:	e79be00e 	ldr	lr, [fp, lr]
  3eb0d0:	e28ee008 	add	lr, lr, #8	; 0x8
  3eb0d4:	e2803f57 	add	r3, r0, #348	; 0x15c
  3eb0d8:	e1a04000 	mov	r4, r0
  3eb0dc:	e280af47 	add	sl, r0, #284	; 0x11c
  3eb0e0:	e5837004 	str	r7, [r3, #4]
  3eb0e4:	e59f3420 	ldr	r3, [pc, #1056]	; 3eb50c <_ZN9WorldPart16LoadGraphicalMapEv+0x9bc>
  3eb0e8:	e580e15c 	str	lr, [r0, #348]
  3eb0ec:	e79bc003 	ldr	ip, [fp, r3]
  3eb0f0:	e28d3098 	add	r3, sp, #152	; 0x98
  3eb0f4:	e28c1004 	add	r1, ip, #4	; 0x4
  3eb0f8:	e59c8024 	ldr	r8, [ip, #36]
  3eb0fc:	e59ce028 	ldr	lr, [ip, #40]
  3eb100:	e5808000 	str	r8, [r0]
  3eb104:	e518c00c 	ldr	ip, [r8, #-12]
  3eb108:	e780e00c 	str	lr, [r0, ip]
  3eb10c:	edcd7a24 	fsts	s15, [sp, #144]
  3eb110:	edcd7a26 	fsts	s15, [sp, #152]
  3eb114:	edcd7a27 	fsts	s15, [sp, #156]
  3eb118:	edcd7a28 	fsts	s15, [sp, #160]
  3eb11c:	edcd7a22 	fsts	s15, [sp, #136]
  3eb120:	edcd7a23 	fsts	s15, [sp, #140]
  3eb124:	e28dc088 	add	ip, sp, #136	; 0x88
  3eb128:	ed8d8a25 	fsts	s16, [sp, #148]
  3eb12c:	e58dc000 	str	ip, [sp]
  3eb130:	ed8d8a29 	fsts	s16, [sp, #164]
  3eb134:	e28dc0a4 	add	ip, sp, #164	; 0xa4
  3eb138:	ed8d8a2a 	fsts	s16, [sp, #168]
  3eb13c:	e58dc004 	str	ip, [sp, #4]
  3eb140:	ed8d8a2b 	fsts	s16, [sp, #172]
  3eb144:	eb0aafb4 	bl	69701c <_ZN6glitch5scene14IMeshSceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  3eb148:	e59f33c0 	ldr	r3, [pc, #960]	; 3eb510 <_ZN9WorldPart16LoadGraphicalMapEv+0x9c0>
  3eb14c:	ed848a45 	fsts	s16, [r4, #276]
  3eb150:	e5847110 	str	r7, [r4, #272]
  3eb154:	e3a0000b 	mov	r0, #11	; 0xb
  3eb158:	e5847120 	str	r7, [r4, #288]
  3eb15c:	e79b3003 	ldr	r3, [fp, r3]
  3eb160:	e2832f4a 	add	r2, r3, #296	; 0x128
  3eb164:	e283301c 	add	r3, r3, #28	; 0x1c
  3eb168:	e584215c 	str	r2, [r4, #348]
  3eb16c:	e5843000 	str	r3, [r4]
  3eb170:	ebfe794f 	bl	3896b4 <_ZN5boost16unordered_detail10next_primeEj>
  3eb174:	e584712c 	str	r7, [r4, #300]
  3eb178:	e5847128 	str	r7, [r4, #296]
  3eb17c:	e5840124 	str	r0, [r4, #292]
  3eb180:	e1a0000a 	mov	r0, sl
  3eb184:	eb009df7 	bl	412968 <_ZN5boost16unordered_detail27hash_table_data_unique_keysIN6glitch4core10SAllocatorISt4pairIKjNS2_5scene23CStreamedBatchSceneNodeINS7_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS7_25SProactiveMemoryAllocatorEEEE20SBatchVisibilityInfoEELNS2_6memory13E_MEMORY_HINTE0EEEE14create_bucketsEv>
  3eb188:	ed947a49 	flds	s14, [r4, #292]
  3eb18c:	ed946a45 	flds	s12, [r4, #276]
  3eb190:	eeb87b47 	fuitod	d7, s14
  3eb194:	eeb76ac6 	fcvtds	d6, s12
  3eb198:	ee265b07 	fmuld	d5, d6, d7
  3eb19c:	ec510b15 	vmov	r0, r1, d5
  3eb1a0:	ebfe1840 	bl	3712a8 <_ZN3glf11GlobalsBaseD1Ev-0x2a0>
  3eb1a4:	ed9f6bbf 	vldr	d6, [pc, #764]	; 3eb4a8 <_ZN9WorldPart16LoadGraphicalMapEv+0x958>
  3eb1a8:	e5846130 	str	r6, [r4, #304]
  3eb1ac:	ec410b17 	vmov	d7, r0, r1
  3eb1b0:	eeb47bc6 	fcmped	d7, d6
  3eb1b4:	eef1fa10 	fmstat
  3eb1b8:	befc5bc7 	ftouizdlt	s11, d7
  3eb1bc:	a3e03000 	mvnge	r3, #0	; 0x0
  3eb1c0:	be153a90 	fmrslt	r3, s11
  3eb1c4:	e3560000 	cmp	r6, #0	; 0x0
  3eb1c8:	e5843118 	str	r3, [r4, #280]
  3eb1cc:	0a000002 	beq	3eb1dc <_ZN9WorldPart16LoadGraphicalMapEv+0x68c>
  3eb1d0:	e2860004 	add	r0, r6, #4	; 0x4
  3eb1d4:	e3a01001 	mov	r1, #1	; 0x1
  3eb1d8:	ebfe6e98 	bl	386c40 <__aeabi_uwrite8+0x610>
  3eb1dc:	e3a03000 	mov	r3, #0	; 0x0
  3eb1e0:	e3e02000 	mvn	r2, #0	; 0x0
  3eb1e4:	e5c43158 	strb	r3, [r4, #344]
  3eb1e8:	e3a01001 	mov	r1, #1	; 0x1
  3eb1ec:	e584313c 	str	r3, [r4, #316]
  3eb1f0:	e1560003 	cmp	r6, r3
  3eb1f4:	e5842154 	str	r2, [r4, #340]
  3eb1f8:	e2848f53 	add	r8, r4, #332	; 0x14c
  3eb1fc:	e5c41134 	strb	r1, [r4, #308]
  3eb200:	e5842138 	str	r2, [r4, #312]
  3eb204:	e5843140 	str	r3, [r4, #320]
  3eb208:	e5843144 	str	r3, [r4, #324]
  3eb20c:	e5843148 	str	r3, [r4, #328]
  3eb210:	e584314c 	str	r3, [r4, #332]
  3eb214:	e5953020 	ldr	r3, [r5, #32]
  3eb218:	e5843108 	str	r3, [r4, #264]
  3eb21c:	0a0003fe 	beq	3ec21c <_ZN9WorldPart16LoadGraphicalMapEv+0x16cc>
  3eb220:	e3a03001 	mov	r3, #1	; 0x1
  3eb224:	e28d70bc 	add	r7, sp, #188	; 0xbc
  3eb228:	e596c000 	ldr	ip, [r6]
  3eb22c:	e1a02003 	mov	r2, r3
  3eb230:	e3a01000 	mov	r1, #0	; 0x0
  3eb234:	e98d000a 	stmib	sp, {r1, r3}
  3eb238:	e3a03004 	mov	r3, #4	; 0x4
  3eb23c:	e58d1000 	str	r1, [sp]
  3eb240:	e1a00007 	mov	r0, r7
  3eb244:	e1a01006 	mov	r1, r6
  3eb248:	e1a0e00f 	mov	lr, pc
  3eb24c:	e59cf058 	ldr	pc, [ip, #88]
  3eb250:	e1a00008 	mov	r0, r8
  3eb254:	e1a01007 	mov	r1, r7
  3eb258:	eb0025ae 	bl	3f4918 <_ZN5boost13intrusive_ptrIN6glitch5video7IBufferEEaSERKS4_>
  3eb25c:	e59d00bc 	ldr	r0, [sp, #188]
  3eb260:	e3500000 	cmp	r0, #0	; 0x0
  3eb264:	0a000000 	beq	3eb26c <_ZN9WorldPart16LoadGraphicalMapEv+0x71c>
  3eb268:	ebfe78db 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb26c:	e5943000 	ldr	r3, [r4]
  3eb270:	e3a02002 	mov	r2, #2	; 0x2
  3eb274:	e5842150 	str	r2, [r4, #336]
  3eb278:	e3a01001 	mov	r1, #1	; 0x1
  3eb27c:	e513000c 	ldr	r0, [r3, #-12]
  3eb280:	e2800004 	add	r0, r0, #4	; 0x4
  3eb284:	e0840000 	add	r0, r4, r0
  3eb288:	ebfe6e6c 	bl	386c40 <__aeabi_uwrite8+0x610>
  3eb28c:	e5953024 	ldr	r3, [r5, #36]
  3eb290:	e5854024 	str	r4, [r5, #36]
  3eb294:	e3530000 	cmp	r3, #0	; 0x0
  3eb298:	0a000003 	beq	3eb2ac <_ZN9WorldPart16LoadGraphicalMapEv+0x75c>
  3eb29c:	e5932000 	ldr	r2, [r3]
  3eb2a0:	e512000c 	ldr	r0, [r2, #-12]
  3eb2a4:	e0830000 	add	r0, r3, r0
  3eb2a8:	ebfe78cb 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb2ac:	e1a00006 	mov	r0, r6
  3eb2b0:	ebfe78c9 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb2b4:	e5953020 	ldr	r3, [r5, #32]
  3eb2b8:	e3530000 	cmp	r3, #0	; 0x0
  3eb2bc:	0a0003df 	beq	3ec240 <_ZN9WorldPart16LoadGraphicalMapEv+0x16f0>
  3eb2c0:	e583500c 	str	r5, [r3, #12]
  3eb2c4:	e5953020 	ldr	r3, [r5, #32]
  3eb2c8:	e3530000 	cmp	r3, #0	; 0x0
  3eb2cc:	0a0003e5 	beq	3ec268 <_ZN9WorldPart16LoadGraphicalMapEv+0x1718>
  3eb2d0:	e2852040 	add	r2, r5, #64	; 0x40
  3eb2d4:	e58320c8 	str	r2, [r3, #200]
  3eb2d8:	e5953020 	ldr	r3, [r5, #32]
  3eb2dc:	e3530000 	cmp	r3, #0	; 0x0
  3eb2e0:	0a0003ea 	beq	3ec290 <_ZN9WorldPart16LoadGraphicalMapEv+0x1740>
  3eb2e4:	e59d1020 	ldr	r1, [sp, #32]
  3eb2e8:	e285204c 	add	r2, r5, #76	; 0x4c
  3eb2ec:	e58320cc 	str	r2, [r3, #204]
  3eb2f0:	e5950028 	ldr	r0, [r5, #40]
  3eb2f4:	e79b4001 	ldr	r4, [fp, r1]
  3eb2f8:	e5943000 	ldr	r3, [r4]
  3eb2fc:	edd37a35 	flds	s15, [r3, #212]
  3eb300:	eef87ae7 	fsitos	s15, s15
  3eb304:	ee171a90 	fmrs	r1, s15
  3eb308:	eb003db9 	bl	3fa9f4 <_ZN6glitch5scene21CRegularGridStreamingItE12setRadiusAddEf>
  3eb30c:	e5943000 	ldr	r3, [r4]
  3eb310:	edd37a39 	flds	s15, [r3, #228]
  3eb314:	eef87ae7 	fsitos	s15, s15
  3eb318:	e5950028 	ldr	r0, [r5, #40]
  3eb31c:	ee171a90 	fmrs	r1, s15
  3eb320:	eb003db5 	bl	3fa9fc <_ZN6glitch5scene21CRegularGridStreamingItE13setRadiusSafeEf>
  3eb324:	e5950028 	ldr	r0, [r5, #40]
  3eb328:	e5951020 	ldr	r1, [r5, #32]
  3eb32c:	e5903000 	ldr	r3, [r0]
  3eb330:	e3510000 	cmp	r1, #0	; 0x0
  3eb334:	12811008 	addne	r1, r1, #8	; 0x8
  3eb338:	e5933008 	ldr	r3, [r3, #8]
  3eb33c:	e12fff33 	blx	r3
  3eb340:	e5950020 	ldr	r0, [r5, #32]
  3eb344:	e3500000 	cmp	r0, #0	; 0x0
  3eb348:	0a0003da 	beq	3ec2b8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1768>
  3eb34c:	e5951028 	ldr	r1, [r5, #40]
  3eb350:	eb004937 	bl	3fd834 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE16addStreamingAlgoEPNS0_14IStreamingAlgoE>
  3eb354:	e5953020 	ldr	r3, [r5, #32]
  3eb358:	e3530000 	cmp	r3, #0	; 0x0
  3eb35c:	0a0003df 	beq	3ec2e0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1790>
  3eb360:	e5952028 	ldr	r2, [r5, #40]
  3eb364:	e3520000 	cmp	r2, #0	; 0x0
  3eb368:	12822004 	addne	r2, r2, #4	; 0x4
  3eb36c:	e58320d8 	str	r2, [r3, #216]
  3eb370:	e59d30e0 	ldr	r3, [sp, #224]
  3eb374:	e3530000 	cmp	r3, #0	; 0x0
  3eb378:	0a00016c 	beq	3eb930 <_ZN9WorldPart16LoadGraphicalMapEv+0xde0>
  3eb37c:	e1a00003 	mov	r0, r3
  3eb380:	e5933000 	ldr	r3, [r3]
  3eb384:	e1a0e00f 	mov	lr, pc
  3eb388:	e593f020 	ldr	pc, [r3, #32]
  3eb38c:	e3500000 	cmp	r0, #0	; 0x0
  3eb390:	da000166 	ble	3eb930 <_ZN9WorldPart16LoadGraphicalMapEv+0xde0>
  3eb394:	ebfe9883 	bl	3915a8 <_Z9GetDevicev>
  3eb398:	e59f1174 	ldr	r1, [pc, #372]	; 3eb514 <_ZN9WorldPart16LoadGraphicalMapEv+0x9c4>
  3eb39c:	e3a02f83 	mov	r2, #524	; 0x20c
  3eb3a0:	e3a03001 	mov	r3, #1	; 0x1
  3eb3a4:	e08f1001 	add	r1, pc, r1
  3eb3a8:	e5906018 	ldr	r6, [r0, #24]
  3eb3ac:	e3a00c01 	mov	r0, #256	; 0x100
  3eb3b0:	ebfe83bd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3eb3b4:	e59d3028 	ldr	r3, [sp, #40]
  3eb3b8:	e59d102c 	ldr	r1, [sp, #44]
  3eb3bc:	e59d2034 	ldr	r2, [sp, #52]
  3eb3c0:	e58d6000 	str	r6, [sp]
  3eb3c4:	e1a04000 	mov	r4, r0
  3eb3c8:	eb006110 	bl	403810 <_ZN6glitch5scene13CLODStreamingINS0_18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEEES3_S3_28GroupExtraDataHandlingPolicy26LodExtraDataHandlingPolicyEC1ERKN5boost13intrusive_ptrINS_2io9IReadFileEEESG_SG_PNS0_13CSceneManagerE>
  3eb3cc:	e595302c 	ldr	r3, [r5, #44]
  3eb3d0:	e1540003 	cmp	r4, r3
  3eb3d4:	0a000006 	beq	3eb3f4 <_ZN9WorldPart16LoadGraphicalMapEv+0x8a4>
  3eb3d8:	e3530000 	cmp	r3, #0	; 0x0
  3eb3dc:	0a000003 	beq	3eb3f0 <_ZN9WorldPart16LoadGraphicalMapEv+0x8a0>
  3eb3e0:	e1a00003 	mov	r0, r3
  3eb3e4:	e5933000 	ldr	r3, [r3]
  3eb3e8:	e1a0e00f 	mov	lr, pc
  3eb3ec:	e593f004 	ldr	pc, [r3, #4]
  3eb3f0:	e585402c 	str	r4, [r5, #44]
  3eb3f4:	e1a06005 	mov	r6, r5
  3eb3f8:	e5b63020 	ldr	r3, [r6, #32]!
  3eb3fc:	e1a00006 	mov	r0, r6
  3eb400:	e584305c 	str	r3, [r4, #92]
  3eb404:	eb0060a9 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3eb408:	e595102c 	ldr	r1, [r5, #44]
  3eb40c:	eb004908 	bl	3fd834 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE16addStreamingAlgoEPNS0_14IStreamingAlgoE>
  3eb410:	e1a00006 	mov	r0, r6
  3eb414:	eb0060a5 	bl	4036b0 <_ZNK5boost13intrusive_ptrIN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS2_25SProactiveMemoryAllocatorEEEEptEv>
  3eb418:	e595102c 	ldr	r1, [r5, #44]
  3eb41c:	e3510000 	cmp	r1, #0	; 0x0
  3eb420:	12811004 	addne	r1, r1, #4	; 0x4
  3eb424:	eb00490d 	bl	3fd860 <_ZN6glitch5scene18CStreamedBatchMeshI14SSegmentExtPtr23ExtraDataHandlingPolicyNS0_25SProactiveMemoryAllocatorEE25registerStreamingCallbackEPNS0_18IStreamingCallbackE>
  3eb428:	e595302c 	ldr	r3, [r5, #44]
  3eb42c:	e5835070 	str	r5, [r3, #112]
  3eb430:	e595302c 	ldr	r3, [r5, #44]
  3eb434:	e3530000 	cmp	r3, #0	; 0x0
  3eb438:	0a00013c 	beq	3eb930 <_ZN9WorldPart16LoadGraphicalMapEv+0xde0>
  3eb43c:	e5932024 	ldr	r2, [r3, #36]
  3eb440:	e5933020 	ldr	r3, [r3, #32]
  3eb444:	e0632002 	rsb	r2, r3, r2
  3eb448:	e1b02122 	lsrs	r2, r2, #2
  3eb44c:	0a000137 	beq	3eb930 <_ZN9WorldPart16LoadGraphicalMapEv+0xde0>
  3eb450:	e28d2060 	add	r2, sp, #96	; 0x60
  3eb454:	e58d2020 	str	r2, [sp, #32]
  3eb458:	e59f20b8 	ldr	r2, [pc, #184]	; 3eb518 <_ZN9WorldPart16LoadGraphicalMapEv+0x9c8>
  3eb45c:	e3a01000 	mov	r1, #0	; 0x0
  3eb460:	e28def49 	add	lr, sp, #292	; 0x124
  3eb464:	e58db038 	str	fp, [sp, #56]
  3eb468:	e58de048 	str	lr, [sp, #72]
  3eb46c:	e28de0b0 	add	lr, sp, #176	; 0xb0
  3eb470:	e79b2002 	ldr	r2, [fp, r2]
  3eb474:	e28dc0b8 	add	ip, sp, #184	; 0xb8
  3eb478:	e58de040 	str	lr, [sp, #64]
  3eb47c:	ed9f8a0c 	flds	s16, [pc, #48]
  3eb480:	e59de020 	ldr	lr, [sp, #32]
  3eb484:	e58d202c 	str	r2, [sp, #44]
  3eb488:	e59f21e0 	ldr	r2, [pc, #480]	; 3eb670 <_ZN9WorldPart16LoadGraphicalMapEv+0xb20>
  3eb48c:	e24ee004 	sub	lr, lr, #4	; 0x4
  3eb490:	e58dc024 	str	ip, [sp, #36]
  3eb494:	e28dc0b4 	add	ip, sp, #180	; 0xb4
  3eb498:	e58de054 	str	lr, [sp, #84]
  3eb49c:	e79b2002 	ldr	r2, [fp, r2]
  3eb4a0:	e1a0b001 	mov	fp, r1
  3eb4a4:	ea000072 	b	3eb674 <_ZN9WorldPart16LoadGraphicalMapEv+0xb24>
  3eb4a8:	ffe00000 	.word	0xffe00000
  3eb4ac:	41efffff 	.word	0x41efffff
  3eb4b0:	00000000 	.word	0x00000000
  3eb4b4:	42c80000 	.word	0x42c80000
  3eb4b8:	00a9a940 	.word	0x00a9a940
  3eb4bc:	00004038 	.word	0x00004038
  3eb4c0:	00001c80 	.word	0x00001c80
  3eb4c4:	009436e8 	.word	0x009436e8
  3eb4c8:	000019f8 	.word	0x000019f8
  3eb4cc:	009aaf34 	.word	0x009aaf34
  3eb4d0:	000047e0 	.word	0x000047e0
  3eb4d4:	00943594 	.word	0x00943594
  3eb4d8:	00943590 	.word	0x00943590
  3eb4dc:	0094356c 	.word	0x0094356c
  3eb4e0:	00943554 	.word	0x00943554
  3eb4e4:	00943538 	.word	0x00943538
  3eb4e8:	00943528 	.word	0x00943528
  3eb4ec:	009434ec 	.word	0x009434ec
  3eb4f0:	009434d4 	.word	0x009434d4
  3eb4f4:	009434c8 	.word	0x009434c8
  3eb4f8:	00943400 	.word	0x00943400
  3eb4fc:	000027cc 	.word	0x000027cc
  3eb500:	0094336c 	.word	0x0094336c
  3eb504:	009432b0 	.word	0x009432b0
  3eb508:	00002b58 	.word	0x00002b58
  3eb50c:	00000d80 	.word	0x00000d80
  3eb510:	00004288 	.word	0x00004288
  3eb514:	00942fbc 	.word	0x00942fbc
  3eb518:	00004b4c 	.word	0x00004b4c
  3eb51c:	0094a770 	.word	0x0094a770
  3eb520:	00003600 	.word	0x00003600
  3eb524:	0093e458 	.word	0x0093e458
  3eb528:	00946d94 	.word	0x00946d94
  3eb52c:	00947268 	.word	0x00947268
  3eb530:	0093e474 	.word	0x0093e474
  3eb534:	0093e42c 	.word	0x0093e42c
  3eb538:	0094299c 	.word	0x0094299c
  3eb53c:	00942990 	.word	0x00942990
  3eb540:	000030a4 	.word	0x000030a4
  3eb544:	00942814 	.word	0x00942814
  3eb548:	0093e048 	.word	0x0093e048
  3eb54c:	009430b0 	.word	0x009430b0
  3eb550:	0093e07c 	.word	0x0093e07c
  3eb554:	0093df98 	.word	0x0093df98
  3eb558:	0094377c 	.word	0x0094377c
  3eb55c:	0093dfcc 	.word	0x0093dfcc
  3eb560:	0093dfa8 	.word	0x0093dfa8
  3eb564:	0093df40 	.word	0x0093df40
  3eb568:	00943114 	.word	0x00943114
  3eb56c:	0093df74 	.word	0x0093df74
  3eb570:	0093df18 	.word	0x0093df18
  3eb574:	009436fc 	.word	0x009436fc
  3eb578:	0093df4c 	.word	0x0093df4c
  3eb57c:	0093def0 	.word	0x0093def0
  3eb580:	00943680 	.word	0x00943680
  3eb584:	0093df20 	.word	0x0093df20
  3eb588:	0093de88 	.word	0x0093de88
  3eb58c:	0094366c 	.word	0x0094366c
  3eb590:	0093debc 	.word	0x0093debc
  3eb594:	0093de60 	.word	0x0093de60
  3eb598:	009435f0 	.word	0x009435f0
  3eb59c:	0093de94 	.word	0x0093de94
  3eb5a0:	0093de38 	.word	0x0093de38
  3eb5a4:	0094361c 	.word	0x0094361c
  3eb5a8:	0093de6c 	.word	0x0093de6c
  3eb5ac:	0093de10 	.word	0x0093de10
  3eb5b0:	009435a0 	.word	0x009435a0
  3eb5b4:	0093de40 	.word	0x0093de40
  3eb5b8:	0094246c 	.word	0x0094246c
  3eb5bc:	00942460 	.word	0x00942460
  3eb5c0:	00942454 	.word	0x00942454
  3eb5c4:	00942444 	.word	0x00942444
  3eb5c8:	0093dd3c 	.word	0x0093dd3c
  3eb5cc:	00946b58 	.word	0x00946b58
  3eb5d0:	0093dd70 	.word	0x0093dd70
  3eb5d4:	0094221c 	.word	0x0094221c
  3eb5d8:	0093dc50 	.word	0x0093dc50
  3eb5dc:	009433e0 	.word	0x009433e0
  3eb5e0:	0093dc84 	.word	0x0093dc84
  3eb5e4:	0094218c 	.word	0x0094218c
  3eb5e8:	0093dc08 	.word	0x0093dc08
  3eb5ec:	00943398 	.word	0x00943398
  3eb5f0:	0093dc3c 	.word	0x0093dc3c
  3eb5f4:	0093dbe0 	.word	0x0093dbe0
  3eb5f8:	009433c4 	.word	0x009433c4
  3eb5fc:	0093dc14 	.word	0x0093dc14
  3eb600:	0093dbb8 	.word	0x0093dbb8
  3eb604:	00943348 	.word	0x00943348
  3eb608:	0093dbec 	.word	0x0093dbec
  3eb60c:	0093db90 	.word	0x0093db90
  3eb610:	009469ac 	.word	0x009469ac
  3eb614:	0093dbc4 	.word	0x0093dbc4
  3eb618:	0093db68 	.word	0x0093db68
  3eb61c:	00943e20 	.word	0x00943e20
  3eb620:	0093db9c 	.word	0x0093db9c
  3eb624:	0093db44 	.word	0x0093db44
  3eb628:	00946960 	.word	0x00946960
  3eb62c:	0093db78 	.word	0x0093db78
  3eb630:	0093db1c 	.word	0x0093db1c
  3eb634:	00946938 	.word	0x00946938
  3eb638:	0093db50 	.word	0x0093db50
  3eb63c:	0093daf4 	.word	0x0093daf4
  3eb640:	00946910 	.word	0x00946910
  3eb644:	0093db28 	.word	0x0093db28
  3eb648:	0093dacc 	.word	0x0093dacc
  3eb64c:	009468e8 	.word	0x009468e8
  3eb650:	0093db00 	.word	0x0093db00
  3eb654:	0093daa4 	.word	0x0093daa4
  3eb658:	009468c0 	.word	0x009468c0
  3eb65c:	0093dad8 	.word	0x0093dad8
  3eb660:	0093da7c 	.word	0x0093da7c
  3eb664:	009469e8 	.word	0x009469e8
  3eb668:	0093dab0 	.word	0x0093dab0
  3eb66c:	00942004 	.word	0x00942004
  3eb670:	000041b8 	.word	0x000041b8
  3eb674:	e58dc044 	str	ip, [sp, #68]
  3eb678:	e28dcf42 	add	ip, sp, #264	; 0x108
  3eb67c:	e58d5034 	str	r5, [sp, #52]
  3eb680:	e58d203c 	str	r2, [sp, #60]
  3eb684:	e51f2170 	ldr	r2, [pc, #-368]	; 3eb51c <_ZN9WorldPart16LoadGraphicalMapEv+0x9cc>
  3eb688:	e58dc058 	str	ip, [sp, #88]
  3eb68c:	e08f2002 	add	r2, pc, r2
  3eb690:	e58d2028 	str	r2, [sp, #40]
  3eb694:	e51f217c 	ldr	r2, [pc, #-380]	; 3eb520 <_ZN9WorldPart16LoadGraphicalMapEv+0x9d0>
  3eb698:	e58d2050 	str	r2, [sp, #80]
  3eb69c:	e28d2f4a 	add	r2, sp, #296	; 0x128
  3eb6a0:	e58d204c 	str	r2, [sp, #76]
  3eb6a4:	e28d2f41 	add	r2, sp, #260	; 0x104
  3eb6a8:	e58d205c 	str	r2, [sp, #92]
  3eb6ac:	e793910b 	ldr	r9, [r3, fp, lsl #2]
  3eb6b0:	e3590000 	cmp	r9, #0	; 0x0
  3eb6b4:	0a000004 	beq	3eb6cc <_ZN9WorldPart16LoadGraphicalMapEv+0xb7c>
  3eb6b8:	e2890004 	add	r0, r9, #4	; 0x4
  3eb6bc:	e3a01001 	mov	r1, #1	; 0x1
  3eb6c0:	ebfe6d5e 	bl	386c40 <__aeabi_uwrite8+0x610>
  3eb6c4:	e1a00009 	mov	r0, r9
  3eb6c8:	ebfe77c3 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb6cc:	e5993000 	ldr	r3, [r9]
  3eb6d0:	e1a00009 	mov	r0, r9
  3eb6d4:	e1a0e00f 	mov	lr, pc
  3eb6d8:	e593f01c 	ldr	pc, [r3, #28]
  3eb6dc:	e59d2048 	ldr	r2, [sp, #72]
  3eb6e0:	e1a01000 	mov	r1, r0
  3eb6e4:	e59d0024 	ldr	r0, [sp, #36]
  3eb6e8:	eb220c8b 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  3eb6ec:	e3a02000 	mov	r2, #0	; 0x0
  3eb6f0:	e3a01023 	mov	r1, #35	; 0x23
  3eb6f4:	e59d0024 	ldr	r0, [sp, #36]
  3eb6f8:	eb220ac6 	bl	c6e218 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x360dc>
  3eb6fc:	e59d1024 	ldr	r1, [sp, #36]
  3eb700:	e3a02000 	mov	r2, #0	; 0x0
  3eb704:	e1a03000 	mov	r3, r0
  3eb708:	e59d0044 	ldr	r0, [sp, #68]
  3eb70c:	eb220d19 	bl	c6eb78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36a3c>
  3eb710:	e59d0040 	ldr	r0, [sp, #64]
  3eb714:	e59d10b4 	ldr	r1, [sp, #180]
  3eb718:	e59d204c 	ldr	r2, [sp, #76]
  3eb71c:	eb002649 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3eb720:	e59d40b4 	ldr	r4, [sp, #180]
  3eb724:	e59d302c 	ldr	r3, [sp, #44]
  3eb728:	e244400c 	sub	r4, r4, #12	; 0xc
  3eb72c:	e1540003 	cmp	r4, r3
  3eb730:	1a00031a 	bne	3ec3a0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1850>
  3eb734:	e59de038 	ldr	lr, [sp, #56]
  3eb738:	e59dc050 	ldr	ip, [sp, #80]
  3eb73c:	e59d80b0 	ldr	r8, [sp, #176]
  3eb740:	e79e300c 	ldr	r3, [lr, ip]
  3eb744:	e248700c 	sub	r7, r8, #12	; 0xc
  3eb748:	e59340b4 	ldr	r4, [r3, #180]
  3eb74c:	e593a0b8 	ldr	sl, [r3, #184]
  3eb750:	e15a0004 	cmp	sl, r4
  3eb754:	0a000063 	beq	3eb8e8 <_ZN9WorldPart16LoadGraphicalMapEv+0xd98>
  3eb758:	e5943010 	ldr	r3, [r4, #16]
  3eb75c:	e1a01008 	mov	r1, r8
  3eb760:	e5975000 	ldr	r5, [r7]
  3eb764:	e1a00003 	mov	r0, r3
  3eb768:	e513600c 	ldr	r6, [r3, #-12]
  3eb76c:	e1550006 	cmp	r5, r6
  3eb770:	31a02005 	movcc	r2, r5
  3eb774:	21a02006 	movcs	r2, r6
  3eb778:	ebfe1565 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  3eb77c:	e3500000 	cmp	r0, #0	; 0x0
  3eb780:	1a000001 	bne	3eb78c <_ZN9WorldPart16LoadGraphicalMapEv+0xc3c>
  3eb784:	e1560005 	cmp	r6, r5
  3eb788:	0a00002f 	beq	3eb84c <_ZN9WorldPart16LoadGraphicalMapEv+0xcfc>
  3eb78c:	e2844060 	add	r4, r4, #96	; 0x60
  3eb790:	eaffffee 	b	3eb750 <_ZN9WorldPart16LoadGraphicalMapEv+0xc00>
  3eb794:	e59d00dc 	ldr	r0, [sp, #220]
  3eb798:	e3500000 	cmp	r0, #0	; 0x0
  3eb79c:	0a000000 	beq	3eb7a4 <_ZN9WorldPart16LoadGraphicalMapEv+0xc54>
  3eb7a0:	ebfe778d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb7a4:	e59d00e0 	ldr	r0, [sp, #224]
  3eb7a8:	e3500000 	cmp	r0, #0	; 0x0
  3eb7ac:	0a000000 	beq	3eb7b4 <_ZN9WorldPart16LoadGraphicalMapEv+0xc64>
  3eb7b0:	ebfe7789 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb7b4:	e59d00e4 	ldr	r0, [sp, #228]
  3eb7b8:	e3500000 	cmp	r0, #0	; 0x0
  3eb7bc:	0a000000 	beq	3eb7c4 <_ZN9WorldPart16LoadGraphicalMapEv+0xc74>
  3eb7c0:	ebfe7785 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb7c4:	e59d00e8 	ldr	r0, [sp, #232]
  3eb7c8:	e3500000 	cmp	r0, #0	; 0x0
  3eb7cc:	0a000000 	beq	3eb7d4 <_ZN9WorldPart16LoadGraphicalMapEv+0xc84>
  3eb7d0:	ebfe7781 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb7d4:	e59d00ec 	ldr	r0, [sp, #236]
  3eb7d8:	e3500000 	cmp	r0, #0	; 0x0
  3eb7dc:	0a000000 	beq	3eb7e4 <_ZN9WorldPart16LoadGraphicalMapEv+0xc94>
  3eb7e0:	ebfe777d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb7e4:	e59d00f0 	ldr	r0, [sp, #240]
  3eb7e8:	e3500000 	cmp	r0, #0	; 0x0
  3eb7ec:	0a000000 	beq	3eb7f4 <_ZN9WorldPart16LoadGraphicalMapEv+0xca4>
  3eb7f0:	ebfe7779 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb7f4:	e59d00f4 	ldr	r0, [sp, #244]
  3eb7f8:	e3500000 	cmp	r0, #0	; 0x0
  3eb7fc:	0a000000 	beq	3eb804 <_ZN9WorldPart16LoadGraphicalMapEv+0xcb4>
  3eb800:	ebfe7775 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb804:	e59d00f8 	ldr	r0, [sp, #248]
  3eb808:	e3500000 	cmp	r0, #0	; 0x0
  3eb80c:	0a000000 	beq	3eb814 <_ZN9WorldPart16LoadGraphicalMapEv+0xcc4>
  3eb810:	ebfe7771 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb814:	e59d00fc 	ldr	r0, [sp, #252]
  3eb818:	e3500000 	cmp	r0, #0	; 0x0
  3eb81c:	0a000000 	beq	3eb824 <_ZN9WorldPart16LoadGraphicalMapEv+0xcd4>
  3eb820:	ebfe776d 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  3eb824:	e59d2030 	ldr	r2, [sp, #48]
  3eb828:	e79b3002 	ldr	r3, [fp, r2]
  3eb82c:	e59d2434 	ldr	r2, [sp, #1076]
  3eb830:	e5933000 	ldr	r3, [r3]
  3eb834:	e1520003 	cmp	r2, r3
  3eb838:	1a0002ce 	bne	3ec378 <_ZN9WorldPart16LoadGraphicalMapEv+0x1828>
  3eb83c:	e28dd03c 	add	sp, sp, #60	; 0x3c
  3eb840:	e28ddb01 	add	sp, sp, #1024	; 0x400
  3eb844:	ecbd8b02 	vldmia	sp!, {d8}
  3eb848:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3eb84c:	e59d5028 	ldr	r5, [sp, #40]
  3eb850:	e1a0c000 	mov	ip, r0
  3eb854:	e594e014 	ldr	lr, [r4, #20]
  3eb858:	e5946018 	ldr	r6, [r4, #24]
  3eb85c:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  3eb860:	e06e6006 	rsb	r6, lr, r6
  3eb864:	e59de020 	ldr	lr, [sp, #32]
  3eb868:	e1a06146 	asr	r6, r6, #2
  3eb86c:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3eb870:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  3eb874:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
  3eb878:	e8950003 	ldm	r5, {r0, r1}
  3eb87c:	e88e0003 	stm	lr, {r0, r1}
  3eb880:	e994000c 	ldmib	r4, {r2, r3}
  3eb884:	e0623003 	rsb	r3, r2, r3
  3eb888:	e1b03123 	lsrs	r3, r3, #2
  3eb88c:	0a00000c 	beq	3eb8c4 <_ZN9WorldPart16LoadGraphicalMapEv+0xd74>
  3eb890:	e59d1054 	ldr	r1, [sp, #84]
  3eb894:	e1a0300c 	mov	r3, ip
  3eb898:	e082c10c 	add	ip, r2, ip, lsl #2
  3eb89c:	eddc7a00 	flds	s15, [ip]
  3eb8a0:	ee172a90 	fmrs	r2, s15
  3eb8a4:	e5a12004 	str	r2, [r1, #4]!
  3eb8a8:	e5942004 	ldr	r2, [r4, #4]
  3eb8ac:	e2833001 	add	r3, r3, #1	; 0x1
  3eb8b0:	e5940008 	ldr	r0, [r4, #8]
  3eb8b4:	e1a0c003 	mov	ip, r3
  3eb8b8:	e0620000 	rsb	r0, r2, r0
  3eb8bc:	e1530140 	cmp	r3, r0, asr #2
  3eb8c0:	3afffff4 	bcc	3eb898 <_ZN9WorldPart16LoadGraphicalMapEv+0xd48>
  3eb8c4:	e5942020 	ldr	r2, [r4, #32]
  3eb8c8:	e1a00009 	mov	r0, r9
  3eb8cc:	e5941014 	ldr	r1, [r4, #20]
  3eb8d0:	ed8d8a01 	fsts	s16, [sp, #4]
  3eb8d4:	e59d3020 	ldr	r3, [sp, #32]
  3eb8d8:	e58d6000 	str	r6, [sp]
  3eb8dc:	eb0b65ba 	bl	6c4fcc <_ZN6glitch5scene23CRangedBasedLODSelector9setRangesEPKfS3_S3_jf>
  3eb8e0:	e59d70b0 	ldr	r7, [sp, #176]
  3eb8e4:	e247700c 	sub	r7, r7, #12	; 0xc
  3eb8e8:	e59d303c 	ldr	r3, [sp, #60]
  3eb8ec:	e1570003 	cmp	r7, r3
  3eb8f0:	1a0002bc 	bne	3ec3e8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1898>
  3eb8f4:	e59d40b8 	ldr	r4, [sp, #184]
  3eb8f8:	e59dc02c 	ldr	ip, [sp, #44]
  3eb8fc:	e244400c 	sub	r4, r4, #12	; 0xc
  3eb900:	e154000c 	cmp	r4, ip
  3eb904:	1a0002ae 	bne	3ec3c4 <_ZN9WorldPart16LoadGraphicalMapEv+0x1874>
  3eb908:	e59de034 	ldr	lr, [sp, #52]
  3eb90c:	e28bb001 	add	fp, fp, #1	; 0x1
  3eb910:	e59e302c 	ldr	r3, [lr, #44]
  3eb914:	e5932024 	ldr	r2, [r3, #36]
  3eb918:	e5933020 	ldr	r3, [r3, #32]
  3eb91c:	e0632002 	rsb	r2, r3, r2
  3eb920:	e15b0142 	cmp	fp, r2, asr #2
  3eb924:	3affff60 	bcc	3eb6ac <_ZN9WorldPart16LoadGraphicalMapEv+0xb5c>
  3eb928:	e59db038 	ldr	fp, [sp, #56]
  3eb92c:	e1a0500e 	mov	r5, lr
  3eb930:	e51f3414 	ldr	r3, [pc, #-1044]	; 3eb524 <_ZN9WorldPart16LoadGraphicalMapEv+0x9d4>
  3eb934:	e3a06000 	mov	r6, #0	; 0x0
  3eb938:	e51f1418 	ldr	r1, [pc, #-1048]	; 3eb528 <_ZN9WorldPart16LoadGraphicalMapEv+0x9d8>
  3eb93c:	e08f3003 	add	r3, pc, r3
  3eb940:	e58d302c 	str	r3, [sp, #44]
  3eb944:	e51f3420 	ldr	r3, [pc, #-1056]	; 3eb52c <_ZN9WorldPart16LoadGraphicalMapEv+0x9dc>
  3eb948:	e58d1040 	str	r1, [sp, #64]
  3eb94c:	e08f3003 	add	r3, pc, r3
  3eb950:	e58d3034 	str	r3, [sp, #52]
  3eb954:	e51f342c 	ldr	r3, [pc, #-1068]	; 3eb530 <_ZN9WorldPart16LoadGraphicalMapEv+0x9e0>
  3eb958:	e58db020 	str	fp, [sp, #32]
  3eb95c:	e08f3003 	add	r3, pc, r3
  3eb960:	e58d3038 	str	r3, [sp, #56]
  3eb964:	e51f3438 	ldr	r3, [pc, #-1080]	; 3eb534 <_ZN9WorldPart16LoadGraphicalMapEv+0x9e4>
  3eb968:	e08f3003 	add	r3, pc, r3
  3eb96c:	e58d303c 	str	r3, [sp, #60]
  3eb970:	e5953020 	ldr	r3, [r5, #32]
  3eb974:	e3530000 	cmp	r3, #0	; 0x0
  3eb978:	0a0000d6 	beq	3ebcd8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1188>
  3eb97c:	e1a00003 	mov	r0, r3
  3eb980:	e5933000 	ldr	r3, [r3]
  3eb984:	e1a0e00f 	mov	lr, pc
  3eb988:	e593f010 	ldr	pc, [r3, #16]
  3eb98c:	e1500006 	cmp	r0, r6
  3eb990:	9a0000dc 	bls	3ebd08 <_ZN9WorldPart16LoadGraphicalMapEv+0x11b8>
  3eb994:	e5953020 	ldr	r3, [r5, #32]
  3eb998:	e3530000 	cmp	r3, #0	; 0x0
  3eb99c:	0a00011c 	beq	3ebe14 <_ZN9WorldPart16LoadGraphicalMapEv+0x12c4>
  3eb9a0:	e1a01003 	mov	r1, r3
  3eb9a4:	e28d00d0 	add	r0, sp, #208	; 0xd0
  3eb9a8:	e5933000 	ldr	r3, [r3]
  3eb9ac:	e1a02006 	mov	r2, r6
  3eb9b0:	e1a0e00f 	mov	lr, pc
  3eb9b4:	e593f018 	ldr	pc, [r3, #24]
  3eb9b8:	e59d40d0 	ldr	r4, [sp, #208]
  3eb9bc:	e3540000 	cmp	r4, #0	; 0x0
  3eb9c0:	0a00000b 	beq	3eb9f4 <_ZN9WorldPart16LoadGraphicalMapEv+0xea4>
  3eb9c4:	e5943000 	ldr	r3, [r4]
  3eb9c8:	e3530002 	cmp	r3, #2	; 0x2
  3eb9cc:	0a000103 	beq	3ebde0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1290>
  3eb9d0:	e1a00004 	mov	r0, r4
  3eb9d4:	e3a01001 	mov	r1, #1	; 0x1
  3eb9d8:	ebfe6ca6 	bl	386c78 <__aeabi_uwrite8+0x648>
  3eb9dc:	e3500000 	cmp	r0, #0	; 0x0
  3eb9e0:	1a000003 	bne	3eb9f4 <_ZN9WorldPart16LoadGraphicalMapEv+0xea4>
  3eb9e4:	e1a00004 	mov	r0, r4
  3eb9e8:	eb0d7e75 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3eb9ec:	e1a00004 	mov	r0, r4
  3eb9f0:	ebfe831b 	bl	38c664 <_ZdlPv>
  3eb9f4:	e3a03000 	mov	r3, #0	; 0x0
  3eb9f8:	e58d3060 	str	r3, [sp, #96]
  3eb9fc:	e5940004 	ldr	r0, [r4, #4]
  3eba00:	e1500003 	cmp	r0, r3
  3eba04:	0a0000f8 	beq	3ebdec <_ZN9WorldPart16LoadGraphicalMapEv+0x129c>
  3eba08:	e3a02000 	mov	r2, #0	; 0x0
  3eba0c:	e3a01002 	mov	r1, #2	; 0x2
  3eba10:	e1a03002 	mov	r3, r2
  3eba14:	e28d7060 	add	r7, sp, #96	; 0x60
  3eba18:	eb0d89e0 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3eba1c:	e1a03007 	mov	r3, r7
  3eba20:	e3a02000 	mov	r2, #0	; 0x0
  3eba24:	e1a01000 	mov	r1, r0
  3eba28:	e1a00004 	mov	r0, r4
  3eba2c:	eb0e6a4b 	bl	786360 <_ZNK6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12getParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRSE_>
  3eba30:	e59d3060 	ldr	r3, [sp, #96]
  3eba34:	e3530000 	cmp	r3, #0	; 0x0
  3eba38:	0a0000a2 	beq	3ebcc8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1178>
  3eba3c:	ebfe96e1 	bl	3915c8 <_Z14GetVideoDriverv>
  3eba40:	e59d3060 	ldr	r3, [sp, #96]
  3eba44:	e3530000 	cmp	r3, #0	; 0x0
  3eba48:	e59040c8 	ldr	r4, [r0, #200]
  3eba4c:	0a0000fc 	beq	3ebe44 <_ZN9WorldPart16LoadGraphicalMapEv+0x12f4>
  3eba50:	e1d313b4 	ldrh	r1, [r3, #52]
  3eba54:	e1a00004 	mov	r0, r4
  3eba58:	eb0dba54 	bl	75a3b0 <_ZNK6glitch5video15CTextureManager18getTextureFileNameEt>
  3eba5c:	e28db0b0 	add	fp, sp, #176	; 0xb0
  3eba60:	e28d2e13 	add	r2, sp, #304	; 0x130
  3eba64:	e28d8f4d 	add	r8, sp, #308	; 0x134
  3eba68:	e1a01000 	mov	r1, r0
  3eba6c:	e1a0000b 	mov	r0, fp
  3eba70:	eb002574 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  3eba74:	e51f1544 	ldr	r1, [pc, #-1348]	; 3eb538 <_ZN9WorldPart16LoadGraphicalMapEv+0x9e8>
  3eba78:	e59d20b0 	ldr	r2, [sp, #176]
  3eba7c:	e1a03006 	mov	r3, r6
  3eba80:	e08f1001 	add	r1, pc, r1
  3eba84:	e1a00008 	mov	r0, r8
  3eba88:	eb005f1a 	bl	4036f8 <_ZN3glf9Sprintf_sILj256EEEiRAT__cPKcz>
  3eba8c:	e51f0558 	ldr	r0, [pc, #-1368]	; 3eb53c <_ZN9WorldPart16LoadGraphicalMapEv+0x9ec>
  3eba90:	e3a01019 	mov	r1, #25	; 0x19
  3eba94:	e08f0000 	add	r0, pc, r0
  3eba98:	ebfef61b 	bl	3a930c <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>
  3eba9c:	e1a04000 	mov	r4, r0
  3ebaa0:	ebfe96c8 	bl	3915c8 <_Z14GetVideoDriverv>
  3ebaa4:	e6ff4074 	uxth	r4, r4
  3ebaa8:	e59030c4 	ldr	r3, [r0, #196]
  3ebaac:	e593201c 	ldr	r2, [r3, #28]
  3ebab0:	e5933018 	ldr	r3, [r3, #24]
  3ebab4:	e0632002 	rsb	r2, r3, r2
  3ebab8:	e15401c2 	cmp	r4, r2, asr #3
  3ebabc:	30834184 	addcc	r4, r3, r4, lsl #3
  3ebac0:	251f3588 	ldrcs	r3, [pc, #-1416]	; 3eb540 <_ZN9WorldPart16LoadGraphicalMapEv+0x9f0>
  3ebac4:	259dc020 	ldrcs	ip, [sp, #32]
  3ebac8:	279c4003 	ldrcs	r4, [ip, r3]
  3ebacc:	e5940000 	ldr	r0, [r4]
  3ebad0:	e3500000 	cmp	r0, #0	; 0x0
  3ebad4:	e58d00cc 	str	r0, [sp, #204]
  3ebad8:	0a000001 	beq	3ebae4 <_ZN9WorldPart16LoadGraphicalMapEv+0xf94>
  3ebadc:	e3a01001 	mov	r1, #1	; 0x1
  3ebae0:	ebfe6c56 	bl	386c40 <__aeabi_uwrite8+0x610>
  3ebae4:	e3a02000 	mov	r2, #0	; 0x0
  3ebae8:	e28d90b8 	add	r9, sp, #184	; 0xb8
  3ebaec:	e1a00009 	mov	r0, r9
  3ebaf0:	e28d10cc 	add	r1, sp, #204	; 0xcc
  3ebaf4:	e1a03002 	mov	r3, r2
  3ebaf8:	eb0d7f06 	bl	74b718 <_ZN6glitch5video9CMaterial8allocateERKN5boost13intrusive_ptrINS0_17CMaterialRendererEEEPKch>
  3ebafc:	e59d40cc 	ldr	r4, [sp, #204]
  3ebb00:	e3540000 	cmp	r4, #0	; 0x0
  3ebb04:	0a000008 	beq	3ebb2c <_ZN9WorldPart16LoadGraphicalMapEv+0xfdc>
  3ebb08:	e1a00004 	mov	r0, r4
  3ebb0c:	e3a01001 	mov	r1, #1	; 0x1
  3ebb10:	ebfe6c58 	bl	386c78 <__aeabi_uwrite8+0x648>
  3ebb14:	e3500000 	cmp	r0, #0	; 0x0
  3ebb18:	1a000003 	bne	3ebb2c <_ZN9WorldPart16LoadGraphicalMapEv+0xfdc>
  3ebb1c:	e1a00004 	mov	r0, r4
  3ebb20:	eb0d8880 	bl	74dd28 <_ZN6glitch5video17CMaterialRendererD1Ev>
  3ebb24:	e1a00004 	mov	r0, r4
  3ebb28:	ebfe82cd 	bl	38c664 <_ZdlPv>
  3ebb2c:	e59d40b8 	ldr	r4, [sp, #184]
  3ebb30:	e3540000 	cmp	r4, #0	; 0x0
  3ebb34:	11a0a004 	movne	sl, r4
  3ebb38:	0a00010d 	beq	3ebf74 <_ZN9WorldPart16LoadGraphicalMapEv+0x1424>
  3ebb3c:	e5940004 	ldr	r0, [r4, #4]
  3ebb40:	e3500000 	cmp	r0, #0	; 0x0
  3ebb44:	0a000100 	beq	3ebf4c <_ZN9WorldPart16LoadGraphicalMapEv+0x13fc>
  3ebb48:	e3a02000 	mov	r2, #0	; 0x0
  3ebb4c:	e3a01006 	mov	r1, #6	; 0x6
  3ebb50:	e1a03002 	mov	r3, r2
  3ebb54:	eb0d8991 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3ebb58:	e3a02000 	mov	r2, #0	; 0x0
  3ebb5c:	e28d30c8 	add	r3, sp, #200	; 0xc8
  3ebb60:	e3e0c000 	mvn	ip, #0	; 0x0
  3ebb64:	e5cdc0cb 	strb	ip, [sp, #203]
  3ebb68:	e5cdc0c8 	strb	ip, [sp, #200]
  3ebb6c:	e5cdc0c9 	strb	ip, [sp, #201]
  3ebb70:	e5cdc0ca 	strb	ip, [sp, #202]
  3ebb74:	e1a01000 	mov	r1, r0
  3ebb78:	e1a0000a 	mov	r0, sl
  3ebb7c:	eb0e5c79 	bl	782d68 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  3ebb80:	e59d40b8 	ldr	r4, [sp, #184]
  3ebb84:	e3540000 	cmp	r4, #0	; 0x0
  3ebb88:	0a0000e5 	beq	3ebf24 <_ZN9WorldPart16LoadGraphicalMapEv+0x13d4>
  3ebb8c:	e5940004 	ldr	r0, [r4, #4]
  3ebb90:	e3500000 	cmp	r0, #0	; 0x0
  3ebb94:	0a0000d8 	beq	3ebefc <_ZN9WorldPart16LoadGraphicalMapEv+0x13ac>
  3ebb98:	e3a02000 	mov	r2, #0	; 0x0
  3ebb9c:	e3a01005 	mov	r1, #5	; 0x5
  3ebba0:	e1a03002 	mov	r3, r2
  3ebba4:	eb0d897d 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3ebba8:	e30f3fff 	movw	r3, #65535	; 0xffff
  3ebbac:	e1500003 	cmp	r0, r3
  3ebbb0:	e1a04000 	mov	r4, r0
  3ebbb4:	0a00000b 	beq	3ebbe8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1098>
  3ebbb8:	e59d00b8 	ldr	r0, [sp, #184]
  3ebbbc:	e3500000 	cmp	r0, #0	; 0x0
  3ebbc0:	0a00015b 	beq	3ec134 <_ZN9WorldPart16LoadGraphicalMapEv+0x15e4>
  3ebbc4:	e1a01004 	mov	r1, r4
  3ebbc8:	e3a02000 	mov	r2, #0	; 0x0
  3ebbcc:	e28d30c4 	add	r3, sp, #196	; 0xc4
  3ebbd0:	e3e0c000 	mvn	ip, #0	; 0x0
  3ebbd4:	e5cdc0c7 	strb	ip, [sp, #199]
  3ebbd8:	e5cdc0c4 	strb	ip, [sp, #196]
  3ebbdc:	e5cdc0c5 	strb	ip, [sp, #197]
  3ebbe0:	e5cdc0c6 	strb	ip, [sp, #198]
  3ebbe4:	eb0e5c5f 	bl	782d68 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  3ebbe8:	e59d40b8 	ldr	r4, [sp, #184]
  3ebbec:	e3540000 	cmp	r4, #0	; 0x0
  3ebbf0:	11a0a004 	movne	sl, r4
  3ebbf4:	0a0000a6 	beq	3ebe94 <_ZN9WorldPart16LoadGraphicalMapEv+0x1344>
  3ebbf8:	e5940004 	ldr	r0, [r4, #4]
  3ebbfc:	e3500000 	cmp	r0, #0	; 0x0
  3ebc00:	0a000099 	beq	3ebe6c <_ZN9WorldPart16LoadGraphicalMapEv+0x131c>
  3ebc04:	e3a02000 	mov	r2, #0	; 0x0
  3ebc08:	e3a01002 	mov	r1, #2	; 0x2
  3ebc0c:	e1a03002 	mov	r3, r2
  3ebc10:	eb0d8962 	bl	74e1a0 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEtb>
  3ebc14:	e1a03007 	mov	r3, r7
  3ebc18:	e3a02000 	mov	r2, #0	; 0x0
  3ebc1c:	e1a01000 	mov	r1, r0
  3ebc20:	e1a0000a 	mov	r0, sl
  3ebc24:	eb0e5c0e 	bl	782c64 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  3ebc28:	e51f16ec 	ldr	r1, [pc, #-1772]	; 3eb544 <_ZN9WorldPart16LoadGraphicalMapEv+0x9f4>
  3ebc2c:	e1a00008 	mov	r0, r8
  3ebc30:	e08f1001 	add	r1, pc, r1
  3ebc34:	ebfe15b0 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3ebc38:	e3500000 	cmp	r0, #0	; 0x0
  3ebc3c:	0a0000e6 	beq	3ebfdc <_ZN9WorldPart16LoadGraphicalMapEv+0x148c>
  3ebc40:	e59d40b8 	ldr	r4, [sp, #184]
  3ebc44:	e3540000 	cmp	r4, #0	; 0x0
  3ebc48:	0a00000b 	beq	3ebc7c <_ZN9WorldPart16LoadGraphicalMapEv+0x112c>
  3ebc4c:	e5943000 	ldr	r3, [r4]
  3ebc50:	e3530002 	cmp	r3, #2	; 0x2
  3ebc54:	0a000077 	beq	3ebe38 <_ZN9WorldPart16LoadGraphicalMapEv+0x12e8>
  3ebc58:	e1a00004 	mov	r0, r4
  3ebc5c:	e3a01001 	mov	r1, #1	; 0x1
  3ebc60:	ebfe6c04 	bl	386c78 <__aeabi_uwrite8+0x648>
  3ebc64:	e3500000 	cmp	r0, #0	; 0x0
  3ebc68:	1a000003 	bne	3ebc7c <_ZN9WorldPart16LoadGraphicalMapEv+0x112c>
  3ebc6c:	e1a00004 	mov	r0, r4
  3ebc70:	eb0d7dd3 	bl	74b3c4 <_ZN6glitch5video9CMaterialD1Ev>
  3ebc74:	e1a00004 	mov	r0, r4
  3ebc78:	ebfe8279 	bl	38c664 <_ZdlPv>
  3ebc7c:	e51f3614 	ldr	r3, [pc, #-1556]	; 3eb670 <_ZN9WorldPart16LoadGraphicalMapEv+0xb20>
  3ebc80:	e59d1020 	ldr	r1, [sp, #32]
  3ebc84:	e59d40b0 	ldr	r4, [sp, #176]
  3ebc88:	e7913003 	ldr	r3, [r1, r3]
  3ebc8c:	e244400c 	sub	r4, r4, #12	; 0xc
  3ebc90:	e1540003 	cmp	r4, r3
  3ebc94:	1a0001b8 	bne	3ec37c <_ZN9WorldPart16LoadGraphicalMapEv+0x182c>
  3ebc98:	e59d4060 	ldr	r4, [sp, #96]
  3ebc9c:	e3540000 	cmp	r4, #0	; 0x0
  3ebca0:	0a000008 	beq	3ebcc8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1178>
  3ebca4:	e2840004 	add	r0, r4, #4	; 0x4
  3ebca8:	e3a01001 	mov	r1, #1	; 0x1
  3ebcac:	ebfe6bf1 	bl	386c78 <__aeabi_uwrite8+0x648>
  3ebcb0:	e3500000 	cmp	r0, #0	; 0x0
  3ebcb4:	1a00003d 	bne	3ebdb0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1260>
  3ebcb8:	e1a00004 	mov	r0, r4
  3ebcbc:	e5943000 	ldr	r3, [r4]
  3ebcc0:	e1a0e00f 	mov	lr, pc
  3ebcc4:	e593f004 	ldr	pc, [r3, #4]
  3ebcc8:	e2866001 	add	r6, r6, #1	; 0x1
  3ebccc:	e5953020 	ldr	r3, [r5, #32]
  3ebcd0:	e3530000 	cmp	r3, #0	; 0x0
  3ebcd4:	1affff28 	bne	3eb97c <_ZN9WorldPart16LoadGraphicalMapEv+0xe2c>
  3ebcd8:	e59d002c 	ldr	r0, [sp, #44]
  3ebcdc:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebce0:	e59d2034 	ldr	r2, [sp, #52]
  3ebce4:	e59d3038 	ldr	r3, [sp, #56]
  3ebce8:	ebfe15a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebcec:	e5953020 	ldr	r3, [r5, #32]
  3ebcf0:	e1a00003 	mov	r0, r3
  3ebcf4:	e5933000 	ldr	r3, [r3]
  3ebcf8:	e1a0e00f 	mov	lr, pc
  3ebcfc:	e593f010 	ldr	pc, [r3, #16]
  3ebd00:	e1500006 	cmp	r0, r6
  3ebd04:	8affff22 	bhi	3eb994 <_ZN9WorldPart16LoadGraphicalMapEv+0xe44>
  3ebd08:	e5950024 	ldr	r0, [r5, #36]
  3ebd0c:	e59db020 	ldr	fp, [sp, #32]
  3ebd10:	e3500000 	cmp	r0, #0	; 0x0
  3ebd14:	0a00017b 	beq	3ec308 <_ZN9WorldPart16LoadGraphicalMapEv+0x17b8>
  3ebd18:	e306176c 	movw	r1, #26476	; 0x676c
  3ebd1c:	e2852034 	add	r2, r5, #52	; 0x34
  3ebd20:	e3471468 	movt	r1, #29800	; 0x7468
  3ebd24:	eb0ab341 	bl	698a30 <_ZN6glitch5scene10ISceneNode21getSceneNodesFromTypeENS0_17E_SCENE_NODE_TYPEERSt6vectorIN5boost13intrusive_ptrIS1_EENS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEE>
  3ebd28:	e5956034 	ldr	r6, [r5, #52]
  3ebd2c:	e5953038 	ldr	r3, [r5, #56]
  3ebd30:	e0663003 	rsb	r3, r6, r3
  3ebd34:	e1b03123 	lsrs	r3, r3, #2
  3ebd38:	0afffe95 	beq	3eb794 <_ZN9WorldPart16LoadGraphicalMapEv+0xc44>
  3ebd3c:	e51f77fc 	ldr	r7, [pc, #-2044]	; 3eb548 <_ZN9WorldPart16LoadGraphicalMapEv+0x9f8>
  3ebd40:	e3a04000 	mov	r4, #0	; 0x0
  3ebd44:	e51f8800 	ldr	r8, [pc, #-2048]	; 3eb54c <_ZN9WorldPart16LoadGraphicalMapEv+0x9fc>
  3ebd48:	e51fa800 	ldr	sl, [pc, #-2048]	; 3eb550 <_ZN9WorldPart16LoadGraphicalMapEv+0xa00>
  3ebd4c:	e08f7007 	add	r7, pc, r7
  3ebd50:	e08f8008 	add	r8, pc, r8
  3ebd54:	e08fa00a 	add	sl, pc, sl
  3ebd58:	ea00000a 	b	3ebd88 <_ZN9WorldPart16LoadGraphicalMapEv+0x1238>
  3ebd5c:	e1a00003 	mov	r0, r3
  3ebd60:	e3a01000 	mov	r1, #0	; 0x0
  3ebd64:	e5933000 	ldr	r3, [r3]
  3ebd68:	e2844001 	add	r4, r4, #1	; 0x1
  3ebd6c:	e1a0e00f 	mov	lr, pc
  3ebd70:	e593f054 	ldr	pc, [r3, #84]
  3ebd74:	e5956034 	ldr	r6, [r5, #52]
  3ebd78:	e5953038 	ldr	r3, [r5, #56]
  3ebd7c:	e0663003 	rsb	r3, r6, r3
  3ebd80:	e1540143 	cmp	r4, r3, asr #2
  3ebd84:	2afffe82 	bcs	3eb794 <_ZN9WorldPart16LoadGraphicalMapEv+0xc44>
  3ebd88:	e7963104 	ldr	r3, [r6, r4, lsl #2]
  3ebd8c:	e3530000 	cmp	r3, #0	; 0x0
  3ebd90:	1afffff1 	bne	3ebd5c <_ZN9WorldPart16LoadGraphicalMapEv+0x120c>
  3ebd94:	e1a0300a 	mov	r3, sl
  3ebd98:	e1a00007 	mov	r0, r7
  3ebd9c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebda0:	e1a02008 	mov	r2, r8
  3ebda4:	ebfe1575 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebda8:	e7963104 	ldr	r3, [r6, r4, lsl #2]
  3ebdac:	eaffffea 	b	3ebd5c <_ZN9WorldPart16LoadGraphicalMapEv+0x120c>
  3ebdb0:	e5943004 	ldr	r3, [r4, #4]
  3ebdb4:	e3530001 	cmp	r3, #1	; 0x1
  3ebdb8:	1affffc2 	bne	3ebcc8 <_ZN9WorldPart16LoadGraphicalMapEv+0x1178>
  3ebdbc:	e2841050 	add	r1, r4, #80	; 0x50
  3ebdc0:	e1a0000b 	mov	r0, fp
  3ebdc4:	eb0022ed 	bl	3f4980 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEC1ERKS4_>
  3ebdc8:	e1a00004 	mov	r0, r4
  3ebdcc:	eb0dcedb 	bl	75f940 <_ZNK6glitch5video8ITexture24removeFromTextureManagerEv>
  3ebdd0:	e1a0000b 	mov	r0, fp
  3ebdd4:	eb0022f4 	bl	3f49ac <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEED1Ev>
  3ebdd8:	e2866001 	add	r6, r6, #1	; 0x1
  3ebddc:	eaffffba 	b	3ebccc <_ZN9WorldPart16LoadGraphicalMapEv+0x117c>
  3ebde0:	e1a00004 	mov	r0, r4
  3ebde4:	eb0d8401 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3ebde8:	eafffef8 	b	3eb9d0 <_ZN9WorldPart16LoadGraphicalMapEv+0xe80>
  3ebdec:	e51f08a0 	ldr	r0, [pc, #-2208]	; 3eb554 <_ZN9WorldPart16LoadGraphicalMapEv+0xa04>
  3ebdf0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebdf4:	e51f28a4 	ldr	r2, [pc, #-2212]	; 3eb558 <_ZN9WorldPart16LoadGraphicalMapEv+0xa08>
  3ebdf8:	e51f38a4 	ldr	r3, [pc, #-2212]	; 3eb55c <_ZN9WorldPart16LoadGraphicalMapEv+0xa0c>
  3ebdfc:	e08f0000 	add	r0, pc, r0
  3ebe00:	e08f2002 	add	r2, pc, r2
  3ebe04:	e08f3003 	add	r3, pc, r3
  3ebe08:	ebfe155c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebe0c:	e5940004 	ldr	r0, [r4, #4]
  3ebe10:	eafffefc 	b	3eba08 <_ZN9WorldPart16LoadGraphicalMapEv+0xeb8>
  3ebe14:	e59d3040 	ldr	r3, [sp, #64]
  3ebe18:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebe1c:	e59d003c 	ldr	r0, [sp, #60]
  3ebe20:	e08f2003 	add	r2, pc, r3
  3ebe24:	e51f38cc 	ldr	r3, [pc, #-2252]	; 3eb560 <_ZN9WorldPart16LoadGraphicalMapEv+0xa10>
  3ebe28:	e08f3003 	add	r3, pc, r3
  3ebe2c:	ebfe1553 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebe30:	e5953020 	ldr	r3, [r5, #32]
  3ebe34:	eafffed9 	b	3eb9a0 <_ZN9WorldPart16LoadGraphicalMapEv+0xe50>
  3ebe38:	e1a00004 	mov	r0, r4
  3ebe3c:	eb0d83eb 	bl	74cdf0 <_ZNK6glitch5video9CMaterial23removeFromRootSceneNodeEv>
  3ebe40:	eaffff84 	b	3ebc58 <_ZN9WorldPart16LoadGraphicalMapEv+0x1108>
  3ebe44:	e51f08e8 	ldr	r0, [pc, #-2280]	; 3eb564 <_ZN9WorldPart16LoadGraphicalMapEv+0xa14>
  3ebe48:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebe4c:	e51f28ec 	ldr	r2, [pc, #-2284]	; 3eb568 <_ZN9WorldPart16LoadGraphicalMapEv+0xa18>
  3ebe50:	e51f38ec 	ldr	r3, [pc, #-2284]	; 3eb56c <_ZN9WorldPart16LoadGraphicalMapEv+0xa1c>
  3ebe54:	e08f0000 	add	r0, pc, r0
  3ebe58:	e08f2002 	add	r2, pc, r2
  3ebe5c:	e08f3003 	add	r3, pc, r3
  3ebe60:	ebfe1546 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebe64:	e59d3060 	ldr	r3, [sp, #96]
  3ebe68:	eafffef8 	b	3eba50 <_ZN9WorldPart16LoadGraphicalMapEv+0xf00>
  3ebe6c:	e51f0904 	ldr	r0, [pc, #-2308]	; 3eb570 <_ZN9WorldPart16LoadGraphicalMapEv+0xa20>
  3ebe70:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebe74:	e51f2908 	ldr	r2, [pc, #-2312]	; 3eb574 <_ZN9WorldPart16LoadGraphicalMapEv+0xa24>
  3ebe78:	e51f3908 	ldr	r3, [pc, #-2312]	; 3eb578 <_ZN9WorldPart16LoadGraphicalMapEv+0xa28>
  3ebe7c:	e08f0000 	add	r0, pc, r0
  3ebe80:	e08f2002 	add	r2, pc, r2
  3ebe84:	e08f3003 	add	r3, pc, r3
  3ebe88:	ebfe153c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebe8c:	e5940004 	ldr	r0, [r4, #4]
  3ebe90:	eaffff5b 	b	3ebc04 <_ZN9WorldPart16LoadGraphicalMapEv+0x10b4>
  3ebe94:	e51fc920 	ldr	ip, [pc, #-2336]	; 3eb57c <_ZN9WorldPart16LoadGraphicalMapEv+0xa2c>
  3ebe98:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebe9c:	e51f3924 	ldr	r3, [pc, #-2340]	; 3eb580 <_ZN9WorldPart16LoadGraphicalMapEv+0xa30>
  3ebea0:	e51fe924 	ldr	lr, [pc, #-2340]	; 3eb584 <_ZN9WorldPart16LoadGraphicalMapEv+0xa34>
  3ebea4:	e08fc00c 	add	ip, pc, ip
  3ebea8:	e08f3003 	add	r3, pc, r3
  3ebeac:	e1a0000c 	mov	r0, ip
  3ebeb0:	e08fe00e 	add	lr, pc, lr
  3ebeb4:	e58d3024 	str	r3, [sp, #36]
  3ebeb8:	e1a02003 	mov	r2, r3
  3ebebc:	e1a0300e 	mov	r3, lr
  3ebec0:	e58dc01c 	str	ip, [sp, #28]
  3ebec4:	e58de028 	str	lr, [sp, #40]
  3ebec8:	ebfe152c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebecc:	e59d40b8 	ldr	r4, [sp, #184]
  3ebed0:	e59dc01c 	ldr	ip, [sp, #28]
  3ebed4:	e3540000 	cmp	r4, #0	; 0x0
  3ebed8:	e1a0a004 	mov	sl, r4
  3ebedc:	1affff45 	bne	3ebbf8 <_ZN9WorldPart16LoadGraphicalMapEv+0x10a8>
  3ebee0:	e1a0000c 	mov	r0, ip
  3ebee4:	e59d2024 	ldr	r2, [sp, #36]
  3ebee8:	e59d3028 	ldr	r3, [sp, #40]
  3ebeec:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebef0:	ebfe1522 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebef4:	e59d40b8 	ldr	r4, [sp, #184]
  3ebef8:	eaffff3e 	b	3ebbf8 <_ZN9WorldPart16LoadGraphicalMapEv+0x10a8>
  3ebefc:	e51f097c 	ldr	r0, [pc, #-2428]	; 3eb588 <_ZN9WorldPart16LoadGraphicalMapEv+0xa38>
  3ebf00:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebf04:	e51f2980 	ldr	r2, [pc, #-2432]	; 3eb58c <_ZN9WorldPart16LoadGraphicalMapEv+0xa3c>
  3ebf08:	e51f3980 	ldr	r3, [pc, #-2432]	; 3eb590 <_ZN9WorldPart16LoadGraphicalMapEv+0xa40>
  3ebf0c:	e08f0000 	add	r0, pc, r0
  3ebf10:	e08f2002 	add	r2, pc, r2
  3ebf14:	e08f3003 	add	r3, pc, r3
  3ebf18:	ebfe1518 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebf1c:	e5940004 	ldr	r0, [r4, #4]
  3ebf20:	eaffff1c 	b	3ebb98 <_ZN9WorldPart16LoadGraphicalMapEv+0x1048>
  3ebf24:	e51f0998 	ldr	r0, [pc, #-2456]	; 3eb594 <_ZN9WorldPart16LoadGraphicalMapEv+0xa44>
  3ebf28:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebf2c:	e51f299c 	ldr	r2, [pc, #-2460]	; 3eb598 <_ZN9WorldPart16LoadGraphicalMapEv+0xa48>
  3ebf30:	e51f399c 	ldr	r3, [pc, #-2460]	; 3eb59c <_ZN9WorldPart16LoadGraphicalMapEv+0xa4c>
  3ebf34:	e08f0000 	add	r0, pc, r0
  3ebf38:	e08f2002 	add	r2, pc, r2
  3ebf3c:	e08f3003 	add	r3, pc, r3
  3ebf40:	ebfe150e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebf44:	e59d40b8 	ldr	r4, [sp, #184]
  3ebf48:	eaffff0f 	b	3ebb8c <_ZN9WorldPart16LoadGraphicalMapEv+0x103c>
  3ebf4c:	e51f09b4 	ldr	r0, [pc, #-2484]	; 3eb5a0 <_ZN9WorldPart16LoadGraphicalMapEv+0xa50>
  3ebf50:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebf54:	e51f29b8 	ldr	r2, [pc, #-2488]	; 3eb5a4 <_ZN9WorldPart16LoadGraphicalMapEv+0xa54>
  3ebf58:	e51f39b8 	ldr	r3, [pc, #-2488]	; 3eb5a8 <_ZN9WorldPart16LoadGraphicalMapEv+0xa58>
  3ebf5c:	e08f0000 	add	r0, pc, r0
  3ebf60:	e08f2002 	add	r2, pc, r2
  3ebf64:	e08f3003 	add	r3, pc, r3
  3ebf68:	ebfe1504 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebf6c:	e5940004 	ldr	r0, [r4, #4]
  3ebf70:	eafffef4 	b	3ebb48 <_ZN9WorldPart16LoadGraphicalMapEv+0xff8>
  3ebf74:	e51fc9d0 	ldr	ip, [pc, #-2512]	; 3eb5ac <_ZN9WorldPart16LoadGraphicalMapEv+0xa5c>
  3ebf78:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebf7c:	e51fe9d4 	ldr	lr, [pc, #-2516]	; 3eb5b0 <_ZN9WorldPart16LoadGraphicalMapEv+0xa60>
  3ebf80:	e51f29d4 	ldr	r2, [pc, #-2516]	; 3eb5b4 <_ZN9WorldPart16LoadGraphicalMapEv+0xa64>
  3ebf84:	e08fc00c 	add	ip, pc, ip
  3ebf88:	e08fe00e 	add	lr, pc, lr
  3ebf8c:	e1a0000c 	mov	r0, ip
  3ebf90:	e08f2002 	add	r2, pc, r2
  3ebf94:	e58d2028 	str	r2, [sp, #40]
  3ebf98:	e59d3028 	ldr	r3, [sp, #40]
  3ebf9c:	e1a0200e 	mov	r2, lr
  3ebfa0:	e58dc01c 	str	ip, [sp, #28]
  3ebfa4:	e58de024 	str	lr, [sp, #36]
  3ebfa8:	ebfe14f4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebfac:	e59d40b8 	ldr	r4, [sp, #184]
  3ebfb0:	e59dc01c 	ldr	ip, [sp, #28]
  3ebfb4:	e3540000 	cmp	r4, #0	; 0x0
  3ebfb8:	e1a0a004 	mov	sl, r4
  3ebfbc:	1afffede 	bne	3ebb3c <_ZN9WorldPart16LoadGraphicalMapEv+0xfec>
  3ebfc0:	e1a0000c 	mov	r0, ip
  3ebfc4:	e59d2024 	ldr	r2, [sp, #36]
  3ebfc8:	e59d3028 	ldr	r3, [sp, #40]
  3ebfcc:	e3a010a6 	mov	r1, #166	; 0xa6
  3ebfd0:	ebfe14ea 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ebfd4:	e59d40b8 	ldr	r4, [sp, #184]
  3ebfd8:	eafffed7 	b	3ebb3c <_ZN9WorldPart16LoadGraphicalMapEv+0xfec>
  3ebfdc:	e51f1a2c 	ldr	r1, [pc, #-2604]	; 3eb5b8 <_ZN9WorldPart16LoadGraphicalMapEv+0xa68>
  3ebfe0:	e1a00008 	mov	r0, r8
  3ebfe4:	e08f1001 	add	r1, pc, r1
  3ebfe8:	ebfe14c3 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3ebfec:	e3500000 	cmp	r0, #0	; 0x0
  3ebff0:	1affff12 	bne	3ebc40 <_ZN9WorldPart16LoadGraphicalMapEv+0x10f0>
  3ebff4:	e51f1a40 	ldr	r1, [pc, #-2624]	; 3eb5bc <_ZN9WorldPart16LoadGraphicalMapEv+0xa6c>
  3ebff8:	e1a00008 	mov	r0, r8
  3ebffc:	e08f1001 	add	r1, pc, r1
  3ec000:	ebfe14bd 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3ec004:	e3500000 	cmp	r0, #0	; 0x0
  3ec008:	1affff0c 	bne	3ebc40 <_ZN9WorldPart16LoadGraphicalMapEv+0x10f0>
  3ec00c:	e51f1a54 	ldr	r1, [pc, #-2644]	; 3eb5c0 <_ZN9WorldPart16LoadGraphicalMapEv+0xa70>
  3ec010:	e1a00008 	mov	r0, r8
  3ec014:	e08f1001 	add	r1, pc, r1
  3ec018:	ebfe14b7 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3ec01c:	e3500000 	cmp	r0, #0	; 0x0
  3ec020:	1affff06 	bne	3ebc40 <_ZN9WorldPart16LoadGraphicalMapEv+0x10f0>
  3ec024:	e51f1a68 	ldr	r1, [pc, #-2664]	; 3eb5c4 <_ZN9WorldPart16LoadGraphicalMapEv+0xa74>
  3ec028:	e1a00008 	mov	r0, r8
  3ec02c:	e08f1001 	add	r1, pc, r1
  3ec030:	ebfe14b1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  3ec034:	e3500000 	cmp	r0, #0	; 0x0
  3ec038:	1affff00 	bne	3ebc40 <_ZN9WorldPart16LoadGraphicalMapEv+0x10f0>
  3ec03c:	e5950020 	ldr	r0, [r5, #32]
  3ec040:	e3500000 	cmp	r0, #0	; 0x0
  3ec044:	1a000008 	bne	3ec06c <_ZN9WorldPart16LoadGraphicalMapEv+0x151c>
  3ec048:	e51f0a88 	ldr	r0, [pc, #-2696]	; 3eb5c8 <_ZN9WorldPart16LoadGraphicalMapEv+0xa78>
  3ec04c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec050:	e51f2a8c 	ldr	r2, [pc, #-2700]	; 3eb5cc <_ZN9WorldPart16LoadGraphicalMapEv+0xa7c>
  3ec054:	e51f3a8c 	ldr	r3, [pc, #-2700]	; 3eb5d0 <_ZN9WorldPart16LoadGraphicalMapEv+0xa80>
  3ec058:	e08f0000 	add	r0, pc, r0
  3ec05c:	e08f2002 	add	r2, pc, r2
  3ec060:	e08f3003 	add	r3, pc, r3
  3ec064:	ebfe14c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec068:	e5950020 	ldr	r0, [r5, #32]
  3ec06c:	e590c000 	ldr	ip, [r0]
  3ec070:	e28d3e43 	add	r3, sp, #1072	; 0x430
  3ec074:	e2833008 	add	r3, r3, #8	; 0x8
  3ec078:	e3a0e000 	mov	lr, #0	; 0x0
  3ec07c:	e1a02009 	mov	r2, r9
  3ec080:	e1a01006 	mov	r1, r6
  3ec084:	e59cc020 	ldr	ip, [ip, #32]
  3ec088:	e523e378 	str	lr, [r3, #-888]!
  3ec08c:	e12fff3c 	blx	ip
  3ec090:	e59d40c0 	ldr	r4, [sp, #192]
  3ec094:	e3540000 	cmp	r4, #0	; 0x0
  3ec098:	0a000008 	beq	3ec0c0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1570>
  3ec09c:	e1a00004 	mov	r0, r4
  3ec0a0:	e3a01001 	mov	r1, #1	; 0x1
  3ec0a4:	ebfe6af3 	bl	386c78 <__aeabi_uwrite8+0x648>
  3ec0a8:	e3500000 	cmp	r0, #0	; 0x0
  3ec0ac:	1a000003 	bne	3ec0c0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1570>
  3ec0b0:	e1a00004 	mov	r0, r4
  3ec0b4:	eb0da486 	bl	7552d4 <_ZN6glitch5video27CMaterialVertexAttributeMapD1Ev>
  3ec0b8:	e1a00004 	mov	r0, r4
  3ec0bc:	ebfe8168 	bl	38c664 <_ZdlPv>
  3ec0c0:	e59d00b8 	ldr	r0, [sp, #184]
  3ec0c4:	e3500000 	cmp	r0, #0	; 0x0
  3ec0c8:	0a00002b 	beq	3ec17c <_ZN9WorldPart16LoadGraphicalMapEv+0x162c>
  3ec0cc:	eb0d7e58 	bl	74ba34 <_ZNK6glitch5video9CMaterial12getTechniqueEv>
  3ec0d0:	e59d40b8 	ldr	r4, [sp, #184]
  3ec0d4:	e3540000 	cmp	r4, #0	; 0x0
  3ec0d8:	e1a07000 	mov	r7, r0
  3ec0dc:	0a00003a 	beq	3ec1cc <_ZN9WorldPart16LoadGraphicalMapEv+0x167c>
  3ec0e0:	e5943004 	ldr	r3, [r4, #4]
  3ec0e4:	e3530000 	cmp	r3, #0	; 0x0
  3ec0e8:	0a00002d 	beq	3ec1a4 <_ZN9WorldPart16LoadGraphicalMapEv+0x1654>
  3ec0ec:	e5933018 	ldr	r3, [r3, #24]
  3ec0f0:	e0877087 	add	r7, r7, r7, lsl #1
  3ec0f4:	e0837107 	add	r7, r3, r7, lsl #2
  3ec0f8:	e5973008 	ldr	r3, [r7, #8]
  3ec0fc:	e5932004 	ldr	r2, [r3, #4]
  3ec100:	e3120602 	tst	r2, #2097152	; 0x200000
  3ec104:	e3822602 	orr	r2, r2, #2097152	; 0x200000
  3ec108:	e5832004 	str	r2, [r3, #4]
  3ec10c:	03a02001 	moveq	r2, #1	; 0x1
  3ec110:	05c32030 	strbeq	r2, [r3, #48]
  3ec114:	eafffec9 	b	3ebc40 <_ZN9WorldPart16LoadGraphicalMapEv+0x10f0>
  3ec118:	e51f1b4c 	ldr	r1, [pc, #-2892]	; 3eb5d4 <_ZN9WorldPart16LoadGraphicalMapEv+0xa84>
  3ec11c:	e28d4fcd 	add	r4, sp, #820	; 0x334
  3ec120:	e1a00004 	mov	r0, r4
  3ec124:	e595200c 	ldr	r2, [r5, #12]
  3ec128:	e08f1001 	add	r1, pc, r1
  3ec12c:	eb005d71 	bl	4036f8 <_ZN3glf9Sprintf_sILj256EEEiRAT__cPKcz>
  3ec130:	eafffb06 	b	3ead50 <_ZN9WorldPart16LoadGraphicalMapEv+0x200>
  3ec134:	e51f0b64 	ldr	r0, [pc, #-2916]	; 3eb5d8 <_ZN9WorldPart16LoadGraphicalMapEv+0xa88>
  3ec138:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec13c:	e51f2b68 	ldr	r2, [pc, #-2920]	; 3eb5dc <_ZN9WorldPart16LoadGraphicalMapEv+0xa8c>
  3ec140:	e51f3b68 	ldr	r3, [pc, #-2920]	; 3eb5e0 <_ZN9WorldPart16LoadGraphicalMapEv+0xa90>
  3ec144:	e08f0000 	add	r0, pc, r0
  3ec148:	e08f2002 	add	r2, pc, r2
  3ec14c:	e08f3003 	add	r3, pc, r3
  3ec150:	ebfe148a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec154:	e59d00b8 	ldr	r0, [sp, #184]
  3ec158:	eafffe99 	b	3ebbc4 <_ZN9WorldPart16LoadGraphicalMapEv+0x1074>
  3ec15c:	e5d63000 	ldrb	r3, [r6]
  3ec160:	e5ca300c 	strb	r3, [sl, #12]
  3ec164:	eafffaaa 	b	3eac14 <_ZN9WorldPart16LoadGraphicalMapEv+0xc4>
  3ec168:	e3500000 	cmp	r0, #0	; 0x0
  3ec16c:	0a000079 	beq	3ec358 <_ZN9WorldPart16LoadGraphicalMapEv+0x1808>
  3ec170:	e51f0b94 	ldr	r0, [pc, #-2964]	; 3eb5e4 <_ZN9WorldPart16LoadGraphicalMapEv+0xa94>
  3ec174:	e08f0000 	add	r0, pc, r0
  3ec178:	eb213585 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  3ec17c:	e51f0b9c 	ldr	r0, [pc, #-2972]	; 3eb5e8 <_ZN9WorldPart16LoadGraphicalMapEv+0xa98>
  3ec180:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec184:	e51f2ba0 	ldr	r2, [pc, #-2976]	; 3eb5ec <_ZN9WorldPart16LoadGraphicalMapEv+0xa9c>
  3ec188:	e51f3ba0 	ldr	r3, [pc, #-2976]	; 3eb5f0 <_ZN9WorldPart16LoadGraphicalMapEv+0xaa0>
  3ec18c:	e08f0000 	add	r0, pc, r0
  3ec190:	e08f2002 	add	r2, pc, r2
  3ec194:	e08f3003 	add	r3, pc, r3
  3ec198:	ebfe1478 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec19c:	e59d00b8 	ldr	r0, [sp, #184]
  3ec1a0:	eaffffc9 	b	3ec0cc <_ZN9WorldPart16LoadGraphicalMapEv+0x157c>
  3ec1a4:	e51f0bb8 	ldr	r0, [pc, #-3000]	; 3eb5f4 <_ZN9WorldPart16LoadGraphicalMapEv+0xaa4>
  3ec1a8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec1ac:	e51f2bbc 	ldr	r2, [pc, #-3004]	; 3eb5f8 <_ZN9WorldPart16LoadGraphicalMapEv+0xaa8>
  3ec1b0:	e51f3bbc 	ldr	r3, [pc, #-3004]	; 3eb5fc <_ZN9WorldPart16LoadGraphicalMapEv+0xaac>
  3ec1b4:	e08f0000 	add	r0, pc, r0
  3ec1b8:	e08f2002 	add	r2, pc, r2
  3ec1bc:	e08f3003 	add	r3, pc, r3
  3ec1c0:	ebfe146e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec1c4:	e5943004 	ldr	r3, [r4, #4]
  3ec1c8:	eaffffc7 	b	3ec0ec <_ZN9WorldPart16LoadGraphicalMapEv+0x159c>
  3ec1cc:	e51f0bd4 	ldr	r0, [pc, #-3028]	; 3eb600 <_ZN9WorldPart16LoadGraphicalMapEv+0xab0>
  3ec1d0:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec1d4:	e51f2bd8 	ldr	r2, [pc, #-3032]	; 3eb604 <_ZN9WorldPart16LoadGraphicalMapEv+0xab4>
  3ec1d8:	e51f3bd8 	ldr	r3, [pc, #-3032]	; 3eb608 <_ZN9WorldPart16LoadGraphicalMapEv+0xab8>
  3ec1dc:	e08f0000 	add	r0, pc, r0
  3ec1e0:	e08f2002 	add	r2, pc, r2
  3ec1e4:	e08f3003 	add	r3, pc, r3
  3ec1e8:	ebfe1464 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec1ec:	e59d40b8 	ldr	r4, [sp, #184]
  3ec1f0:	eaffffba 	b	3ec0e0 <_ZN9WorldPart16LoadGraphicalMapEv+0x1590>
  3ec1f4:	e51f0bf0 	ldr	r0, [pc, #-3056]	; 3eb60c <_ZN9WorldPart16LoadGraphicalMapEv+0xabc>
  3ec1f8:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec1fc:	e51f2bf4 	ldr	r2, [pc, #-3060]	; 3eb610 <_ZN9WorldPart16LoadGraphicalMapEv+0xac0>
  3ec200:	e51f3bf4 	ldr	r3, [pc, #-3060]	; 3eb614 <_ZN9WorldPart16LoadGraphicalMapEv+0xac4>
  3ec204:	e08f0000 	add	r0, pc, r0
  3ec208:	e08f2002 	add	r2, pc, r2
  3ec20c:	e08f3003 	add	r3, pc, r3
  3ec210:	ebfe145a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec214:	e5953020 	ldr	r3, [r5, #32]
  3ec218:	eafffb9a 	b	3eb088 <_ZN9WorldPart16LoadGraphicalMapEv+0x538>
  3ec21c:	e51f0c0c 	ldr	r0, [pc, #-3084]	; 3eb618 <_ZN9WorldPart16LoadGraphicalMapEv+0xac8>
  3ec220:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec224:	e51f2c10 	ldr	r2, [pc, #-3088]	; 3eb61c <_ZN9WorldPart16LoadGraphicalMapEv+0xacc>
  3ec228:	e51f3c10 	ldr	r3, [pc, #-3088]	; 3eb620 <_ZN9WorldPart16LoadGraphicalMapEv+0xad0>
  3ec22c:	e08f0000 	add	r0, pc, r0
  3ec230:	e08f2002 	add	r2, pc, r2
  3ec234:	e08f3003 	add	r3, pc, r3
  3ec238:	ebfe1450 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec23c:	eafffbf7 	b	3eb220 <_ZN9WorldPart16LoadGraphicalMapEv+0x6d0>
  3ec240:	e51f0c24 	ldr	r0, [pc, #-3108]	; 3eb624 <_ZN9WorldPart16LoadGraphicalMapEv+0xad4>
  3ec244:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec248:	e51f2c28 	ldr	r2, [pc, #-3112]	; 3eb628 <_ZN9WorldPart16LoadGraphicalMapEv+0xad8>
  3ec24c:	e51f3c28 	ldr	r3, [pc, #-3112]	; 3eb62c <_ZN9WorldPart16LoadGraphicalMapEv+0xadc>
  3ec250:	e08f0000 	add	r0, pc, r0
  3ec254:	e08f2002 	add	r2, pc, r2
  3ec258:	e08f3003 	add	r3, pc, r3
  3ec25c:	ebfe1447 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec260:	e5953020 	ldr	r3, [r5, #32]
  3ec264:	eafffc15 	b	3eb2c0 <_ZN9WorldPart16LoadGraphicalMapEv+0x770>
  3ec268:	e51f0c40 	ldr	r0, [pc, #-3136]	; 3eb630 <_ZN9WorldPart16LoadGraphicalMapEv+0xae0>
  3ec26c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec270:	e51f2c44 	ldr	r2, [pc, #-3140]	; 3eb634 <_ZN9WorldPart16LoadGraphicalMapEv+0xae4>
  3ec274:	e51f3c44 	ldr	r3, [pc, #-3140]	; 3eb638 <_ZN9WorldPart16LoadGraphicalMapEv+0xae8>
  3ec278:	e08f0000 	add	r0, pc, r0
  3ec27c:	e08f2002 	add	r2, pc, r2
  3ec280:	e08f3003 	add	r3, pc, r3
  3ec284:	ebfe143d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec288:	e5953020 	ldr	r3, [r5, #32]
  3ec28c:	eafffc0f 	b	3eb2d0 <_ZN9WorldPart16LoadGraphicalMapEv+0x780>
  3ec290:	e51f0c5c 	ldr	r0, [pc, #-3164]	; 3eb63c <_ZN9WorldPart16LoadGraphicalMapEv+0xaec>
  3ec294:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec298:	e51f2c60 	ldr	r2, [pc, #-3168]	; 3eb640 <_ZN9WorldPart16LoadGraphicalMapEv+0xaf0>
  3ec29c:	e51f3c60 	ldr	r3, [pc, #-3168]	; 3eb644 <_ZN9WorldPart16LoadGraphicalMapEv+0xaf4>
  3ec2a0:	e08f0000 	add	r0, pc, r0
  3ec2a4:	e08f2002 	add	r2, pc, r2
  3ec2a8:	e08f3003 	add	r3, pc, r3
  3ec2ac:	ebfe1433 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec2b0:	e5953020 	ldr	r3, [r5, #32]
  3ec2b4:	eafffc0a 	b	3eb2e4 <_ZN9WorldPart16LoadGraphicalMapEv+0x794>
  3ec2b8:	e51f0c78 	ldr	r0, [pc, #-3192]	; 3eb648 <_ZN9WorldPart16LoadGraphicalMapEv+0xaf8>
  3ec2bc:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec2c0:	e51f2c7c 	ldr	r2, [pc, #-3196]	; 3eb64c <_ZN9WorldPart16LoadGraphicalMapEv+0xafc>
  3ec2c4:	e51f3c7c 	ldr	r3, [pc, #-3196]	; 3eb650 <_ZN9WorldPart16LoadGraphicalMapEv+0xb00>
  3ec2c8:	e08f0000 	add	r0, pc, r0
  3ec2cc:	e08f2002 	add	r2, pc, r2
  3ec2d0:	e08f3003 	add	r3, pc, r3
  3ec2d4:	ebfe1429 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec2d8:	e5950020 	ldr	r0, [r5, #32]
  3ec2dc:	eafffc1a 	b	3eb34c <_ZN9WorldPart16LoadGraphicalMapEv+0x7fc>
  3ec2e0:	e51f0c94 	ldr	r0, [pc, #-3220]	; 3eb654 <_ZN9WorldPart16LoadGraphicalMapEv+0xb04>
  3ec2e4:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec2e8:	e51f2c98 	ldr	r2, [pc, #-3224]	; 3eb658 <_ZN9WorldPart16LoadGraphicalMapEv+0xb08>
  3ec2ec:	e51f3c98 	ldr	r3, [pc, #-3224]	; 3eb65c <_ZN9WorldPart16LoadGraphicalMapEv+0xb0c>
  3ec2f0:	e08f0000 	add	r0, pc, r0
  3ec2f4:	e08f2002 	add	r2, pc, r2
  3ec2f8:	e08f3003 	add	r3, pc, r3
  3ec2fc:	ebfe141f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec300:	e5953020 	ldr	r3, [r5, #32]
  3ec304:	eafffc15 	b	3eb360 <_ZN9WorldPart16LoadGraphicalMapEv+0x810>
  3ec308:	e51f0cb0 	ldr	r0, [pc, #-3248]	; 3eb660 <_ZN9WorldPart16LoadGraphicalMapEv+0xb10>
  3ec30c:	e3a010a6 	mov	r1, #166	; 0xa6
  3ec310:	e51f2cb4 	ldr	r2, [pc, #-3252]	; 3eb664 <_ZN9WorldPart16LoadGraphicalMapEv+0xb14>
  3ec314:	e51f3cb4 	ldr	r3, [pc, #-3252]	; 3eb668 <_ZN9WorldPart16LoadGraphicalMapEv+0xb18>
  3ec318:	e08f0000 	add	r0, pc, r0
  3ec31c:	e08f2002 	add	r2, pc, r2
  3ec320:	e08f3003 	add	r3, pc, r3
  3ec324:	ebfe1415 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  3ec328:	e5950024 	ldr	r0, [r5, #36]
  3ec32c:	eafffe79 	b	3ebd18 <_ZN9WorldPart16LoadGraphicalMapEv+0x11c8>
  3ec330:	e51f1ccc 	ldr	r1, [pc, #-3276]	; 3eb66c <_ZN9WorldPart16LoadGraphicalMapEv+0xb1c>
  3ec334:	e1a00004 	mov	r0, r4
  3ec338:	e08f1001 	add	r1, pc, r1
  3ec33c:	eb0064c0 	bl	405644 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6appendEPKc>
  3ec340:	e595000c 	ldr	r0, [r5, #12]
  3ec344:	eafffa59 	b	3eacb0 <_ZN9WorldPart16LoadGraphicalMapEv+0x160>
  3ec348:	e51f8ce0 	ldr	r8, [pc, #-3296]	; 3eb670 <_ZN9WorldPart16LoadGraphicalMapEv+0xb20>
  3ec34c:	e79b8008 	ldr	r8, [fp, r8]
  3ec350:	e288800c 	add	r8, r8, #12	; 0xc
  3ec354:	eafffa32 	b	3eac24 <_ZN9WorldPart16LoadGraphicalMapEv+0xd4>
  3ec358:	e1a00006 	mov	r0, r6
  3ec35c:	e1a01006 	mov	r1, r6
  3ec360:	e28d2f4b 	add	r2, sp, #300	; 0x12c
  3ec364:	e1a07006 	mov	r7, r6
  3ec368:	eb008ebf 	bl	40fe6c <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep9_S_createEjjRKS2_>
  3ec36c:	e1a0a000 	mov	sl, r0
  3ec370:	e280800c 	add	r8, r0, #12	; 0xc
  3ec374:	eafffa22 	b	3eac04 <_ZN9WorldPart16LoadGraphicalMapEv+0xb4>
  3ec378:	ebfe11ab 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  3ec37c:	e2840008 	add	r0, r4, #8	; 0x8
  3ec380:	e3e01000 	mvn	r1, #0	; 0x0
  3ec384:	eb225ed5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ec388:	e3500000 	cmp	r0, #0	; 0x0
  3ec38c:	cafffe41 	bgt	3ebc98 <_ZN9WorldPart16LoadGraphicalMapEv+0x1148>
  3ec390:	e1a00004 	mov	r0, r4
  3ec394:	e3a01000 	mov	r1, #0	; 0x0
  3ec398:	ebfe7ff8 	bl	38c380 <_Z10CustomFreePvi>
  3ec39c:	eafffe3d 	b	3ebc98 <_ZN9WorldPart16LoadGraphicalMapEv+0x1148>
  3ec3a0:	e2840008 	add	r0, r4, #8	; 0x8
  3ec3a4:	e3e01000 	mvn	r1, #0	; 0x0
  3ec3a8:	eb225ecc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ec3ac:	e3500000 	cmp	r0, #0	; 0x0
  3ec3b0:	cafffcdf 	bgt	3eb734 <_ZN9WorldPart16LoadGraphicalMapEv+0xbe4>
  3ec3b4:	e1a00004 	mov	r0, r4
  3ec3b8:	e59d1058 	ldr	r1, [sp, #88]
  3ec3bc:	eb2206ec 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3ec3c0:	eafffcdb 	b	3eb734 <_ZN9WorldPart16LoadGraphicalMapEv+0xbe4>
  3ec3c4:	e2840008 	add	r0, r4, #8	; 0x8
  3ec3c8:	e3e01000 	mvn	r1, #0	; 0x0
  3ec3cc:	eb225ec3 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ec3d0:	e3500000 	cmp	r0, #0	; 0x0
  3ec3d4:	cafffd4b 	bgt	3eb908 <_ZN9WorldPart16LoadGraphicalMapEv+0xdb8>
  3ec3d8:	e1a00004 	mov	r0, r4
  3ec3dc:	e59d105c 	ldr	r1, [sp, #92]
  3ec3e0:	eb2206e3 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3ec3e4:	eafffd47 	b	3eb908 <_ZN9WorldPart16LoadGraphicalMapEv+0xdb8>
  3ec3e8:	e2870008 	add	r0, r7, #8	; 0x8
  3ec3ec:	e3e01000 	mvn	r1, #0	; 0x0
  3ec3f0:	eb225eba 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3ec3f4:	e3500000 	cmp	r0, #0	; 0x0
  3ec3f8:	cafffd3d 	bgt	3eb8f4 <_ZN9WorldPart16LoadGraphicalMapEv+0xda4>
  3ec3fc:	e1a00007 	mov	r0, r7
  3ec400:	e3a01000 	mov	r1, #0	; 0x0
  3ec404:	ebfe7fdd 	bl	38c380 <_Z10CustomFreePvi>
  3ec408:	eafffd39 	b	3eb8f4 <_ZN9WorldPart16LoadGraphicalMapEv+0xda4>
