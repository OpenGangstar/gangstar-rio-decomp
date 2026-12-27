/* _ZN9Character6rotateEfb
 * Character::rotate(float, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16423
 * Address: 0x0057aec0  Size: 0x1bc
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 16423
 * Status: analysis listing
 */

0057aec0 <_ZN9Character6rotateEfb>:
  57aec0:	e3520000 	cmp	r2, #0	; 0x0
  57aec4:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  57aec8:	ed2d8b02 	vstmdb	sp!, {d8}
  57aecc:	e1a04000 	mov	r4, r0
  57aed0:	ee081a10 	fmsr	s16, r1
  57aed4:	e24dd07c 	sub	sp, sp, #124	; 0x7c
  57aed8:	1a000060 	bne	57b060 <_ZN9Character6rotateEfb+0x1a0>
  57aedc:	e5900024 	ldr	r0, [r0, #36]
  57aee0:	eb047378 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  57aee4:	e1a01000 	mov	r1, r0
  57aee8:	eeb18a48 	fnegs	s16, s16
  57aeec:	e28d6004 	add	r6, sp, #4	; 0x4
  57aef0:	e28d5058 	add	r5, sp, #88	; 0x58
  57aef4:	e1a00006 	mov	r0, r6
  57aef8:	eb00781a 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  57aefc:	e1a01006 	mov	r1, r6
  57af00:	e1a00005 	mov	r0, r5
  57af04:	ebfc9fc5 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  57af08:	ee181a10 	fmrs	r1, s16
  57af0c:	e28d0068 	add	r0, sp, #104	; 0x68
  57af10:	ee187a10 	fmrs	r7, s16
  57af14:	eb0077d5 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  57af18:	ed9d5a16 	flds	s10, [sp, #88]
  57af1c:	ed9d2a19 	flds	s4, [sp, #100]
  57af20:	ed9d4a1a 	flds	s8, [sp, #104]
  57af24:	eddd5a1b 	flds	s11, [sp, #108]
  57af28:	ed9d3a1c 	flds	s6, [sp, #112]
  57af2c:	ee256a04 	fmuls	s12, s10, s8
  57af30:	eddd4a18 	flds	s9, [sp, #96]
  57af34:	eddd3a17 	flds	s7, [sp, #92]
  57af38:	eddd2a1d 	flds	s5, [sp, #116]
  57af3c:	e5943024 	ldr	r3, [r4, #36]
  57af40:	e1a01005 	mov	r1, r5
  57af44:	e1a00003 	mov	r0, r3
  57af48:	ee646a02 	fmuls	s13, s8, s4
  57af4c:	ee227a25 	fmuls	s14, s4, s11
  57af50:	ee627a03 	fmuls	s15, s4, s6
  57af54:	ee126a82 	fmscs	s12, s5, s4
  57af58:	ee426a85 	fmacs	s13, s5, s10
  57af5c:	ee027aa3 	fmacs	s14, s5, s7
  57af60:	ee427aa4 	fmacs	s15, s5, s9
  57af64:	ee056ae3 	fnmacs	s12, s11, s7
  57af68:	ee456aa4 	fmacs	s13, s11, s9
  57af6c:	ee057a03 	fmacs	s14, s10, s6
  57af70:	ee447a23 	fmacs	s15, s8, s7
  57af74:	ee046ac3 	fnmacs	s12, s9, s6
  57af78:	ee436a63 	fnmacs	s13, s6, s7
  57af7c:	ed8d6a19 	fsts	s12, [sp, #100]
  57af80:	ee047a64 	fnmacs	s14, s8, s9
  57af84:	edcd6a16 	fsts	s13, [sp, #88]
  57af88:	ee457a65 	fnmacs	s15, s10, s11
  57af8c:	ed8d7a17 	fsts	s14, [sp, #92]
  57af90:	edcd7a18 	fsts	s15, [sp, #96]
  57af94:	e5933000 	ldr	r3, [r3]
  57af98:	e1a0e00f 	mov	lr, pc
  57af9c:	e593f0a0 	ldr	pc, [r3, #160]
  57afa0:	e5940430 	ldr	r0, [r4, #1072]
  57afa4:	eb047347 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  57afa8:	e1a01000 	mov	r1, r0
  57afac:	e1a00006 	mov	r0, r6
  57afb0:	eb0077ec 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  57afb4:	e1a01006 	mov	r1, r6
  57afb8:	e1a00005 	mov	r0, r5
  57afbc:	ebfc9f97 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  57afc0:	ee181a10 	fmrs	r1, s16
  57afc4:	e28d0048 	add	r0, sp, #72	; 0x48
  57afc8:	eb0077a8 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  57afcc:	ed9d5a16 	flds	s10, [sp, #88]
  57afd0:	ed9d2a19 	flds	s4, [sp, #100]
  57afd4:	ed9d4a12 	flds	s8, [sp, #72]
  57afd8:	eddd5a13 	flds	s11, [sp, #76]
  57afdc:	ed9d3a14 	flds	s6, [sp, #80]
  57afe0:	ee256a04 	fmuls	s12, s10, s8
  57afe4:	eddd4a18 	flds	s9, [sp, #96]
  57afe8:	eddd3a17 	flds	s7, [sp, #92]
  57afec:	eddd2a15 	flds	s5, [sp, #84]
  57aff0:	e5943430 	ldr	r3, [r4, #1072]
  57aff4:	e1a01005 	mov	r1, r5
  57aff8:	e1a00003 	mov	r0, r3
  57affc:	ee646a02 	fmuls	s13, s8, s4
  57b000:	ee227a25 	fmuls	s14, s4, s11
  57b004:	ee627a03 	fmuls	s15, s4, s6
  57b008:	ee126a82 	fmscs	s12, s5, s4
  57b00c:	ee426a85 	fmacs	s13, s5, s10
  57b010:	ee027aa3 	fmacs	s14, s5, s7
  57b014:	ee427aa4 	fmacs	s15, s5, s9
  57b018:	ee056ae3 	fnmacs	s12, s11, s7
  57b01c:	ee456aa4 	fmacs	s13, s11, s9
  57b020:	ee057a03 	fmacs	s14, s10, s6
  57b024:	ee447a23 	fmacs	s15, s8, s7
  57b028:	ee046ac3 	fnmacs	s12, s9, s6
  57b02c:	ee436a63 	fnmacs	s13, s6, s7
  57b030:	ed8d6a19 	fsts	s12, [sp, #100]
  57b034:	ee047a64 	fnmacs	s14, s8, s9
  57b038:	edcd6a16 	fsts	s13, [sp, #88]
  57b03c:	ee457a65 	fnmacs	s15, s10, s11
  57b040:	ed8d7a17 	fsts	s14, [sp, #92]
  57b044:	edcd7a18 	fsts	s15, [sp, #96]
  57b048:	e5933000 	ldr	r3, [r3]
  57b04c:	e1a0e00f 	mov	lr, pc
  57b050:	e593f0a0 	ldr	pc, [r3, #160]
  57b054:	e28dd07c 	add	sp, sp, #124	; 0x7c
  57b058:	ecbd8b02 	vldmia	sp!, {d8}
  57b05c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  57b060:	e5903024 	ldr	r3, [r0, #36]
  57b064:	e1a00003 	mov	r0, r3
  57b068:	e5933000 	ldr	r3, [r3]
  57b06c:	e1a0e00f 	mov	lr, pc
  57b070:	e593f050 	ldr	pc, [r3, #80]
  57b074:	e1a01000 	mov	r1, r0
  57b078:	eaffff9a 	b	57aee8 <_ZN9Character6rotateEfb+0x28>
