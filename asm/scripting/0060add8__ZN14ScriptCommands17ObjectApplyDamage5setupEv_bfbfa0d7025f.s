/* _ZN14ScriptCommands17ObjectApplyDamage5setupEv
 * ScriptCommands::ObjectApplyDamage::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5943
 * Address: 0x0060add8  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5943
 * Status: analysis listing
 */

0060add8 <_ZN14ScriptCommands17ObjectApplyDamage5setupEv>:
  60add8:	e92d4010 	push	{r4, lr}
  60addc:	e2801018 	add	r1, r0, #24	; 0x18
  60ade0:	e1a04000 	mov	r4, r0
  60ade4:	e24dd008 	sub	sp, sp, #8	; 0x8
  60ade8:	e5900004 	ldr	r0, [r0, #4]
  60adec:	ebf9df22 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60adf0:	e5942014 	ldr	r2, [r4, #20]
  60adf4:	e5941010 	ldr	r1, [r4, #16]
  60adf8:	e3e0e000 	mvn	lr, #0	; 0x0
  60adfc:	e3a03000 	mov	r3, #0	; 0x0
  60ae00:	e590c000 	ldr	ip, [r0]
  60ae04:	e58de000 	str	lr, [sp]
  60ae08:	e1a0e00f 	mov	lr, pc
  60ae0c:	e59cf0d0 	ldr	pc, [ip, #208]
  60ae10:	e28dd008 	add	sp, sp, #8	; 0x8
  60ae14:	e8bd8010 	pop	{r4, pc}
