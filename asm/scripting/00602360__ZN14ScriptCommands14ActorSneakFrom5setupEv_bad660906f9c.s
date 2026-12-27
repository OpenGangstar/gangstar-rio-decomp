/* _ZN14ScriptCommands14ActorSneakFrom5setupEv
 * ScriptCommands::ActorSneakFrom::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7780
 * Address: 0x00602360  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 7780
 * Status: analysis listing
 */

00602360 <_ZN14ScriptCommands14ActorSneakFrom5setupEv>:
  602360:	e92d4070 	push	{r4, r5, r6, lr}
  602364:	e2801014 	add	r1, r0, #20	; 0x14
  602368:	e1a04000 	mov	r4, r0
  60236c:	e5900004 	ldr	r0, [r0, #4]
  602370:	ebfa01c1 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  602374:	e59f1040 	ldr	r1, [pc, #64]	; 6023bc <_ZN14ScriptCommands14ActorSneakFrom5setupEv+0x5c>
  602378:	e3002949 	movw	r2, #2377	; 0x949
  60237c:	e3a03001 	mov	r3, #1	; 0x1
  602380:	e08f1001 	add	r1, pc, r1
  602384:	e1a06000 	mov	r6, r0
  602388:	e3a00010 	mov	r0, #16	; 0x10
  60238c:	ebf627c6 	bl	38c2ac <_Z11CustomAllocjPKcii>
  602390:	e1a01006 	mov	r1, r6
  602394:	e5d42010 	ldrb	r2, [r4, #16]
  602398:	e5d43011 	ldrb	r3, [r4, #17]
  60239c:	e1a05000 	mov	r5, r0
  6023a0:	ebf9f1c4 	bl	47eab8 <_ZN25MissionConditionSneakFromC1EP9Characterbb>
  6023a4:	e5845018 	str	r5, [r4, #24]
  6023a8:	ebf97abb 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  6023ac:	e5941018 	ldr	r1, [r4, #24]
  6023b0:	e5900004 	ldr	r0, [r0, #4]
  6023b4:	e8bd4070 	pop	{r4, r5, r6, lr}
  6023b8:	eaff2822 	b	5cc448 <_ZN7Mission17registerConditionEP17IMissionCondition>
  6023bc:	00751064 	.word	0x00751064
