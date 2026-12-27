/* _ZN14ScriptCommands15StoryWaitKilled6updateEi
 * ScriptCommands::StoryWaitKilled::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15364
 * Address: 0x0061105c  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15364
 * Status: analysis listing
 */

0061105c <_ZN14ScriptCommands15StoryWaitKilled6updateEi>:
  61105c:	e59f3058 	ldr	r3, [pc, #88]	; 6110bc <_ZN14ScriptCommands15StoryWaitKilled6updateEi+0x60>
  611060:	e92d4070 	push	{r4, r5, r6, lr}
  611064:	e79f3003 	ldr	r3, [pc, r3]
  611068:	e1a06000 	mov	r6, r0
  61106c:	e5d33000 	ldrb	r3, [r3]
  611070:	e3530000 	cmp	r3, #0	; 0x0
  611074:	0a000003 	beq	611088 <_ZN14ScriptCommands15StoryWaitKilled6updateEi+0x2c>
  611078:	e1a01000 	mov	r1, r0
  61107c:	e59f003c 	ldr	r0, [pc, #60]	; 6110c0 <_ZN14ScriptCommands15StoryWaitKilled6updateEi+0x64>
  611080:	e08f0000 	add	r0, pc, r0
  611084:	eb0bcf9f 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  611088:	ebf93f83 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  61108c:	e286403c 	add	r4, r6, #60	; 0x3c
  611090:	e5d63048 	ldrb	r3, [r6, #72]
  611094:	e3a02001 	mov	r2, #1	; 0x1
  611098:	e1a01004 	mov	r1, r4
  61109c:	e1a05000 	mov	r5, r0
  6110a0:	ebf943f0 	bl	462068 <_ZN12StoryManager13updateHitListERSt6vectorIP11LevelObject13GameAllocatorIS2_EEbb>
  6110a4:	e1a00005 	mov	r0, r5
  6110a8:	e1a01004 	mov	r1, r4
  6110ac:	ebf944a2 	bl	46233c <_ZNK12StoryManager16getNumHitTargetsERSt6vectorIP11LevelObject13GameAllocatorIS2_EE>
  6110b0:	e2700001 	rsbs	r0, r0, #1	; 0x1
  6110b4:	33a00000 	movcc	r0, #0	; 0x0
  6110b8:	e8bd8070 	pop	{r4, r5, r6, pc}
  6110bc:	00878924 	.word	0x00878924
  6110c0:	007439c0 	.word	0x007439c0
