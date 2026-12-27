/* _ZN14ScriptCommands9ObjectUse5setupEv
 * ScriptCommands::ObjectUse::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4323
 * Address: 0x0060af08  Size: 0x44
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 4323
 * Status: analysis listing
 */

0060af08 <_ZN14ScriptCommands9ObjectUse5setupEv>:
  60af08:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  60af0c:	e2801010 	add	r1, r0, #16	; 0x10
  60af10:	e5900004 	ldr	r0, [r0, #4]
  60af14:	e3a04008 	mov	r4, #8	; 0x8
  60af18:	ebf9ded7 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60af1c:	e3a05000 	mov	r5, #0	; 0x0
  60af20:	e590304c 	ldr	r3, [r0, #76]
  60af24:	e1c361d8 	ldrd	r6, [r3, #24]
  60af28:	e0062004 	and	r2, r6, r4
  60af2c:	e0073005 	and	r3, r7, r5
  60af30:	e192c003 	orrs	ip, r2, r3
  60af34:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60af38:	e5903000 	ldr	r3, [r0]
  60af3c:	e3a01000 	mov	r1, #0	; 0x0
  60af40:	e1a0e00f 	mov	lr, pc
  60af44:	e593f12c 	ldr	pc, [r3, #300]
  60af48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
