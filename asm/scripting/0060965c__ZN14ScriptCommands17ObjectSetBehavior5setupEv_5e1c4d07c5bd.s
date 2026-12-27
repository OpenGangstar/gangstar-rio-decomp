/* _ZN14ScriptCommands17ObjectSetBehavior5setupEv
 * ScriptCommands::ObjectSetBehavior::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13121
 * Address: 0x0060965c  Size: 0xd8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13121
 * Status: analysis listing
 */

0060965c <_ZN14ScriptCommands17ObjectSetBehavior5setupEv>:
  60965c:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  609660:	e2801014 	add	r1, r0, #20	; 0x14
  609664:	e1a04000 	mov	r4, r0
  609668:	e5900004 	ldr	r0, [r0, #4]
  60966c:	ebf9e502 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  609670:	e3a01078 	mov	r1, #120	; 0x78
  609674:	e3a02000 	mov	r2, #0	; 0x0
  609678:	e3a06002 	mov	r6, #2	; 0x2
  60967c:	e3a07000 	mov	r7, #0	; 0x0
  609680:	e1a05000 	mov	r5, r0
  609684:	e5903000 	ldr	r3, [r0]
  609688:	e1a0e00f 	mov	lr, pc
  60968c:	e593f028 	ldr	pc, [r3, #40]
  609690:	e595104c 	ldr	r1, [r5, #76]
  609694:	e1c181d8 	ldrd	r8, [r1, #24]
  609698:	e0082006 	and	r2, r8, r6
  60969c:	e0093007 	and	r3, r9, r7
  6096a0:	e1920003 	orrs	r0, r2, r3
  6096a4:	1a00001a 	bne	609714 <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0xb8>
  6096a8:	e5d13020 	ldrb	r3, [r1, #32]
  6096ac:	e3530000 	cmp	r3, #0	; 0x0
  6096b0:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  6096b4:	e59537d0 	ldr	r3, [r5, #2000]
  6096b8:	e3530000 	cmp	r3, #0	; 0x0
  6096bc:	d8bd87f0 	pople	{r4, r5, r6, r7, r8, r9, sl, pc}
  6096c0:	e59537dc 	ldr	r3, [r5, #2012]
  6096c4:	e5933000 	ldr	r3, [r3]
  6096c8:	e3530000 	cmp	r3, #0	; 0x0
  6096cc:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  6096d0:	e1a00003 	mov	r0, r3
  6096d4:	e5933000 	ldr	r3, [r3]
  6096d8:	e1a0e00f 	mov	lr, pc
  6096dc:	e593f17c 	ldr	pc, [r3, #380]
  6096e0:	e1a05000 	mov	r5, r0
  6096e4:	e3550000 	cmp	r5, #0	; 0x0
  6096e8:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  6096ec:	e1a00005 	mov	r0, r5
  6096f0:	ebf913eb 	bl	44e6a4 <_ZNK12AIController11getBehaviorEv>
  6096f4:	e5840018 	str	r0, [r4, #24]
  6096f8:	ebf91af1 	bl	4502c4 <_ZN15BehaviorManager11getInstanceEv>
  6096fc:	e5941010 	ldr	r1, [r4, #16]
  609700:	ebf91bbc 	bl	4505f8 <_ZNK15BehaviorManager11getBehaviorEi>
  609704:	e1a01000 	mov	r1, r0
  609708:	e1a00005 	mov	r0, r5
  60970c:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  609710:	eaf913e1 	b	44e69c <_ZN12AIController11setBehaviorEPK8Behavior>
  609714:	e1a00005 	mov	r0, r5
  609718:	e5953000 	ldr	r3, [r5]
  60971c:	e1a0e00f 	mov	lr, pc
  609720:	e593f17c 	ldr	pc, [r3, #380]
  609724:	e1a05000 	mov	r5, r0
  609728:	e3550000 	cmp	r5, #0	; 0x0
  60972c:	1affffee 	bne	6096ec <_ZN14ScriptCommands17ObjectSetBehavior5setupEv+0x90>
  609730:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
