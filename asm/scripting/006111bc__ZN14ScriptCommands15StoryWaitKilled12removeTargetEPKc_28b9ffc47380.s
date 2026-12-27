/* _ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc
 * ScriptCommands::StoryWaitKilled::removeTarget(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35130
 * Address: 0x006111bc  Size: 0xf4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35130
 * Status: analysis listing
 */

006111bc <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc>:
  6111bc:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  6111c0:	e1d130d0 	ldrsb	r3, [r1]
  6111c4:	e24dd014 	sub	sp, sp, #20	; 0x14
  6111c8:	e1a04000 	mov	r4, r0
  6111cc:	e3530000 	cmp	r3, #0	; 0x0
  6111d0:	0a000024 	beq	611268 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xac>
  6111d4:	e5d03048 	ldrb	r3, [r0, #72]
  6111d8:	e3530000 	cmp	r3, #0	; 0x0
  6111dc:	0a000021 	beq	611268 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xac>
  6111e0:	e28d5004 	add	r5, sp, #4	; 0x4
  6111e4:	e5906004 	ldr	r6, [r0, #4]
  6111e8:	e28d200c 	add	r2, sp, #12	; 0xc
  6111ec:	e1a00005 	mov	r0, r5
  6111f0:	ebf78f94 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  6111f4:	e1a01005 	mov	r1, r5
  6111f8:	e1a00006 	mov	r0, r6
  6111fc:	ebf9c61e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  611200:	e28d1008 	add	r1, sp, #8	; 0x8
  611204:	e1a05000 	mov	r5, r0
  611208:	e59d0004 	ldr	r0, [sp, #4]
  61120c:	e240000c 	sub	r0, r0, #12	; 0xc
  611210:	ebf7cf92 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  611214:	ebf5fdfc 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611218:	e1a01005 	mov	r1, r5
  61121c:	ebf911de 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  611220:	ebf93f1d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  611224:	e1a02005 	mov	r2, r5
  611228:	e284103c 	add	r1, r4, #60	; 0x3c
  61122c:	ebf942e2 	bl	461dbc <_ZN12StoryManager15removeHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_>
  611230:	e595304c 	ldr	r3, [r5, #76]
  611234:	e5932010 	ldr	r2, [r3, #16]
  611238:	e352000a 	cmp	r2, #10	; 0xa
  61123c:	0a000016 	beq	61129c <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xe0>
  611240:	e5d31020 	ldrb	r1, [r3, #32]
  611244:	e3510000 	cmp	r1, #0	; 0x0
  611248:	1a00000e 	bne	611288 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xcc>
  61124c:	e1c381d8 	ldrd	r8, [r3, #24]
  611250:	e3a06008 	mov	r6, #8	; 0x8
  611254:	e3a07000 	mov	r7, #0	; 0x0
  611258:	e0082006 	and	r2, r8, r6
  61125c:	e0093007 	and	r3, r9, r7
  611260:	e1920003 	orrs	r0, r2, r3
  611264:	1a000001 	bne	611270 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xb4>
  611268:	e28dd014 	add	sp, sp, #20	; 0x14
  61126c:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  611270:	e1a00005 	mov	r0, r5
  611274:	e5953000 	ldr	r3, [r5]
  611278:	e3a02001 	mov	r2, #1	; 0x1
  61127c:	e1a0e00f 	mov	lr, pc
  611280:	e593f144 	ldr	pc, [r3, #324]
  611284:	eafffff7 	b	611268 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xac>
  611288:	e1a00005 	mov	r0, r5
  61128c:	e3a01000 	mov	r1, #0	; 0x0
  611290:	e3a02001 	mov	r2, #1	; 0x1
  611294:	eb00622e 	bl	629b54 <_ZN7Vehicle10tagForKillEbb>
  611298:	eafffff2 	b	611268 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xac>
  61129c:	e1a00005 	mov	r0, r5
  6112a0:	e3a01000 	mov	r1, #0	; 0x0
  6112a4:	e3a02001 	mov	r2, #1	; 0x1
  6112a8:	ebfa60f3 	bl	4a967c <_ZN3NPC10tagForKillEbb>
  6112ac:	eaffffed 	b	611268 <_ZN14ScriptCommands15StoryWaitKilled12removeTargetEPKc+0xac>
