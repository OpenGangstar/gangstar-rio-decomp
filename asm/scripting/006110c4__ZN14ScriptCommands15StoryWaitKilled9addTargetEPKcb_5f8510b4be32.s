/* _ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb
 * ScriptCommands::StoryWaitKilled::addTarget(char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35126
 * Address: 0x006110c4  Size: 0xf8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35126
 * Status: analysis listing
 */

006110c4 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb>:
  6110c4:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
  6110c8:	e1d130d0 	ldrsb	r3, [r1]
  6110cc:	e24dd014 	sub	sp, sp, #20	; 0x14
  6110d0:	e1a05000 	mov	r5, r0
  6110d4:	e3530000 	cmp	r3, #0	; 0x0
  6110d8:	e1a06002 	mov	r6, r2
  6110dc:	0a000023 	beq	611170 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0xac>
  6110e0:	e28d4004 	add	r4, sp, #4	; 0x4
  6110e4:	e5907004 	ldr	r7, [r0, #4]
  6110e8:	e28d200c 	add	r2, sp, #12	; 0xc
  6110ec:	e1a00004 	mov	r0, r4
  6110f0:	ebf78fd4 	bl	3f5048 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEEC1EPKcRKS2_>
  6110f4:	e1a01004 	mov	r1, r4
  6110f8:	e1a00007 	mov	r0, r7
  6110fc:	ebf9c65e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  611100:	e28d1008 	add	r1, sp, #8	; 0x8
  611104:	e1a04000 	mov	r4, r0
  611108:	e59d0004 	ldr	r0, [sp, #4]
  61110c:	e240000c 	sub	r0, r0, #12	; 0xc
  611110:	ebf7cfd2 	bl	405060 <_ZNSbIcSt11char_traitsIcE13GameAllocatorIcEE4_Rep10_M_disposeERKS2_>
  611114:	ebf93f60 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  611118:	e1a02004 	mov	r2, r4
  61111c:	e285103c 	add	r1, r5, #60	; 0x3c
  611120:	ebf9431c 	bl	461d98 <_ZN12StoryManager12addHitTargetERSt6vectorIP11LevelObject13GameAllocatorIS2_EES2_>
  611124:	e594304c 	ldr	r3, [r4, #76]
  611128:	e5932010 	ldr	r2, [r3, #16]
  61112c:	e352000a 	cmp	r2, #10	; 0xa
  611130:	0a00001c 	beq	6111a8 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0xe4>
  611134:	e5d32020 	ldrb	r2, [r3, #32]
  611138:	e3520000 	cmp	r2, #0	; 0x0
  61113c:	1a00000d 	bne	611178 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0xb4>
  611140:	e1c381d8 	ldrd	r8, [r3, #24]
  611144:	e3a01000 	mov	r1, #0	; 0x0
  611148:	e3a00008 	mov	r0, #8	; 0x8
  61114c:	e0082000 	and	r2, r8, r0
  611150:	e0093001 	and	r3, r9, r1
  611154:	e1921003 	orrs	r1, r2, r3
  611158:	1a00000b 	bne	61118c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0xc8>
  61115c:	e3560000 	cmp	r6, #0	; 0x0
  611160:	0a000002 	beq	611170 <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0xac>
  611164:	ebf5fe28 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611168:	e1a01004 	mov	r1, r4
  61116c:	ebf911e4 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  611170:	e28dd014 	add	sp, sp, #20	; 0x14
  611174:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
  611178:	e1a00004 	mov	r0, r4
  61117c:	e3a01001 	mov	r1, #1	; 0x1
  611180:	e1a02006 	mov	r2, r6
  611184:	eb006272 	bl	629b54 <_ZN7Vehicle10tagForKillEbb>
  611188:	eafffff3 	b	61115c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0x98>
  61118c:	e5943000 	ldr	r3, [r4]
  611190:	e1a00004 	mov	r0, r4
  611194:	e3a01001 	mov	r1, #1	; 0x1
  611198:	e1a02006 	mov	r2, r6
  61119c:	e1a0e00f 	mov	lr, pc
  6111a0:	e593f144 	ldr	pc, [r3, #324]
  6111a4:	eaffffec 	b	61115c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0x98>
  6111a8:	e1a00004 	mov	r0, r4
  6111ac:	e3a01001 	mov	r1, #1	; 0x1
  6111b0:	e1a02006 	mov	r2, r6
  6111b4:	ebfa6130 	bl	4a967c <_ZN3NPC10tagForKillEbb>
  6111b8:	eaffffe7 	b	61115c <_ZN14ScriptCommands15StoryWaitKilled9addTargetEPKcb+0x98>
