/* _Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE
 * NativeGetCarRentalStock(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11383
 * Address: 0x005afc9c  Size: 0x104
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11383
 * Status: analysis listing
 */

005afc9c <_Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE>:
  5afc9c:	e59fc0f8 	ldr	ip, [pc, #248]	; 5afd9c <_Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE+0x100>
  5afca0:	e3072aec 	movw	r2, #31468	; 0x7aec
  5afca4:	e92d4070 	push	{r4, r5, r6, lr}
  5afca8:	e79fc00c 	ldr	ip, [pc, ip]
  5afcac:	e1a04000 	mov	r4, r0
  5afcb0:	e590000c 	ldr	r0, [r0, #12]
  5afcb4:	e59cc000 	ldr	ip, [ip]
  5afcb8:	e24dd018 	sub	sp, sp, #24	; 0x18
  5afcbc:	e5941014 	ldr	r1, [r4, #20]
  5afcc0:	e3402001 	movt	r2, #1	; 0x1
  5afcc4:	e3a03000 	mov	r3, #0	; 0x0
  5afcc8:	e2411001 	sub	r1, r1, #1	; 0x1
  5afccc:	e79c6002 	ldr	r6, [ip, r2]
  5afcd0:	e58d3008 	str	r3, [sp, #8]
  5afcd4:	e58d3000 	str	r3, [sp]
  5afcd8:	e0812081 	add	r2, r1, r1, lsl #1
  5afcdc:	e58d3004 	str	r3, [sp, #4]
  5afce0:	e5903000 	ldr	r3, [r0]
  5afce4:	e0830102 	add	r0, r3, r2, lsl #2
  5afce8:	e7d33102 	ldrb	r3, [r3, r2, lsl #2]
  5afcec:	e2433003 	sub	r3, r3, #3	; 0x3
  5afcf0:	e6ef3073 	uxtb	r3, r3
  5afcf4:	e3530001 	cmp	r3, #1	; 0x1
  5afcf8:	9a000021 	bls	5afd84 <_Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE+0xe8>
  5afcfc:	e3a05000 	mov	r5, #0	; 0x0
  5afd00:	e3e01000 	mvn	r1, #0	; 0x0
  5afd04:	e1a00005 	mov	r0, r5
  5afd08:	e28d2014 	add	r2, sp, #20	; 0x14
  5afd0c:	ebfb86f2 	bl	4918dc <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE12_S_constructIPKcEEPcT_S8_RKS2_>
  5afd10:	e28d200c 	add	r2, sp, #12	; 0xc
  5afd14:	e1a0100d 	mov	r1, sp
  5afd18:	e1a0500d 	mov	r5, sp
  5afd1c:	e58d000c 	str	r0, [sp, #12]
  5afd20:	e1a00006 	mov	r0, r6
  5afd24:	ebf8e7a4 	bl	3e9bbc <_ZN15ShopItemManager22GetVehicleWithCategoryERSt6vectorIP13CarRentalItem13GameAllocatorIS2_EERKSbIcSt11char_traitsIcES3_IcEE>
  5afd28:	e59d000c 	ldr	r0, [sp, #12]
  5afd2c:	e28d1010 	add	r1, sp, #16	; 0x10
  5afd30:	e240000c 	sub	r0, r0, #12	; 0xc
  5afd34:	ebf954c9 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  5afd38:	e5943014 	ldr	r3, [r4, #20]
  5afd3c:	e594200c 	ldr	r2, [r4, #12]
  5afd40:	e0833083 	add	r3, r3, r3, lsl #1
  5afd44:	e5922000 	ldr	r2, [r2]
  5afd48:	e1a03103 	lsl	r3, r3, #2
  5afd4c:	e0821003 	add	r1, r2, r3
  5afd50:	e19230d3 	ldrsb	r3, [r2, r3]
  5afd54:	e3530005 	cmp	r3, #5	; 0x5
  5afd58:	13a00000 	movne	r0, #0	; 0x0
  5afd5c:	05910004 	ldreq	r0, [r1, #4]
  5afd60:	e1a0100d 	mov	r1, sp
  5afd64:	ebffb322 	bl	59c9f4 <_Z9FillArrayPN7gameswf7ASArrayERKSt6vectorIP13CarRentalItem13GameAllocatorIS4_EE>
  5afd68:	e59d0000 	ldr	r0, [sp]
  5afd6c:	e3500000 	cmp	r0, #0	; 0x0
  5afd70:	0a000001 	beq	5afd7c <_Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE+0xe0>
  5afd74:	e3a01000 	mov	r1, #0	; 0x0
  5afd78:	ebf77180 	bl	38c380 <_Z10CustomFreePvi>
  5afd7c:	e28dd018 	add	sp, sp, #24	; 0x18
  5afd80:	e8bd8070 	pop	{r4, r5, r6, pc}
  5afd84:	eb119fe2 	bl	a17d14 <_ZNK7gameswf7ASValue6toCStrEv>
  5afd88:	e2505000 	subs	r5, r0, #0	; 0x0
  5afd8c:	0affffda 	beq	5afcfc <_Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE+0x60>
  5afd90:	ebf701f3 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  5afd94:	e0851000 	add	r1, r5, r0
  5afd98:	eaffffd9 	b	5afd04 <_Z23NativeGetCarRentalStockRKN7gameswf12FunctionCallE+0x68>
  5afd9c:	008d9fdc 	.word	0x008d9fdc
