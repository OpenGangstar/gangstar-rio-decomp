/* _ZN13PlayerCustoms12PrevisualizeEP10CustomItem
 * PlayerCustoms::Previsualize(CustomItem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15365
 * Address: 0x00487b3c  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15365
 * Status: analysis listing
 */

00487b3c <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem>:
  487b3c:	e92d4070 	push	{r4, r5, r6, lr}
  487b40:	e2515000 	subs	r5, r1, #0	; 0x0
  487b44:	e24dd020 	sub	sp, sp, #32	; 0x20
  487b48:	e1a04000 	mov	r4, r0
  487b4c:	0a000048 	beq	487c74 <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem+0x138>
  487b50:	e5903020 	ldr	r3, [r0, #32]
  487b54:	e1550003 	cmp	r5, r3
  487b58:	0a000045 	beq	487c74 <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem+0x138>
  487b5c:	e5903024 	ldr	r3, [r0, #36]
  487b60:	e1550003 	cmp	r5, r3
  487b64:	0a000042 	beq	487c74 <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem+0x138>
  487b68:	e5903028 	ldr	r3, [r0, #40]
  487b6c:	e1550003 	cmp	r5, r3
  487b70:	0a00003f 	beq	487c74 <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem+0x138>
  487b74:	e1a00005 	mov	r0, r5
  487b78:	e5941034 	ldr	r1, [r4, #52]
  487b7c:	eb00cc85 	bl	4bad98 <_ZN10CustomItem15EquipSkinModuleEP6Player>
  487b80:	e2851040 	add	r1, r5, #64	; 0x40
  487b84:	e28d0004 	add	r0, sp, #4	; 0x4
  487b88:	e28d6020 	add	r6, sp, #32	; 0x20
  487b8c:	ebfdb6d5 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  487b90:	e5943004 	ldr	r3, [r4, #4]
  487b94:	e59d0004 	ldr	r0, [sp, #4]
  487b98:	e28d2018 	add	r2, sp, #24	; 0x18
  487b9c:	e28d1014 	add	r1, sp, #20	; 0x14
  487ba0:	e593c000 	ldr	ip, [r3]
  487ba4:	e5900000 	ldr	r0, [r0]
  487ba8:	e08c0000 	add	r0, ip, r0
  487bac:	e5830000 	str	r0, [r3]
  487bb0:	e59d0004 	ldr	r0, [sp, #4]
  487bb4:	e5943004 	ldr	r3, [r4, #4]
  487bb8:	e5900004 	ldr	r0, [r0, #4]
  487bbc:	e593c004 	ldr	ip, [r3, #4]
  487bc0:	e08c0000 	add	r0, ip, r0
  487bc4:	e5830004 	str	r0, [r3, #4]
  487bc8:	e59d0004 	ldr	r0, [sp, #4]
  487bcc:	e5943004 	ldr	r3, [r4, #4]
  487bd0:	e5900008 	ldr	r0, [r0, #8]
  487bd4:	e593c008 	ldr	ip, [r3, #8]
  487bd8:	e08c0000 	add	r0, ip, r0
  487bdc:	e5830008 	str	r0, [r3, #8]
  487be0:	e59d0004 	ldr	r0, [sp, #4]
  487be4:	e5943004 	ldr	r3, [r4, #4]
  487be8:	e590000c 	ldr	r0, [r0, #12]
  487bec:	e593c00c 	ldr	ip, [r3, #12]
  487bf0:	e08c0000 	add	r0, ip, r0
  487bf4:	e583000c 	str	r0, [r3, #12]
  487bf8:	e595003c 	ldr	r0, [r5, #60]
  487bfc:	e240000c 	sub	r0, r0, #12	; 0xc
  487c00:	ebfdf526 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  487c04:	e5941030 	ldr	r1, [r4, #48]
  487c08:	e2811054 	add	r1, r1, #84	; 0x54
  487c0c:	e5260010 	str	r0, [r6, #-16]!
  487c10:	e1a00006 	mov	r0, r6
  487c14:	eb001325 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487c18:	e5941030 	ldr	r1, [r4, #48]
  487c1c:	e281105c 	add	r1, r1, #92	; 0x5c
  487c20:	e3500000 	cmp	r0, #0	; 0x0
  487c24:	e1a00006 	mov	r0, r6
  487c28:	05845020 	streq	r5, [r4, #32]
  487c2c:	eb00131f 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487c30:	e5941030 	ldr	r1, [r4, #48]
  487c34:	e2811058 	add	r1, r1, #88	; 0x58
  487c38:	e3500000 	cmp	r0, #0	; 0x0
  487c3c:	e1a00006 	mov	r0, r6
  487c40:	05845024 	streq	r5, [r4, #36]
  487c44:	eb001319 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487c48:	e28d101c 	add	r1, sp, #28	; 0x1c
  487c4c:	e3500000 	cmp	r0, #0	; 0x0
  487c50:	05845028 	streq	r5, [r4, #40]
  487c54:	e59d0010 	ldr	r0, [sp, #16]
  487c58:	e240000c 	sub	r0, r0, #12	; 0xc
  487c5c:	ebfdf4ff 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  487c60:	e59d0004 	ldr	r0, [sp, #4]
  487c64:	e3500000 	cmp	r0, #0	; 0x0
  487c68:	0a000001 	beq	487c74 <_ZN13PlayerCustoms12PrevisualizeEP10CustomItem+0x138>
  487c6c:	e3a01000 	mov	r1, #0	; 0x0
  487c70:	ebfc11c2 	bl	38c380 <_Z10CustomFreePvi>
  487c74:	e28dd020 	add	sp, sp, #32	; 0x20
  487c78:	e8bd8070 	pop	{r4, r5, r6, pc}
