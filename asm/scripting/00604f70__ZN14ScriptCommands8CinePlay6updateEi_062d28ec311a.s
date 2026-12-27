/* _ZN14ScriptCommands8CinePlay6updateEi
 * ScriptCommands::CinePlay::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15789
 * Address: 0x00604f70  Size: 0x140
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15789
 * Status: analysis listing
 */

00604f70 <_ZN14ScriptCommands8CinePlay6updateEi>:
  604f70:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  604f74:	ed2d8b02 	vstmdb	sp!, {d8}
  604f78:	e1a05000 	mov	r5, r0
  604f7c:	e1a07001 	mov	r7, r1
  604f80:	ebf62f26 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  604f84:	e1a04000 	mov	r4, r0
  604f88:	e5d065a8 	ldrb	r6, [r0, #1448]
  604f8c:	ebf6cad0 	bl	3b7ad4 <_ZN9GS3DStuff11isStreamingEv>
  604f90:	e5d5301d 	ldrb	r3, [r5, #29]
  604f94:	e3530000 	cmp	r3, #0	; 0x0
  604f98:	1a000001 	bne	604fa4 <_ZN14ScriptCommands8CinePlay6updateEi+0x34>
  604f9c:	e3500000 	cmp	r0, #0	; 0x0
  604fa0:	1a00000e 	bne	604fe0 <_ZN14ScriptCommands8CinePlay6updateEi+0x70>
  604fa4:	e59f30f8 	ldr	r3, [pc, #248]	; 6050a4 <_ZN14ScriptCommands8CinePlay6updateEi+0x134>
  604fa8:	e79f3003 	ldr	r3, [pc, r3]
  604fac:	e5d32000 	ldrb	r2, [r3]
  604fb0:	e3520000 	cmp	r2, #0	; 0x0
  604fb4:	1a00001a 	bne	605024 <_ZN14ScriptCommands8CinePlay6updateEi+0xb4>
  604fb8:	e1a00004 	mov	r0, r4
  604fbc:	ebfd58a9 	bl	55b268 <_ZNK13ScriptManager8isFadingEv>
  604fc0:	e3500000 	cmp	r0, #0	; 0x0
  604fc4:	1a000012 	bne	605014 <_ZN14ScriptCommands8CinePlay6updateEi+0xa4>
  604fc8:	e3560000 	cmp	r6, #0	; 0x0
  604fcc:	0a000006 	beq	604fec <_ZN14ScriptCommands8CinePlay6updateEi+0x7c>
  604fd0:	e1a00004 	mov	r0, r4
  604fd4:	ebfd586f 	bl	55b198 <_ZNK13ScriptManager17isInBdaeCinematicEv>
  604fd8:	e3500000 	cmp	r0, #0	; 0x0
  604fdc:	1a00001a 	bne	60504c <_ZN14ScriptCommands8CinePlay6updateEi+0xdc>
  604fe0:	e3a00000 	mov	r0, #0	; 0x0
  604fe4:	ecbd8b02 	vldmia	sp!, {d8}
  604fe8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  604fec:	e1a00005 	mov	r0, r5
  604ff0:	eb000052 	bl	605140 <_ZN14ScriptCommands8CinePlay10revertTimeEv>
  604ff4:	e59f30ac 	ldr	r3, [pc, #172]	; 6050a8 <_ZN14ScriptCommands8CinePlay6updateEi+0x138>
  604ff8:	e3a020ff 	mov	r2, #255	; 0xff
  604ffc:	e79f3003 	ldr	r3, [pc, r3]
  605000:	e5832000 	str	r2, [r3]
  605004:	ebf62f05 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  605008:	ebfd4864 	bl	5571a0 <_ZN13ScriptManager20resumeRunningScriptsEv>
  60500c:	e3a00001 	mov	r0, #1	; 0x1
  605010:	eafffff3 	b	604fe4 <_ZN14ScriptCommands8CinePlay6updateEi+0x74>
  605014:	e1a01007 	mov	r1, r7
  605018:	e1a00004 	mov	r0, r4
  60501c:	ebfd5898 	bl	55b284 <_ZN13ScriptManager12updateFadingEi>
  605020:	eaffffe8 	b	604fc8 <_ZN14ScriptCommands8CinePlay6updateEi+0x58>
  605024:	e3a01000 	mov	r1, #0	; 0x0
  605028:	e5c31000 	strb	r1, [r3]
  60502c:	e59f3078 	ldr	r3, [pc, #120]	; 6050ac <_ZN14ScriptCommands8CinePlay6updateEi+0x13c>
  605030:	e3072ad4 	movw	r2, #31444	; 0x7ad4
  605034:	e3402001 	movt	r2, #1	; 0x1
  605038:	e79f3003 	ldr	r3, [pc, r3]
  60503c:	e5933000 	ldr	r3, [r3]
  605040:	e7930002 	ldr	r0, [r3, r2]
  605044:	ebfcb203 	bl	531858 <_ZN15TouchScreenBase6enableEv>
  605048:	eaffffda 	b	604fb8 <_ZN14ScriptCommands8CinePlay6updateEi+0x48>
  60504c:	e1a00004 	mov	r0, r4
  605050:	ebfd57f3 	bl	55b024 <_ZNK13ScriptManager20getCinematicDurationEv>
  605054:	ee080a10 	fmsr	s16, r0
  605058:	e1a00004 	mov	r0, r4
  60505c:	ebfd57ee 	bl	55b01c <_ZNK13ScriptManager23getCinematicCurrentTimeEv>
  605060:	e5d5601d 	ldrb	r6, [r5, #29]
  605064:	e3560000 	cmp	r6, #0	; 0x0
  605068:	ee070a90 	fmsr	s15, r0
  60506c:	1affffdb 	bne	604fe0 <_ZN14ScriptCommands8CinePlay6updateEi+0x70>
  605070:	ee388a67 	fsubs	s16, s16, s15
  605074:	ed9f7a09 	flds	s14, [pc, #36]
  605078:	eeb48ac7 	fcmpes	s16, s14
  60507c:	eef1fa10 	fmstat
  605080:	8affffd6 	bhi	604fe0 <_ZN14ScriptCommands8CinePlay6updateEi+0x70>
  605084:	e1a00004 	mov	r0, r4
  605088:	e3a01f7d 	mov	r1, #500	; 0x1f4
  60508c:	ebfd585d 	bl	55b208 <_ZN13ScriptManager7fadeOutEi>
  605090:	e3a03001 	mov	r3, #1	; 0x1
  605094:	e1a00006 	mov	r0, r6
  605098:	e5c5301d 	strb	r3, [r5, #29]
  60509c:	eaffffd0 	b	604fe4 <_ZN14ScriptCommands8CinePlay6updateEi+0x74>
  6050a0:	442f0000 	.word	0x442f0000
  6050a4:	00882408 	.word	0x00882408
  6050a8:	00881a4c 	.word	0x00881a4c
  6050ac:	00884c4c 	.word	0x00884c4c
