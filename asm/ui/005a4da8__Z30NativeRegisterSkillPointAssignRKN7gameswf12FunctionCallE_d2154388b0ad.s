/* _Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE
 * NativeRegisterSkillPointAssign(gameswf::FunctionCall const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16715
 * Address: 0x005a4da8  Size: 0x170
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: free function taking gameswf::FunctionCall
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16715
 * Status: analysis listing
 */

005a4da8 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE>:
  5a4da8:	e92d4070 	push	{r4, r5, r6, lr}
  5a4dac:	e590200c 	ldr	r2, [r0, #12]
  5a4db0:	e5903014 	ldr	r3, [r0, #20]
  5a4db4:	e1a04000 	mov	r4, r0
  5a4db8:	e59f5150 	ldr	r5, [pc, #336]	; 5a4f10 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x168>
  5a4dbc:	e5922000 	ldr	r2, [r2]
  5a4dc0:	e0833083 	add	r3, r3, r3, lsl #1
  5a4dc4:	e08f5005 	add	r5, pc, r5
  5a4dc8:	e0820103 	add	r0, r2, r3, lsl #2
  5a4dcc:	eb11cd39 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4dd0:	ec410b17 	vmov	d7, r0, r1
  5a4dd4:	eefd7bc7 	ftosizd	s15, d7
  5a4dd8:	ee176a90 	fmrs	r6, s15
  5a4ddc:	e3560000 	cmp	r6, #0	; 0x0
  5a4de0:	da000008 	ble	5a4e08 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x60>
  5a4de4:	eb1a2f8d 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a4de8:	e59f3124 	ldr	r3, [pc, #292]	; 5a4f14 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x16c>
  5a4dec:	e1a02006 	mov	r2, r6
  5a4df0:	e3021398 	movw	r1, #9112	; 0x2398
  5a4df4:	e7953003 	ldr	r3, [r5, r3]
  5a4df8:	e5933000 	ldr	r3, [r3]
  5a4dfc:	e593367c 	ldr	r3, [r3, #1660]
  5a4e00:	e2833001 	add	r3, r3, #1	; 0x1
  5a4e04:	eb003c9c 	bl	5b407c <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1158>
  5a4e08:	e5943014 	ldr	r3, [r4, #20]
  5a4e0c:	e594200c 	ldr	r2, [r4, #12]
  5a4e10:	e2433001 	sub	r3, r3, #1	; 0x1
  5a4e14:	e5922000 	ldr	r2, [r2]
  5a4e18:	e0833083 	add	r3, r3, r3, lsl #1
  5a4e1c:	e0820103 	add	r0, r2, r3, lsl #2
  5a4e20:	eb11cd24 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4e24:	ec410b17 	vmov	d7, r0, r1
  5a4e28:	eefd7bc7 	ftosizd	s15, d7
  5a4e2c:	ee176a90 	fmrs	r6, s15
  5a4e30:	e3560000 	cmp	r6, #0	; 0x0
  5a4e34:	da000008 	ble	5a4e5c <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0xb4>
  5a4e38:	eb1a2f78 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a4e3c:	e59f30d0 	ldr	r3, [pc, #208]	; 5a4f14 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x16c>
  5a4e40:	e1a02006 	mov	r2, r6
  5a4e44:	e3021399 	movw	r1, #9113	; 0x2399
  5a4e48:	e7953003 	ldr	r3, [r5, r3]
  5a4e4c:	e5933000 	ldr	r3, [r3]
  5a4e50:	e593367c 	ldr	r3, [r3, #1660]
  5a4e54:	e2833001 	add	r3, r3, #1	; 0x1
  5a4e58:	eb003c87 	bl	5b407c <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1158>
  5a4e5c:	e5943014 	ldr	r3, [r4, #20]
  5a4e60:	e594200c 	ldr	r2, [r4, #12]
  5a4e64:	e2433002 	sub	r3, r3, #2	; 0x2
  5a4e68:	e5922000 	ldr	r2, [r2]
  5a4e6c:	e0833083 	add	r3, r3, r3, lsl #1
  5a4e70:	e0820103 	add	r0, r2, r3, lsl #2
  5a4e74:	eb11cd0f 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4e78:	ec410b17 	vmov	d7, r0, r1
  5a4e7c:	eefd7bc7 	ftosizd	s15, d7
  5a4e80:	ee176a90 	fmrs	r6, s15
  5a4e84:	e3560000 	cmp	r6, #0	; 0x0
  5a4e88:	da000008 	ble	5a4eb0 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x108>
  5a4e8c:	eb1a2f63 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a4e90:	e59f307c 	ldr	r3, [pc, #124]	; 5a4f14 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x16c>
  5a4e94:	e1a02006 	mov	r2, r6
  5a4e98:	e302139a 	movw	r1, #9114	; 0x239a
  5a4e9c:	e7953003 	ldr	r3, [r5, r3]
  5a4ea0:	e5933000 	ldr	r3, [r3]
  5a4ea4:	e593367c 	ldr	r3, [r3, #1660]
  5a4ea8:	e2833001 	add	r3, r3, #1	; 0x1
  5a4eac:	eb003c72 	bl	5b407c <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1158>
  5a4eb0:	e5943014 	ldr	r3, [r4, #20]
  5a4eb4:	e594200c 	ldr	r2, [r4, #12]
  5a4eb8:	e2433003 	sub	r3, r3, #3	; 0x3
  5a4ebc:	e5922000 	ldr	r2, [r2]
  5a4ec0:	e0833083 	add	r3, r3, r3, lsl #1
  5a4ec4:	e0820103 	add	r0, r2, r3, lsl #2
  5a4ec8:	eb11ccfa 	bl	a182b8 <_ZNK7gameswf7ASValue8toNumberEv>
  5a4ecc:	ec410b17 	vmov	d7, r0, r1
  5a4ed0:	eefd7bc7 	ftosizd	s15, d7
  5a4ed4:	ee174a90 	fmrs	r4, s15
  5a4ed8:	e3540000 	cmp	r4, #0	; 0x0
  5a4edc:	da000008 	ble	5a4f04 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x15c>
  5a4ee0:	eb1a2f4e 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  5a4ee4:	e59f3028 	ldr	r3, [pc, #40]	; 5a4f14 <_Z30NativeRegisterSkillPointAssignRKN7gameswf12FunctionCallE+0x16c>
  5a4ee8:	e1a02004 	mov	r2, r4
  5a4eec:	e302139b 	movw	r1, #9115	; 0x239b
  5a4ef0:	e7953003 	ldr	r3, [r5, r3]
  5a4ef4:	e5933000 	ldr	r3, [r3]
  5a4ef8:	e593367c 	ldr	r3, [r3, #1660]
  5a4efc:	e2833001 	add	r3, r3, #1	; 0x1
  5a4f00:	eb003c5d 	bl	5b407c <_ZNSt6vectorISbIcSt11char_traitsIcE13GameAllocatorIcEES2_IS4_EE13_M_insert_auxEN9__gnu_cxx17__normal_iteratorIPS4_S6_EERKS4_+0x1158>
  5a4f04:	ebfedb75 	bl	55bce0 <_ZN11TrackingLog11GetInstanceEv>
  5a4f08:	e8bd4070 	pop	{r4, r5, r6, lr}
  5a4f0c:	eafee588 	b	55e534 <_ZN11TrackingLog8SendDataEv>
  5a4f10:	008e06e0 	.word	0x008e06e0
  5a4f14:	00003748 	.word	0x00003748
