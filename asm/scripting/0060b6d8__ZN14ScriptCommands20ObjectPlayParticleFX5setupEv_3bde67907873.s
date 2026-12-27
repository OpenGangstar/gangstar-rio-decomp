/* _ZN14ScriptCommands20ObjectPlayParticleFX5setupEv
 * ScriptCommands::ObjectPlayParticleFX::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20716
 * Address: 0x0060b6d8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 20716
 * Status: analysis listing
 */

0060b6d8 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv>:
  60b6d8:	e92d43d0 	push	{r4, r6, r7, r8, r9, lr}
  60b6dc:	e2801014 	add	r1, r0, #20	; 0x14
  60b6e0:	e1a04000 	mov	r4, r0
  60b6e4:	e5900004 	ldr	r0, [r0, #4]
  60b6e8:	ebf9dce3 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b6ec:	e3a06002 	mov	r6, #2	; 0x2
  60b6f0:	e3a07000 	mov	r7, #0	; 0x0
  60b6f4:	e590304c 	ldr	r3, [r0, #76]
  60b6f8:	e1c381d8 	ldrd	r8, [r3, #24]
  60b6fc:	e0082006 	and	r2, r8, r6
  60b700:	e0093007 	and	r3, r9, r7
  60b704:	e1921003 	orrs	r1, r2, r3
  60b708:	08bd83d0 	popeq	{r4, r6, r7, r8, r9, pc}
  60b70c:	e5943010 	ldr	r3, [r4, #16]
  60b710:	e3530005 	cmp	r3, #5	; 0x5
  60b714:	908ff103 	addls	pc, pc, r3, lsl #2
  60b718:	ea000005 	b	60b734 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x5c>
  60b71c:	ea000007 	b	60b740 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x68>
  60b720:	ea000008 	b	60b748 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x70>
  60b724:	ea000009 	b	60b750 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x78>
  60b728:	ea000001 	b	60b734 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x5c>
  60b72c:	ea000001 	b	60b738 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x60>
  60b730:	ea000008 	b	60b758 <_ZN14ScriptCommands20ObjectPlayParticleFX5setupEv+0x80>
  60b734:	e8bd83d0 	pop	{r4, r6, r7, r8, r9, pc}
  60b738:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60b73c:	eafda81d 	b	5757b8 <_ZN9Character21triggerBloodExplosionEv>
  60b740:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60b744:	eafda667 	b	5750e8 <_ZN9Character18triggerBloodPuddleEv>
  60b748:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60b74c:	eafda6ad 	b	575208 <_ZN9Character11triggerFireEv>
  60b750:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60b754:	eafda7ae 	b	575614 <_ZN9Character21triggerBigWaterSplashEv>
  60b758:	e8bd43d0 	pop	{r4, r6, r7, r8, r9, lr}
  60b75c:	eafda842 	b	57586c <_ZN9Character25triggerMiniBloodExplosionEv>
