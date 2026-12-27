/* _ZN6Weapon4showEv
 * Weapon::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13115
 * Address: 0x0044a034  Size: 0x224
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 13115
 * Status: analysis listing
 */

0044a034 <_ZN6Weapon4showEv>:
  44a034:	e59f31ec 	ldr	r3, [pc, #492]	; 44a228 <_ZN6Weapon4showEv+0x1f4>
  44a038:	e92d4070 	push	{r4, r5, r6, lr}
  44a03c:	e79f3003 	ldr	r3, [pc, r3]
  44a040:	e24dd010 	sub	sp, sp, #16	; 0x10
  44a044:	e1a04000 	mov	r4, r0
  44a048:	e5933000 	ldr	r3, [r3]
  44a04c:	e1a00003 	mov	r0, r3
  44a050:	e5933000 	ldr	r3, [r3]
  44a054:	e1a0e00f 	mov	lr, pc
  44a058:	e593f164 	ldr	pc, [r3, #356]
  44a05c:	e3500000 	cmp	r0, #0	; 0x0
  44a060:	0a000002 	beq	44a070 <_ZN6Weapon4showEv+0x3c>
  44a064:	e5943008 	ldr	r3, [r4, #8]
  44a068:	e3130002 	tst	r3, #2	; 0x2
  44a06c:	1a000001 	bne	44a078 <_ZN6Weapon4showEv+0x44>
  44a070:	e28dd010 	add	sp, sp, #16	; 0x10
  44a074:	e8bd8070 	pop	{r4, r5, r6, pc}
  44a078:	e1a00004 	mov	r0, r4
  44a07c:	ebffff26 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a080:	e3500001 	cmp	r0, #1	; 0x1
  44a084:	0afffff9 	beq	44a070 <_ZN6Weapon4showEv+0x3c>
  44a088:	e5943024 	ldr	r3, [r4, #36]
  44a08c:	e3530000 	cmp	r3, #0	; 0x0
  44a090:	0a000050 	beq	44a1d8 <_ZN6Weapon4showEv+0x1a4>
  44a094:	e1a00003 	mov	r0, r3
  44a098:	e3a01001 	mov	r1, #1	; 0x1
  44a09c:	e5933000 	ldr	r3, [r3]
  44a0a0:	e1a0e00f 	mov	lr, pc
  44a0a4:	e593f054 	ldr	pc, [r3, #84]
  44a0a8:	e5941024 	ldr	r1, [r4, #36]
  44a0ac:	e3510000 	cmp	r1, #0	; 0x0
  44a0b0:	0a00003e 	beq	44a1b0 <_ZN6Weapon4showEv+0x17c>
  44a0b4:	e59f2170 	ldr	r2, [pc, #368]	; 44a22c <_ZN6Weapon4showEv+0x1f8>
  44a0b8:	e28d0004 	add	r0, sp, #4	; 0x4
  44a0bc:	e08f2002 	add	r2, pc, r2
  44a0c0:	eb093a22 	bl	698950 <_ZN6glitch5scene10ISceneNode20getSceneNodeFromNameEPKc>
  44a0c4:	e59d5004 	ldr	r5, [sp, #4]
  44a0c8:	e3550000 	cmp	r5, #0	; 0x0
  44a0cc:	0a000011 	beq	44a118 <_ZN6Weapon4showEv+0xe4>
  44a0d0:	e5953000 	ldr	r3, [r5]
  44a0d4:	e3a01001 	mov	r1, #1	; 0x1
  44a0d8:	e513000c 	ldr	r0, [r3, #-12]
  44a0dc:	e2800004 	add	r0, r0, #4	; 0x4
  44a0e0:	e0850000 	add	r0, r5, r0
  44a0e4:	ebfcf2d5 	bl	386c40 <__aeabi_uwrite8+0x610>
  44a0e8:	e59d3004 	ldr	r3, [sp, #4]
  44a0ec:	e3530000 	cmp	r3, #0	; 0x0
  44a0f0:	0a000003 	beq	44a104 <_ZN6Weapon4showEv+0xd0>
  44a0f4:	e5932000 	ldr	r2, [r3]
  44a0f8:	e512000c 	ldr	r0, [r2, #-12]
  44a0fc:	e0830000 	add	r0, r3, r0
  44a100:	ebfcfd35 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  44a104:	e5953000 	ldr	r3, [r5]
  44a108:	e1a00005 	mov	r0, r5
  44a10c:	e3a01000 	mov	r1, #0	; 0x0
  44a110:	e1a0e00f 	mov	lr, pc
  44a114:	e593f054 	ldr	pc, [r3, #84]
  44a118:	e1a00004 	mov	r0, r4
  44a11c:	ebffff2c 	bl	449dd4 <_ZNK6Weapon8isDoubleEv>
  44a120:	e3500000 	cmp	r0, #0	; 0x0
  44a124:	1a00000a 	bne	44a154 <_ZN6Weapon4showEv+0x120>
  44a128:	e1a00004 	mov	r0, r4
  44a12c:	ebfffefa 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  44a130:	e3500006 	cmp	r0, #6	; 0x6
  44a134:	0a00000f 	beq	44a178 <_ZN6Weapon4showEv+0x144>
  44a138:	e3550000 	cmp	r5, #0	; 0x0
  44a13c:	0affffcb 	beq	44a070 <_ZN6Weapon4showEv+0x3c>
  44a140:	e5953000 	ldr	r3, [r5]
  44a144:	e513000c 	ldr	r0, [r3, #-12]
  44a148:	e0850000 	add	r0, r5, r0
  44a14c:	ebfcfd22 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  44a150:	eaffffc6 	b	44a070 <_ZN6Weapon4showEv+0x3c>
  44a154:	e5943160 	ldr	r3, [r4, #352]
  44a158:	e3530000 	cmp	r3, #0	; 0x0
  44a15c:	0a000027 	beq	44a200 <_ZN6Weapon4showEv+0x1cc>
  44a160:	e1a00003 	mov	r0, r3
  44a164:	e3a01001 	mov	r1, #1	; 0x1
  44a168:	e5933000 	ldr	r3, [r3]
  44a16c:	e1a0e00f 	mov	lr, pc
  44a170:	e593f054 	ldr	pc, [r3, #84]
  44a174:	eaffffeb 	b	44a128 <_ZN6Weapon4showEv+0xf4>
  44a178:	e59f10b0 	ldr	r1, [pc, #176]	; 44a230 <_ZN6Weapon4showEv+0x1fc>
  44a17c:	e28d200c 	add	r2, sp, #12	; 0xc
  44a180:	e1a0000d 	mov	r0, sp
  44a184:	e1a0600d 	mov	r6, sp
  44a188:	e08f1001 	add	r1, pc, r1
  44a18c:	ebfeabad 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  44a190:	e1a00004 	mov	r0, r4
  44a194:	e1a0100d 	mov	r1, sp
  44a198:	ebfff172 	bl	446768 <_ZN6Weapon14changeVxnStateERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  44a19c:	e59d0000 	ldr	r0, [sp]
  44a1a0:	e28d1008 	add	r1, sp, #8	; 0x8
  44a1a4:	e240000c 	sub	r0, r0, #12	; 0xc
  44a1a8:	ebfeebac 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  44a1ac:	eaffffe1 	b	44a138 <_ZN6Weapon4showEv+0x104>
  44a1b0:	e59f007c 	ldr	r0, [pc, #124]	; 44a234 <_ZN6Weapon4showEv+0x200>
  44a1b4:	e3a010a6 	mov	r1, #166	; 0xa6
  44a1b8:	e59f2078 	ldr	r2, [pc, #120]	; 44a238 <_ZN6Weapon4showEv+0x204>
  44a1bc:	e59f3078 	ldr	r3, [pc, #120]	; 44a23c <_ZN6Weapon4showEv+0x208>
  44a1c0:	e08f0000 	add	r0, pc, r0
  44a1c4:	e08f2002 	add	r2, pc, r2
  44a1c8:	e08f3003 	add	r3, pc, r3
  44a1cc:	ebfc9c6b 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44a1d0:	e5941024 	ldr	r1, [r4, #36]
  44a1d4:	eaffffb6 	b	44a0b4 <_ZN6Weapon4showEv+0x80>
  44a1d8:	e59f0060 	ldr	r0, [pc, #96]	; 44a240 <_ZN6Weapon4showEv+0x20c>
  44a1dc:	e3a010a6 	mov	r1, #166	; 0xa6
  44a1e0:	e59f205c 	ldr	r2, [pc, #92]	; 44a244 <_ZN6Weapon4showEv+0x210>
  44a1e4:	e59f305c 	ldr	r3, [pc, #92]	; 44a248 <_ZN6Weapon4showEv+0x214>
  44a1e8:	e08f0000 	add	r0, pc, r0
  44a1ec:	e08f2002 	add	r2, pc, r2
  44a1f0:	e08f3003 	add	r3, pc, r3
  44a1f4:	ebfc9c61 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44a1f8:	e5943024 	ldr	r3, [r4, #36]
  44a1fc:	eaffffa4 	b	44a094 <_ZN6Weapon4showEv+0x60>
  44a200:	e59f0044 	ldr	r0, [pc, #68]	; 44a24c <_ZN6Weapon4showEv+0x218>
  44a204:	e3a010a6 	mov	r1, #166	; 0xa6
  44a208:	e59f2040 	ldr	r2, [pc, #64]	; 44a250 <_ZN6Weapon4showEv+0x21c>
  44a20c:	e59f3040 	ldr	r3, [pc, #64]	; 44a254 <_ZN6Weapon4showEv+0x220>
  44a210:	e08f0000 	add	r0, pc, r0
  44a214:	e08f2002 	add	r2, pc, r2
  44a218:	e08f3003 	add	r3, pc, r3
  44a21c:	ebfc9c57 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  44a220:	e5943160 	ldr	r3, [r4, #352]
  44a224:	eaffffcd 	b	44a160 <_ZN6Weapon4showEv+0x12c>
  44a228:	00a3ebb0 	.word	0x00a3ebb0
  44a22c:	0091be94 	.word	0x0091be94
  44a230:	008f8794 	.word	0x008f8794
  44a234:	008dfbd4 	.word	0x008dfbd4
  44a238:	008ecdac 	.word	0x008ecdac
  44a23c:	008dfc08 	.word	0x008dfc08
  44a240:	008dfbac 	.word	0x008dfbac
  44a244:	008ecd84 	.word	0x008ecd84
  44a248:	008dfbe0 	.word	0x008dfbe0
  44a24c:	008dfb84 	.word	0x008dfb84
  44a250:	008ecd5c 	.word	0x008ecd5c
  44a254:	008dfbb8 	.word	0x008dfbb8
