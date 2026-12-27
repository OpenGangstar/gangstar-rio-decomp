/* _ZN14ScriptCommands14ActorSpyTarget5setupEv
 * ScriptCommands::ActorSpyTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 3911
 * Address: 0x005ff338  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 3911
 * Status: analysis listing
 */

005ff338 <_ZN14ScriptCommands14ActorSpyTarget5setupEv>:
  5ff338:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5ff33c:	e2801018 	add	r1, r0, #24	; 0x18
  5ff340:	e1a04000 	mov	r4, r0
  5ff344:	e5900004 	ldr	r0, [r0, #4]
  5ff348:	ebfa0dcb 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  5ff34c:	e1a07000 	mov	r7, r0
  5ff350:	ebf986d1 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  5ff354:	e59f1048 	ldr	r1, [pc, #72]	; 5ff3a4 <_ZN14ScriptCommands14ActorSpyTarget5setupEv+0x6c>
  5ff358:	e3002641 	movw	r2, #1601	; 0x641
  5ff35c:	e3a03001 	mov	r3, #1	; 0x1
  5ff360:	e08f1001 	add	r1, pc, r1
  5ff364:	e5906004 	ldr	r6, [r0, #4]
  5ff368:	e3a0001c 	mov	r0, #28	; 0x1c
  5ff36c:	ebf633ce 	bl	38c2ac <_Z11CustomAllocjPKcii>
  5ff370:	ed947a05 	flds	s14, [r4, #20]
  5ff374:	edd47a04 	flds	s15, [r4, #16]
  5ff378:	eeb87ac7 	fsitos	s14, s14
  5ff37c:	e1a01007 	mov	r1, r7
  5ff380:	eef87ae7 	fsitos	s15, s15
  5ff384:	ee173a10 	fmrs	r3, s14
  5ff388:	ee172a90 	fmrs	r2, s15
  5ff38c:	e1a05000 	mov	r5, r0
  5ff390:	ebf9feba 	bl	47ee80 <_ZN27MissionConditionStayBetweenC1EP11LevelObjectff>
  5ff394:	e1a00006 	mov	r0, r6
  5ff398:	e1a01005 	mov	r1, r5
  5ff39c:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  5ff3a0:	eaff3428 	b	5cc448 <_ZN7Mission17registerConditionEP17IMissionCondition>
  5ff3a4:	00754084 	.word	0x00754084
