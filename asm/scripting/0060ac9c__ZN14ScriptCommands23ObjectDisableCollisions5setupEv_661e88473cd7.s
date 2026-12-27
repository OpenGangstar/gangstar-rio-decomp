/* _ZN14ScriptCommands23ObjectDisableCollisions5setupEv
 * ScriptCommands::ObjectDisableCollisions::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14313
 * Address: 0x0060ac9c  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14313
 * Status: analysis listing
 */

0060ac9c <_ZN14ScriptCommands23ObjectDisableCollisions5setupEv>:
  60ac9c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  60aca0:	e2801010 	add	r1, r0, #16	; 0x10
  60aca4:	e5900004 	ldr	r0, [r0, #4]
  60aca8:	e3a04002 	mov	r4, #2	; 0x2
  60acac:	ebf9df72 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60acb0:	e3a05000 	mov	r5, #0	; 0x0
  60acb4:	e590304c 	ldr	r3, [r0, #76]
  60acb8:	e1c361d8 	ldrd	r6, [r3, #24]
  60acbc:	e0062004 	and	r2, r6, r4
  60acc0:	e0073005 	and	r3, r7, r5
  60acc4:	e1921003 	orrs	r1, r2, r3
  60acc8:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60accc:	e3a01000 	mov	r1, #0	; 0x0
  60acd0:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  60acd4:	eafd936e 	b	56fa94 <_ZN9Character16removeCollisionsEb>
