/* _ZN14ScriptCommands14SystemOpenMenu5setupEv
 * ScriptCommands::SystemOpenMenu::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23528
 * Address: 0x00613870  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 23528
 * Status: analysis listing
 */

00613870 <_ZN14ScriptCommands14SystemOpenMenu5setupEv>:
  613870:	e92d4070 	push	{r4, r5, r6, lr}
  613874:	e1a04000 	mov	r4, r0
  613878:	e3a0000a 	mov	r0, #10	; 0xa
  61387c:	ebf57a79 	bl	372268 <_ZN3glf21AndroidSetClearFramesEi>
  613880:	e59f1048 	ldr	r1, [pc, #72]	; 6138d0 <_ZN14ScriptCommands14SystemOpenMenu5setupEv+0x60>
  613884:	e2840010 	add	r0, r4, #16	; 0x10
  613888:	e08f1001 	add	r1, pc, r1
  61388c:	ebf79204 	bl	3f80a4 <_ZNKSbIcSt11char_traitsIcE13GameAllocatorIcEE7compareEPKc>
  613890:	e3500000 	cmp	r0, #0	; 0x0
  613894:	18bd8070 	popne	{r4, r5, r6, pc}
  613898:	ebf5f58f 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  61389c:	e59f1030 	ldr	r1, [pc, #48]	; 6138d4 <_ZN14ScriptCommands14SystemOpenMenu5setupEv+0x64>
  6138a0:	e3a0205f 	mov	r2, #95	; 0x5f
  6138a4:	e3a03001 	mov	r3, #1	; 0x1
  6138a8:	e08f1001 	add	r1, pc, r1
  6138ac:	e1a04000 	mov	r4, r0
  6138b0:	e3a000b0 	mov	r0, #176	; 0xb0
  6138b4:	ebf5e27c 	bl	38c2ac <_Z11CustomAllocjPKcii>
  6138b8:	e1a05000 	mov	r5, r0
  6138bc:	ebf6b697 	bl	3c1320 <_ZN12GSInGameMenuC1Ev>
  6138c0:	e1a00004 	mov	r0, r4
  6138c4:	e1a01005 	mov	r1, r5
  6138c8:	e8bd4070 	pop	{r4, r5, r6, lr}
  6138cc:	eaf64a4c 	b	3a6204 <_ZN12StateMachine10_pushStateEP9StateBase>
  6138d0:	00716e6c 	.word	0x00716e6c
  6138d4:	00716ba8 	.word	0x00716ba8
