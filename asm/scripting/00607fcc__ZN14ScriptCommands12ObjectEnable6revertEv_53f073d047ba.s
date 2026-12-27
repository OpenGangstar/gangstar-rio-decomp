/* _ZN14ScriptCommands12ObjectEnable6revertEv
 * ScriptCommands::ObjectEnable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12751
 * Address: 0x00607fcc  Size: 0x160
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 12751
 * Status: analysis listing
 */

00607fcc <_ZN14ScriptCommands12ObjectEnable6revertEv>:
  607fcc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  607fd0:	e2801018 	add	r1, r0, #24	; 0x18
  607fd4:	e24dd004 	sub	sp, sp, #4	; 0x4
  607fd8:	e5900004 	ldr	r0, [r0, #4]
  607fdc:	ebf9eaa6 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  607fe0:	e59f4138 	ldr	r4, [pc, #312]	; 608120 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x154>
  607fe4:	e08f4004 	add	r4, pc, r4
  607fe8:	e2505000 	subs	r5, r0, #0	; 0x0
  607fec:	0a000005 	beq	608008 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x3c>
  607ff0:	e595304c 	ldr	r3, [r5, #76]
  607ff4:	e5933010 	ldr	r3, [r3, #16]
  607ff8:	e353000f 	cmp	r3, #15	; 0xf
  607ffc:	03a03000 	moveq	r3, #0	; 0x0
  608000:	05c530e4 	strbeq	r3, [r5, #228]
  608004:	0a000016 	beq	608064 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x98>
  608008:	e59f6114 	ldr	r6, [pc, #276]	; 608124 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x158>
  60800c:	e1a01005 	mov	r1, r5
  608010:	e3a02000 	mov	r2, #0	; 0x0
  608014:	e7947006 	ldr	r7, [r4, r6]
  608018:	e1a00007 	mov	r0, r7
  60801c:	ebff5af5 	bl	5debf8 <_ZN17GameObjectManager16RequestOwnershipEP11LevelObjectP16LevelObjectOwner>
  608020:	e595304c 	ldr	r3, [r5, #76]
  608024:	e5d33020 	ldrb	r3, [r3, #32]
  608028:	e3530000 	cmp	r3, #0	; 0x0
  60802c:	1a00000e 	bne	60806c <_ZN14ScriptCommands12ObjectEnable6revertEv+0xa0>
  608030:	e7940006 	ldr	r0, [r4, r6]
  608034:	e1a01005 	mov	r1, r5
  608038:	e3a02000 	mov	r2, #0	; 0x0
  60803c:	ebff5bfc 	bl	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  608040:	e595304c 	ldr	r3, [r5, #76]
  608044:	e3a01000 	mov	r1, #0	; 0x0
  608048:	e3a00002 	mov	r0, #2	; 0x2
  60804c:	e1c361d8 	ldrd	r6, [r3, #24]
  608050:	e0073001 	and	r3, r7, r1
  608054:	e0062000 	and	r2, r6, r0
  608058:	e1921003 	orrs	r1, r2, r3
  60805c:	13a03000 	movne	r3, #0	; 0x0
  608060:	15c53774 	strbne	r3, [r5, #1908]
  608064:	e28dd004 	add	sp, sp, #4	; 0x4
  608068:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  60806c:	e5953000 	ldr	r3, [r5]
  608070:	e1a00005 	mov	r0, r5
  608074:	e1a0e00f 	mov	lr, pc
  608078:	e593f098 	ldr	pc, [r3, #152]
  60807c:	e3500000 	cmp	r0, #0	; 0x0
  608080:	1affffea 	bne	608030 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x64>
  608084:	e59f309c 	ldr	r3, [pc, #156]	; 608128 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x15c>
  608088:	e7948003 	ldr	r8, [r4, r3]
  60808c:	e5983000 	ldr	r3, [r8]
  608090:	e1a00003 	mov	r0, r3
  608094:	e5933000 	ldr	r3, [r3]
  608098:	e1a0e00f 	mov	lr, pc
  60809c:	e593f140 	ldr	pc, [r3, #320]
  6080a0:	e1550000 	cmp	r5, r0
  6080a4:	1affffe1 	bne	608030 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x64>
  6080a8:	e5983000 	ldr	r3, [r8]
  6080ac:	e5932884 	ldr	r2, [r3, #2180]
  6080b0:	e3520000 	cmp	r2, #0	; 0x0
  6080b4:	0affffdd 	beq	608030 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x64>
  6080b8:	e30028b8 	movw	r2, #2232	; 0x8b8
  6080bc:	e3a00c01 	mov	r0, #256	; 0x100
  6080c0:	e3a01000 	mov	r1, #0	; 0x0
  6080c4:	e183a0d2 	ldrd	sl, [r3, r2]
  6080c8:	e00a8000 	and	r8, sl, r0
  6080cc:	e00b9001 	and	r9, fp, r1
  6080d0:	e3580c01 	cmp	r8, #256	; 0x100
  6080d4:	1affffd5 	bne	608030 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x64>
  6080d8:	e3590000 	cmp	r9, #0	; 0x0
  6080dc:	1affffd3 	bne	608030 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x64>
  6080e0:	e5932708 	ldr	r2, [r3, #1800]
  6080e4:	e3520000 	cmp	r2, #0	; 0x0
  6080e8:	05953008 	ldreq	r3, [r5, #8]
  6080ec:	03833b02 	orreq	r3, r3, #2048	; 0x800
  6080f0:	05853008 	streq	r3, [r5, #8]
  6080f4:	0affffda 	beq	608064 <_ZN14ScriptCommands12ObjectEnable6revertEv+0x98>
  6080f8:	e1a00003 	mov	r0, r3
  6080fc:	e5933000 	ldr	r3, [r3]
  608100:	e1a0e00f 	mov	lr, pc
  608104:	e593f1e0 	ldr	pc, [r3, #480]
  608108:	e1a00007 	mov	r0, r7
  60810c:	e1a01005 	mov	r1, r5
  608110:	e1a02009 	mov	r2, r9
  608114:	e28dd004 	add	sp, sp, #4	; 0x4
  608118:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  60811c:	eaff5bc4 	b	5df034 <_ZN17GameObjectManager7disableEP11LevelObjectb>
  608120:	0087d4c0 	.word	0x0087d4c0
  608124:	00003600 	.word	0x00003600
  608128:	00003748 	.word	0x00003748
