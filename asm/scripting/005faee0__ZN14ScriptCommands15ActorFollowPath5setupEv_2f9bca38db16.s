/* _ZN14ScriptCommands15ActorFollowPath5setupEv
 * ScriptCommands::ActorFollowPath::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30141
 * Address: 0x005faee0  Size: 0x1c4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 30141
 * Status: analysis listing
 */

005faee0 <_ZN14ScriptCommands15ActorFollowPath5setupEv>:
  5faee0:	e59f31b4 	ldr	r3, [pc, #436]	; 5fb09c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x1bc>
  5faee4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  5faee8:	ed2d8b02 	vstmdb	sp!, {d8}
  5faeec:	e79f3003 	ldr	r3, [pc, r3]
  5faef0:	e24dd034 	sub	sp, sp, #52	; 0x34
  5faef4:	e1a04000 	mov	r4, r0
  5faef8:	e5d33000 	ldrb	r3, [r3]
  5faefc:	e3530000 	cmp	r3, #0	; 0x0
  5faf00:	1a000057 	bne	5fb064 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x184>
  5faf04:	e2841010 	add	r1, r4, #16	; 0x10
  5faf08:	e5940004 	ldr	r0, [r4, #4]
  5faf0c:	ebfa1eda 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5faf10:	e5943004 	ldr	r3, [r4, #4]
  5faf14:	e5830018 	str	r0, [r3, #24]
  5faf18:	e1a05000 	mov	r5, r0
  5faf1c:	ebfe638e 	bl	593d5c <_ZNK9Character14hasDestinationEv>
  5faf20:	e3500000 	cmp	r0, #0	; 0x0
  5faf24:	1a00001f 	bne	5fafa8 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0xc8>
  5faf28:	e28d4024 	add	r4, sp, #36	; 0x24
  5faf2c:	e1a00005 	mov	r0, r5
  5faf30:	e1a01004 	mov	r1, r4
  5faf34:	eddf7a57 	flds	s15, [pc, #348]
  5faf38:	edcd7a0b 	fsts	s15, [sp, #44]
  5faf3c:	edcd7a09 	fsts	s15, [sp, #36]
  5faf40:	edcd7a0a 	fsts	s15, [sp, #40]
  5faf44:	ebfdbb12 	bl	569b94 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  5faf48:	e3500000 	cmp	r0, #0	; 0x0
  5faf4c:	0a00004e 	beq	5fb08c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x1ac>
  5faf50:	e5953884 	ldr	r3, [r5, #2180]
  5faf54:	e3530000 	cmp	r3, #0	; 0x0
  5faf58:	0a000007 	beq	5faf7c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x9c>
  5faf5c:	e30038b8 	movw	r3, #2232	; 0x8b8
  5faf60:	e3a00c01 	mov	r0, #256	; 0x100
  5faf64:	e3a01000 	mov	r1, #0	; 0x0
  5faf68:	e18560d3 	ldrd	r6, [r5, r3]
  5faf6c:	e0062000 	and	r2, r6, r0
  5faf70:	e0073001 	and	r3, r7, r1
  5faf74:	e3520c01 	cmp	r2, #256	; 0x100
  5faf78:	0a00003f 	beq	5fb07c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x19c>
  5faf7c:	e3a02064 	mov	r2, #100	; 0x64
  5faf80:	e1a00005 	mov	r0, r5
  5faf84:	e1a01004 	mov	r1, r4
  5faf88:	e3a03001 	mov	r3, #1	; 0x1
  5faf8c:	e3a0c000 	mov	ip, #0	; 0x0
  5faf90:	e58dc004 	str	ip, [sp, #4]
  5faf94:	e58dc000 	str	ip, [sp]
  5faf98:	ebfdd8d5 	bl	5712f4 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEibbb>
  5faf9c:	e28dd034 	add	sp, sp, #52	; 0x34
  5fafa0:	ecbd8b02 	vldmia	sp!, {d8}
  5fafa4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5fafa8:	e1a00005 	mov	r0, r5
  5fafac:	e28d1024 	add	r1, sp, #36	; 0x24
  5fafb0:	ed9f8a38 	flds	s16, [pc, #224]
  5fafb4:	ed8d8a09 	fsts	s16, [sp, #36]
  5fafb8:	ed8d8a0a 	fsts	s16, [sp, #40]
  5fafbc:	ed8d8a0b 	fsts	s16, [sp, #44]
  5fafc0:	ed8d8a06 	fsts	s16, [sp, #24]
  5fafc4:	ed8d8a07 	fsts	s16, [sp, #28]
  5fafc8:	ed8d8a08 	fsts	s16, [sp, #32]
  5fafcc:	ebfdbbd2 	bl	569f1c <_ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE>
  5fafd0:	e3500000 	cmp	r0, #0	; 0x0
  5fafd4:	0afffff0 	beq	5faf9c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0xbc>
  5fafd8:	e28d4018 	add	r4, sp, #24	; 0x18
  5fafdc:	e1a00005 	mov	r0, r5
  5fafe0:	e1a01004 	mov	r1, r4
  5fafe4:	ebfdbb8e 	bl	569e24 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE>
  5fafe8:	e3500000 	cmp	r0, #0	; 0x0
  5fafec:	0affffea 	beq	5faf9c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0xbc>
  5faff0:	e5953000 	ldr	r3, [r5]
  5faff4:	e28d000c 	add	r0, sp, #12	; 0xc
  5faff8:	e1a01005 	mov	r1, r5
  5faffc:	e1a0e00f 	mov	lr, pc
  5fb000:	e593f06c 	ldr	pc, [r3, #108]
  5fb004:	eddd7a07 	flds	s15, [sp, #28]
  5fb008:	ed9d6a04 	flds	s12, [sp, #16]
  5fb00c:	ed9d7a0a 	flds	s14, [sp, #40]
  5fb010:	ee377ac7 	fsubs	s14, s15, s14
  5fb014:	eddd6a06 	flds	s13, [sp, #24]
  5fb018:	eddd5a03 	flds	s11, [sp, #12]
  5fb01c:	ed8d8a05 	fsts	s16, [sp, #20]
  5fb020:	ee777ac6 	fsubs	s15, s15, s12
  5fb024:	ed9d6a09 	flds	s12, [sp, #36]
  5fb028:	ee277a07 	fmuls	s14, s14, s14
  5fb02c:	ee677aa7 	fmuls	s15, s15, s15
  5fb030:	ee366ac6 	fsubs	s12, s13, s12
  5fb034:	ee766ae5 	fsubs	s13, s13, s11
  5fb038:	ee067a06 	fmacs	s14, s12, s12
  5fb03c:	ee467aa6 	fmacs	s15, s13, s13
  5fb040:	ee377a08 	fadds	s14, s14, s16
  5fb044:	ee378a88 	fadds	s16, s15, s16
  5fb048:	eeb48ac7 	fcmpes	s16, s14
  5fb04c:	eef1fa10 	fmstat
  5fb050:	5affffd1 	bpl	5faf9c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0xbc>
  5fb054:	e1a00005 	mov	r0, r5
  5fb058:	e1a01004 	mov	r1, r4
  5fb05c:	ebfdbacc 	bl	569b94 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  5fb060:	eaffffba 	b	5faf50 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x70>
  5fb064:	e1a01000 	mov	r1, r0
  5fb068:	e5902010 	ldr	r2, [r0, #16]
  5fb06c:	e59f002c 	ldr	r0, [pc, #44]	; 5fb0a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x1c0>
  5fb070:	e08f0000 	add	r0, pc, r0
  5fb074:	eb0c27a3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fb078:	eaffffa1 	b	5faf04 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x24>
  5fb07c:	e3530000 	cmp	r3, #0	; 0x0
  5fb080:	03a02f7d 	moveq	r2, #500	; 0x1f4
  5fb084:	0affffbd 	beq	5faf80 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0xa0>
  5fb088:	eaffffbb 	b	5faf7c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x9c>
  5fb08c:	e1a00005 	mov	r0, r5
  5fb090:	ebfdbab3 	bl	569b64 <_ZN9Character15clearFollowPathEv>
  5fb094:	eaffffc0 	b	5faf9c <_ZN14ScriptCommands15ActorFollowPath5setupEv+0xbc>
  5fb098:	00000000 	.word	0x00000000
  5fb09c:	0088ea9c 	.word	0x0088ea9c
  5fb0a0:	007583f0 	.word	0x007583f0
