/* _ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem
 * PlayerCustoms::RevertPrevisualize(CustomItem*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32928
 * Address: 0x00487c7c  Size: 0x144
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerCustoms
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 32928
 * Status: analysis listing
 */

00487c7c <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem>:
  487c7c:	e92d4030 	push	{r4, r5, lr}
  487c80:	e2515000 	subs	r5, r1, #0	; 0x0
  487c84:	e24dd024 	sub	sp, sp, #36	; 0x24
  487c88:	e1a04000 	mov	r4, r0
  487c8c:	0a000008 	beq	487cb4 <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem+0x38>
  487c90:	e5903020 	ldr	r3, [r0, #32]
  487c94:	e1550003 	cmp	r5, r3
  487c98:	0a000007 	beq	487cbc <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem+0x40>
  487c9c:	e5903024 	ldr	r3, [r0, #36]
  487ca0:	e1550003 	cmp	r5, r3
  487ca4:	0a000004 	beq	487cbc <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem+0x40>
  487ca8:	e5903028 	ldr	r3, [r0, #40]
  487cac:	e1550003 	cmp	r5, r3
  487cb0:	0a000001 	beq	487cbc <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem+0x40>
  487cb4:	e28dd024 	add	sp, sp, #36	; 0x24
  487cb8:	e8bd8030 	pop	{r4, r5, pc}
  487cbc:	e1a00005 	mov	r0, r5
  487cc0:	e5941034 	ldr	r1, [r4, #52]
  487cc4:	eb00cc66 	bl	4bae64 <_ZN10CustomItem17UnEquipSkinModuleEP6Player>
  487cc8:	e2851040 	add	r1, r5, #64	; 0x40
  487ccc:	e28d0004 	add	r0, sp, #4	; 0x4
  487cd0:	ebfdb684 	bl	3f56e8 <_ZNSt6vectorIi13GameAllocatorIiEEC1ERKS2_>
  487cd4:	e5943004 	ldr	r3, [r4, #4]
  487cd8:	e59d0004 	ldr	r0, [sp, #4]
  487cdc:	e28d2018 	add	r2, sp, #24	; 0x18
  487ce0:	e28d1014 	add	r1, sp, #20	; 0x14
  487ce4:	e593c000 	ldr	ip, [r3]
  487ce8:	e5900000 	ldr	r0, [r0]
  487cec:	e060000c 	rsb	r0, r0, ip
  487cf0:	e5830000 	str	r0, [r3]
  487cf4:	e59d0004 	ldr	r0, [sp, #4]
  487cf8:	e5943004 	ldr	r3, [r4, #4]
  487cfc:	e5900004 	ldr	r0, [r0, #4]
  487d00:	e593c004 	ldr	ip, [r3, #4]
  487d04:	e060000c 	rsb	r0, r0, ip
  487d08:	e5830004 	str	r0, [r3, #4]
  487d0c:	e59d0004 	ldr	r0, [sp, #4]
  487d10:	e5943004 	ldr	r3, [r4, #4]
  487d14:	e5900008 	ldr	r0, [r0, #8]
  487d18:	e593c008 	ldr	ip, [r3, #8]
  487d1c:	e060000c 	rsb	r0, r0, ip
  487d20:	e5830008 	str	r0, [r3, #8]
  487d24:	e59d0004 	ldr	r0, [sp, #4]
  487d28:	e5943004 	ldr	r3, [r4, #4]
  487d2c:	e590000c 	ldr	r0, [r0, #12]
  487d30:	e593c00c 	ldr	ip, [r3, #12]
  487d34:	e060000c 	rsb	r0, r0, ip
  487d38:	e583000c 	str	r0, [r3, #12]
  487d3c:	e595003c 	ldr	r0, [r5, #60]
  487d40:	e28d5020 	add	r5, sp, #32	; 0x20
  487d44:	e240000c 	sub	r0, r0, #12	; 0xc
  487d48:	ebfdf4d4 	bl	4050a0 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep7_M_grabERKS2_S6_>
  487d4c:	e5941030 	ldr	r1, [r4, #48]
  487d50:	e2811054 	add	r1, r1, #84	; 0x54
  487d54:	e5250010 	str	r0, [r5, #-16]!
  487d58:	e1a00005 	mov	r0, r5
  487d5c:	eb0012d3 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487d60:	e5941030 	ldr	r1, [r4, #48]
  487d64:	e281105c 	add	r1, r1, #92	; 0x5c
  487d68:	e3500000 	cmp	r0, #0	; 0x0
  487d6c:	05840020 	streq	r0, [r4, #32]
  487d70:	e1a00005 	mov	r0, r5
  487d74:	eb0012cd 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487d78:	e5941030 	ldr	r1, [r4, #48]
  487d7c:	e2811058 	add	r1, r1, #88	; 0x58
  487d80:	e3500000 	cmp	r0, #0	; 0x0
  487d84:	05840024 	streq	r0, [r4, #36]
  487d88:	e1a00005 	mov	r0, r5
  487d8c:	eb0012c7 	bl	48c8b0 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareERKS3_>
  487d90:	e28d101c 	add	r1, sp, #28	; 0x1c
  487d94:	e3500000 	cmp	r0, #0	; 0x0
  487d98:	05840028 	streq	r0, [r4, #40]
  487d9c:	e59d0010 	ldr	r0, [sp, #16]
  487da0:	e240000c 	sub	r0, r0, #12	; 0xc
  487da4:	ebfdf4ad 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  487da8:	e59d0004 	ldr	r0, [sp, #4]
  487dac:	e3500000 	cmp	r0, #0	; 0x0
  487db0:	0affffbf 	beq	487cb4 <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem+0x38>
  487db4:	e3a01000 	mov	r1, #0	; 0x0
  487db8:	ebfc1170 	bl	38c380 <_Z10CustomFreePvi>
  487dbc:	eaffffbc 	b	487cb4 <_ZN13PlayerCustoms18RevertPrevisualizeEP10CustomItem+0x38>
