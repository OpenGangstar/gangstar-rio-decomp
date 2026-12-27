/* _Z24DrawCopyPlayerWeaponShopRN7gameswf11RenderStateEPv
 * DrawCopyPlayerWeaponShop(gameswf::RenderState&, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33054
 * Address: 0x005c30c0  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:DrawCopyPlayerWeaponShop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33054
 * Status: analysis listing
 */

005c30c0 <_Z24DrawCopyPlayerWeaponShopRN7gameswf11RenderStateEPv>:
  5c30c0:	e92d4070 	push	{r4, r5, r6, lr}
  5c30c4:	e24dd008 	sub	sp, sp, #8	; 0x8
  5c30c8:	e1a05001 	mov	r5, r1
  5c30cc:	ebf73935 	bl	3915a8 <_Z9GetDevicev>
  5c30d0:	ebf7393c 	bl	3915c8 <_Z14GetVideoDriverv>
  5c30d4:	e5903000 	ldr	r3, [r0]
  5c30d8:	e1a04000 	mov	r4, r0
  5c30dc:	e1a0e00f 	mov	lr, pc
  5c30e0:	e593f018 	ldr	pc, [r3, #24]
  5c30e4:	e59f2080 	ldr	r2, [pc, #128]	; 5c316c <_Z24DrawCopyPlayerWeaponShopRN7gameswf11RenderStateEPv+0xac>
  5c30e8:	e595300c 	ldr	r3, [r5, #12]
  5c30ec:	e79f2002 	ldr	r2, [pc, r2]
  5c30f0:	e5926000 	ldr	r6, [r2]
  5c30f4:	e5933024 	ldr	r3, [r3, #36]
  5c30f8:	e5962000 	ldr	r2, [r6]
  5c30fc:	e3530000 	cmp	r3, #0	; 0x0
  5c3100:	e5925040 	ldr	r5, [r2, #64]
  5c3104:	e58d3004 	str	r3, [sp, #4]
  5c3108:	0a000005 	beq	5c3124 <_Z24DrawCopyPlayerWeaponShopRN7gameswf11RenderStateEPv+0x64>
  5c310c:	e5932000 	ldr	r2, [r3]
  5c3110:	e3a01001 	mov	r1, #1	; 0x1
  5c3114:	e512000c 	ldr	r0, [r2, #-12]
  5c3118:	e2800004 	add	r0, r0, #4	; 0x4
  5c311c:	e0830000 	add	r0, r3, r0
  5c3120:	ebf70ec6 	bl	386c40 <__aeabi_uwrite8+0x610>
  5c3124:	e3a03001 	mov	r3, #1	; 0x1
  5c3128:	e1a00006 	mov	r0, r6
  5c312c:	e28d1004 	add	r1, sp, #4	; 0x4
  5c3130:	e3a02000 	mov	r2, #0	; 0x0
  5c3134:	e12fff35 	blx	r5
  5c3138:	e59d3004 	ldr	r3, [sp, #4]
  5c313c:	e3530000 	cmp	r3, #0	; 0x0
  5c3140:	0a000003 	beq	5c3154 <_Z24DrawCopyPlayerWeaponShopRN7gameswf11RenderStateEPv+0x94>
  5c3144:	e5932000 	ldr	r2, [r3]
  5c3148:	e512000c 	ldr	r0, [r2, #-12]
  5c314c:	e0830000 	add	r0, r3, r0
  5c3150:	ebf71921 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  5c3154:	e1a00004 	mov	r0, r4
  5c3158:	e5943000 	ldr	r3, [r4]
  5c315c:	e1a0e00f 	mov	lr, pc
  5c3160:	e593f014 	ldr	pc, [r3, #20]
  5c3164:	e28dd008 	add	sp, sp, #8	; 0x8
  5c3168:	e8bd8070 	pop	{r4, r5, r6, pc}
  5c316c:	008c29d0 	.word	0x008c29d0
