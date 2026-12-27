/* _ZN14ScriptCommands10PropAttach5setupEv
 * ScriptCommands::PropAttach::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14258
 * Address: 0x0060d6e0  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 14258
 * Status: analysis listing
 */

0060d6e0 <_ZN14ScriptCommands10PropAttach5setupEv>:
  60d6e0:	e92d4070 	push	{r4, r5, r6, lr}
  60d6e4:	e2801014 	add	r1, r0, #20	; 0x14
  60d6e8:	e1a04000 	mov	r4, r0
  60d6ec:	e5900004 	ldr	r0, [r0, #4]
  60d6f0:	ebf9d4e1 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60d6f4:	e1a05000 	mov	r5, r0
  60d6f8:	ebf60d48 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60d6fc:	e5941010 	ldr	r1, [r4, #16]
  60d700:	ebfd1e04 	bl	554f18 <_ZNK13ScriptManager7getPropEi>
  60d704:	e5943010 	ldr	r3, [r4, #16]
  60d708:	e3530000 	cmp	r3, #0	; 0x0
  60d70c:	e1a01000 	mov	r1, r0
  60d710:	ba000002 	blt	60d720 <_ZN14ScriptCommands10PropAttach5setupEv+0x40>
  60d714:	e1a00005 	mov	r0, r5
  60d718:	e8bd4070 	pop	{r4, r5, r6, lr}
  60d71c:	eafdc2b0 	b	57e1e4 <_ZN9Character10attachPropEPK4Prop>
  60d720:	e1a00005 	mov	r0, r5
  60d724:	e8bd4070 	pop	{r4, r5, r6, lr}
  60d728:	eafdc323 	b	57e3bc <_ZN9Character10detachPropEv>
