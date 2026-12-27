/* _Z17NativeReleaseShopRKN7gameswf12FunctionCallE
 * NativeReleaseShop(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10615
 * Address: 0x0059edb4  Size: 0x230
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10615
 * Status: analysis listing
 */

0059edb4 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE>:
  59edb4:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  59edb8:	ebf7c713 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59edbc:	e59f420c 	ldr	r4, [pc, #524]	; 59efd0 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x21c>
  59edc0:	e08f4004 	add	r4, pc, r4
  59edc4:	e5903014 	ldr	r3, [r0, #20]
  59edc8:	e593000c 	ldr	r0, [r3, #12]
  59edcc:	e3500000 	cmp	r0, #0	; 0x0
  59edd0:	0a000049 	beq	59eefc <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x148>
  59edd4:	ebfc6118 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59edd8:	e59f61f4 	ldr	r6, [pc, #500]	; 59efd4 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x220>
  59eddc:	e794a006 	ldr	sl, [r4, r6]
  59ede0:	e1a05000 	mov	r5, r0
  59ede4:	e59a0000 	ldr	r0, [sl]
  59ede8:	ebfc6113 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59edec:	e5909010 	ldr	r9, [r0, #16]
  59edf0:	e59a0000 	ldr	r0, [sl]
  59edf4:	ebfc6110 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59edf8:	e5908014 	ldr	r8, [r0, #20]
  59edfc:	e59a0000 	ldr	r0, [sl]
  59ee00:	ebfc610d 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59ee04:	e5907018 	ldr	r7, [r0, #24]
  59ee08:	e59a0000 	ldr	r0, [sl]
  59ee0c:	ebfc610a 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59ee10:	e5901030 	ldr	r1, [r0, #48]
  59ee14:	e1a0a000 	mov	sl, r0
  59ee18:	e2811018 	add	r1, r1, #24	; 0x18
  59ee1c:	ebfba4d6 	bl	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  59ee20:	e59a1030 	ldr	r1, [sl, #48]
  59ee24:	e1a0000a 	mov	r0, sl
  59ee28:	e2811024 	add	r1, r1, #36	; 0x24
  59ee2c:	ebfba4d2 	bl	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  59ee30:	e59a1030 	ldr	r1, [sl, #48]
  59ee34:	e1a0000a 	mov	r0, sl
  59ee38:	e2811030 	add	r1, r1, #48	; 0x30
  59ee3c:	ebfba4ce 	bl	48817c <_ZN13PlayerCustoms17UnEquipCustomListERSt6vectorI10CustomItem13GameAllocatorIS1_EE>
  59ee40:	e5951010 	ldr	r1, [r5, #16]
  59ee44:	e3510000 	cmp	r1, #0	; 0x0
  59ee48:	0a00004c 	beq	59ef80 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x1cc>
  59ee4c:	e5953014 	ldr	r3, [r5, #20]
  59ee50:	e3530000 	cmp	r3, #0	; 0x0
  59ee54:	0a000056 	beq	59efb4 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x200>
  59ee58:	e5953018 	ldr	r3, [r5, #24]
  59ee5c:	e3530000 	cmp	r3, #0	; 0x0
  59ee60:	0a00004c 	beq	59ef98 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x1e4>
  59ee64:	e5953010 	ldr	r3, [r5, #16]
  59ee68:	e1590003 	cmp	r9, r3
  59ee6c:	0a000007 	beq	59ee90 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0xdc>
  59ee70:	eb1a476a 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  59ee74:	e7943006 	ldr	r3, [r4, r6]
  59ee78:	e5952010 	ldr	r2, [r5, #16]
  59ee7c:	e5933000 	ldr	r3, [r3]
  59ee80:	e5921018 	ldr	r1, [r2, #24]
  59ee84:	e593267c 	ldr	r2, [r3, #1660]
  59ee88:	e2822001 	add	r2, r2, #1	; 0x1
  59ee8c:	eb005ec1 	bl	5b6998 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x3a74>
  59ee90:	e5953014 	ldr	r3, [r5, #20]
  59ee94:	e1580003 	cmp	r8, r3
  59ee98:	0a000007 	beq	59eebc <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x108>
  59ee9c:	eb1a475f 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  59eea0:	e7943006 	ldr	r3, [r4, r6]
  59eea4:	e5952014 	ldr	r2, [r5, #20]
  59eea8:	e5933000 	ldr	r3, [r3]
  59eeac:	e5921018 	ldr	r1, [r2, #24]
  59eeb0:	e593267c 	ldr	r2, [r3, #1660]
  59eeb4:	e2822001 	add	r2, r2, #1	; 0x1
  59eeb8:	eb005eb6 	bl	5b6998 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x3a74>
  59eebc:	e5953018 	ldr	r3, [r5, #24]
  59eec0:	e1570003 	cmp	r7, r3
  59eec4:	0a000007 	beq	59eee8 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x134>
  59eec8:	eb1a4754 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  59eecc:	e7943006 	ldr	r3, [r4, r6]
  59eed0:	e5952018 	ldr	r2, [r5, #24]
  59eed4:	e5933000 	ldr	r3, [r3]
  59eed8:	e5921018 	ldr	r1, [r2, #24]
  59eedc:	e593267c 	ldr	r2, [r3, #1660]
  59eee0:	e2822001 	add	r2, r2, #1	; 0x1
  59eee4:	eb005eab 	bl	5b6998 <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x3a74>
  59eee8:	e7943006 	ldr	r3, [r4, r6]
  59eeec:	e5930000 	ldr	r0, [r3]
  59eef0:	ebfc60d1 	bl	4b723c <_ZNK6Player10getCustomsEv>
  59eef4:	e1a01005 	mov	r1, r5
  59eef8:	ebfba20d 	bl	487734 <_ZN13PlayerCustoms8CopyFromERS_>
  59eefc:	e59f30d4 	ldr	r3, [pc, #212]	; 59efd8 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x224>
  59ef00:	e7943003 	ldr	r3, [r4, r3]
  59ef04:	e5d34000 	ldrb	r4, [r3]
  59ef08:	e3540000 	cmp	r4, #0	; 0x0
  59ef0c:	0a000010 	beq	59ef54 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x1a0>
  59ef10:	ebf7c742 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  59ef14:	e59f10c0 	ldr	r1, [pc, #192]	; 59efdc <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x228>
  59ef18:	e3a02000 	mov	r2, #0	; 0x0
  59ef1c:	e08f1001 	add	r1, pc, r1
  59ef20:	ebfede03 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  59ef24:	e1a04000 	mov	r4, r0
  59ef28:	ebfb91d7 	bl	48368c <_ZN6Script3runEv>
  59ef2c:	e1a00004 	mov	r0, r4
  59ef30:	e3a01000 	mov	r1, #0	; 0x0
  59ef34:	ebfb90be 	bl	483234 <_ZN6Script6updateEi>
  59ef38:	ebf7c6b3 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59ef3c:	e3e03000 	mvn	r3, #0	; 0x0
  59ef40:	e58030e4 	str	r3, [r0, #228]
  59ef44:	ebf7c6b0 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  59ef48:	e3a01000 	mov	r1, #0	; 0x0
  59ef4c:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  59ef50:	ea009a83 	b	5c5964 <_ZN7MenuMgr13EnterShopMenuEb>
  59ef54:	ebf7c731 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  59ef58:	e59f1080 	ldr	r1, [pc, #128]	; 59efe0 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x22c>
  59ef5c:	e1a02004 	mov	r2, r4
  59ef60:	e08f1001 	add	r1, pc, r1
  59ef64:	ebfeddf2 	bl	556734 <_ZNK13ScriptManager17getScriptFromNameEPKcN6Script5eTypeE>
  59ef68:	e1a05000 	mov	r5, r0
  59ef6c:	ebfb91c6 	bl	48368c <_ZN6Script3runEv>
  59ef70:	e1a00005 	mov	r0, r5
  59ef74:	e1a01004 	mov	r1, r4
  59ef78:	ebfb90ad 	bl	483234 <_ZN6Script6updateEi>
  59ef7c:	eaffffed 	b	59ef38 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x184>
  59ef80:	e1a00005 	mov	r0, r5
  59ef84:	ebfba38d 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  59ef88:	e1a00005 	mov	r0, r5
  59ef8c:	e1a01009 	mov	r1, r9
  59ef90:	ebfba275 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  59ef94:	eaffffac 	b	59ee4c <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0x98>
  59ef98:	e1a00005 	mov	r0, r5
  59ef9c:	e3a01002 	mov	r1, #2	; 0x2
  59efa0:	ebfba386 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  59efa4:	e1a00005 	mov	r0, r5
  59efa8:	e1a01007 	mov	r1, r7
  59efac:	ebfba26e 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  59efb0:	eaffffab 	b	59ee64 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0xb0>
  59efb4:	e1a00005 	mov	r0, r5
  59efb8:	e3a01001 	mov	r1, #1	; 0x1
  59efbc:	ebfba37f 	bl	487dc0 <_ZN13PlayerCustoms18RevertPrevisualizeEi>
  59efc0:	e1a00005 	mov	r0, r5
  59efc4:	e1a01008 	mov	r1, r8
  59efc8:	ebfba267 	bl	48796c <_ZN13PlayerCustoms5EquipEP10CustomItem>
  59efcc:	eaffffa1 	b	59ee58 <_Z17NativeReleaseShopRKN7gameswf12FunctionCallE+0xa4>
  59efd0:	008e66e4 	.word	0x008e66e4
  59efd4:	00003748 	.word	0x00003748
  59efd8:	00003d30 	.word	0x00003d30
  59efdc:	007b0d4c 	.word	0x007b0d4c
  59efe0:	0078e640 	.word	0x0078e640
