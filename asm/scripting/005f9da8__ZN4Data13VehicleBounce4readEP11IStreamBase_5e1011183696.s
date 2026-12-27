/* _ZN4Data13VehicleBounce4readEP11IStreamBase
 * Data::VehicleBounce::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14023
 * Address: 0x005f9da8  Size: 0x128
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: ScriptCommand template argument:Data::VehicleBounce
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14023
 * Status: analysis listing
 */

005f9da8 <_ZN4Data13VehicleBounce4readEP11IStreamBase>:
  5f9da8:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5f9dac:	e1a04001 	mov	r4, r1
  5f9db0:	e24dd00c 	sub	sp, sp, #12	; 0xc
  5f9db4:	e2801004 	add	r1, r0, #4	; 0x4
  5f9db8:	e3a03000 	mov	r3, #0	; 0x0
  5f9dbc:	e1a05000 	mov	r5, r0
  5f9dc0:	e594c000 	ldr	ip, [r4]
  5f9dc4:	e1a00004 	mov	r0, r4
  5f9dc8:	e3a02004 	mov	r2, #4	; 0x4
  5f9dcc:	e1a0e00f 	mov	lr, pc
  5f9dd0:	e59cf014 	ldr	pc, [ip, #20]
  5f9dd4:	e3a03001 	mov	r3, #1	; 0x1
  5f9dd8:	e3530000 	cmp	r3, #0	; 0x0
  5f9ddc:	e58d3000 	str	r3, [sp]
  5f9de0:	1a00000f 	bne	5f9e24 <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x7c>
  5f9de4:	e2853005 	add	r3, r5, #5	; 0x5
  5f9de8:	e2852006 	add	r2, r5, #6	; 0x6
  5f9dec:	e5d20001 	ldrb	r0, [r2, #1]
  5f9df0:	e1530002 	cmp	r3, r2
  5f9df4:	e5531001 	ldrb	r1, [r3, #-1]
  5f9df8:	e0201001 	eor	r1, r0, r1
  5f9dfc:	e5431001 	strb	r1, [r3, #-1]
  5f9e00:	e5d20001 	ldrb	r0, [r2, #1]
  5f9e04:	e0211000 	eor	r1, r1, r0
  5f9e08:	e5c21001 	strb	r1, [r2, #1]
  5f9e0c:	e5530001 	ldrb	r0, [r3, #-1]
  5f9e10:	e2422001 	sub	r2, r2, #1	; 0x1
  5f9e14:	e0211000 	eor	r1, r1, r0
  5f9e18:	e5431001 	strb	r1, [r3, #-1]
  5f9e1c:	e2833001 	add	r3, r3, #1	; 0x1
  5f9e20:	3afffff1 	bcc	5f9dec <_ZN4Data13VehicleBounce4readEP11IStreamBase+0x44>
  5f9e24:	e2857008 	add	r7, r5, #8	; 0x8
  5f9e28:	e594c000 	ldr	ip, [r4]
  5f9e2c:	e3a02004 	mov	r2, #4	; 0x4
  5f9e30:	e3a03000 	mov	r3, #0	; 0x0
  5f9e34:	e1a00004 	mov	r0, r4
  5f9e38:	e1a01007 	mov	r1, r7
  5f9e3c:	e1a0e00f 	mov	lr, pc
  5f9e40:	e59cf014 	ldr	pc, [ip, #20]
  5f9e44:	e285600c 	add	r6, r5, #12	; 0xc
  5f9e48:	e1a00007 	mov	r0, r7
  5f9e4c:	e28d7004 	add	r7, sp, #4	; 0x4
  5f9e50:	ebfd385c 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9e54:	e594c000 	ldr	ip, [r4]
  5f9e58:	e3a02004 	mov	r2, #4	; 0x4
  5f9e5c:	e3a03000 	mov	r3, #0	; 0x0
  5f9e60:	e1a00004 	mov	r0, r4
  5f9e64:	e1a01006 	mov	r1, r6
  5f9e68:	e1a0e00f 	mov	lr, pc
  5f9e6c:	e59cf014 	ldr	pc, [ip, #20]
  5f9e70:	e1a00006 	mov	r0, r6
  5f9e74:	ebfd3853 	bl	547fc8 <_ZN6Endian22SwapFromLittleToSystemIiEEvPT_>
  5f9e78:	e3a02004 	mov	r2, #4	; 0x4
  5f9e7c:	e3a03000 	mov	r3, #0	; 0x0
  5f9e80:	e594c000 	ldr	ip, [r4]
  5f9e84:	e1a00004 	mov	r0, r4
  5f9e88:	e1a01007 	mov	r1, r7
  5f9e8c:	e1a0e00f 	mov	lr, pc
  5f9e90:	e59cf014 	ldr	pc, [ip, #20]
  5f9e94:	e2855010 	add	r5, r5, #16	; 0x10
  5f9e98:	e1a00007 	mov	r0, r7
  5f9e9c:	eb0070bf 	bl	6161a0 <_ZN6Endian22SwapFromLittleToSystemIjEEvPT_>
  5f9ea0:	e59d1004 	ldr	r1, [sp, #4]
  5f9ea4:	e1a00005 	mov	r0, r5
  5f9ea8:	ebfd3a9e 	bl	548928 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE6resizeEj>
  5f9eac:	e1a00005 	mov	r0, r5
  5f9eb0:	eb00780b 	bl	617ee4 <_ZN13ScriptCommandIN4Data11ActorAttackEE8readDataEP11IStreamBase+0x334>
  5f9eb4:	e59d2004 	ldr	r2, [sp, #4]
  5f9eb8:	e3a03000 	mov	r3, #0	; 0x0
  5f9ebc:	e1a01000 	mov	r1, r0
  5f9ec0:	e1a00004 	mov	r0, r4
  5f9ec4:	ebf65555 	bl	38f420 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  5f9ec8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5f9ecc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
