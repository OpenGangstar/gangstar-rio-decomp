/* _ZN14ScriptCommands12ActorDriveTo5setupEv
 * ScriptCommands::ActorDriveTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15249
 * Address: 0x005fd2b0  Size: 0x9c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15249
 * Status: analysis listing
 */

005fd2b0 <_ZN14ScriptCommands12ActorDriveTo5setupEv>:
  5fd2b0:	e59f308c 	ldr	r3, [pc, #140]	; 5fd344 <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x94>
  5fd2b4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5fd2b8:	e79f3003 	ldr	r3, [pc, r3]
  5fd2bc:	e24dd004 	sub	sp, sp, #4	; 0x4
  5fd2c0:	e1a04000 	mov	r4, r0
  5fd2c4:	e5d33000 	ldrb	r3, [r3]
  5fd2c8:	e3530000 	cmp	r3, #0	; 0x0
  5fd2cc:	1a000013 	bne	5fd320 <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x70>
  5fd2d0:	e2841014 	add	r1, r4, #20	; 0x14
  5fd2d4:	e5940004 	ldr	r0, [r4, #4]
  5fd2d8:	ebfa15e7 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fd2dc:	e30038b8 	movw	r3, #2232	; 0x8b8
  5fd2e0:	e3a08502 	mov	r8, #8388608	; 0x800000
  5fd2e4:	e3a09000 	mov	r9, #0	; 0x0
  5fd2e8:	e2841010 	add	r1, r4, #16	; 0x10
  5fd2ec:	e180a0d3 	ldrd	sl, [r0, r3]
  5fd2f0:	e1a05000 	mov	r5, r0
  5fd2f4:	e18a6008 	orr	r6, sl, r8
  5fd2f8:	e18b7009 	orr	r7, fp, r9
  5fd2fc:	e18060f3 	strd	r6, [r0, r3]
  5fd300:	e5940004 	ldr	r0, [r4, #4]
  5fd304:	ebfa15dc 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5fd308:	e2501000 	subs	r1, r0, #0	; 0x0
  5fd30c:	0a00000a 	beq	5fd33c <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x8c>
  5fd310:	e1a00005 	mov	r0, r5
  5fd314:	e28dd004 	add	sp, sp, #4	; 0x4
  5fd318:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  5fd31c:	eafde1cb 	b	575a50 <_ZN9Character16aiSetDestinationEP11LevelObject>
  5fd320:	e1a01000 	mov	r1, r0
  5fd324:	e5902014 	ldr	r2, [r0, #20]
  5fd328:	e59f0018 	ldr	r0, [pc, #24]	; 5fd348 <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x98>
  5fd32c:	e5943010 	ldr	r3, [r4, #16]
  5fd330:	e08f0000 	add	r0, pc, r0
  5fd334:	eb0c1ef3 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  5fd338:	eaffffe4 	b	5fd2d0 <_ZN14ScriptCommands12ActorDriveTo5setupEv+0x20>
  5fd33c:	e28dd004 	add	sp, sp, #4	; 0x4
  5fd340:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  5fd344:	0088c6d0 	.word	0x0088c6d0
  5fd348:	007562bc 	.word	0x007562bc
