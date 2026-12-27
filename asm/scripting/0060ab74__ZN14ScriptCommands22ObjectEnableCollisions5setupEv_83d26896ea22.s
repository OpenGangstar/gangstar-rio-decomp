/* _ZN14ScriptCommands22ObjectEnableCollisions5setupEv
 * ScriptCommands::ObjectEnableCollisions::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15964
 * Address: 0x0060ab74  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 15964
 * Status: analysis listing
 */

0060ab74 <_ZN14ScriptCommands22ObjectEnableCollisions5setupEv>:
  60ab74:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  60ab78:	e2801010 	add	r1, r0, #16	; 0x10
  60ab7c:	e5900004 	ldr	r0, [r0, #4]
  60ab80:	e3a04002 	mov	r4, #2	; 0x2
  60ab84:	ebf9dfbc 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60ab88:	e3a05000 	mov	r5, #0	; 0x0
  60ab8c:	e590304c 	ldr	r3, [r0, #76]
  60ab90:	e1c361d8 	ldrd	r6, [r3, #24]
  60ab94:	e0062004 	and	r2, r6, r4
  60ab98:	e0073005 	and	r3, r7, r5
  60ab9c:	e1921003 	orrs	r1, r2, r3
  60aba0:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60aba4:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
  60aba8:	eafd93d9 	b	56fb14 <_ZN9Character15resetCollisionsEv>
