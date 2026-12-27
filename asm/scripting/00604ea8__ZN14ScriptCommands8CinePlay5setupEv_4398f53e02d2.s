/* _ZN14ScriptCommands8CinePlay5setupEv
 * ScriptCommands::CinePlay::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16492
 * Address: 0x00604ea8  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16492
 * Status: analysis listing
 */

00604ea8 <_ZN14ScriptCommands8CinePlay5setupEv>:
  604ea8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  604eac:	e1a04000 	mov	r4, r0
  604eb0:	e24dd010 	sub	sp, sp, #16	; 0x10
  604eb4:	ebf62f59 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604eb8:	e5941004 	ldr	r1, [r4, #4]
  604ebc:	ebfd489e 	bl	55713c <_ZN13ScriptManager19pauseRunningScriptsEPK6Script>
  604ec0:	ebf68629 	bl	3a676c <_ZN7DayTime3GetEv>
  604ec4:	e5d03034 	ldrb	r3, [r0, #52]
  604ec8:	e5c4301c 	strb	r3, [r4, #28]
  604ecc:	ebf68626 	bl	3a676c <_ZN7DayTime3GetEv>
  604ed0:	e3a03001 	mov	r3, #1	; 0x1
  604ed4:	e5c03034 	strb	r3, [r0, #52]
  604ed8:	ebffd5a9 	bl	5fa584 <_Z23checkVehicleForQuickFixv>
  604edc:	ebf62f4f 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604ee0:	e3a01064 	mov	r1, #100	; 0x64
  604ee4:	ebfd58af 	bl	55b1a8 <_ZN13ScriptManager6fadeInEi>
  604ee8:	ebf62f4c 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604eec:	e3a01000 	mov	r1, #0	; 0x0
  604ef0:	ebfd58e3 	bl	55b284 <_ZN13ScriptManager12updateFadingEi>
  604ef4:	e59f3070 	ldr	r3, [pc, #112]	; 604f6c <_ZN14ScriptCommands8CinePlay5setupEv+0xc4>
  604ef8:	e79f3003 	ldr	r3, [pc, r3]
  604efc:	e5d33000 	ldrb	r3, [r3]
  604f00:	e3530000 	cmp	r3, #0	; 0x0
  604f04:	0a000015 	beq	604f60 <_ZN14ScriptCommands8CinePlay5setupEv+0xb8>
  604f08:	ebf62f44 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604f0c:	e28d5004 	add	r5, sp, #4	; 0x4
  604f10:	e5947018 	ldr	r7, [r4, #24]
  604f14:	e28d200c 	add	r2, sp, #12	; 0xc
  604f18:	e5946010 	ldr	r6, [r4, #16]
  604f1c:	e5941014 	ldr	r1, [r4, #20]
  604f20:	e1a08000 	mov	r8, r0
  604f24:	e1a00005 	mov	r0, r5
  604f28:	ebf7c046 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  604f2c:	e1a03005 	mov	r3, r5
  604f30:	e1a00008 	mov	r0, r8
  604f34:	e1a01007 	mov	r1, r7
  604f38:	e1a02006 	mov	r2, r6
  604f3c:	ebfd535d 	bl	559cb8 <_ZN13ScriptManager13playCinematicEPKcS1_RKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  604f40:	e59d0004 	ldr	r0, [sp, #4]
  604f44:	e28d1008 	add	r1, sp, #8	; 0x8
  604f48:	e240000c 	sub	r0, r0, #12	; 0xc
  604f4c:	ebf80043 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  604f50:	e3a03000 	mov	r3, #0	; 0x0
  604f54:	e5c4301d 	strb	r3, [r4, #29]
  604f58:	e28dd010 	add	sp, sp, #16	; 0x10
  604f5c:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  604f60:	ebf62f72 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  604f64:	ebfcf211 	bl	5417b0 <_ZN12SoundManager10stopAllSfxEv>
  604f68:	eaffffe6 	b	604f08 <_ZN14ScriptCommands8CinePlay5setupEv+0x60>
  604f6c:	00884c48 	.word	0x00884c48
