/* _ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc
 * ScriptCommands::StoryWaitBeaten::removeTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11615
 * Address: 0x0060f9a8  Size: 0x12c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 11615
 * Status: analysis listing
 */

0060f9a8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc>:
  60f9a8:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  60f9ac:	e1d130d0 	ldrsb	r3, [r1]
  60f9b0:	e24dd014 	sub	sp, sp, #20	; 0x14
  60f9b4:	e1a05000 	mov	r5, r0
  60f9b8:	e3530000 	cmp	r3, #0	; 0x0
  60f9bc:	0a00002a 	beq	60fa6c <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xc4>
  60f9c0:	e28d4004 	add	r4, sp, #4	; 0x4
  60f9c4:	e5906004 	ldr	r6, [r0, #4]
  60f9c8:	e28d200c 	add	r2, sp, #12	; 0xc
  60f9cc:	e1a00004 	mov	r0, r4
  60f9d0:	ebf7959c 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  60f9d4:	e1a01004 	mov	r1, r4
  60f9d8:	e1a00006 	mov	r0, r6
  60f9dc:	ebf9cc26 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60f9e0:	e28d1008 	add	r1, sp, #8	; 0x8
  60f9e4:	e1a04000 	mov	r4, r0
  60f9e8:	e59d0004 	ldr	r0, [sp, #4]
  60f9ec:	e240000c 	sub	r0, r0, #12	; 0xc
  60f9f0:	ebf7d59a 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  60f9f4:	ebf60404 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60f9f8:	e1a07000 	mov	r7, r0
  60f9fc:	e5b780fc 	ldr	r8, [r7, #252]!
  60fa00:	e1580007 	cmp	r8, r7
  60fa04:	0a000006 	beq	60fa24 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0x7c>
  60fa08:	e5983008 	ldr	r3, [r8, #8]
  60fa0c:	e5986000 	ldr	r6, [r8]
  60fa10:	e1540003 	cmp	r4, r3
  60fa14:	0a000016 	beq	60fa74 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xcc>
  60fa18:	e1570006 	cmp	r7, r6
  60fa1c:	e1a08006 	mov	r8, r6
  60fa20:	1afffff8 	bne	60fa08 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0x60>
  60fa24:	ebf9451c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60fa28:	e1a02004 	mov	r2, r4
  60fa2c:	e2851024 	add	r1, r5, #36	; 0x24
  60fa30:	ebf948e1 	bl	461dbc <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_>
  60fa34:	e594304c 	ldr	r3, [r4, #76]
  60fa38:	e5932010 	ldr	r2, [r3, #16]
  60fa3c:	e352000a 	cmp	r2, #10	; 0xa
  60fa40:	0a00001c 	beq	60fab8 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0x110>
  60fa44:	e5d31020 	ldrb	r1, [r3, #32]
  60fa48:	e3510000 	cmp	r1, #0	; 0x0
  60fa4c:	1a000014 	bne	60faa4 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xfc>
  60fa50:	e1c381d8 	ldrd	r8, [r3, #24]
  60fa54:	e3a06008 	mov	r6, #8	; 0x8
  60fa58:	e3a07000 	mov	r7, #0	; 0x0
  60fa5c:	e0082006 	and	r2, r8, r6
  60fa60:	e0093007 	and	r3, r9, r7
  60fa64:	e1920003 	orrs	r0, r2, r3
  60fa68:	1a000007 	bne	60fa8c <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xe4>
  60fa6c:	e28dd014 	add	sp, sp, #20	; 0x14
  60fa70:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  60fa74:	e1a00008 	mov	r0, r8
  60fa78:	eb18ae6e 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  60fa7c:	e1a00008 	mov	r0, r8
  60fa80:	e3a01000 	mov	r1, #0	; 0x0
  60fa84:	ebf5f23d 	bl	38c380 <_Z10CustomFreePvi>
  60fa88:	eaffffe2 	b	60fa18 <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0x70>
  60fa8c:	e1a00004 	mov	r0, r4
  60fa90:	e5943000 	ldr	r3, [r4]
  60fa94:	e3a02001 	mov	r2, #1	; 0x1
  60fa98:	e1a0e00f 	mov	lr, pc
  60fa9c:	e593f144 	ldr	pc, [r3, #324]
  60faa0:	eafffff1 	b	60fa6c <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xc4>
  60faa4:	e1a00004 	mov	r0, r4
  60faa8:	e3a01000 	mov	r1, #0	; 0x0
  60faac:	e3a02001 	mov	r2, #1	; 0x1
  60fab0:	eb006827 	bl	629b54 <_ZN7Vehicle10tagForKillEbb>
  60fab4:	eaffffec 	b	60fa6c <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xc4>
  60fab8:	e1a00004 	mov	r0, r4
  60fabc:	e3a01000 	mov	r1, #0	; 0x0
  60fac0:	e3a02001 	mov	r2, #1	; 0x1
  60fac4:	ebfa66ec 	bl	4a967c <_ZN3NPC10tagForKillEbb>
  60fac8:	e3a03000 	mov	r3, #0	; 0x0
  60facc:	e5c43903 	strb	r3, [r4, #2307]
  60fad0:	eaffffe5 	b	60fa6c <_ZN14ScriptCommands15StoryWaitBeaten12removeTargetEPKc+0xc4>
