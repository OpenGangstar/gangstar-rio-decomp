/* _Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * FillIAPArray(gameswf::ASArray*, glwt::ObjectArrayRef<iap::StoreItem*>, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23274
 * Address: 0x00599c58  Size: 0x1eb8
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:FillIAPArray
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23274
 * Status: analysis listing
 */

00599c58 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  599c58:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  599c5c:	ed2d8b06 	vstmdb	sp!, {d8-d10}
  599c60:	e24ddfe1 	sub	sp, sp, #900	; 0x384
  599c64:	e1a05001 	mov	r5, r1
  599c68:	e59fe500 	ldr	lr, [pc, #1280]	; 59a170 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x518>
  599c6c:	e58d004c 	str	r0, [sp, #76]
  599c70:	e28d4068 	add	r4, sp, #104	; 0x68
  599c74:	e59f04f8 	ldr	r0, [pc, #1272]	; 59a174 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x51c>
  599c78:	e08fe00e 	add	lr, pc, lr
  599c7c:	e59f14f4 	ldr	r1, [pc, #1268]	; 59a178 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x520>
  599c80:	e58d2034 	str	r2, [sp, #52]
  599c84:	e58d002c 	str	r0, [sp, #44]
  599c88:	e59d602c 	ldr	r6, [sp, #44]
  599c8c:	e58d1050 	str	r1, [sp, #80]
  599c90:	e08f6006 	add	r6, pc, r6
  599c94:	e58d602c 	str	r6, [sp, #44]
  599c98:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  599c9c:	e59dc02c 	ldr	ip, [sp, #44]
  599ca0:	e59da050 	ldr	sl, [sp, #80]
  599ca4:	e28d60a0 	add	r6, sp, #160	; 0xa0
  599ca8:	e59f74cc 	ldr	r7, [pc, #1228]	; 59a17c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x524>
  599cac:	e79c800a 	ldr	r8, [ip, sl]
  599cb0:	e1a0c004 	mov	ip, r4
  599cb4:	e08f7007 	add	r7, pc, r7
  599cb8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  599cbc:	e5988000 	ldr	r8, [r8]
  599cc0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  599cc4:	e58d837c 	str	r8, [sp, #892]
  599cc8:	e59f84b0 	ldr	r8, [pc, #1200]	; 59a180 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x528>
  599ccc:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  599cd0:	e8be000f 	ldm	lr!, {r0, r1, r2, r3}
  599cd4:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  599cd8:	e89e0003 	ldm	lr, {r0, r1}
  599cdc:	e88c0003 	stm	ip, {r0, r1}
  599ce0:	e1a0c006 	mov	ip, r6
  599ce4:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  599ce8:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  599cec:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
  599cf0:	e8ac000f 	stmia	ip!, {r0, r1, r2, r3}
  599cf4:	e897000f 	ldm	r7, {r0, r1, r2, r3}
  599cf8:	e28d7f5f 	add	r7, sp, #380	; 0x17c
  599cfc:	e88c000f 	stm	ip, {r0, r1, r2, r3}
  599d00:	e59f147c 	ldr	r1, [pc, #1148]	; 59a184 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x52c>
  599d04:	e59d0034 	ldr	r0, [sp, #52]
  599d08:	e08f1001 	add	r1, pc, r1
  599d0c:	ebf978e4 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  599d10:	e59f1470 	ldr	r1, [pc, #1136]	; 59a188 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x530>
  599d14:	e08f1001 	add	r1, pc, r1
  599d18:	e3500000 	cmp	r0, #0	; 0x0
  599d1c:	e59d0034 	ldr	r0, [sp, #52]
  599d20:	12864008 	addne	r4, r6, #8	; 0x8
  599d24:	02844008 	addeq	r4, r4, #8	; 0x8
  599d28:	ebf978dd 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  599d2c:	e59d004c 	ldr	r0, [sp, #76]
  599d30:	ebfffd52 	bl	599280 <_Z10EraseArrayPN7gameswf7ASArrayE>
  599d34:	e1a01005 	mov	r1, r5
  599d38:	e1a00007 	mov	r0, r7
  599d3c:	eb0d67cf 	bl	8f3c80 <_ZN4glwt12ReferencableC2ERKS0_>
  599d40:	e59d202c 	ldr	r2, [sp, #44]
  599d44:	e5953008 	ldr	r3, [r5, #8]
  599d48:	e1a00007 	mov	r0, r7
  599d4c:	e59d1034 	ldr	r1, [sp, #52]
  599d50:	e7928008 	ldr	r8, [r2, r8]
  599d54:	e58d3184 	str	r3, [sp, #388]
  599d58:	e2888008 	add	r8, r8, #8	; 0x8
  599d5c:	e58d817c 	str	r8, [sp, #380]
  599d60:	ebfffd93 	bl	5993b4 <_Z15GetMinPriceItemN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  599d64:	e1a00007 	mov	r0, r7
  599d68:	e58d817c 	str	r8, [sp, #380]
  599d6c:	eb0d6796 	bl	8f3bcc <_ZN4glwt12ReferencableD2Ev>
  599d70:	e5953004 	ldr	r3, [r5, #4]
  599d74:	ed94ab00 	vldr	d10, [r4]
  599d78:	e3530000 	cmp	r3, #0	; 0x0
  599d7c:	0a000418 	beq	59ade4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118c>
  599d80:	e5932018 	ldr	r2, [r3, #24]
  599d84:	e593301c 	ldr	r3, [r3, #28]
  599d88:	e0623003 	rsb	r3, r2, r3
  599d8c:	e1b03123 	lsrs	r3, r3, #2
  599d90:	0a000413 	beq	59ade4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118c>
  599d94:	e59f33f0 	ldr	r3, [pc, #1008]	; 59a18c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x534>
  599d98:	e2858008 	add	r8, r5, #8	; 0x8
  599d9c:	e3a06000 	mov	r6, #0	; 0x0
  599da0:	e58d6028 	str	r6, [sp, #40]
  599da4:	e08f3003 	add	r3, pc, r3
  599da8:	e58d3060 	str	r3, [sp, #96]
  599dac:	e59f33dc 	ldr	r3, [pc, #988]	; 59a190 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x538>
  599db0:	e59d7060 	ldr	r7, [sp, #96]
  599db4:	e08f3003 	add	r3, pc, r3
  599db8:	e58d3054 	str	r3, [sp, #84]
  599dbc:	e59f33d0 	ldr	r3, [pc, #976]	; 59a194 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x53c>
  599dc0:	e2877001 	add	r7, r7, #1	; 0x1
  599dc4:	e58d6040 	str	r6, [sp, #64]
  599dc8:	e58d7064 	str	r7, [sp, #100]
  599dcc:	e58d303c 	str	r3, [sp, #60]
  599dd0:	e59f33c0 	ldr	r3, [pc, #960]	; 59a198 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x540>
  599dd4:	e08f3003 	add	r3, pc, r3
  599dd8:	e58d3058 	str	r3, [sp, #88]
  599ddc:	e59f33b8 	ldr	r3, [pc, #952]	; 59a19c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x544>
  599de0:	e08f3003 	add	r3, pc, r3
  599de4:	e58d305c 	str	r3, [sp, #92]
  599de8:	eb131c5a 	bl	a60f58 <_ZN3iap10InAppStore16GetStoreInstanceEv>
  599dec:	e5953004 	ldr	r3, [r5, #4]
  599df0:	e3530000 	cmp	r3, #0	; 0x0
  599df4:	e1a04000 	mov	r4, r0
  599df8:	0a000005 	beq	599e14 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1bc>
  599dfc:	e593201c 	ldr	r2, [r3, #28]
  599e00:	e5933018 	ldr	r3, [r3, #24]
  599e04:	e0632002 	rsb	r2, r3, r2
  599e08:	e1560142 	cmp	r6, r2, asr #2
  599e0c:	30833106 	addcc	r3, r3, r6, lsl #2
  599e10:	3a000000 	bcc	599e18 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1c0>
  599e14:	e1a03008 	mov	r3, r8
  599e18:	e5930000 	ldr	r0, [r3]
  599e1c:	eb131093 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  599e20:	e1a01000 	mov	r1, r0
  599e24:	e1a00004 	mov	r0, r4
  599e28:	eb1320d0 	bl	a62170 <_ZN3iap10InAppStore11GetItemInfoEPKc>
  599e2c:	e1a0a000 	mov	sl, r0
  599e30:	eb13108e 	bl	a5e070 <_ZNK3iap9StoreItem6GetUidEv>
  599e34:	e59d102c 	ldr	r1, [sp, #44]
  599e38:	e59dc03c 	ldr	ip, [sp, #60]
  599e3c:	e791300c 	ldr	r3, [r1, ip]
  599e40:	e5931000 	ldr	r1, [r3]
  599e44:	ebf75afb 	bl	370a38 <strcmp@plt>
  599e48:	e35a0000 	cmp	sl, #0	; 0x0
  599e4c:	0a0003d8 	beq	59adb4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x115c>
  599e50:	e2707001 	rsbs	r7, r0, #1	; 0x1
  599e54:	33a07000 	movcc	r7, #0	; 0x0
  599e58:	e3570000 	cmp	r7, #0	; 0x0
  599e5c:	0a0003f9 	beq	59ae48 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x11f0>
  599e60:	e3a01000 	mov	r1, #0	; 0x0
  599e64:	e3a0003c 	mov	r0, #60	; 0x3c
  599e68:	eb0fb37c 	bl	986c60 <_ZnwjN7gameswf7MemHintE>
  599e6c:	e3a01000 	mov	r1, #0	; 0x0
  599e70:	e1a04000 	mov	r4, r0
  599e74:	eb10c30b 	bl	9caaa8 <_ZN7gameswf8ASObjectC1EPNS_6PlayerE>
  599e78:	e3540000 	cmp	r4, #0	; 0x0
  599e7c:	e3a03005 	mov	r3, #5	; 0x5
  599e80:	e58d4174 	str	r4, [sp, #372]
  599e84:	e5cd3170 	strb	r3, [sp, #368]
  599e88:	e3a03000 	mov	r3, #0	; 0x0
  599e8c:	e5cd3171 	strb	r3, [sp, #369]
  599e90:	0a000001 	beq	599e9c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x244>
  599e94:	e1a00004 	mov	r0, r4
  599e98:	eb0fbf7e 	bl	989c98 <_ZNK7gameswf10RefCounted6addRefEv>
  599e9c:	e5943000 	ldr	r3, [r4]
  599ea0:	e28dbfda 	add	fp, sp, #872	; 0x368
  599ea4:	e1a0000b 	mov	r0, fp
  599ea8:	e3a01003 	mov	r1, #3	; 0x3
  599eac:	e28d9f59 	add	r9, sp, #356	; 0x164
  599eb0:	e593301c 	ldr	r3, [r3, #28]
  599eb4:	e58d3024 	str	r3, [sp, #36]
  599eb8:	e3a03001 	mov	r3, #1	; 0x1
  599ebc:	e5cd3368 	strb	r3, [sp, #872]
  599ec0:	e3a03000 	mov	r3, #0	; 0x0
  599ec4:	e5cd3369 	strb	r3, [sp, #873]
  599ec8:	eb0fb3d6 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  599ecc:	e5ddc368 	ldrb	ip, [sp, #872]
  599ed0:	e3a01004 	mov	r1, #4	; 0x4
  599ed4:	e59d2054 	ldr	r2, [sp, #84]
  599ed8:	e6af307c 	sxtb	r3, ip
  599edc:	e3730001 	cmn	r3, #1	; 0x1
  599ee0:	128b0001 	addne	r0, fp, #1	; 0x1
  599ee4:	059d0374 	ldreq	r0, [sp, #884]
  599ee8:	eb0fc130 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  599eec:	eddd6a0a 	flds	s13, [sp, #40]
  599ef0:	eeb87be6 	fsitod	d7, s13
  599ef4:	e59d2378 	ldr	r2, [sp, #888]
  599ef8:	e3e00000 	mvn	r0, #0	; 0x0
  599efc:	e28dcf62 	add	ip, sp, #392	; 0x188
  599f00:	e7d72010 	bfi	r2, r0, #0, #24
  599f04:	e30f3e08 	movw	r3, #65032	; 0xfe08
  599f08:	e58d2378 	str	r2, [sp, #888]
  599f0c:	e34f3fff 	movt	r3, #65535	; 0xffff
  599f10:	e1a02c22 	lsr	r2, r2, #24
  599f14:	e3a00002 	mov	r0, #2	; 0x2
  599f18:	e7c0201f 	bfc	r2, #0, #1
  599f1c:	e5cd0164 	strb	r0, [sp, #356]
  599f20:	e5cd237b 	strb	r2, [sp, #891]
  599f24:	e3a02000 	mov	r2, #0	; 0x0
  599f28:	ec510b17 	vmov	r0, r1, d7
  599f2c:	e5cd2165 	strb	r2, [sp, #357]
  599f30:	e28d2d0e 	add	r2, sp, #896	; 0x380
  599f34:	e18200f3 	strd	r0, [r2, r3]
  599f38:	e89c0003 	ldm	ip, {r0, r1}
  599f3c:	e2893004 	add	r3, r9, #4	; 0x4
  599f40:	e1a02009 	mov	r2, r9
  599f44:	e8830003 	stm	r3, {r0, r1}
  599f48:	e1a0100b 	mov	r1, fp
  599f4c:	e59d3024 	ldr	r3, [sp, #36]
  599f50:	e1a00004 	mov	r0, r4
  599f54:	e12fff33 	blx	r3
  599f58:	e1a00009 	mov	r0, r9
  599f5c:	eb11fa59 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  599f60:	e5ddc368 	ldrb	ip, [sp, #872]
  599f64:	e6af307c 	sxtb	r3, ip
  599f68:	e3730001 	cmn	r3, #1	; 0x1
  599f6c:	0a000526 	beq	59b40c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17b4>
  599f70:	e5943000 	ldr	r3, [r4]
  599f74:	e28d9fd5 	add	r9, sp, #852	; 0x354
  599f78:	e1a00009 	mov	r0, r9
  599f7c:	e3a01008 	mov	r1, #8	; 0x8
  599f80:	e28dbf56 	add	fp, sp, #344	; 0x158
  599f84:	e593301c 	ldr	r3, [r3, #28]
  599f88:	e58d3024 	str	r3, [sp, #36]
  599f8c:	e3a03001 	mov	r3, #1	; 0x1
  599f90:	e5cd3354 	strb	r3, [sp, #852]
  599f94:	e3a03000 	mov	r3, #0	; 0x0
  599f98:	e5cd3355 	strb	r3, [sp, #853]
  599f9c:	eb0fb3a1 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  599fa0:	e5dd0354 	ldrb	r0, [sp, #852]
  599fa4:	e3a01009 	mov	r1, #9	; 0x9
  599fa8:	e59d2058 	ldr	r2, [sp, #88]
  599fac:	e6af3070 	sxtb	r3, r0
  599fb0:	e3730001 	cmn	r3, #1	; 0x1
  599fb4:	12890001 	addne	r0, r9, #1	; 0x1
  599fb8:	059d0360 	ldreq	r0, [sp, #864]
  599fbc:	eb0fc0fb 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  599fc0:	e59d3364 	ldr	r3, [sp, #868]
  599fc4:	e3e02000 	mvn	r2, #0	; 0x0
  599fc8:	e1a01009 	mov	r1, r9
  599fcc:	e7d73012 	bfi	r3, r2, #0, #24
  599fd0:	e58d3364 	str	r3, [sp, #868]
  599fd4:	e1a0200b 	mov	r2, fp
  599fd8:	e3a00001 	mov	r0, #1	; 0x1
  599fdc:	e1a03c23 	lsr	r3, r3, #24
  599fe0:	e5cd0158 	strb	r0, [sp, #344]
  599fe4:	e7c0301f 	bfc	r3, #0, #1
  599fe8:	e5cd715c 	strb	r7, [sp, #348]
  599fec:	e5cd3367 	strb	r3, [sp, #871]
  599ff0:	e1a00004 	mov	r0, r4
  599ff4:	e3a03000 	mov	r3, #0	; 0x0
  599ff8:	e5cd3159 	strb	r3, [sp, #345]
  599ffc:	e59d3024 	ldr	r3, [sp, #36]
  59a000:	e12fff33 	blx	r3
  59a004:	e1a0000b 	mov	r0, fp
  59a008:	eb11fa2e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59a00c:	e5ddc354 	ldrb	ip, [sp, #852]
  59a010:	e6af307c 	sxtb	r3, ip
  59a014:	e3730001 	cmn	r3, #1	; 0x1
  59a018:	0a0004ff 	beq	59b41c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17c4>
  59a01c:	e59d105c 	ldr	r1, [sp, #92]
  59a020:	e1a0000a 	mov	r0, sl
  59a024:	eb1311c7 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  59a028:	e2501000 	subs	r1, r0, #0	; 0x0
  59a02c:	0a000502 	beq	59b43c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17e4>
  59a030:	e58d101c 	str	r1, [sp, #28]
  59a034:	ebf7594a 	bl	370564 <strlen@plt>
  59a038:	e59d101c 	ldr	r1, [sp, #28]
  59a03c:	e0810000 	add	r0, r1, r0
  59a040:	e1510000 	cmp	r1, r0
  59a044:	0a0005c6 	beq	59b764 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b0c>
  59a048:	e061a000 	rsb	sl, r1, r0
  59a04c:	e37a0113 	cmn	sl, #-1073741820	; 0xc0000004
  59a050:	8a000696 	bhi	59bab0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e58>
  59a054:	e28ab01d 	add	fp, sl, #29	; 0x1d
  59a058:	e28a000d 	add	r0, sl, #13	; 0xd
  59a05c:	e35a0000 	cmp	sl, #0	; 0x0
  59a060:	135b0a01 	cmpne	fp, #4096	; 0x1000
  59a064:	91a0b00a 	movls	fp, sl
  59a068:	9a000007 	bls	59a08c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x434>
  59a06c:	e1a0ba0b 	lsl	fp, fp, #20
  59a070:	e28a3a01 	add	r3, sl, #4096	; 0x1000
  59a074:	e1a0ba2b 	lsr	fp, fp, #20
  59a078:	e06bb003 	rsb	fp, fp, r3
  59a07c:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  59a080:	e15b0003 	cmp	fp, r3
  59a084:	21a0b003 	movcs	fp, r3
  59a088:	e28b000d 	add	r0, fp, #13	; 0xd
  59a08c:	e58d101c 	str	r1, [sp, #28]
  59a090:	ebf7c8b4 	bl	38c368 <_Z11CustomAllocj>
  59a094:	e35a0001 	cmp	sl, #1	; 0x1
  59a098:	e3a03000 	mov	r3, #0	; 0x0
  59a09c:	e580b004 	str	fp, [r0, #4]
  59a0a0:	e1a09000 	mov	r9, r0
  59a0a4:	e5803008 	str	r3, [r0, #8]
  59a0a8:	e280b00c 	add	fp, r0, #12	; 0xc
  59a0ac:	e59d101c 	ldr	r1, [sp, #28]
  59a0b0:	0a0004ca 	beq	59b3e0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1788>
  59a0b4:	e1a0000b 	mov	r0, fp
  59a0b8:	e1a0200a 	mov	r2, sl
  59a0bc:	ebf75bbc 	bl	370fb4 <memcpy@plt>
  59a0c0:	e3a03000 	mov	r3, #0	; 0x0
  59a0c4:	e589a000 	str	sl, [r9]
  59a0c8:	e5893008 	str	r3, [r9, #8]
  59a0cc:	e7cb300a 	strb	r3, [fp, sl]
  59a0d0:	e3a00011 	mov	r0, #17	; 0x11
  59a0d4:	e58db1e4 	str	fp, [sp, #484]
  59a0d8:	ebf7c8a2 	bl	38c368 <_Z11CustomAllocj>
  59a0dc:	e59f10bc 	ldr	r1, [pc, #188]	; 59a1a0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x548>
  59a0e0:	e3a0b004 	mov	fp, #4	; 0x4
  59a0e4:	e3a02000 	mov	r2, #0	; 0x0
  59a0e8:	e08f1001 	add	r1, pc, r1
  59a0ec:	e280900c 	add	r9, r0, #12	; 0xc
  59a0f0:	e1a0a000 	mov	sl, r0
  59a0f4:	e5802008 	str	r2, [r0, #8]
  59a0f8:	e1a0200b 	mov	r2, fp
  59a0fc:	e580b004 	str	fp, [r0, #4]
  59a100:	e1a00009 	mov	r0, r9
  59a104:	ebf75baa 	bl	370fb4 <memcpy@plt>
  59a108:	e58ab000 	str	fp, [sl]
  59a10c:	e3a03000 	mov	r3, #0	; 0x0
  59a110:	e58a3008 	str	r3, [sl, #8]
  59a114:	e5c93004 	strb	r3, [r9, #4]
  59a118:	e58d91e0 	str	r9, [sp, #480]
  59a11c:	e519200c 	ldr	r2, [r9, #-12]
  59a120:	e59d91e4 	ldr	r9, [sp, #484]
  59a124:	e1520003 	cmp	r2, r3
  59a128:	e519c00c 	ldr	ip, [r9, #-12]
  59a12c:	0a0003c7 	beq	59b050 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x13f8>
  59a130:	e152000c 	cmp	r2, ip
  59a134:	8a0004db 	bhi	59b4a8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1850>
  59a138:	e1da30dc 	ldrsb	r3, [sl, #12]
  59a13c:	e062c00c 	rsb	ip, r2, ip
  59a140:	e28aa00d 	add	sl, sl, #13	; 0xd
  59a144:	e2422001 	sub	r2, r2, #1	; 0x1
  59a148:	e58da024 	str	sl, [sp, #36]
  59a14c:	e3a0b000 	mov	fp, #0	; 0x0
  59a150:	e58d8030 	str	r8, [sp, #48]
  59a154:	e1a0a004 	mov	sl, r4
  59a158:	e58d7038 	str	r7, [sp, #56]
  59a15c:	e1a08006 	mov	r8, r6
  59a160:	e58d2020 	str	r2, [sp, #32]
  59a164:	e1a0700c 	mov	r7, ip
  59a168:	e1a06003 	mov	r6, r3
  59a16c:	ea00001d 	b	59a1e8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x590>
  59a170:	007b7a38 	.word	0x007b7a38
  59a174:	008eb814 	.word	0x008eb814
  59a178:	00004038 	.word	0x00004038
  59a17c:	007b7a6c 	.word	0x007b7a6c
  59a180:	000044d0 	.word	0x000044d0
  59a184:	007b5080 	.word	0x007b5080
  59a188:	007b5074 	.word	0x007b5074
  59a18c:	007fbf60 	.word	0x007fbf60
  59a190:	007b5dd4 	.word	0x007b5dd4
  59a194:	00000674 	.word	0x00000674
  59a198:	007b5db8 	.word	0x007b5db8
  59a19c:	007b6424 	.word	0x007b6424
  59a1a0:	007b5ab0 	.word	0x007b5ab0
  59a1a4:	000041b8 	.word	0x000041b8
  59a1a8:	007b5ee0 	.word	0x007b5ee0
  59a1ac:	007da18c 	.word	0x007da18c
  59a1b0:	007b57c8 	.word	0x007b57c8
  59a1b4:	007b56cc 	.word	0x007b56cc
  59a1b8:	0000079c 	.word	0x0000079c
  59a1bc:	007b5520 	.word	0x007b5520
  59a1c0:	007b547c 	.word	0x007b547c
  59a1c4:	007d9d60 	.word	0x007d9d60
  59a1c8:	007fa684 	.word	0x007fa684
  59a1cc:	007b514c 	.word	0x007b514c
  59a1d0:	007b5108 	.word	0x007b5108
  59a1d4:	007fcbc4 	.word	0x007fcbc4
  59a1d8:	007fcb74 	.word	0x007fcb74
  59a1dc:	e1570004 	cmp	r7, r4
  59a1e0:	3a0004ac 	bcc	59b498 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1840>
  59a1e4:	e1a0b004 	mov	fp, r4
  59a1e8:	e0d930d1 	ldrsb	r3, [r9], #1
  59a1ec:	e28b4001 	add	r4, fp, #1	; 0x1
  59a1f0:	e1530006 	cmp	r3, r6
  59a1f4:	1afffff8 	bne	59a1dc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x584>
  59a1f8:	e1a00009 	mov	r0, r9
  59a1fc:	e59d1024 	ldr	r1, [sp, #36]
  59a200:	e59d2020 	ldr	r2, [sp, #32]
  59a204:	ebf75ac2 	bl	370d14 <memcmp@plt>
  59a208:	e3500000 	cmp	r0, #0	; 0x0
  59a20c:	1afffff2 	bne	59a1dc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x584>
  59a210:	e35b0000 	cmp	fp, #0	; 0x0
  59a214:	e1a06008 	mov	r6, r8
  59a218:	e59d7038 	ldr	r7, [sp, #56]
  59a21c:	e1a0400a 	mov	r4, sl
  59a220:	e59d8030 	ldr	r8, [sp, #48]
  59a224:	ba00049f 	blt	59b4a8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1850>
  59a228:	e59d1064 	ldr	r1, [sp, #100]
  59a22c:	e28d2f8d 	add	r2, sp, #564	; 0x234
  59a230:	e59d0060 	ldr	r0, [sp, #96]
  59a234:	ebfbdda8 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  59a238:	e59d21e4 	ldr	r2, [sp, #484]
  59a23c:	e242a00c 	sub	sl, r2, #12	; 0xc
  59a240:	e240300c 	sub	r3, r0, #12	; 0xc
  59a244:	e58d3020 	str	r3, [sp, #32]
  59a248:	e510c00c 	ldr	ip, [r0, #-12]
  59a24c:	e1a09000 	mov	r9, r0
  59a250:	e58da024 	str	sl, [sp, #36]
  59a254:	e512100c 	ldr	r1, [r2, #-12]
  59a258:	e59d31e0 	ldr	r3, [sp, #480]
  59a25c:	e15b0001 	cmp	fp, r1
  59a260:	e513e00c 	ldr	lr, [r3, #-12]
  59a264:	8a000617 	bhi	59bac8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e70>
  59a268:	e30f3ffc 	movw	r3, #65532	; 0xfffc
  59a26c:	e06ba001 	rsb	sl, fp, r1
  59a270:	e3433fff 	movt	r3, #16383	; 0x3fff
  59a274:	e15a000e 	cmp	sl, lr
  59a278:	21a0a00e 	movcs	sl, lr
  59a27c:	e0613003 	rsb	r3, r1, r3
  59a280:	e083300a 	add	r3, r3, sl
  59a284:	e15c0003 	cmp	ip, r3
  59a288:	8a00060b 	bhi	59babc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e64>
  59a28c:	e1500002 	cmp	r0, r2
  59a290:	3a000002 	bcc	59a2a0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x648>
  59a294:	e0821001 	add	r1, r2, r1
  59a298:	e1500001 	cmp	r0, r1
  59a29c:	9a000500 	bls	59b6a4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1a4c>
  59a2a0:	e1a0300c 	mov	r3, ip
  59a2a4:	e1a0200a 	mov	r2, sl
  59a2a8:	e28d0f79 	add	r0, sp, #484	; 0x1e4
  59a2ac:	e1a0100b 	mov	r1, fp
  59a2b0:	e58dc01c 	str	ip, [sp, #28]
  59a2b4:	ebfae731 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59a2b8:	e59dc01c 	ldr	ip, [sp, #28]
  59a2bc:	e35c0000 	cmp	ip, #0	; 0x0
  59a2c0:	1a00059e 	bne	59b940 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ce8>
  59a2c4:	e51fc128 	ldr	ip, [pc, #-296]	; 59a1a4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x54c>
  59a2c8:	e59d002c 	ldr	r0, [sp, #44]
  59a2cc:	e59d1020 	ldr	r1, [sp, #32]
  59a2d0:	e58dc030 	str	ip, [sp, #48]
  59a2d4:	e790000c 	ldr	r0, [r0, ip]
  59a2d8:	e1510000 	cmp	r1, r0
  59a2dc:	e58d0024 	str	r0, [sp, #36]
  59a2e0:	1a000601 	bne	59baec <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e94>
  59a2e4:	e5943000 	ldr	r3, [r4]
  59a2e8:	e28d9d0d 	add	r9, sp, #832	; 0x340
  59a2ec:	e1a00009 	mov	r0, r9
  59a2f0:	e3a01005 	mov	r1, #5	; 0x5
  59a2f4:	e593b01c 	ldr	fp, [r3, #28]
  59a2f8:	e3a03001 	mov	r3, #1	; 0x1
  59a2fc:	e5cd3340 	strb	r3, [sp, #832]
  59a300:	e3a03000 	mov	r3, #0	; 0x0
  59a304:	e5cd3341 	strb	r3, [sp, #833]
  59a308:	eb0fb2c6 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59a30c:	e5dd2340 	ldrb	r2, [sp, #832]
  59a310:	e3a01006 	mov	r1, #6	; 0x6
  59a314:	e6af3072 	sxtb	r3, r2
  59a318:	e51f2178 	ldr	r2, [pc, #-376]	; 59a1a8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x550>
  59a31c:	e3730001 	cmn	r3, #1	; 0x1
  59a320:	12890001 	addne	r0, r9, #1	; 0x1
  59a324:	e08f2002 	add	r2, pc, r2
  59a328:	059d034c 	ldreq	r0, [sp, #844]
  59a32c:	eb0fc01f 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59a330:	e59d3350 	ldr	r3, [sp, #848]
  59a334:	e3e02000 	mvn	r2, #0	; 0x0
  59a338:	e3570000 	cmp	r7, #0	; 0x0
  59a33c:	e7d73012 	bfi	r3, r2, #0, #24
  59a340:	e58d3350 	str	r3, [sp, #848]
  59a344:	059d11e4 	ldreq	r1, [sp, #484]
  59a348:	e1a03c23 	lsr	r3, r3, #24
  59a34c:	e7c0301f 	bfc	r3, #0, #1
  59a350:	e5cd3353 	strb	r3, [sp, #851]
  59a354:	151f11b0 	ldrne	r1, [pc, #-432]	; 59a1ac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x554>
  59a358:	108f1001 	addne	r1, pc, r1
  59a35c:	e28daf53 	add	sl, sp, #332	; 0x14c
  59a360:	e3a03000 	mov	r3, #0	; 0x0
  59a364:	e1a0000a 	mov	r0, sl
  59a368:	e5cd314d 	strb	r3, [sp, #333]
  59a36c:	e5cd314c 	strb	r3, [sp, #332]
  59a370:	eb11fbcd 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59a374:	e1a0200a 	mov	r2, sl
  59a378:	e1a01009 	mov	r1, r9
  59a37c:	e1a00004 	mov	r0, r4
  59a380:	e12fff3b 	blx	fp
  59a384:	e1a0000a 	mov	r0, sl
  59a388:	eb11f94e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59a38c:	e5dda340 	ldrb	sl, [sp, #832]
  59a390:	e6af307a 	sxtb	r3, sl
  59a394:	e3730001 	cmn	r3, #1	; 0x1
  59a398:	0a00042e 	beq	59b458 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1800>
  59a39c:	e5943000 	ldr	r3, [r4]
  59a3a0:	e28d9fcb 	add	r9, sp, #812	; 0x32c
  59a3a4:	e1a00009 	mov	r0, r9
  59a3a8:	e3a0100e 	mov	r1, #14	; 0xe
  59a3ac:	e593301c 	ldr	r3, [r3, #28]
  59a3b0:	e58d3020 	str	r3, [sp, #32]
  59a3b4:	e3a03001 	mov	r3, #1	; 0x1
  59a3b8:	e5cd332c 	strb	r3, [sp, #812]
  59a3bc:	e3a03000 	mov	r3, #0	; 0x0
  59a3c0:	e5cd332d 	strb	r3, [sp, #813]
  59a3c4:	eb0fb297 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59a3c8:	e5ddc32c 	ldrb	ip, [sp, #812]
  59a3cc:	e3a0100f 	mov	r1, #15	; 0xf
  59a3d0:	e51f2228 	ldr	r2, [pc, #-552]	; 59a1b0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x558>
  59a3d4:	e6af307c 	sxtb	r3, ip
  59a3d8:	e08f2002 	add	r2, pc, r2
  59a3dc:	e3730001 	cmn	r3, #1	; 0x1
  59a3e0:	12890001 	addne	r0, r9, #1	; 0x1
  59a3e4:	059d0338 	ldreq	r0, [sp, #824]
  59a3e8:	eb0fbff0 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59a3ec:	e59d333c 	ldr	r3, [sp, #828]
  59a3f0:	e5952004 	ldr	r2, [r5, #4]
  59a3f4:	e3e01000 	mvn	r1, #0	; 0x0
  59a3f8:	e7d73011 	bfi	r3, r1, #0, #24
  59a3fc:	e58d333c 	str	r3, [sp, #828]
  59a400:	e3520000 	cmp	r2, #0	; 0x0
  59a404:	e1a03c23 	lsr	r3, r3, #24
  59a408:	e7c0301f 	bfc	r3, #0, #1
  59a40c:	e5cd333f 	strb	r3, [sp, #831]
  59a410:	0a000005 	beq	59a42c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7d4>
  59a414:	e592301c 	ldr	r3, [r2, #28]
  59a418:	e5922018 	ldr	r2, [r2, #24]
  59a41c:	e0623003 	rsb	r3, r2, r3
  59a420:	e1560143 	cmp	r6, r3, asr #2
  59a424:	30822106 	addcc	r2, r2, r6, lsl #2
  59a428:	3a000000 	bcc	59a430 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x7d8>
  59a42c:	e1a02008 	mov	r2, r8
  59a430:	e5920000 	ldr	r0, [r2]
  59a434:	e28dad05 	add	sl, sp, #320	; 0x140
  59a438:	eb13139c 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  59a43c:	e59d2040 	ldr	r2, [sp, #64]
  59a440:	e59d1034 	ldr	r1, [sp, #52]
  59a444:	e3a0b000 	mov	fp, #0	; 0x0
  59a448:	e58d7000 	str	r7, [sp]
  59a44c:	e1a03000 	mov	r3, r0
  59a450:	e28d0f77 	add	r0, sp, #476	; 0x1dc
  59a454:	ebfffd86 	bl	599a74 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib>
  59a458:	e1a0000a 	mov	r0, sl
  59a45c:	e59d11dc 	ldr	r1, [sp, #476]
  59a460:	e5cdb140 	strb	fp, [sp, #320]
  59a464:	e5cdb141 	strb	fp, [sp, #321]
  59a468:	eb11fb8f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59a46c:	e1a0200a 	mov	r2, sl
  59a470:	e1a01009 	mov	r1, r9
  59a474:	e59d3020 	ldr	r3, [sp, #32]
  59a478:	e1a00004 	mov	r0, r4
  59a47c:	e12fff33 	blx	r3
  59a480:	e1a0000a 	mov	r0, sl
  59a484:	eb11f90f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59a488:	e59da1dc 	ldr	sl, [sp, #476]
  59a48c:	e59dc024 	ldr	ip, [sp, #36]
  59a490:	e24aa00c 	sub	sl, sl, #12	; 0xc
  59a494:	e15a000c 	cmp	sl, ip
  59a498:	1a000571 	bne	59ba64 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e0c>
  59a49c:	e5dd032c 	ldrb	r0, [sp, #812]
  59a4a0:	e6af3070 	sxtb	r3, r0
  59a4a4:	e3730001 	cmn	r3, #1	; 0x1
  59a4a8:	0a0003e6 	beq	59b448 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17f0>
  59a4ac:	e5943000 	ldr	r3, [r4]
  59a4b0:	e28d9fc6 	add	r9, sp, #792	; 0x318
  59a4b4:	e1a00009 	mov	r0, r9
  59a4b8:	e3a0100c 	mov	r1, #12	; 0xc
  59a4bc:	e593301c 	ldr	r3, [r3, #28]
  59a4c0:	e58d3020 	str	r3, [sp, #32]
  59a4c4:	e3a03001 	mov	r3, #1	; 0x1
  59a4c8:	e5cd3318 	strb	r3, [sp, #792]
  59a4cc:	e3a03000 	mov	r3, #0	; 0x0
  59a4d0:	e5cd3319 	strb	r3, [sp, #793]
  59a4d4:	eb0fb253 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59a4d8:	e5dd1318 	ldrb	r1, [sp, #792]
  59a4dc:	e51f2330 	ldr	r2, [pc, #-816]	; 59a1b4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x55c>
  59a4e0:	e6af3071 	sxtb	r3, r1
  59a4e4:	e08f2002 	add	r2, pc, r2
  59a4e8:	e3730001 	cmn	r3, #1	; 0x1
  59a4ec:	e3a0100d 	mov	r1, #13	; 0xd
  59a4f0:	12890001 	addne	r0, r9, #1	; 0x1
  59a4f4:	059d0324 	ldreq	r0, [sp, #804]
  59a4f8:	eb0fbfac 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59a4fc:	e59d3328 	ldr	r3, [sp, #808]
  59a500:	e5952004 	ldr	r2, [r5, #4]
  59a504:	e3e01000 	mvn	r1, #0	; 0x0
  59a508:	e7d73011 	bfi	r3, r1, #0, #24
  59a50c:	e58d3328 	str	r3, [sp, #808]
  59a510:	e3520000 	cmp	r2, #0	; 0x0
  59a514:	e1a03c23 	lsr	r3, r3, #24
  59a518:	e7c0301f 	bfc	r3, #0, #1
  59a51c:	e5cd332b 	strb	r3, [sp, #811]
  59a520:	0a000005 	beq	59a53c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8e4>
  59a524:	e592301c 	ldr	r3, [r2, #28]
  59a528:	e5922018 	ldr	r2, [r2, #24]
  59a52c:	e0623003 	rsb	r3, r2, r3
  59a530:	e1560143 	cmp	r6, r3, asr #2
  59a534:	30822106 	addcc	r2, r2, r6, lsl #2
  59a538:	3a000000 	bcc	59a540 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x8e8>
  59a53c:	e1a02008 	mov	r2, r8
  59a540:	e5920000 	ldr	r0, [r2]
  59a544:	eb131359 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  59a548:	e3570000 	cmp	r7, #0	; 0x0
  59a54c:	e1a0a000 	mov	sl, r0
  59a550:	13a00000 	movne	r0, #0	; 0x0
  59a554:	0a00038e 	beq	59b394 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x173c>
  59a558:	e080300a 	add	r3, r0, sl
  59a55c:	e59d2040 	ldr	r2, [sp, #64]
  59a560:	e28daf4d 	add	sl, sp, #308	; 0x134
  59a564:	e28d0f76 	add	r0, sp, #472	; 0x1d8
  59a568:	e59d1034 	ldr	r1, [sp, #52]
  59a56c:	e3a0b000 	mov	fp, #0	; 0x0
  59a570:	e58d7000 	str	r7, [sp]
  59a574:	ebfffd3e 	bl	599a74 <_Z12FormatAmountRKSbIcSt11char_traitsIcE13GameAllocatorIcEEiib>
  59a578:	e1a0000a 	mov	r0, sl
  59a57c:	e59d11d8 	ldr	r1, [sp, #472]
  59a580:	e5cdb134 	strb	fp, [sp, #308]
  59a584:	e5cdb135 	strb	fp, [sp, #309]
  59a588:	eb11fb47 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59a58c:	e1a0200a 	mov	r2, sl
  59a590:	e1a01009 	mov	r1, r9
  59a594:	e59d3020 	ldr	r3, [sp, #32]
  59a598:	e1a00004 	mov	r0, r4
  59a59c:	e12fff33 	blx	r3
  59a5a0:	e1a0000a 	mov	r0, sl
  59a5a4:	eb11f8c7 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59a5a8:	e59da1d8 	ldr	sl, [sp, #472]
  59a5ac:	e59dc024 	ldr	ip, [sp, #36]
  59a5b0:	e24aa00c 	sub	sl, sl, #12	; 0xc
  59a5b4:	e15a000c 	cmp	sl, ip
  59a5b8:	1a000520 	bne	59ba40 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1de8>
  59a5bc:	e5dd0318 	ldrb	r0, [sp, #792]
  59a5c0:	e6af3070 	sxtb	r3, r0
  59a5c4:	e3730001 	cmn	r3, #1	; 0x1
  59a5c8:	0a0003a6 	beq	59b468 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1810>
  59a5cc:	e5953004 	ldr	r3, [r5, #4]
  59a5d0:	e3530000 	cmp	r3, #0	; 0x0
  59a5d4:	0a000005 	beq	59a5f0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x998>
  59a5d8:	e593201c 	ldr	r2, [r3, #28]
  59a5dc:	e5933018 	ldr	r3, [r3, #24]
  59a5e0:	e0632002 	rsb	r2, r3, r2
  59a5e4:	e1560142 	cmp	r6, r2, asr #2
  59a5e8:	30833106 	addcc	r3, r3, r6, lsl #2
  59a5ec:	3a000000 	bcc	59a5f4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x99c>
  59a5f0:	e1a03008 	mov	r3, r8
  59a5f4:	e5930000 	ldr	r0, [r3]
  59a5f8:	eb13132c 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  59a5fc:	e5953004 	ldr	r3, [r5, #4]
  59a600:	e3530000 	cmp	r3, #0	; 0x0
  59a604:	e1a0a000 	mov	sl, r0
  59a608:	0a000005 	beq	59a624 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9cc>
  59a60c:	e593201c 	ldr	r2, [r3, #28]
  59a610:	e5933018 	ldr	r3, [r3, #24]
  59a614:	e0632002 	rsb	r2, r3, r2
  59a618:	e1560142 	cmp	r6, r2, asr #2
  59a61c:	30833106 	addcc	r3, r3, r6, lsl #2
  59a620:	3a000000 	bcc	59a628 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9d0>
  59a624:	e1a03008 	mov	r3, r8
  59a628:	e5930000 	ldr	r0, [r3]
  59a62c:	eb13131f 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  59a630:	e3570000 	cmp	r7, #0	; 0x0
  59a634:	e1a0b000 	mov	fp, r0
  59a638:	13a00000 	movne	r0, #0	; 0x0
  59a63c:	0a000347 	beq	59b360 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1708>
  59a640:	e59dc02c 	ldr	ip, [sp, #44]
  59a644:	e080200b 	add	r2, r0, fp
  59a648:	e51f9498 	ldr	r9, [pc, #-1176]	; 59a1b8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x560>
  59a64c:	e15a0002 	cmp	sl, r2
  59a650:	a3a02000 	movge	r2, #0	; 0x0
  59a654:	b3a02001 	movlt	r2, #1	; 0x1
  59a658:	e28dafc1 	add	sl, sp, #772	; 0x304
  59a65c:	e3a01013 	mov	r1, #19	; 0x13
  59a660:	e1a0000a 	mov	r0, sl
  59a664:	e28dbf4a 	add	fp, sp, #296	; 0x128
  59a668:	e79c3009 	ldr	r3, [ip, r9]
  59a66c:	e5c32000 	strb	r2, [r3]
  59a670:	e5943000 	ldr	r3, [r4]
  59a674:	e593301c 	ldr	r3, [r3, #28]
  59a678:	e58d3020 	str	r3, [sp, #32]
  59a67c:	e3a03001 	mov	r3, #1	; 0x1
  59a680:	e5cd3304 	strb	r3, [sp, #772]
  59a684:	e3a03000 	mov	r3, #0	; 0x0
  59a688:	e5cd3305 	strb	r3, [sp, #773]
  59a68c:	eb0fb1e5 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59a690:	e5dd0304 	ldrb	r0, [sp, #772]
  59a694:	e3a01014 	mov	r1, #20	; 0x14
  59a698:	e51f24e4 	ldr	r2, [pc, #-1252]	; 59a1bc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x564>
  59a69c:	e6af3070 	sxtb	r3, r0
  59a6a0:	e08f2002 	add	r2, pc, r2
  59a6a4:	e3730001 	cmn	r3, #1	; 0x1
  59a6a8:	128a0001 	addne	r0, sl, #1	; 0x1
  59a6ac:	059d0310 	ldreq	r0, [sp, #784]
  59a6b0:	eb0fbf3e 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59a6b4:	e59d102c 	ldr	r1, [sp, #44]
  59a6b8:	e59d3314 	ldr	r3, [sp, #788]
  59a6bc:	e3e0c000 	mvn	ip, #0	; 0x0
  59a6c0:	e1a0200b 	mov	r2, fp
  59a6c4:	e7910009 	ldr	r0, [r1, r9]
  59a6c8:	e7d7301c 	bfi	r3, ip, #0, #24
  59a6cc:	e1a0100a 	mov	r1, sl
  59a6d0:	e3a0c001 	mov	ip, #1	; 0x1
  59a6d4:	e5cdc128 	strb	ip, [sp, #296]
  59a6d8:	e5d00000 	ldrb	r0, [r0]
  59a6dc:	e58d3314 	str	r3, [sp, #788]
  59a6e0:	e1a03c23 	lsr	r3, r3, #24
  59a6e4:	e7c0301f 	bfc	r3, #0, #1
  59a6e8:	e5cd3317 	strb	r3, [sp, #791]
  59a6ec:	e5cd012c 	strb	r0, [sp, #300]
  59a6f0:	e3a03000 	mov	r3, #0	; 0x0
  59a6f4:	e1a00004 	mov	r0, r4
  59a6f8:	e5cd3129 	strb	r3, [sp, #297]
  59a6fc:	e59d3020 	ldr	r3, [sp, #32]
  59a700:	e12fff33 	blx	r3
  59a704:	e1a0000b 	mov	r0, fp
  59a708:	eb11f86e 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59a70c:	e5dda304 	ldrb	sl, [sp, #772]
  59a710:	e6af307a 	sxtb	r3, sl
  59a714:	e3730001 	cmn	r3, #1	; 0x1
  59a718:	0a000337 	beq	59b3fc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17a4>
  59a71c:	e5943000 	ldr	r3, [r4]
  59a720:	e28d9e2f 	add	r9, sp, #752	; 0x2f0
  59a724:	e1a00009 	mov	r0, r9
  59a728:	e3a01008 	mov	r1, #8	; 0x8
  59a72c:	e28daf47 	add	sl, sp, #284	; 0x11c
  59a730:	e593b01c 	ldr	fp, [r3, #28]
  59a734:	e3a03001 	mov	r3, #1	; 0x1
  59a738:	e5cd32f0 	strb	r3, [sp, #752]
  59a73c:	e3a03000 	mov	r3, #0	; 0x0
  59a740:	e5cd32f1 	strb	r3, [sp, #753]
  59a744:	eb0fb1b7 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59a748:	e5ddc2f0 	ldrb	ip, [sp, #752]
  59a74c:	e3a01009 	mov	r1, #9	; 0x9
  59a750:	e51f2598 	ldr	r2, [pc, #-1432]	; 59a1c0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x568>
  59a754:	e6af307c 	sxtb	r3, ip
  59a758:	e08f2002 	add	r2, pc, r2
  59a75c:	e3730001 	cmn	r3, #1	; 0x1
  59a760:	12890001 	addne	r0, r9, #1	; 0x1
  59a764:	059d02fc 	ldreq	r0, [sp, #764]
  59a768:	eb0fbf10 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59a76c:	e59d2300 	ldr	r2, [sp, #768]
  59a770:	e3e03000 	mvn	r3, #0	; 0x0
  59a774:	e51f15b8 	ldr	r1, [pc, #-1464]	; 59a1c4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x56c>
  59a778:	e7d72013 	bfi	r2, r3, #0, #24
  59a77c:	e1a0000a 	mov	r0, sl
  59a780:	e58d2300 	str	r2, [sp, #768]
  59a784:	e08f1001 	add	r1, pc, r1
  59a788:	e1a02c22 	lsr	r2, r2, #24
  59a78c:	e3a03000 	mov	r3, #0	; 0x0
  59a790:	e7c0201f 	bfc	r2, #0, #1
  59a794:	e5cd311d 	strb	r3, [sp, #285]
  59a798:	e5cd311c 	strb	r3, [sp, #284]
  59a79c:	e5cd2303 	strb	r2, [sp, #771]
  59a7a0:	eb11fac1 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59a7a4:	e1a01009 	mov	r1, r9
  59a7a8:	e1a0200a 	mov	r2, sl
  59a7ac:	e1a00004 	mov	r0, r4
  59a7b0:	e12fff3b 	blx	fp
  59a7b4:	e1a0000a 	mov	r0, sl
  59a7b8:	eb11f842 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59a7bc:	e5dd02f0 	ldrb	r0, [sp, #752]
  59a7c0:	e6af3070 	sxtb	r3, r0
  59a7c4:	e3730001 	cmn	r3, #1	; 0x1
  59a7c8:	0a000307 	beq	59b3ec <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1794>
  59a7cc:	e3570000 	cmp	r7, #0	; 0x0
  59a7d0:	0a000284 	beq	59b1e8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1590>
  59a7d4:	e5953004 	ldr	r3, [r5, #4]
  59a7d8:	e3530000 	cmp	r3, #0	; 0x0
  59a7dc:	0a000005 	beq	59a7f8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xba0>
  59a7e0:	e593201c 	ldr	r2, [r3, #28]
  59a7e4:	e5933018 	ldr	r3, [r3, #24]
  59a7e8:	e0632002 	rsb	r2, r3, r2
  59a7ec:	e1560142 	cmp	r6, r2, asr #2
  59a7f0:	30833106 	addcc	r3, r3, r6, lsl #2
  59a7f4:	3a000000 	bcc	59a7fc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xba4>
  59a7f8:	e1a03008 	mov	r3, r8
  59a7fc:	e5930000 	ldr	r0, [r3]
  59a800:	eb1310d1 	bl	a5eb4c <_ZNK3iap9StoreItem15GetRegularPriceEv>
  59a804:	e3500000 	cmp	r0, #0	; 0x0
  59a808:	0a0003da 	beq	59b778 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b20>
  59a80c:	e5953004 	ldr	r3, [r5, #4]
  59a810:	e3530000 	cmp	r3, #0	; 0x0
  59a814:	0a000005 	beq	59a830 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbd8>
  59a818:	e593201c 	ldr	r2, [r3, #28]
  59a81c:	e5933018 	ldr	r3, [r3, #24]
  59a820:	e0632002 	rsb	r2, r3, r2
  59a824:	e1560142 	cmp	r6, r2, asr #2
  59a828:	30833106 	addcc	r3, r3, r6, lsl #2
  59a82c:	3a000000 	bcc	59a834 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xbdc>
  59a830:	e1a03008 	mov	r3, r8
  59a834:	e5930000 	ldr	r0, [r3]
  59a838:	eb1310c3 	bl	a5eb4c <_ZNK3iap9StoreItem15GetRegularPriceEv>
  59a83c:	e2501000 	subs	r1, r0, #0	; 0x0
  59a840:	0a0003e0 	beq	59b7c8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b70>
  59a844:	e58d101c 	str	r1, [sp, #28]
  59a848:	ebf75745 	bl	370564 <strlen@plt>
  59a84c:	e59d101c 	ldr	r1, [sp, #28]
  59a850:	e0819000 	add	r9, r1, r0
  59a854:	e1510009 	cmp	r1, r9
  59a858:	0a0003c6 	beq	59b778 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b20>
  59a85c:	e3510000 	cmp	r1, #0	; 0x0
  59a860:	0a0003d6 	beq	59b7c0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b68>
  59a864:	e0619009 	rsb	r9, r1, r9
  59a868:	e3790113 	cmn	r9, #-1073741820	; 0xc0000004
  59a86c:	8a000498 	bhi	59bad4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e7c>
  59a870:	e289a01d 	add	sl, r9, #29	; 0x1d
  59a874:	e289000d 	add	r0, r9, #13	; 0xd
  59a878:	e3590000 	cmp	r9, #0	; 0x0
  59a87c:	135a0a01 	cmpne	sl, #4096	; 0x1000
  59a880:	91a0a009 	movls	sl, r9
  59a884:	9a000007 	bls	59a8a8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc50>
  59a888:	e1a0aa0a 	lsl	sl, sl, #20
  59a88c:	e2893a01 	add	r3, r9, #4096	; 0x1000
  59a890:	e1a0aa2a 	lsr	sl, sl, #20
  59a894:	e06aa003 	rsb	sl, sl, r3
  59a898:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  59a89c:	e15a0003 	cmp	sl, r3
  59a8a0:	21a0a003 	movcs	sl, r3
  59a8a4:	e28a000d 	add	r0, sl, #13	; 0xd
  59a8a8:	e58d101c 	str	r1, [sp, #28]
  59a8ac:	ebf7c6ad 	bl	38c368 <_Z11CustomAllocj>
  59a8b0:	e3590001 	cmp	r9, #1	; 0x1
  59a8b4:	e3a03000 	mov	r3, #0	; 0x0
  59a8b8:	e580a004 	str	sl, [r0, #4]
  59a8bc:	e1a0b000 	mov	fp, r0
  59a8c0:	e5803008 	str	r3, [r0, #8]
  59a8c4:	e280a00c 	add	sl, r0, #12	; 0xc
  59a8c8:	e59d101c 	ldr	r1, [sp, #28]
  59a8cc:	0a0002c0 	beq	59b3d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x177c>
  59a8d0:	e1a0000a 	mov	r0, sl
  59a8d4:	e1a02009 	mov	r2, r9
  59a8d8:	ebf759b5 	bl	370fb4 <memcpy@plt>
  59a8dc:	e3a03000 	mov	r3, #0	; 0x0
  59a8e0:	e58b9000 	str	r9, [fp]
  59a8e4:	e58b3008 	str	r3, [fp, #8]
  59a8e8:	e7ca3009 	strb	r3, [sl, r9]
  59a8ec:	e5953004 	ldr	r3, [r5, #4]
  59a8f0:	e3530000 	cmp	r3, #0	; 0x0
  59a8f4:	0a000005 	beq	59a910 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcb8>
  59a8f8:	e593201c 	ldr	r2, [r3, #28]
  59a8fc:	e5933018 	ldr	r3, [r3, #24]
  59a900:	e0632002 	rsb	r2, r3, r2
  59a904:	e1560142 	cmp	r6, r2, asr #2
  59a908:	30833106 	addcc	r3, r3, r6, lsl #2
  59a90c:	3a000000 	bcc	59a914 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcbc>
  59a910:	e1a03008 	mov	r3, r8
  59a914:	e5930000 	ldr	r0, [r3]
  59a918:	eb130eaf 	bl	a5e3dc <_ZNK3iap9StoreItem8GetPriceEv>
  59a91c:	e3500000 	cmp	r0, #0	; 0x0
  59a920:	0a000399 	beq	59b78c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b34>
  59a924:	e5953004 	ldr	r3, [r5, #4]
  59a928:	e3530000 	cmp	r3, #0	; 0x0
  59a92c:	0a000005 	beq	59a948 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcf0>
  59a930:	e593201c 	ldr	r2, [r3, #28]
  59a934:	e5933018 	ldr	r3, [r3, #24]
  59a938:	e0632002 	rsb	r2, r3, r2
  59a93c:	e1560142 	cmp	r6, r2, asr #2
  59a940:	30833106 	addcc	r3, r3, r6, lsl #2
  59a944:	3a000000 	bcc	59a94c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xcf4>
  59a948:	e1a03008 	mov	r3, r8
  59a94c:	e5930000 	ldr	r0, [r3]
  59a950:	eb130ea1 	bl	a5e3dc <_ZNK3iap9StoreItem8GetPriceEv>
  59a954:	e2501000 	subs	r1, r0, #0	; 0x0
  59a958:	0a000395 	beq	59b7b4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b5c>
  59a95c:	e58d101c 	str	r1, [sp, #28]
  59a960:	ebf756ff 	bl	370564 <strlen@plt>
  59a964:	e59d101c 	ldr	r1, [sp, #28]
  59a968:	e0819000 	add	r9, r1, r0
  59a96c:	e1510009 	cmp	r1, r9
  59a970:	0a000385 	beq	59b78c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b34>
  59a974:	e3510000 	cmp	r1, #0	; 0x0
  59a978:	0a00038b 	beq	59b7ac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b54>
  59a97c:	e0619009 	rsb	r9, r1, r9
  59a980:	e3790113 	cmn	r9, #-1073741820	; 0xc0000004
  59a984:	8a000455 	bhi	59bae0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e88>
  59a988:	e289b01d 	add	fp, r9, #29	; 0x1d
  59a98c:	e289000d 	add	r0, r9, #13	; 0xd
  59a990:	e3590000 	cmp	r9, #0	; 0x0
  59a994:	135b0a01 	cmpne	fp, #4096	; 0x1000
  59a998:	91a0b009 	movls	fp, r9
  59a99c:	9a000007 	bls	59a9c0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd68>
  59a9a0:	e1a0ba0b 	lsl	fp, fp, #20
  59a9a4:	e2893a01 	add	r3, r9, #4096	; 0x1000
  59a9a8:	e1a0ba2b 	lsr	fp, fp, #20
  59a9ac:	e06bb003 	rsb	fp, fp, r3
  59a9b0:	e3e0310f 	mvn	r3, #-1073741821	; 0xc0000003
  59a9b4:	e15b0003 	cmp	fp, r3
  59a9b8:	21a0b003 	movcs	fp, r3
  59a9bc:	e28b000d 	add	r0, fp, #13	; 0xd
  59a9c0:	e58d101c 	str	r1, [sp, #28]
  59a9c4:	ebf7c667 	bl	38c368 <_Z11CustomAllocj>
  59a9c8:	e3590001 	cmp	r9, #1	; 0x1
  59a9cc:	e3a02000 	mov	r2, #0	; 0x0
  59a9d0:	e580b004 	str	fp, [r0, #4]
  59a9d4:	e1a03000 	mov	r3, r0
  59a9d8:	e5802008 	str	r2, [r0, #8]
  59a9dc:	e280b00c 	add	fp, r0, #12	; 0xc
  59a9e0:	e59d101c 	ldr	r1, [sp, #28]
  59a9e4:	0a000277 	beq	59b3c8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1770>
  59a9e8:	e1a0000b 	mov	r0, fp
  59a9ec:	e1a02009 	mov	r2, r9
  59a9f0:	e58d301c 	str	r3, [sp, #28]
  59a9f4:	ebf7596e 	bl	370fb4 <memcpy@plt>
  59a9f8:	e59d301c 	ldr	r3, [sp, #28]
  59a9fc:	e3a02000 	mov	r2, #0	; 0x0
  59aa00:	e5839000 	str	r9, [r3]
  59aa04:	e5832008 	str	r2, [r3, #8]
  59aa08:	e7cb2009 	strb	r2, [fp, r9]
  59aa0c:	e51a300c 	ldr	r3, [sl, #-12]
  59aa10:	e24ac00c 	sub	ip, sl, #12	; 0xc
  59aa14:	e1a0900a 	mov	r9, sl
  59aa18:	e58dc020 	str	ip, [sp, #32]
  59aa1c:	e3530000 	cmp	r3, #0	; 0x0
  59aa20:	e58dc038 	str	ip, [sp, #56]
  59aa24:	0a0000f8 	beq	59ae0c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x11b4>
  59aa28:	e1a0900b 	mov	r9, fp
  59aa2c:	e5953004 	ldr	r3, [r5, #4]
  59aa30:	e3530000 	cmp	r3, #0	; 0x0
  59aa34:	0a000005 	beq	59aa50 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdf8>
  59aa38:	e593201c 	ldr	r2, [r3, #28]
  59aa3c:	e5933018 	ldr	r3, [r3, #24]
  59aa40:	e0632002 	rsb	r2, r3, r2
  59aa44:	e1560142 	cmp	r6, r2, asr #2
  59aa48:	30833106 	addcc	r3, r3, r6, lsl #2
  59aa4c:	3a000000 	bcc	59aa54 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdfc>
  59aa50:	e1a03008 	mov	r3, r8
  59aa54:	e51f1894 	ldr	r1, [pc, #-2196]	; 59a1c8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x570>
  59aa58:	e5930000 	ldr	r0, [r3]
  59aa5c:	e08f1001 	add	r1, pc, r1
  59aa60:	eb130fde 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  59aa64:	e5953004 	ldr	r3, [r5, #4]
  59aa68:	e3530000 	cmp	r3, #0	; 0x0
  59aa6c:	ec410b19 	vmov	d9, r0, r1
  59aa70:	0a000005 	beq	59aa8c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe34>
  59aa74:	e593201c 	ldr	r2, [r3, #28]
  59aa78:	e5933018 	ldr	r3, [r3, #24]
  59aa7c:	e0632002 	rsb	r2, r3, r2
  59aa80:	e1560142 	cmp	r6, r2, asr #2
  59aa84:	30833106 	addcc	r3, r3, r6, lsl #2
  59aa88:	3a000000 	bcc	59aa90 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe38>
  59aa8c:	e1a03008 	mov	r3, r8
  59aa90:	e51f18cc 	ldr	r1, [pc, #-2252]	; 59a1cc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x574>
  59aa94:	e5930000 	ldr	r0, [r3]
  59aa98:	e08f1001 	add	r1, pc, r1
  59aa9c:	eb130fcf 	bl	a5e9e0 <_ZNK3iap9StoreItem17GetDoublePropertyEPKc>
  59aaa0:	ec410b18 	vmov	d8, r0, r1
  59aaa4:	eeb58b40 	fcmpzd	d8
  59aaa8:	eef1fa10 	fmstat
  59aaac:	1249900c 	subne	r9, r9, #12	; 0xc
  59aab0:	158d9044 	strne	r9, [sp, #68]
  59aab4:	0a000167 	beq	59b058 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1400>
  59aab8:	e5953004 	ldr	r3, [r5, #4]
  59aabc:	e3530000 	cmp	r3, #0	; 0x0
  59aac0:	0a000005 	beq	59aadc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe84>
  59aac4:	e593201c 	ldr	r2, [r3, #28]
  59aac8:	e5933018 	ldr	r3, [r3, #24]
  59aacc:	e0632002 	rsb	r2, r3, r2
  59aad0:	e1560142 	cmp	r6, r2, asr #2
  59aad4:	30833106 	addcc	r3, r3, r6, lsl #2
  59aad8:	3a000000 	bcc	59aae0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe88>
  59aadc:	e1a03008 	mov	r3, r8
  59aae0:	e5930000 	ldr	r0, [r3]
  59aae4:	eb130e85 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  59aae8:	e51f1920 	ldr	r1, [pc, #-2336]	; 59a1d0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x578>
  59aaec:	e08f1001 	add	r1, pc, r1
  59aaf0:	ebf757d0 	bl	370a38 <strcmp@plt>
  59aaf4:	e3500000 	cmp	r0, #0	; 0x0
  59aaf8:	1a00012b 	bne	59afac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1354>
  59aafc:	e5953004 	ldr	r3, [r5, #4]
  59ab00:	e3530000 	cmp	r3, #0	; 0x0
  59ab04:	0a000005 	beq	59ab20 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xec8>
  59ab08:	e593201c 	ldr	r2, [r3, #28]
  59ab0c:	e5933018 	ldr	r3, [r3, #24]
  59ab10:	e0632002 	rsb	r2, r3, r2
  59ab14:	e1560142 	cmp	r6, r2, asr #2
  59ab18:	30833106 	addcc	r3, r3, r6, lsl #2
  59ab1c:	3a000000 	bcc	59ab24 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xecc>
  59ab20:	e1a03008 	mov	r3, r8
  59ab24:	e5930000 	ldr	r0, [r3]
  59ab28:	e28d3f96 	add	r3, sp, #600	; 0x258
  59ab2c:	e58d3030 	str	r3, [sp, #48]
  59ab30:	eb130e72 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  59ab34:	e51f1968 	ldr	r1, [pc, #-2408]	; 59a1d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x57c>
  59ab38:	e1a0200b 	mov	r2, fp
  59ab3c:	e08f1001 	add	r1, pc, r1
  59ab40:	e1a03000 	mov	r3, r0
  59ab44:	e59d0030 	ldr	r0, [sp, #48]
  59ab48:	ebf759af 	bl	37120c <sprintf@plt>
  59ab4c:	e5953004 	ldr	r3, [r5, #4]
  59ab50:	e3530000 	cmp	r3, #0	; 0x0
  59ab54:	0a000005 	beq	59ab70 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf18>
  59ab58:	e593201c 	ldr	r2, [r3, #28]
  59ab5c:	e5933018 	ldr	r3, [r3, #24]
  59ab60:	e0632002 	rsb	r2, r3, r2
  59ab64:	e1560142 	cmp	r6, r2, asr #2
  59ab68:	30833106 	addcc	r3, r3, r6, lsl #2
  59ab6c:	3a000000 	bcc	59ab74 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf1c>
  59ab70:	e1a03008 	mov	r3, r8
  59ab74:	e5930000 	ldr	r0, [r3]
  59ab78:	e28dcf8e 	add	ip, sp, #568	; 0x238
  59ab7c:	e58dc020 	str	ip, [sp, #32]
  59ab80:	eb130e5e 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  59ab84:	e51f19b4 	ldr	r1, [pc, #-2484]	; 59a1d8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x580>
  59ab88:	e1a0200a 	mov	r2, sl
  59ab8c:	e08f1001 	add	r1, pc, r1
  59ab90:	e1a03000 	mov	r3, r0
  59ab94:	e59d0020 	ldr	r0, [sp, #32]
  59ab98:	ebf7599b 	bl	37120c <sprintf@plt>
  59ab9c:	ee396b48 	fsubd	d6, d9, d8
  59aba0:	e5943000 	ldr	r3, [r4]
  59aba4:	ed9f7be3 	vldr	d7, [pc, #908]	; 59af38 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12e0>
  59aba8:	e28d9fb2 	add	r9, sp, #712	; 0x2c8
  59abac:	e1a00009 	mov	r0, r9
  59abb0:	e3a01005 	mov	r1, #5	; 0x5
  59abb4:	e593b01c 	ldr	fp, [r3, #28]
  59abb8:	e3a03001 	mov	r3, #1	; 0x1
  59abbc:	e5cd32c8 	strb	r3, [sp, #712]
  59abc0:	e3a03000 	mov	r3, #0	; 0x0
  59abc4:	e5cd32c9 	strb	r3, [sp, #713]
  59abc8:	eebd6bc6 	ftosizd	s12, d6
  59abcc:	ee163a10 	fmrs	r3, s12
  59abd0:	e3530000 	cmp	r3, #0	; 0x0
  59abd4:	b2633000 	rsblt	r3, r3, #0	; 0x0
  59abd8:	ee063a10 	fmsr	s12, r3
  59abdc:	eeb86bc6 	fsitod	d6, s12
  59abe0:	eeb46bc7 	fcmped	d6, d7
  59abe4:	eef1fa10 	fmstat
  59abe8:	d3a0a000 	movle	sl, #0	; 0x0
  59abec:	c3a0a001 	movgt	sl, #1	; 0x1
  59abf0:	e58da048 	str	sl, [sp, #72]
  59abf4:	eb0fb08b 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59abf8:	e5ddc2c8 	ldrb	ip, [sp, #712]
  59abfc:	e3a01006 	mov	r1, #6	; 0x6
  59ac00:	e59f2340 	ldr	r2, [pc, #832]	; 59af48 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12f0>
  59ac04:	e28daf41 	add	sl, sp, #260	; 0x104
  59ac08:	e6af307c 	sxtb	r3, ip
  59ac0c:	e08f2002 	add	r2, pc, r2
  59ac10:	e3730001 	cmn	r3, #1	; 0x1
  59ac14:	12890001 	addne	r0, r9, #1	; 0x1
  59ac18:	059d02d4 	ldreq	r0, [sp, #724]
  59ac1c:	eb0fbde3 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59ac20:	e59d32d8 	ldr	r3, [sp, #728]
  59ac24:	e3e02000 	mvn	r2, #0	; 0x0
  59ac28:	e59d1030 	ldr	r1, [sp, #48]
  59ac2c:	e7d73012 	bfi	r3, r2, #0, #24
  59ac30:	e1a0000a 	mov	r0, sl
  59ac34:	e58d32d8 	str	r3, [sp, #728]
  59ac38:	e3a02000 	mov	r2, #0	; 0x0
  59ac3c:	e1a03c23 	lsr	r3, r3, #24
  59ac40:	e5cd2105 	strb	r2, [sp, #261]
  59ac44:	e7c0301f 	bfc	r3, #0, #1
  59ac48:	e5cd2104 	strb	r2, [sp, #260]
  59ac4c:	e5cd32db 	strb	r3, [sp, #731]
  59ac50:	eb11f995 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59ac54:	e1a01009 	mov	r1, r9
  59ac58:	e1a0200a 	mov	r2, sl
  59ac5c:	e1a00004 	mov	r0, r4
  59ac60:	e12fff3b 	blx	fp
  59ac64:	e1a0000a 	mov	r0, sl
  59ac68:	eb11f716 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ac6c:	e5dd02c8 	ldrb	r0, [sp, #712]
  59ac70:	e6af3070 	sxtb	r3, r0
  59ac74:	e3730001 	cmn	r3, #1	; 0x1
  59ac78:	0a000202 	beq	59b488 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1830>
  59ac7c:	e5943000 	ldr	r3, [r4]
  59ac80:	e28d9fad 	add	r9, sp, #692	; 0x2b4
  59ac84:	e1a00009 	mov	r0, r9
  59ac88:	e3a0100d 	mov	r1, #13	; 0xd
  59ac8c:	e28da0f8 	add	sl, sp, #248	; 0xf8
  59ac90:	e593b01c 	ldr	fp, [r3, #28]
  59ac94:	e3a03001 	mov	r3, #1	; 0x1
  59ac98:	e5cd32b4 	strb	r3, [sp, #692]
  59ac9c:	e3a03000 	mov	r3, #0	; 0x0
  59aca0:	e5cd32b5 	strb	r3, [sp, #693]
  59aca4:	eb0fb05f 	bl	986e28 <_ZN7gameswf6String6resizeEi>
  59aca8:	e5dd12b4 	ldrb	r1, [sp, #692]
  59acac:	e59f2298 	ldr	r2, [pc, #664]	; 59af4c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12f4>
  59acb0:	e6af3071 	sxtb	r3, r1
  59acb4:	e08f2002 	add	r2, pc, r2
  59acb8:	e3730001 	cmn	r3, #1	; 0x1
  59acbc:	e3a0100e 	mov	r1, #14	; 0xe
  59acc0:	12890001 	addne	r0, r9, #1	; 0x1
  59acc4:	059d02c0 	ldreq	r0, [sp, #704]
  59acc8:	eb0fbdb8 	bl	98a3b0 <_ZN7gameswf8Strcpy_sEPcjPKc>
  59accc:	e59d32c4 	ldr	r3, [sp, #708]
  59acd0:	e3e02000 	mvn	r2, #0	; 0x0
  59acd4:	e59d1020 	ldr	r1, [sp, #32]
  59acd8:	e7d73012 	bfi	r3, r2, #0, #24
  59acdc:	e1a0000a 	mov	r0, sl
  59ace0:	e58d32c4 	str	r3, [sp, #708]
  59ace4:	e3a02000 	mov	r2, #0	; 0x0
  59ace8:	e1a03c23 	lsr	r3, r3, #24
  59acec:	e5cd20f9 	strb	r2, [sp, #249]
  59acf0:	e7c0301f 	bfc	r3, #0, #1
  59acf4:	e5cd20f8 	strb	r2, [sp, #248]
  59acf8:	e5cd32c7 	strb	r3, [sp, #711]
  59acfc:	eb11f96a 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59ad00:	e1a0200a 	mov	r2, sl
  59ad04:	e1a01009 	mov	r1, r9
  59ad08:	e1a00004 	mov	r0, r4
  59ad0c:	e12fff3b 	blx	fp
  59ad10:	e1a0000a 	mov	r0, sl
  59ad14:	eb11f6eb 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59ad18:	e5dd22b4 	ldrb	r2, [sp, #692]
  59ad1c:	e6af3072 	sxtb	r3, r2
  59ad20:	e3730001 	cmn	r3, #1	; 0x1
  59ad24:	0a0001d3 	beq	59b478 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1820>
  59ad28:	e3570000 	cmp	r7, #0	; 0x0
  59ad2c:	0a00005a 	beq	59ae9c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1244>
  59ad30:	e59d3048 	ldr	r3, [sp, #72]
  59ad34:	e3530000 	cmp	r3, #0	; 0x0
  59ad38:	1a000057 	bne	59ae9c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1244>
  59ad3c:	e28d4e17 	add	r4, sp, #368	; 0x170
  59ad40:	e30f3e10 	movw	r3, #65040	; 0xfe10
  59ad44:	e34f3fff 	movt	r3, #65535	; 0xffff
  59ad48:	ed9f7b7c 	vldr	d7, [pc, #496]	; 59af40 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12e8>
  59ad4c:	e28dad0e 	add	sl, sp, #896	; 0x380
  59ad50:	ec576b17 	vmov	r6, r7, d7
  59ad54:	e59d004c 	ldr	r0, [sp, #76]
  59ad58:	e1a01004 	mov	r1, r4
  59ad5c:	e18a60f3 	strd	r6, [sl, r3]
  59ad60:	eb0f9102 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59ad64:	e59d2024 	ldr	r2, [sp, #36]
  59ad68:	e59d3044 	ldr	r3, [sp, #68]
  59ad6c:	e1520003 	cmp	r2, r3
  59ad70:	1a000317 	bne	59b9d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1d7c>
  59ad74:	e59d6024 	ldr	r6, [sp, #36]
  59ad78:	e59d7038 	ldr	r7, [sp, #56]
  59ad7c:	e1560007 	cmp	r6, r7
  59ad80:	1a00031c 	bne	59b9f8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1da0>
  59ad84:	e59d61e0 	ldr	r6, [sp, #480]
  59ad88:	e59da024 	ldr	sl, [sp, #36]
  59ad8c:	e246600c 	sub	r6, r6, #12	; 0xc
  59ad90:	e156000a 	cmp	r6, sl
  59ad94:	1a00033c 	bne	59ba8c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e34>
  59ad98:	e59d61e4 	ldr	r6, [sp, #484]
  59ad9c:	e59dc024 	ldr	ip, [sp, #36]
  59ada0:	e246600c 	sub	r6, r6, #12	; 0xc
  59ada4:	e156000c 	cmp	r6, ip
  59ada8:	1a00031b 	bne	59ba1c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1dc4>
  59adac:	e1a00004 	mov	r0, r4
  59adb0:	eb11f6c4 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59adb4:	e5952004 	ldr	r2, [r5, #4]
  59adb8:	e3520000 	cmp	r2, #0	; 0x0
  59adbc:	0a000008 	beq	59ade4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x118c>
  59adc0:	e59d0028 	ldr	r0, [sp, #40]
  59adc4:	e5923018 	ldr	r3, [r2, #24]
  59adc8:	e2800001 	add	r0, r0, #1	; 0x1
  59adcc:	e58d0028 	str	r0, [sp, #40]
  59add0:	e592201c 	ldr	r2, [r2, #28]
  59add4:	e1a06000 	mov	r6, r0
  59add8:	e0633002 	rsb	r3, r3, r2
  59addc:	e1500143 	cmp	r0, r3, asr #2
  59ade0:	3afffc00 	bcc	599de8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x190>
  59ade4:	e59d002c 	ldr	r0, [sp, #44]
  59ade8:	e59dc050 	ldr	ip, [sp, #80]
  59adec:	e59d237c 	ldr	r2, [sp, #892]
  59adf0:	e790300c 	ldr	r3, [r0, ip]
  59adf4:	e5933000 	ldr	r3, [r3]
  59adf8:	e1520003 	cmp	r2, r3
  59adfc:	1a000321 	bne	59ba88 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1e30>
  59ae00:	e28ddfe1 	add	sp, sp, #900	; 0x384
  59ae04:	ecbd8b06 	vldmia	sp!, {d8-d10}
  59ae08:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  59ae0c:	e15a000b 	cmp	sl, fp
  59ae10:	0affff05 	beq	59aa2c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdd4>
  59ae14:	e28d9f7b 	add	r9, sp, #492	; 0x1ec
  59ae18:	e28d2e1f 	add	r2, sp, #496	; 0x1f0
  59ae1c:	e1a01009 	mov	r1, r9
  59ae20:	e24b000c 	sub	r0, fp, #12	; 0xc
  59ae24:	ebf9a89d 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  59ae28:	e1a01009 	mov	r1, r9
  59ae2c:	e1a0a000 	mov	sl, r0
  59ae30:	e59d0020 	ldr	r0, [sp, #32]
  59ae34:	ebf9a889 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59ae38:	e24a000c 	sub	r0, sl, #12	; 0xc
  59ae3c:	e58d0020 	str	r0, [sp, #32]
  59ae40:	e58d0038 	str	r0, [sp, #56]
  59ae44:	eafffef7 	b	59aa28 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdd0>
  59ae48:	e59f1100 	ldr	r1, [pc, #256]	; 59af50 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12f8>
  59ae4c:	e1a0000a 	mov	r0, sl
  59ae50:	e08f1001 	add	r1, pc, r1
  59ae54:	eb130e3b 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  59ae58:	e59d2034 	ldr	r2, [sp, #52]
  59ae5c:	e5924000 	ldr	r4, [r2]
  59ae60:	e1a0b000 	mov	fp, r0
  59ae64:	ebf755be 	bl	370564 <strlen@plt>
  59ae68:	e1a0100b 	mov	r1, fp
  59ae6c:	e1a09000 	mov	r9, r0
  59ae70:	e1a00004 	mov	r0, r4
  59ae74:	e514400c 	ldr	r4, [r4, #-12]
  59ae78:	e1590004 	cmp	r9, r4
  59ae7c:	31a02009 	movcc	r2, r9
  59ae80:	21a02004 	movcs	r2, r4
  59ae84:	ebf757a2 	bl	370d14 <memcmp@plt>
  59ae88:	e3500000 	cmp	r0, #0	; 0x0
  59ae8c:	1affffc8 	bne	59adb4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x115c>
  59ae90:	e1540009 	cmp	r4, r9
  59ae94:	0afffbf1 	beq	599e60 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x208>
  59ae98:	eaffffc5 	b	59adb4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x115c>
  59ae9c:	e5953004 	ldr	r3, [r5, #4]
  59aea0:	e3530000 	cmp	r3, #0	; 0x0
  59aea4:	0a000005 	beq	59aec0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1268>
  59aea8:	e593201c 	ldr	r2, [r3, #28]
  59aeac:	e5933018 	ldr	r3, [r3, #24]
  59aeb0:	e0632002 	rsb	r2, r3, r2
  59aeb4:	e1560142 	cmp	r6, r2, asr #2
  59aeb8:	30833106 	addcc	r3, r3, r6, lsl #2
  59aebc:	3a000000 	bcc	59aec4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x126c>
  59aec0:	e1a03008 	mov	r3, r8
  59aec4:	e5930000 	ldr	r0, [r3]
  59aec8:	eb1310f8 	bl	a5f2b0 <_ZNK3iap9StoreItem9GetAmountEv>
  59aecc:	ed9f7b1b 	vldr	d7, [pc, #108]	; 59af40 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12e8>
  59aed0:	ec532b19 	vmov	r2, r3, d9
  59aed4:	ed8dab02 	vstr	d10, [sp, #8]
  59aed8:	ed8d7b04 	vstr	d7, [sp, #16]
  59aedc:	e58d0000 	str	r0, [sp]
  59aee0:	ec510b18 	vmov	r0, r1, d8
  59aee4:	ebfffa07 	bl	599708 <_Z17CalcPriceDiscountddidd>
  59aee8:	e30f3e10 	movw	r3, #65040	; 0xfe10
  59aeec:	e34f3fff 	movt	r3, #65535	; 0xffff
  59aef0:	e28d2d0e 	add	r2, sp, #896	; 0x380
  59aef4:	ee060a90 	fmsr	s13, r0
  59aef8:	eeb87be6 	fsitod	d7, s13
  59aefc:	eeb57bc0 	fcmpezd	d7
  59af00:	ec510b17 	vmov	r0, r1, d7
  59af04:	e18200f3 	strd	r0, [r2, r3]
  59af08:	eef1fa10 	fmstat
  59af0c:	ca000062 	bgt	59b09c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1444>
  59af10:	e28d4e17 	add	r4, sp, #368	; 0x170
  59af14:	e59d004c 	ldr	r0, [sp, #76]
  59af18:	e1a01004 	mov	r1, r4
  59af1c:	eb0f9093 	bl	97f170 <_ZN7gameswf7ASArray4pushERKNS_7ASValueE>
  59af20:	e3570000 	cmp	r7, #0	; 0x0
  59af24:	059d1040 	ldreq	r1, [sp, #64]
  59af28:	02811001 	addeq	r1, r1, #1	; 0x1
  59af2c:	058d1040 	streq	r1, [sp, #64]
  59af30:	eaffff8b 	b	59ad64 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x110c>
  59af34:	e320f000 	nop	{0}
  59af38:	d2f1a9fc 	.word	0xd2f1a9fc
  59af3c:	3f50624d 	.word	0x3f50624d
  59af40:	00000000 	.word	0x00000000
  59af44:	00000000 	.word	0x00000000
  59af48:	007fa4d4 	.word	0x007fa4d4
  59af4c:	007b4f30 	.word	0x007b4f30
  59af50:	007abc54 	.word	0x007abc54
  59af54:	007fc714 	.word	0x007fc714
  59af58:	007fc6c4 	.word	0x007fc6c4
  59af5c:	007b3ce4 	.word	0x007b3ce4
  59af60:	007b4af8 	.word	0x007b4af8
  59af64:	007b4ac8 	.word	0x007b4ac8
  59af68:	007b499c 	.word	0x007b499c
  59af6c:	007b4940 	.word	0x007b4940
  59af70:	00792ec0 	.word	0x00792ec0
  59af74:	007aa0c4 	.word	0x007aa0c4
  59af78:	007b4634 	.word	0x007b4634
  59af7c:	007b4608 	.word	0x007b4608
  59af80:	00792b48 	.word	0x00792b48
  59af84:	00792b34 	.word	0x00792b34
  59af88:	007b43ac 	.word	0x007b43ac
  59af8c:	007b438c 	.word	0x007b438c
  59af90:	000047e0 	.word	0x000047e0
  59af94:	000041b8 	.word	0x000041b8
  59af98:	00792828 	.word	0x00792828
  59af9c:	0079d5e4 	.word	0x0079d5e4
  59afa0:	0079d5d8 	.word	0x0079d5d8
  59afa4:	00792804 	.word	0x00792804
  59afa8:	007927f8 	.word	0x007927f8
  59afac:	e5953004 	ldr	r3, [r5, #4]
  59afb0:	e3530000 	cmp	r3, #0	; 0x0
  59afb4:	0a000005 	beq	59afd0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1378>
  59afb8:	e593201c 	ldr	r2, [r3, #28]
  59afbc:	e5933018 	ldr	r3, [r3, #24]
  59afc0:	e0632002 	rsb	r2, r3, r2
  59afc4:	e1560142 	cmp	r6, r2, asr #2
  59afc8:	30833106 	addcc	r3, r3, r6, lsl #2
  59afcc:	3a000000 	bcc	59afd4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x137c>
  59afd0:	e1a03008 	mov	r3, r8
  59afd4:	e5930000 	ldr	r0, [r3]
  59afd8:	e28d1f96 	add	r1, sp, #600	; 0x258
  59afdc:	e58d1030 	str	r1, [sp, #48]
  59afe0:	eb130d46 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  59afe4:	e51f1098 	ldr	r1, [pc, #-152]	; 59af54 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12fc>
  59afe8:	e1a0300b 	mov	r3, fp
  59afec:	e08f1001 	add	r1, pc, r1
  59aff0:	e1a02000 	mov	r2, r0
  59aff4:	e59d0030 	ldr	r0, [sp, #48]
  59aff8:	ebf75883 	bl	37120c <sprintf@plt>
  59affc:	e5953004 	ldr	r3, [r5, #4]
  59b000:	e3530000 	cmp	r3, #0	; 0x0
  59b004:	0a000005 	beq	59b020 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x13c8>
  59b008:	e593201c 	ldr	r2, [r3, #28]
  59b00c:	e5933018 	ldr	r3, [r3, #24]
  59b010:	e0632002 	rsb	r2, r3, r2
  59b014:	e1560142 	cmp	r6, r2, asr #2
  59b018:	30833106 	addcc	r3, r3, r6, lsl #2
  59b01c:	3a000000 	bcc	59b024 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x13cc>
  59b020:	e1a03008 	mov	r3, r8
  59b024:	e5930000 	ldr	r0, [r3]
  59b028:	e28d2f8e 	add	r2, sp, #568	; 0x238
  59b02c:	e58d2020 	str	r2, [sp, #32]
  59b030:	eb130d32 	bl	a5e500 <_ZNK3iap9StoreItem11GetCurrencyEv>
  59b034:	e51f10e4 	ldr	r1, [pc, #-228]	; 59af58 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1300>
  59b038:	e1a0300a 	mov	r3, sl
  59b03c:	e08f1001 	add	r1, pc, r1
  59b040:	e1a02000 	mov	r2, r0
  59b044:	e59d0020 	ldr	r0, [sp, #32]
  59b048:	ebf7586f 	bl	37120c <sprintf@plt>
  59b04c:	eafffed2 	b	59ab9c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xf44>
  59b050:	e1a0b002 	mov	fp, r2
  59b054:	eafffc73 	b	59a228 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5d0>
  59b058:	e15a0009 	cmp	sl, r9
  59b05c:	0a000232 	beq	59b92c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1cd4>
  59b060:	e249900c 	sub	r9, r9, #12	; 0xc
  59b064:	e58d9044 	str	r9, [sp, #68]
  59b068:	e28d9f7b 	add	r9, sp, #492	; 0x1ec
  59b06c:	e28d2f7a 	add	r2, sp, #488	; 0x1e8
  59b070:	e1a01009 	mov	r1, r9
  59b074:	e59d0044 	ldr	r0, [sp, #68]
  59b078:	ebf9a808 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  59b07c:	e1a01009 	mov	r1, r9
  59b080:	eeb08b49 	fcpyd	d8, d9
  59b084:	e1a0a000 	mov	sl, r0
  59b088:	e59d0020 	ldr	r0, [sp, #32]
  59b08c:	ebf9a7f3 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b090:	e24a200c 	sub	r2, sl, #12	; 0xc
  59b094:	e58d2038 	str	r2, [sp, #56]
  59b098:	eafffe86 	b	59aab8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe60>
  59b09c:	e51f1148 	ldr	r1, [pc, #-328]	; 59af5c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1304>
  59b0a0:	e59d0034 	ldr	r0, [sp, #52]
  59b0a4:	e08f1001 	add	r1, pc, r1
  59b0a8:	ebf973fd 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  59b0ac:	e250a000 	subs	sl, r0, #0	; 0x0
  59b0b0:	1a000130 	bne	59b578 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1920>
  59b0b4:	e59d3048 	ldr	r3, [sp, #72]
  59b0b8:	e3530000 	cmp	r3, #0	; 0x0
  59b0bc:	0a0001c4 	beq	59b7d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b7c>
  59b0c0:	e5943000 	ldr	r3, [r4]
  59b0c4:	e28dce2a 	add	ip, sp, #672	; 0x2a0
  59b0c8:	e51f1170 	ldr	r1, [pc, #-368]	; 59af60 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1308>
  59b0cc:	e1a0000c 	mov	r0, ip
  59b0d0:	e28d6f71 	add	r6, sp, #452	; 0x1c4
  59b0d4:	e28d9d07 	add	r9, sp, #448	; 0x1c0
  59b0d8:	e593301c 	ldr	r3, [r3, #28]
  59b0dc:	e08f1001 	add	r1, pc, r1
  59b0e0:	e58dc01c 	str	ip, [sp, #28]
  59b0e4:	e28dbf6f 	add	fp, sp, #444	; 0x1bc
  59b0e8:	e58d3020 	str	r3, [sp, #32]
  59b0ec:	ebfff80d 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  59b0f0:	e1a00006 	mov	r0, r6
  59b0f4:	e28d1e19 	add	r1, sp, #400	; 0x190
  59b0f8:	eb005e55 	bl	5b2a54 <_Z8ToStringIdESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>
  59b0fc:	e1a01006 	mov	r1, r6
  59b100:	e1a00009 	mov	r0, r9
  59b104:	e28d60ec 	add	r6, sp, #236	; 0xec
  59b108:	eb006de8 	bl	5b68b0 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x398c>
  59b10c:	e51f21b0 	ldr	r2, [pc, #-432]	; 59af64 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x130c>
  59b110:	e1a01009 	mov	r1, r9
  59b114:	e1a0000b 	mov	r0, fp
  59b118:	e08f2002 	add	r2, pc, r2
  59b11c:	eb005e39 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b120:	e59d002c 	ldr	r0, [sp, #44]
  59b124:	e51f219c 	ldr	r2, [pc, #-412]	; 59af90 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1338>
  59b128:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59b12c:	e3403001 	movt	r3, #1	; 0x1
  59b130:	e30110d4 	movw	r1, #4308	; 0x10d4
  59b134:	e7902002 	ldr	r2, [r0, r2]
  59b138:	e5922000 	ldr	r2, [r2]
  59b13c:	e7920003 	ldr	r0, [r2, r3]
  59b140:	ebfe2500 	bl	524548 <_ZNK13StringManager9getStringEi>
  59b144:	e1a0100b 	mov	r1, fp
  59b148:	e1a02000 	mov	r2, r0
  59b14c:	e28d0f6e 	add	r0, sp, #440	; 0x1b8
  59b150:	eb005e2c 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b154:	e1a00006 	mov	r0, r6
  59b158:	e59d11b8 	ldr	r1, [sp, #440]
  59b15c:	e5cda0ed 	strb	sl, [sp, #237]
  59b160:	e5cda0ec 	strb	sl, [sp, #236]
  59b164:	eb11f850 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59b168:	e59dc01c 	ldr	ip, [sp, #28]
  59b16c:	e1a02006 	mov	r2, r6
  59b170:	e59d3020 	ldr	r3, [sp, #32]
  59b174:	e1a00004 	mov	r0, r4
  59b178:	e1a0100c 	mov	r1, ip
  59b17c:	e12fff33 	blx	r3
  59b180:	e1a00006 	mov	r0, r6
  59b184:	eb11f5cf 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59b188:	e59d01b8 	ldr	r0, [sp, #440]
  59b18c:	e28d1f89 	add	r1, sp, #548	; 0x224
  59b190:	e240000c 	sub	r0, r0, #12	; 0xc
  59b194:	ebf9a7b1 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b198:	e59d01bc 	ldr	r0, [sp, #444]
  59b19c:	e28d1e22 	add	r1, sp, #544	; 0x220
  59b1a0:	e240000c 	sub	r0, r0, #12	; 0xc
  59b1a4:	ebf9a7ad 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b1a8:	e59d01c0 	ldr	r0, [sp, #448]
  59b1ac:	e28d1f87 	add	r1, sp, #540	; 0x21c
  59b1b0:	e240000c 	sub	r0, r0, #12	; 0xc
  59b1b4:	ebf9a7a9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b1b8:	e59d01c4 	ldr	r0, [sp, #452]
  59b1bc:	e28d1f86 	add	r1, sp, #536	; 0x218
  59b1c0:	e240000c 	sub	r0, r0, #12	; 0xc
  59b1c4:	ebf9a7a5 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b1c8:	e5dd62a0 	ldrb	r6, [sp, #672]
  59b1cc:	e6af3076 	sxtb	r3, r6
  59b1d0:	e3730001 	cmn	r3, #1	; 0x1
  59b1d4:	1affff4d 	bne	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b1d8:	e59d02ac 	ldr	r0, [sp, #684]
  59b1dc:	e59d12a8 	ldr	r1, [sp, #680]
  59b1e0:	eb0fae77 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b1e4:	eaffff49 	b	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b1e8:	e5953004 	ldr	r3, [r5, #4]
  59b1ec:	e3530000 	cmp	r3, #0	; 0x0
  59b1f0:	0a000005 	beq	59b20c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x15b4>
  59b1f4:	e593201c 	ldr	r2, [r3, #28]
  59b1f8:	e5933018 	ldr	r3, [r3, #24]
  59b1fc:	e0632002 	rsb	r2, r3, r2
  59b200:	e1560142 	cmp	r6, r2, asr #2
  59b204:	30833106 	addcc	r3, r3, r6, lsl #2
  59b208:	3a000000 	bcc	59b210 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x15b8>
  59b20c:	e1a03008 	mov	r3, r8
  59b210:	e5930000 	ldr	r0, [r3]
  59b214:	eb1311b3 	bl	a5f8e8 <_ZNK3iap9StoreItem18HasAmountPromotionEv>
  59b218:	e3500000 	cmp	r0, #0	; 0x0
  59b21c:	0afffd6c 	beq	59a7d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb7c>
  59b220:	e5943000 	ldr	r3, [r4]
  59b224:	e28d1fb7 	add	r1, sp, #732	; 0x2dc
  59b228:	e1a00001 	mov	r0, r1
  59b22c:	e58d1020 	str	r1, [sp, #32]
  59b230:	e51f12d0 	ldr	r1, [pc, #-720]	; 59af68 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1310>
  59b234:	e593301c 	ldr	r3, [r3, #28]
  59b238:	e08f1001 	add	r1, pc, r1
  59b23c:	e58d3038 	str	r3, [sp, #56]
  59b240:	ebfff7b8 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  59b244:	e5953004 	ldr	r3, [r5, #4]
  59b248:	e3530000 	cmp	r3, #0	; 0x0
  59b24c:	0a000005 	beq	59b268 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1610>
  59b250:	e593201c 	ldr	r2, [r3, #28]
  59b254:	e5933018 	ldr	r3, [r3, #24]
  59b258:	e0632002 	rsb	r2, r3, r2
  59b25c:	e1560142 	cmp	r6, r2, asr #2
  59b260:	30833106 	addcc	r3, r3, r6, lsl #2
  59b264:	3a000000 	bcc	59b26c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1614>
  59b268:	e1a03008 	mov	r3, r8
  59b26c:	e5930000 	ldr	r0, [r3]
  59b270:	e28d9e1d 	add	r9, sp, #464	; 0x1d0
  59b274:	eb1310f1 	bl	a5f640 <_ZNK3iap9StoreItem21GetBonusAmountPercentEv>
  59b278:	e28dbf73 	add	fp, sp, #460	; 0x1cc
  59b27c:	ebfff817 	bl	5992e0 <_Z24NormalizeDiscountPercentd>
  59b280:	e28d1f75 	add	r1, sp, #468	; 0x1d4
  59b284:	e28dae11 	add	sl, sp, #272	; 0x110
  59b288:	e58d01d4 	str	r0, [sp, #468]
  59b28c:	e1a00009 	mov	r0, r9
  59b290:	eb005dbb 	bl	5b2984 <_Z8ToStringIiESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>
  59b294:	e51f2330 	ldr	r2, [pc, #-816]	; 59af6c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1314>
  59b298:	e1a01009 	mov	r1, r9
  59b29c:	e1a0000b 	mov	r0, fp
  59b2a0:	e08f2002 	add	r2, pc, r2
  59b2a4:	eb005dd7 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b2a8:	e59dc02c 	ldr	ip, [sp, #44]
  59b2ac:	e51f2324 	ldr	r2, [pc, #-804]	; 59af90 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1338>
  59b2b0:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59b2b4:	e3403001 	movt	r3, #1	; 0x1
  59b2b8:	e30110d3 	movw	r1, #4307	; 0x10d3
  59b2bc:	e79c2002 	ldr	r2, [ip, r2]
  59b2c0:	e5922000 	ldr	r2, [r2]
  59b2c4:	e7920003 	ldr	r0, [r2, r3]
  59b2c8:	ebfe249e 	bl	524548 <_ZNK13StringManager9getStringEi>
  59b2cc:	e1a0100b 	mov	r1, fp
  59b2d0:	e1a02000 	mov	r2, r0
  59b2d4:	e28d0f72 	add	r0, sp, #456	; 0x1c8
  59b2d8:	eb005dca 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b2dc:	e1a0000a 	mov	r0, sl
  59b2e0:	e59d11c8 	ldr	r1, [sp, #456]
  59b2e4:	e3a03000 	mov	r3, #0	; 0x0
  59b2e8:	e5cd3111 	strb	r3, [sp, #273]
  59b2ec:	e5cd3110 	strb	r3, [sp, #272]
  59b2f0:	eb11f7ed 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59b2f4:	e1a0200a 	mov	r2, sl
  59b2f8:	e59d3038 	ldr	r3, [sp, #56]
  59b2fc:	e59d1020 	ldr	r1, [sp, #32]
  59b300:	e1a00004 	mov	r0, r4
  59b304:	e12fff33 	blx	r3
  59b308:	e1a0000a 	mov	r0, sl
  59b30c:	eb11f56d 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59b310:	e59d01c8 	ldr	r0, [sp, #456]
  59b314:	e28d1e23 	add	r1, sp, #560	; 0x230
  59b318:	e240000c 	sub	r0, r0, #12	; 0xc
  59b31c:	ebf9a74f 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b320:	e59d01cc 	ldr	r0, [sp, #460]
  59b324:	e28d1f8b 	add	r1, sp, #556	; 0x22c
  59b328:	e240000c 	sub	r0, r0, #12	; 0xc
  59b32c:	ebf9a74b 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b330:	e59d01d0 	ldr	r0, [sp, #464]
  59b334:	e28d1f8a 	add	r1, sp, #552	; 0x228
  59b338:	e240000c 	sub	r0, r0, #12	; 0xc
  59b33c:	ebf9a747 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b340:	e5dda2dc 	ldrb	sl, [sp, #732]
  59b344:	e6af307a 	sxtb	r3, sl
  59b348:	e3730001 	cmn	r3, #1	; 0x1
  59b34c:	1afffd20 	bne	59a7d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb7c>
  59b350:	e59d02e8 	ldr	r0, [sp, #744]
  59b354:	e59d12e4 	ldr	r1, [sp, #740]
  59b358:	eb0fae19 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b35c:	eafffd1c 	b	59a7d4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb7c>
  59b360:	e5953004 	ldr	r3, [r5, #4]
  59b364:	e3530000 	cmp	r3, #0	; 0x0
  59b368:	0a000005 	beq	59b384 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x172c>
  59b36c:	e593201c 	ldr	r2, [r3, #28]
  59b370:	e5933018 	ldr	r3, [r3, #24]
  59b374:	e0632002 	rsb	r2, r3, r2
  59b378:	e1560142 	cmp	r6, r2, asr #2
  59b37c:	30833106 	addcc	r3, r3, r6, lsl #2
  59b380:	3a000000 	bcc	59b388 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1730>
  59b384:	e1a03008 	mov	r3, r8
  59b388:	e5930000 	ldr	r0, [r3]
  59b38c:	eb13100f 	bl	a5f3d0 <_ZNK3iap9StoreItem14GetBonusAmountEv>
  59b390:	eafffcaa 	b	59a640 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x9e8>
  59b394:	e5953004 	ldr	r3, [r5, #4]
  59b398:	e3530000 	cmp	r3, #0	; 0x0
  59b39c:	0a000005 	beq	59b3b8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1760>
  59b3a0:	e593201c 	ldr	r2, [r3, #28]
  59b3a4:	e5933018 	ldr	r3, [r3, #24]
  59b3a8:	e0632002 	rsb	r2, r3, r2
  59b3ac:	e1560142 	cmp	r6, r2, asr #2
  59b3b0:	30833106 	addcc	r3, r3, r6, lsl #2
  59b3b4:	3a000000 	bcc	59b3bc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1764>
  59b3b8:	e1a03008 	mov	r3, r8
  59b3bc:	e5930000 	ldr	r0, [r3]
  59b3c0:	eb131002 	bl	a5f3d0 <_ZNK3iap9StoreItem14GetBonusAmountEv>
  59b3c4:	eafffc63 	b	59a558 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x900>
  59b3c8:	e5d12000 	ldrb	r2, [r1]
  59b3cc:	e5c0200c 	strb	r2, [r0, #12]
  59b3d0:	eafffd89 	b	59a9fc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xda4>
  59b3d4:	e5d13000 	ldrb	r3, [r1]
  59b3d8:	e5c0300c 	strb	r3, [r0, #12]
  59b3dc:	eafffd3e 	b	59a8dc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc84>
  59b3e0:	e5d13000 	ldrb	r3, [r1]
  59b3e4:	e5c0300c 	strb	r3, [r0, #12]
  59b3e8:	eafffb34 	b	59a0c0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x468>
  59b3ec:	e59d02fc 	ldr	r0, [sp, #764]
  59b3f0:	e59d12f8 	ldr	r1, [sp, #760]
  59b3f4:	eb0fadf2 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b3f8:	eafffcf3 	b	59a7cc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb74>
  59b3fc:	e59d0310 	ldr	r0, [sp, #784]
  59b400:	e59d130c 	ldr	r1, [sp, #780]
  59b404:	eb0fadee 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b408:	eafffcc3 	b	59a71c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xac4>
  59b40c:	e59d0374 	ldr	r0, [sp, #884]
  59b410:	e59d1370 	ldr	r1, [sp, #880]
  59b414:	eb0fadea 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b418:	eafffad4 	b	599f70 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x318>
  59b41c:	e59d0360 	ldr	r0, [sp, #864]
  59b420:	e59d135c 	ldr	r1, [sp, #860]
  59b424:	eb0fade6 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b428:	e59d105c 	ldr	r1, [sp, #92]
  59b42c:	e1a0000a 	mov	r0, sl
  59b430:	eb130cc4 	bl	a5e748 <_ZNK3iap9StoreItem11GetPropertyEPKc>
  59b434:	e2501000 	subs	r1, r0, #0	; 0x0
  59b438:	1afffafc 	bne	59a030 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x3d8>
  59b43c:	e51f04d4 	ldr	r0, [pc, #-1236]	; 59af70 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1318>
  59b440:	e08f0000 	add	r0, pc, r0
  59b444:	eb1a78d2 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  59b448:	e59d0338 	ldr	r0, [sp, #824]
  59b44c:	e59d1334 	ldr	r1, [sp, #820]
  59b450:	eb0faddb 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b454:	eafffc14 	b	59a4ac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x854>
  59b458:	e59d034c 	ldr	r0, [sp, #844]
  59b45c:	e59d1348 	ldr	r1, [sp, #840]
  59b460:	eb0fadd7 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b464:	eafffbcc 	b	59a39c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x744>
  59b468:	e59d0324 	ldr	r0, [sp, #804]
  59b46c:	e59d1320 	ldr	r1, [sp, #800]
  59b470:	eb0fadd3 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b474:	eafffc54 	b	59a5cc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x974>
  59b478:	e59d02c0 	ldr	r0, [sp, #704]
  59b47c:	e59d12bc 	ldr	r1, [sp, #700]
  59b480:	eb0fadcf 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b484:	eafffe27 	b	59ad28 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x10d0>
  59b488:	e59d02d4 	ldr	r0, [sp, #724]
  59b48c:	e59d12d0 	ldr	r1, [sp, #720]
  59b490:	eb0fadcb 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b494:	eafffdf8 	b	59ac7c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1024>
  59b498:	e1a06008 	mov	r6, r8
  59b49c:	e59d7038 	ldr	r7, [sp, #56]
  59b4a0:	e59d8030 	ldr	r8, [sp, #48]
  59b4a4:	e1a0400a 	mov	r4, sl
  59b4a8:	e51f153c 	ldr	r1, [pc, #-1340]	; 59af74 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x131c>
  59b4ac:	e28d0e1e 	add	r0, sp, #480	; 0x1e0
  59b4b0:	e08f1001 	add	r1, pc, r1
  59b4b4:	ebf96aef 	bl	3f6078 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEaSEPKc>
  59b4b8:	e59d31e0 	ldr	r3, [sp, #480]
  59b4bc:	e59d91e4 	ldr	r9, [sp, #484]
  59b4c0:	e513b00c 	ldr	fp, [r3, #-12]
  59b4c4:	e519c00c 	ldr	ip, [r9, #-12]
  59b4c8:	e35b0000 	cmp	fp, #0	; 0x0
  59b4cc:	0afffb55 	beq	59a228 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5d0>
  59b4d0:	e15b000c 	cmp	fp, ip
  59b4d4:	8a00010e 	bhi	59b914 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1cbc>
  59b4d8:	e1a00003 	mov	r0, r3
  59b4dc:	e58d3024 	str	r3, [sp, #36]
  59b4e0:	e06bc00c 	rsb	ip, fp, ip
  59b4e4:	e24bb001 	sub	fp, fp, #1	; 0x1
  59b4e8:	e58db020 	str	fp, [sp, #32]
  59b4ec:	e1a0a004 	mov	sl, r4
  59b4f0:	e0d030d1 	ldrsb	r3, [r0], #1
  59b4f4:	e3a0b000 	mov	fp, #0	; 0x0
  59b4f8:	e58d8030 	str	r8, [sp, #48]
  59b4fc:	e1a08006 	mov	r8, r6
  59b500:	e58d7038 	str	r7, [sp, #56]
  59b504:	e1a06003 	mov	r6, r3
  59b508:	e58d0024 	str	r0, [sp, #36]
  59b50c:	e1a0700c 	mov	r7, ip
  59b510:	ea000002 	b	59b520 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x18c8>
  59b514:	e1540007 	cmp	r4, r7
  59b518:	8a000114 	bhi	59b970 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1d18>
  59b51c:	e1a0b004 	mov	fp, r4
  59b520:	e0d930d1 	ldrsb	r3, [r9], #1
  59b524:	e28b4001 	add	r4, fp, #1	; 0x1
  59b528:	e1530006 	cmp	r3, r6
  59b52c:	1afffff8 	bne	59b514 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x18bc>
  59b530:	e1a00009 	mov	r0, r9
  59b534:	e59d1024 	ldr	r1, [sp, #36]
  59b538:	e59d2020 	ldr	r2, [sp, #32]
  59b53c:	ebf755f4 	bl	370d14 <memcmp@plt>
  59b540:	e3500000 	cmp	r0, #0	; 0x0
  59b544:	1afffff2 	bne	59b514 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x18bc>
  59b548:	e35b0000 	cmp	fp, #0	; 0x0
  59b54c:	e1a06008 	mov	r6, r8
  59b550:	e59d7038 	ldr	r7, [sp, #56]
  59b554:	e1a0400a 	mov	r4, sl
  59b558:	e59d8030 	ldr	r8, [sp, #48]
  59b55c:	aafffb31 	bge	59a228 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x5d0>
  59b560:	e51f15d4 	ldr	r1, [pc, #-1492]	; 59af94 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x133c>
  59b564:	e59d202c 	ldr	r2, [sp, #44]
  59b568:	e58d1030 	str	r1, [sp, #48]
  59b56c:	e7922001 	ldr	r2, [r2, r1]
  59b570:	e58d2024 	str	r2, [sp, #36]
  59b574:	eafffb5a 	b	59a2e4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68c>
  59b578:	e59da048 	ldr	sl, [sp, #72]
  59b57c:	e35a0000 	cmp	sl, #0	; 0x0
  59b580:	0afffe62 	beq	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b584:	e5943000 	ldr	r3, [r4]
  59b588:	e28dbf9e 	add	fp, sp, #632	; 0x278
  59b58c:	e51f161c 	ldr	r1, [pc, #-1564]	; 59af78 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1320>
  59b590:	e28d6f6a 	add	r6, sp, #424	; 0x1a8
  59b594:	e1a0000b 	mov	r0, fp
  59b598:	e28daf69 	add	sl, sp, #420	; 0x1a4
  59b59c:	e593c01c 	ldr	ip, [r3, #28]
  59b5a0:	e08f1001 	add	r1, pc, r1
  59b5a4:	e28d9e1a 	add	r9, sp, #416	; 0x1a0
  59b5a8:	e58dc01c 	str	ip, [sp, #28]
  59b5ac:	ebfff6dd 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  59b5b0:	e1a00006 	mov	r0, r6
  59b5b4:	e28d1e19 	add	r1, sp, #400	; 0x190
  59b5b8:	eb005d25 	bl	5b2a54 <_Z8ToStringIdESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>
  59b5bc:	e1a01006 	mov	r1, r6
  59b5c0:	e1a0000a 	mov	r0, sl
  59b5c4:	e28d60d4 	add	r6, sp, #212	; 0xd4
  59b5c8:	eb006cb8 	bl	5b68b0 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x398c>
  59b5cc:	e51f2658 	ldr	r2, [pc, #-1624]	; 59af7c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1324>
  59b5d0:	e1a0100a 	mov	r1, sl
  59b5d4:	e1a00009 	mov	r0, r9
  59b5d8:	e08f2002 	add	r2, pc, r2
  59b5dc:	eb005d09 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b5e0:	e59d002c 	ldr	r0, [sp, #44]
  59b5e4:	e51f265c 	ldr	r2, [pc, #-1628]	; 59af90 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1338>
  59b5e8:	e3073ae8 	movw	r3, #31464	; 0x7ae8
  59b5ec:	e3403001 	movt	r3, #1	; 0x1
  59b5f0:	e30110d4 	movw	r1, #4308	; 0x10d4
  59b5f4:	e7902002 	ldr	r2, [r0, r2]
  59b5f8:	e5922000 	ldr	r2, [r2]
  59b5fc:	e7920003 	ldr	r0, [r2, r3]
  59b600:	ebfe23d0 	bl	524548 <_ZNK13StringManager9getStringEi>
  59b604:	e1a01009 	mov	r1, r9
  59b608:	e1a02000 	mov	r2, r0
  59b60c:	e28d0f67 	add	r0, sp, #412	; 0x19c
  59b610:	eb005cfc 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b614:	e1a00006 	mov	r0, r6
  59b618:	e59d119c 	ldr	r1, [sp, #412]
  59b61c:	e3a03000 	mov	r3, #0	; 0x0
  59b620:	e5cd30d5 	strb	r3, [sp, #213]
  59b624:	e5cd30d4 	strb	r3, [sp, #212]
  59b628:	eb11f71f 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59b62c:	e1a02006 	mov	r2, r6
  59b630:	e59dc01c 	ldr	ip, [sp, #28]
  59b634:	e1a0100b 	mov	r1, fp
  59b638:	e1a00004 	mov	r0, r4
  59b63c:	e12fff3c 	blx	ip
  59b640:	e1a00006 	mov	r0, r6
  59b644:	eb11f49f 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59b648:	e59d019c 	ldr	r0, [sp, #412]
  59b64c:	e28d1f82 	add	r1, sp, #520	; 0x208
  59b650:	e240000c 	sub	r0, r0, #12	; 0xc
  59b654:	ebf9a681 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b658:	e59d01a0 	ldr	r0, [sp, #416]
  59b65c:	e28d1f81 	add	r1, sp, #516	; 0x204
  59b660:	e240000c 	sub	r0, r0, #12	; 0xc
  59b664:	ebf9a67d 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b668:	e59d01a4 	ldr	r0, [sp, #420]
  59b66c:	e28d1c02 	add	r1, sp, #512	; 0x200
  59b670:	e240000c 	sub	r0, r0, #12	; 0xc
  59b674:	ebf9a679 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b678:	e59d01a8 	ldr	r0, [sp, #424]
  59b67c:	e28d1f7f 	add	r1, sp, #508	; 0x1fc
  59b680:	e240000c 	sub	r0, r0, #12	; 0xc
  59b684:	ebf9a675 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b688:	e5dd3278 	ldrb	r3, [sp, #632]
  59b68c:	e35300ff 	cmp	r3, #255	; 0xff
  59b690:	1afffe1e 	bne	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b694:	e59d0284 	ldr	r0, [sp, #644]
  59b698:	e59d1280 	ldr	r1, [sp, #640]
  59b69c:	eb0fad48 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b6a0:	eafffe1a 	b	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b6a4:	e59d1024 	ldr	r1, [sp, #36]
  59b6a8:	e5913008 	ldr	r3, [r1, #8]
  59b6ac:	e3530000 	cmp	r3, #0	; 0x0
  59b6b0:	cafffafa 	bgt	59a2a0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x648>
  59b6b4:	e080100c 	add	r1, r0, ip
  59b6b8:	e082300b 	add	r3, r2, fp
  59b6bc:	e1510003 	cmp	r1, r3
  59b6c0:	90629000 	rsbls	r9, r2, r0
  59b6c4:	9a000017 	bls	59b728 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ad0>
  59b6c8:	e08a300b 	add	r3, sl, fp
  59b6cc:	e0823003 	add	r3, r2, r3
  59b6d0:	e1590003 	cmp	r9, r3
  59b6d4:	2a000010 	bcs	59b71c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ac4>
  59b6d8:	e28d2f7e 	add	r2, sp, #504	; 0x1f8
  59b6dc:	e58dc01c 	str	ip, [sp, #28]
  59b6e0:	ebfbd87d 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  59b6e4:	e59dc01c 	ldr	ip, [sp, #28]
  59b6e8:	e1a0200a 	mov	r2, sl
  59b6ec:	e1a0100b 	mov	r1, fp
  59b6f0:	e1a0300c 	mov	r3, ip
  59b6f4:	e1a09000 	mov	r9, r0
  59b6f8:	e28d0f79 	add	r0, sp, #484	; 0x1e4
  59b6fc:	ebfae21f 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59b700:	e59dc01c 	ldr	ip, [sp, #28]
  59b704:	e35c0000 	cmp	ip, #0	; 0x0
  59b708:	1a000092 	bne	59b958 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1d00>
  59b70c:	e249000c 	sub	r0, r9, #12	; 0xc
  59b710:	e28d1f7d 	add	r1, sp, #500	; 0x1f4
  59b714:	ebf9a651 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b718:	eafffae9 	b	59a2c4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x66c>
  59b71c:	e0629009 	rsb	r9, r2, r9
  59b720:	e06a9009 	rsb	r9, sl, r9
  59b724:	e089900c 	add	r9, r9, ip
  59b728:	e1a0300c 	mov	r3, ip
  59b72c:	e28d0f79 	add	r0, sp, #484	; 0x1e4
  59b730:	e1a0100b 	mov	r1, fp
  59b734:	e1a0200a 	mov	r2, sl
  59b738:	e58dc01c 	str	ip, [sp, #28]
  59b73c:	ebfae20f 	bl	453f80 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE9_M_mutateEjjj>
  59b740:	e59dc01c 	ldr	ip, [sp, #28]
  59b744:	e59d31e4 	ldr	r3, [sp, #484]
  59b748:	e35c0001 	cmp	ip, #1	; 0x1
  59b74c:	e083000b 	add	r0, r3, fp
  59b750:	e0831009 	add	r1, r3, r9
  59b754:	0a000011 	beq	59b7a0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1b48>
  59b758:	e1a0200c 	mov	r2, ip
  59b75c:	ebf75614 	bl	370fb4 <memcpy@plt>
  59b760:	eafffad7 	b	59a2c4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x66c>
  59b764:	e51fb7d8 	ldr	fp, [pc, #-2008]	; 59af94 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x133c>
  59b768:	e59d002c 	ldr	r0, [sp, #44]
  59b76c:	e790b00b 	ldr	fp, [r0, fp]
  59b770:	e28bb00c 	add	fp, fp, #12	; 0xc
  59b774:	eafffa55 	b	59a0d0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x478>
  59b778:	e59d002c 	ldr	r0, [sp, #44]
  59b77c:	e59dc030 	ldr	ip, [sp, #48]
  59b780:	e790a00c 	ldr	sl, [r0, ip]
  59b784:	e28aa00c 	add	sl, sl, #12	; 0xc
  59b788:	eafffc57 	b	59a8ec <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc94>
  59b78c:	e59d202c 	ldr	r2, [sp, #44]
  59b790:	e59d1030 	ldr	r1, [sp, #48]
  59b794:	e792b001 	ldr	fp, [r2, r1]
  59b798:	e28bb00c 	add	fp, fp, #12	; 0xc
  59b79c:	eafffc9a 	b	59aa0c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdb4>
  59b7a0:	e7d32009 	ldrb	r2, [r3, r9]
  59b7a4:	e7c3200b 	strb	r2, [r3, fp]
  59b7a8:	eafffac5 	b	59a2c4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x66c>
  59b7ac:	e3590000 	cmp	r9, #0	; 0x0
  59b7b0:	0a000073 	beq	59b984 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1d2c>
  59b7b4:	e51f083c 	ldr	r0, [pc, #-2108]	; 59af80 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1328>
  59b7b8:	e08f0000 	add	r0, pc, r0
  59b7bc:	eb1a77f4 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  59b7c0:	e3590000 	cmp	r9, #0	; 0x0
  59b7c4:	0a000078 	beq	59b9ac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1d54>
  59b7c8:	e51f084c 	ldr	r0, [pc, #-2124]	; 59af84 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x132c>
  59b7cc:	e08f0000 	add	r0, pc, r0
  59b7d0:	eb1a77ef 	bl	c39794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1658>
  59b7d4:	e5953004 	ldr	r3, [r5, #4]
  59b7d8:	e3530000 	cmp	r3, #0	; 0x0
  59b7dc:	0a000005 	beq	59b7f8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ba0>
  59b7e0:	e593201c 	ldr	r2, [r3, #28]
  59b7e4:	e5933018 	ldr	r3, [r3, #24]
  59b7e8:	e0632002 	rsb	r2, r3, r2
  59b7ec:	e1560142 	cmp	r6, r2, asr #2
  59b7f0:	30833106 	addcc	r3, r3, r6, lsl #2
  59b7f4:	3a000000 	bcc	59b7fc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ba4>
  59b7f8:	e1a03008 	mov	r3, r8
  59b7fc:	e5930000 	ldr	r0, [r3]
  59b800:	eb131038 	bl	a5f8e8 <_ZNK3iap9StoreItem18HasAmountPromotionEv>
  59b804:	e2506000 	subs	r6, r0, #0	; 0x0
  59b808:	1afffdc0 	bne	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b80c:	e5943000 	ldr	r3, [r4]
  59b810:	e28dcfa3 	add	ip, sp, #652	; 0x28c
  59b814:	e51f1894 	ldr	r1, [pc, #-2196]	; 59af88 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1330>
  59b818:	e1a0000c 	mov	r0, ip
  59b81c:	e28d9f6d 	add	r9, sp, #436	; 0x1b4
  59b820:	e28dbe1b 	add	fp, sp, #432	; 0x1b0
  59b824:	e593301c 	ldr	r3, [r3, #28]
  59b828:	e08f1001 	add	r1, pc, r1
  59b82c:	e58dc01c 	str	ip, [sp, #28]
  59b830:	e28da0e0 	add	sl, sp, #224	; 0xe0
  59b834:	e58d3020 	str	r3, [sp, #32]
  59b838:	ebfff63a 	bl	599128 <_ZN7gameswf7StringIC1EPKc>
  59b83c:	e1a00009 	mov	r0, r9
  59b840:	e28d1e19 	add	r1, sp, #400	; 0x190
  59b844:	eb005c82 	bl	5b2a54 <_Z8ToStringIdESbIcSt11char_traitsIcE13GameAllocatorIcEERKT_>
  59b848:	e51f28c4 	ldr	r2, [pc, #-2244]	; 59af8c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1334>
  59b84c:	e1a01009 	mov	r1, r9
  59b850:	e1a0000b 	mov	r0, fp
  59b854:	e08f2002 	add	r2, pc, r2
  59b858:	eb005c6a 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b85c:	e59d002c 	ldr	r0, [sp, #44]
  59b860:	e51f38d8 	ldr	r3, [pc, #-2264]	; 59af90 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1338>
  59b864:	e3072ae8 	movw	r2, #31464	; 0x7ae8
  59b868:	e3402001 	movt	r2, #1	; 0x1
  59b86c:	e30110d2 	movw	r1, #4306	; 0x10d2
  59b870:	e7903003 	ldr	r3, [r0, r3]
  59b874:	e5933000 	ldr	r3, [r3]
  59b878:	e7930002 	ldr	r0, [r3, r2]
  59b87c:	ebfe2331 	bl	524548 <_ZNK13StringManager9getStringEi>
  59b880:	e1a0100b 	mov	r1, fp
  59b884:	e1a02000 	mov	r2, r0
  59b888:	e28d0f6b 	add	r0, sp, #428	; 0x1ac
  59b88c:	eb005c5d 	bl	5b2a08 <_ZStplIcSt11char_traitsIcE13GameAllocatorIcEESbIT_T0_T1_ERKS7_PKS4_>
  59b890:	e1a0000a 	mov	r0, sl
  59b894:	e59d11ac 	ldr	r1, [sp, #428]
  59b898:	e5cd60e1 	strb	r6, [sp, #225]
  59b89c:	e5cd60e0 	strb	r6, [sp, #224]
  59b8a0:	eb11f681 	bl	a192ac <_ZN7gameswf7ASValue9setStringEPKc>
  59b8a4:	e59dc01c 	ldr	ip, [sp, #28]
  59b8a8:	e1a0200a 	mov	r2, sl
  59b8ac:	e59d3020 	ldr	r3, [sp, #32]
  59b8b0:	e1a00004 	mov	r0, r4
  59b8b4:	e1a0100c 	mov	r1, ip
  59b8b8:	e12fff33 	blx	r3
  59b8bc:	e1a0000a 	mov	r0, sl
  59b8c0:	eb11f400 	bl	a188c8 <_ZN7gameswf7ASValue8dropRefsEv>
  59b8c4:	e59d01ac 	ldr	r0, [sp, #428]
  59b8c8:	e28d1f85 	add	r1, sp, #532	; 0x214
  59b8cc:	e240000c 	sub	r0, r0, #12	; 0xc
  59b8d0:	ebf9a5e2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b8d4:	e59d01b0 	ldr	r0, [sp, #432]
  59b8d8:	e28d1e21 	add	r1, sp, #528	; 0x210
  59b8dc:	e240000c 	sub	r0, r0, #12	; 0xc
  59b8e0:	ebf9a5de 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b8e4:	e59d01b4 	ldr	r0, [sp, #436]
  59b8e8:	e28d1f83 	add	r1, sp, #524	; 0x20c
  59b8ec:	e240000c 	sub	r0, r0, #12	; 0xc
  59b8f0:	ebf9a5da 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  59b8f4:	e5dd628c 	ldrb	r6, [sp, #652]
  59b8f8:	e6af3076 	sxtb	r3, r6
  59b8fc:	e3730001 	cmn	r3, #1	; 0x1
  59b900:	1afffd82 	bne	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b904:	e59d0298 	ldr	r0, [sp, #664]
  59b908:	e59d1294 	ldr	r1, [sp, #660]
  59b90c:	eb0facac 	bl	986bc4 <_ZN7gameswf13free_internalEPvj>
  59b910:	eafffd7e 	b	59af10 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x12b8>
  59b914:	e51fa988 	ldr	sl, [pc, #-2440]	; 59af94 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x133c>
  59b918:	e59dc02c 	ldr	ip, [sp, #44]
  59b91c:	e58da030 	str	sl, [sp, #48]
  59b920:	e79cc00a 	ldr	ip, [ip, sl]
  59b924:	e58dc024 	str	ip, [sp, #36]
  59b928:	eafffa6d 	b	59a2e4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68c>
  59b92c:	e59d1020 	ldr	r1, [sp, #32]
  59b930:	eeb08b49 	fcpyd	d8, d9
  59b934:	e58d1038 	str	r1, [sp, #56]
  59b938:	e58d1044 	str	r1, [sp, #68]
  59b93c:	eafffc5d 	b	59aab8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xe60>
  59b940:	e59d01e4 	ldr	r0, [sp, #484]
  59b944:	e1a01009 	mov	r1, r9
  59b948:	e1a0200c 	mov	r2, ip
  59b94c:	e080000b 	add	r0, r0, fp
  59b950:	ebfbe16f 	bl	493f14 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7_M_copyEPcPKcj>
  59b954:	eafffa5a 	b	59a2c4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x66c>
  59b958:	e59d01e4 	ldr	r0, [sp, #484]
  59b95c:	e1a0200c 	mov	r2, ip
  59b960:	e1a01009 	mov	r1, r9
  59b964:	e080000b 	add	r0, r0, fp
  59b968:	ebfbe169 	bl	493f14 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE7_M_copyEPcPKcj>
  59b96c:	eaffff66 	b	59b70c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1ab4>
  59b970:	e1a06008 	mov	r6, r8
  59b974:	e59d7038 	ldr	r7, [sp, #56]
  59b978:	e1a0400a 	mov	r4, sl
  59b97c:	e59d8030 	ldr	r8, [sp, #48]
  59b980:	eafffef6 	b	59b560 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1908>
  59b984:	e3a0000d 	mov	r0, #13	; 0xd
  59b988:	e1a09001 	mov	r9, r1
  59b98c:	e58d101c 	str	r1, [sp, #28]
  59b990:	ebf7c274 	bl	38c368 <_Z11CustomAllocj>
  59b994:	e59d101c 	ldr	r1, [sp, #28]
  59b998:	e1a03000 	mov	r3, r0
  59b99c:	e280b00c 	add	fp, r0, #12	; 0xc
  59b9a0:	e5801004 	str	r1, [r0, #4]
  59b9a4:	e5801008 	str	r1, [r0, #8]
  59b9a8:	eafffc0e 	b	59a9e8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xd90>
  59b9ac:	e3a0000d 	mov	r0, #13	; 0xd
  59b9b0:	e1a09001 	mov	r9, r1
  59b9b4:	e58d101c 	str	r1, [sp, #28]
  59b9b8:	ebf7c26a 	bl	38c368 <_Z11CustomAllocj>
  59b9bc:	e59d101c 	ldr	r1, [sp, #28]
  59b9c0:	e1a0b000 	mov	fp, r0
  59b9c4:	e280a00c 	add	sl, r0, #12	; 0xc
  59b9c8:	e5801004 	str	r1, [r0, #4]
  59b9cc:	e5801008 	str	r1, [r0, #8]
  59b9d0:	eafffbbe 	b	59a8d0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xc78>
  59b9d4:	e2830008 	add	r0, r3, #8	; 0x8
  59b9d8:	e3e01000 	mvn	r1, #0	; 0x0
  59b9dc:	eb1ba13f 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59b9e0:	e3500000 	cmp	r0, #0	; 0x0
  59b9e4:	cafffce2 	bgt	59ad74 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x111c>
  59b9e8:	e59d0044 	ldr	r0, [sp, #68]
  59b9ec:	e3a01000 	mov	r1, #0	; 0x0
  59b9f0:	ebf7c262 	bl	38c380 <_Z10CustomFreePvi>
  59b9f4:	eafffcde 	b	59ad74 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x111c>
  59b9f8:	e2870008 	add	r0, r7, #8	; 0x8
  59b9fc:	e3e01000 	mvn	r1, #0	; 0x0
  59ba00:	eb1ba136 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59ba04:	e3500000 	cmp	r0, #0	; 0x0
  59ba08:	cafffcdd 	bgt	59ad84 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x112c>
  59ba0c:	e59d0038 	ldr	r0, [sp, #56]
  59ba10:	e3a01000 	mov	r1, #0	; 0x0
  59ba14:	ebf7c259 	bl	38c380 <_Z10CustomFreePvi>
  59ba18:	eafffcd9 	b	59ad84 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x112c>
  59ba1c:	e2860008 	add	r0, r6, #8	; 0x8
  59ba20:	e3e01000 	mvn	r1, #0	; 0x0
  59ba24:	eb1ba12d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59ba28:	e3500000 	cmp	r0, #0	; 0x0
  59ba2c:	cafffcde 	bgt	59adac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1154>
  59ba30:	e1a00006 	mov	r0, r6
  59ba34:	e3a01000 	mov	r1, #0	; 0x0
  59ba38:	ebf7c250 	bl	38c380 <_Z10CustomFreePvi>
  59ba3c:	eafffcda 	b	59adac <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1154>
  59ba40:	e28a0008 	add	r0, sl, #8	; 0x8
  59ba44:	e3e01000 	mvn	r1, #0	; 0x0
  59ba48:	eb1ba124 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59ba4c:	e150000b 	cmp	r0, fp
  59ba50:	cafffad9 	bgt	59a5bc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x964>
  59ba54:	e1a0000a 	mov	r0, sl
  59ba58:	e1a0100b 	mov	r1, fp
  59ba5c:	ebf7c247 	bl	38c380 <_Z10CustomFreePvi>
  59ba60:	eafffad5 	b	59a5bc <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x964>
  59ba64:	e28a0008 	add	r0, sl, #8	; 0x8
  59ba68:	e3e01000 	mvn	r1, #0	; 0x0
  59ba6c:	eb1ba11b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59ba70:	e150000b 	cmp	r0, fp
  59ba74:	cafffa88 	bgt	59a49c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x844>
  59ba78:	e1a0000a 	mov	r0, sl
  59ba7c:	e1a0100b 	mov	r1, fp
  59ba80:	ebf7c23e 	bl	38c380 <_Z10CustomFreePvi>
  59ba84:	eafffa84 	b	59a49c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x844>
  59ba88:	ebf753e7 	bl	370a2c <__stack_chk_fail@plt>
  59ba8c:	e2860008 	add	r0, r6, #8	; 0x8
  59ba90:	e3e01000 	mvn	r1, #0	; 0x0
  59ba94:	eb1ba111 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59ba98:	e3500000 	cmp	r0, #0	; 0x0
  59ba9c:	cafffcbd 	bgt	59ad98 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1140>
  59baa0:	e1a00006 	mov	r0, r6
  59baa4:	e3a01000 	mov	r1, #0	; 0x0
  59baa8:	ebf7c234 	bl	38c380 <_Z10CustomFreePvi>
  59baac:	eafffcb9 	b	59ad98 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1140>
  59bab0:	e51f0b20 	ldr	r0, [pc, #-2848]	; 59af98 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1340>
  59bab4:	e08f0000 	add	r0, pc, r0
  59bab8:	eb1a769c 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  59babc:	e51f0b28 	ldr	r0, [pc, #-2856]	; 59af9c <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1344>
  59bac0:	e08f0000 	add	r0, pc, r0
  59bac4:	eb1a7699 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  59bac8:	e51f0b30 	ldr	r0, [pc, #-2864]	; 59afa0 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1348>
  59bacc:	e08f0000 	add	r0, pc, r0
  59bad0:	eb1a7762 	bl	c39860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x1724>
  59bad4:	e51f0b38 	ldr	r0, [pc, #-2872]	; 59afa4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x134c>
  59bad8:	e08f0000 	add	r0, pc, r0
  59badc:	eb1a7693 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  59bae0:	e51f0b40 	ldr	r0, [pc, #-2880]	; 59afa8 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x1350>
  59bae4:	e08f0000 	add	r0, pc, r0
  59bae8:	eb1a7690 	bl	c39530 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x13f4>
  59baec:	e2810008 	add	r0, r1, #8	; 0x8
  59baf0:	e3e01000 	mvn	r1, #0	; 0x0
  59baf4:	eb1ba0f9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  59baf8:	e3500000 	cmp	r0, #0	; 0x0
  59bafc:	cafff9f8 	bgt	59a2e4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68c>
  59bb00:	e59d0020 	ldr	r0, [sp, #32]
  59bb04:	e3a01000 	mov	r1, #0	; 0x0
  59bb08:	ebf7c21c 	bl	38c380 <_Z10CustomFreePvi>
  59bb0c:	eafff9f4 	b	59a2e4 <_Z12FillIAPArrayPN7gameswf7ASArrayEN4glwt14ObjectArrayRefIPN3iap9StoreItemEEERKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x68c>
