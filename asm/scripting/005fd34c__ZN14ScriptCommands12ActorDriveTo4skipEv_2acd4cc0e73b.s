/* _ZN14ScriptCommands12ActorDriveTo4skipEv
 * ScriptCommands::ActorDriveTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26261
 * Address: 0x005fd34c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26261
 * Status: analysis listing
 */

005fd34c <_ZN14ScriptCommands12ActorDriveTo4skipEv>:
  5fd34c:	e59f304c 	ldr	r3, [pc, #76]	; 5fd3a0 <_ZN14ScriptCommands12ActorDriveTo4skipEv+0x54>
  5fd350:	e92d4010 	push	{r4, lr}
  5fd354:	e79f3003 	ldr	r3, [pc, r3]
  5fd358:	e1a04000 	mov	r4, r0
  5fd35c:	e5d33000 	ldrb	r3, [r3]
  5fd360:	e3530000 	cmp	r3, #0	; 0x0
  5fd364:	0a000005 	beq	5fd380 <_ZN14ScriptCommands12ActorDriveTo4skipEv+0x34>
  5fd368:	e1a01000 	mov	r1, r0
  5fd36c:	e5902014 	ldr	r2, [r0, #20]
  5fd370:	e59f002c 	ldr	r0, [pc, #44]	; 5fd3a4 <_ZN14ScriptCommands12ActorDriveTo4skipEv+0x58>
  5fd374:	e5943010 	ldr	r3, [r4, #16]
  5fd378:	e08f0000 	add	r0, pc, r0
  5fd37c:	eb0c1ee1 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fd380:	e5943004 	ldr	r3, [r4, #4]
  5fd384:	e5933018 	ldr	r3, [r3, #24]
  5fd388:	e1a00003 	mov	r0, r3
  5fd38c:	e5933000 	ldr	r3, [r3]
  5fd390:	e5901838 	ldr	r1, [r0, #2104]
  5fd394:	e1a0e00f 	mov	lr, pc
  5fd398:	e593f088 	ldr	pc, [r3, #136]
  5fd39c:	e8bd8010 	pop	{r4, pc}
  5fd3a0:	0088c634 	.word	0x0088c634
  5fd3a4:	007562a0 	.word	0x007562a0
