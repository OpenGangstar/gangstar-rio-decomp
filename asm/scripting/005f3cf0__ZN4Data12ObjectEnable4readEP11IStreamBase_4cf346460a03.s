/* _ZN4Data12ObjectEnable4readEP11IStreamBase
 * Data::ObjectEnable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16042
 * Address: 0x005f3cf0  Size: 0x1b8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::ObjectEnable
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16042
 * Status: analysis listing
 */

005f3cf0 <_ZN4Data12ObjectEnable4readEP11IStreamBase>:
  5f3cf0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f3cf4:	e1a04001 	mov	r4, r1
  5f3cf8:	e24dd014 	sub	sp, sp, #20	; 0x14
  5f3cfc:	e2801004 	add	r1, r0, #4	; 0x4
  5f3d00:	e3a03000 	mov	r3, #0	; 0x0
  5f3d04:	e1a05000 	mov	r5, r0
  5f3d08:	e594c000 	ldr	ip, [r4]
  5f3d0c:	e1a00004 	mov	r0, r4
  5f3d10:	e3a02004 	mov	r2, #4	; 0x4
  5f3d14:	e1a0e00f 	mov	lr, pc
  5f3d18:	e59cf014 	ldr	pc, [ip, #20]
  5f3d1c:	e3a03001 	mov	r3, #1	; 0x1
  5f3d20:	e3530000 	cmp	r3, #0	; 0x0
  5f3d24:	e58d3000 	str	r3, [sp]
  5f3d28:	1a00000f 	bne	5f3d6c <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x7c>
  5f3d2c:	e2853005 	add	r3, r5, #5	; 0x5
  5f3d30:	e2852006 	add	r2, r5, #6	; 0x6
  5f3d34:	e5d20001 	ldrb	r0, [r2, #1]
  5f3d38:	e1530002 	cmp	r3, r2
  5f3d3c:	e5531001 	ldrb	r1, [r3, #-1]
  5f3d40:	e0201001 	eor	r1, r0, r1
  5f3d44:	e5431001 	strb	r1, [r3, #-1]
  5f3d48:	e5d20001 	ldrb	r0, [r2, #1]
  5f3d4c:	e0211000 	eor	r1, r1, r0
  5f3d50:	e5c21001 	strb	r1, [r2, #1]
  5f3d54:	e5530001 	ldrb	r0, [r3, #-1]
  5f3d58:	e2422001 	sub	r2, r2, #1	; 0x1
  5f3d5c:	e0211000 	eor	r1, r1, r0
  5f3d60:	e5431001 	strb	r1, [r3, #-1]
  5f3d64:	e2833001 	add	r3, r3, #1	; 0x1
  5f3d68:	3afffff1 	bcc	5f3d34 <_ZN4Data12ObjectEnable4readEP11IStreamBase+0x44>
  5f3d6c:	e28d700c 	add	r7, sp, #12	; 0xc
  5f3d70:	e594c000 	ldr	ip, [r4]
  5f3d74:	e3a02004 	mov	r2, #4	; 0x4
  5f3d78:	e3a03000 	mov	r3, #0	; 0x0
  5f3d7c:	e1a00004 	mov	r0, r4
  5f3d80:	e1a01007 	mov	r1, r7
  5f3d84:	e1a0e00f 	mov	lr, pc
  5f3d88:	e59cf014 	ldr	pc, [ip, #20]
  5f3d8c:	e2856008 	add	r6, r5, #8	; 0x8
  5f3d90:	e1a00007 	mov	r0, r7
  5f3d94:	e28d7008 	add	r7, sp, #8	; 0x8
  5f3d98:	eb008900 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3d9c:	e59d100c 	ldr	r1, [sp, #12]
  5f3da0:	e1a00006 	mov	r0, r6
  5f3da4:	ebfd52df 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3da8:	e1a00006 	mov	r0, r6
  5f3dac:	eb00904c 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3db0:	e59d200c 	ldr	r2, [sp, #12]
  5f3db4:	e3a03000 	mov	r3, #0	; 0x0
  5f3db8:	e285600c 	add	r6, r5, #12	; 0xc
  5f3dbc:	e1a01000 	mov	r1, r0
  5f3dc0:	e1a00004 	mov	r0, r4
  5f3dc4:	ebf66d95 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3dc8:	e594c000 	ldr	ip, [r4]
  5f3dcc:	e3a02004 	mov	r2, #4	; 0x4
  5f3dd0:	e3a03000 	mov	r3, #0	; 0x0
  5f3dd4:	e1a00004 	mov	r0, r4
  5f3dd8:	e1a01007 	mov	r1, r7
  5f3ddc:	e1a0e00f 	mov	lr, pc
  5f3de0:	e59cf014 	ldr	pc, [ip, #20]
  5f3de4:	e1a00007 	mov	r0, r7
  5f3de8:	eb0088ec 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3dec:	e59d1008 	ldr	r1, [sp, #8]
  5f3df0:	e1a00006 	mov	r0, r6
  5f3df4:	e28d7004 	add	r7, sp, #4	; 0x4
  5f3df8:	ebfd52ca 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3dfc:	e1a00006 	mov	r0, r6
  5f3e00:	eb009037 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3e04:	e59d2008 	ldr	r2, [sp, #8]
  5f3e08:	e3a03000 	mov	r3, #0	; 0x0
  5f3e0c:	e2856010 	add	r6, r5, #16	; 0x10
  5f3e10:	e1a01000 	mov	r1, r0
  5f3e14:	e1a00004 	mov	r0, r4
  5f3e18:	ebf66d80 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3e1c:	e594c000 	ldr	ip, [r4]
  5f3e20:	e3a02004 	mov	r2, #4	; 0x4
  5f3e24:	e3a03000 	mov	r3, #0	; 0x0
  5f3e28:	e1a00004 	mov	r0, r4
  5f3e2c:	e1a01007 	mov	r1, r7
  5f3e30:	e1a0e00f 	mov	lr, pc
  5f3e34:	e59cf014 	ldr	pc, [ip, #20]
  5f3e38:	e1a00007 	mov	r0, r7
  5f3e3c:	eb0088d7 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f3e40:	e59d1004 	ldr	r1, [sp, #4]
  5f3e44:	e1a00006 	mov	r0, r6
  5f3e48:	ebfd52b6 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f3e4c:	e1a00006 	mov	r0, r6
  5f3e50:	eb009023 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f3e54:	e59d2004 	ldr	r2, [sp, #4]
  5f3e58:	e3a03000 	mov	r3, #0	; 0x0
  5f3e5c:	e1a01000 	mov	r1, r0
  5f3e60:	e1a00004 	mov	r0, r4
  5f3e64:	ebf66d6d 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f3e68:	e594c000 	ldr	ip, [r4]
  5f3e6c:	e3a02001 	mov	r2, #1	; 0x1
  5f3e70:	e3a03000 	mov	r3, #0	; 0x0
  5f3e74:	e1a00004 	mov	r0, r4
  5f3e78:	e2851014 	add	r1, r5, #20	; 0x14
  5f3e7c:	e1a0e00f 	mov	lr, pc
  5f3e80:	e59cf014 	ldr	pc, [ip, #20]
  5f3e84:	e1a00004 	mov	r0, r4
  5f3e88:	e2851015 	add	r1, r5, #21	; 0x15
  5f3e8c:	e594c000 	ldr	ip, [r4]
  5f3e90:	e3a02001 	mov	r2, #1	; 0x1
  5f3e94:	e3a03000 	mov	r3, #0	; 0x0
  5f3e98:	e1a0e00f 	mov	lr, pc
  5f3e9c:	e59cf014 	ldr	pc, [ip, #20]
  5f3ea0:	e28dd014 	add	sp, sp, #20	; 0x14
  5f3ea4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
