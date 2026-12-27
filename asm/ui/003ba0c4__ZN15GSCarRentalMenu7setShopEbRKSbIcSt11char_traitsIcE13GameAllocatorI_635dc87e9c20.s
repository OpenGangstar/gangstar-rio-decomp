/* _ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE
 * GSCarRentalMenu::setShop(bool, std::basic_string<char, std::char_traits<char>, GameAllocator<char> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2370
 * Address: 0x003ba0c4  Size: 0x18c
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSCarRentalMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2370
 * Status: analysis listing
 */

003ba0c4 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE>:
  3ba0c4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  3ba0c8:	e3510000 	cmp	r1, #0	; 0x0
  3ba0cc:	e59f4160 	ldr	r4, [pc, #352]	; 3ba234 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x170>
  3ba0d0:	e1a05000 	mov	r5, r0
  3ba0d4:	e5c01008 	strb	r1, [r0, #8]
  3ba0d8:	e1a06002 	mov	r6, r2
  3ba0dc:	e08f4004 	add	r4, pc, r4
  3ba0e0:	0a000032 	beq	3ba1b0 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xec>
  3ba0e4:	e59f714c 	ldr	r7, [pc, #332]	; 3ba238 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x174>
  3ba0e8:	ebff5a47 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba0ec:	e3a01001 	mov	r1, #1	; 0x1
  3ba0f0:	eb082e1b 	bl	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  3ba0f4:	e59f2140 	ldr	r2, [pc, #320]	; 3ba23c <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x178>
  3ba0f8:	e7943007 	ldr	r3, [r4, r7]
  3ba0fc:	e3a01001 	mov	r1, #1	; 0x1
  3ba100:	e307caf0 	movw	ip, #31472	; 0x7af0
  3ba104:	e3a00020 	mov	r0, #32	; 0x20
  3ba108:	e7948002 	ldr	r8, [r4, r2]
  3ba10c:	e340c001 	movt	ip, #1	; 0x1
  3ba110:	e593a000 	ldr	sl, [r3]
  3ba114:	e1a02000 	mov	r2, r0
  3ba118:	e59f3120 	ldr	r3, [pc, #288]	; 3ba240 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x17c>
  3ba11c:	e5c81000 	strb	r1, [r8]
  3ba120:	e794e003 	ldr	lr, [r4, r3]
  3ba124:	e1a03001 	mov	r3, r1
  3ba128:	e5ce1000 	strb	r1, [lr]
  3ba12c:	e59f1110 	ldr	r1, [pc, #272]	; 3ba244 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x180>
  3ba130:	e79a800c 	ldr	r8, [sl, ip]
  3ba134:	e08f1001 	add	r1, pc, r1
  3ba138:	ebff485b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3ba13c:	e1a01006 	mov	r1, r6
  3ba140:	e1a0a000 	mov	sl, r0
  3ba144:	eb09d884 	bl	63035c <_ZN13CarRentalShopC1ERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ba148:	e588a010 	str	sl, [r8, #16]
  3ba14c:	e5953004 	ldr	r3, [r5, #4]
  3ba150:	e15a0003 	cmp	sl, r3
  3ba154:	0a000006 	beq	3ba174 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xb0>
  3ba158:	e3530000 	cmp	r3, #0	; 0x0
  3ba15c:	0a000003 	beq	3ba170 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xac>
  3ba160:	e1a00003 	mov	r0, r3
  3ba164:	e5933000 	ldr	r3, [r3]
  3ba168:	e1a0e00f 	mov	lr, pc
  3ba16c:	e593f004 	ldr	pc, [r3, #4]
  3ba170:	e585a004 	str	sl, [r5, #4]
  3ba174:	e7943007 	ldr	r3, [r4, r7]
  3ba178:	e3a01000 	mov	r1, #0	; 0x0
  3ba17c:	e5930000 	ldr	r0, [r3]
  3ba180:	ebff7b74 	bl	398f58 <_ZN11Application10SetDrawAllEb>
  3ba184:	ebff5a20 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba188:	e1a04000 	mov	r4, r0
  3ba18c:	e5900004 	ldr	r0, [r0, #4]
  3ba190:	eb081362 	bl	5bef20 <_ZN16InGameTextLayout12clearAllTextEv>
  3ba194:	e5943028 	ldr	r3, [r4, #40]
  3ba198:	e3530000 	cmp	r3, #0	; 0x0
  3ba19c:	0a00001a 	beq	3ba20c <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x148>
  3ba1a0:	e1a00005 	mov	r0, r5
  3ba1a4:	e1a01006 	mov	r1, r6
  3ba1a8:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  3ba1ac:	eaffffbb 	b	3ba0a0 <_ZN15GSCarRentalMenu9LoadStockERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  3ba1b0:	ebff5a15 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba1b4:	e5903004 	ldr	r3, [r0, #4]
  3ba1b8:	e3530000 	cmp	r3, #0	; 0x0
  3ba1bc:	0a000004 	beq	3ba1d4 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x110>
  3ba1c0:	ebff5a11 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  3ba1c4:	e3031026 	movw	r1, #12326	; 0x3026
  3ba1c8:	e595200c 	ldr	r2, [r5, #12]
  3ba1cc:	e5900004 	ldr	r0, [r0, #4]
  3ba1d0:	eb081150 	bl	5be718 <_ZN16InGameTextLayout12showBribeBoxEii>
  3ba1d4:	e59f306c 	ldr	r3, [pc, #108]	; 3ba248 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x184>
  3ba1d8:	e7943003 	ldr	r3, [r4, r3]
  3ba1dc:	e5933000 	ldr	r3, [r3]
  3ba1e0:	e1a00003 	mov	r0, r3
  3ba1e4:	e5933000 	ldr	r3, [r3]
  3ba1e8:	e1a0e00f 	mov	lr, pc
  3ba1ec:	e593f140 	ldr	pc, [r3, #320]
  3ba1f0:	e3500000 	cmp	r0, #0	; 0x0
  3ba1f4:	e5850018 	str	r0, [r5, #24]
  3ba1f8:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  3ba1fc:	e5903000 	ldr	r3, [r0]
  3ba200:	e1a0e00f 	mov	lr, pc
  3ba204:	e593f0c4 	ldr	pc, [r3, #196]
  3ba208:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  3ba20c:	e59f1038 	ldr	r1, [pc, #56]	; 3ba24c <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0x188>
  3ba210:	e3002452 	movw	r2, #1106	; 0x452
  3ba214:	e3a03001 	mov	r3, #1	; 0x1
  3ba218:	e3a0000c 	mov	r0, #12	; 0xc
  3ba21c:	e08f1001 	add	r1, pc, r1
  3ba220:	ebff4821 	bl	38c2ac <_Z11CustomAllocjPKcii>
  3ba224:	e1a07000 	mov	r7, r0
  3ba228:	eb081d01 	bl	5c1634 <_ZN19CarRentalShopLayoutC1Ev>
  3ba22c:	e5847028 	str	r7, [r4, #40]
  3ba230:	eaffffda 	b	3ba1a0 <_ZN15GSCarRentalMenu7setShopEbRKSbIcSt11char_traitsIcE13GameAllocatorIcEE+0xdc>
  3ba234:	00acb3c8 	.word	0x00acb3c8
  3ba238:	000047e0 	.word	0x000047e0
  3ba23c:	00001460 	.word	0x00001460
  3ba240:	00003e4c 	.word	0x00003e4c
  3ba244:	009731e4 	.word	0x009731e4
  3ba248:	00003748 	.word	0x00003748
  3ba24c:	00973124 	.word	0x00973124
