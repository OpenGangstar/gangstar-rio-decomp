/* _ZN14ScriptCommands16ScriptRewindStop5setupEv
 * ScriptCommands::ScriptRewindStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 35886
 * Address: 0x0060e16c  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 35886
 * Status: analysis listing
 */

0060e16c <_ZN14ScriptCommands16ScriptRewindStop5setupEv>:
  60e16c:	e92d4010 	push	{r4, lr}
  60e170:	e24dd008 	sub	sp, sp, #8	; 0x8
  60e174:	ebf94b48 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60e178:	e5900004 	ldr	r0, [r0, #4]
  60e17c:	ebfefb45 	bl	5cce98 <_ZNK7Mission8getStateEv>
  60e180:	e3500005 	cmp	r0, #5	; 0x5
  60e184:	0a000008 	beq	60e1ac <_ZN14ScriptCommands16ScriptRewindStop5setupEv+0x40>
  60e188:	e1a0000d 	mov	r0, sp
  60e18c:	e1a0400d 	mov	r4, sp
  60e190:	ebf924da 	bl	457500 <_ZN8SaveGameC1Ev>
  60e194:	e1a0000d 	mov	r0, sp
  60e198:	ebf9399f 	bl	45c81c <_ZNK8SaveGame14MiniSaveExistsEv>
  60e19c:	e3500000 	cmp	r0, #0	; 0x0
  60e1a0:	1a000003 	bne	60e1b4 <_ZN14ScriptCommands16ScriptRewindStop5setupEv+0x48>
  60e1a4:	e1a0000d 	mov	r0, sp
  60e1a8:	ebf924ef 	bl	45756c <_ZN8SaveGameD1Ev>
  60e1ac:	e28dd008 	add	sp, sp, #8	; 0x8
  60e1b0:	e8bd8010 	pop	{r4, pc}
  60e1b4:	e1a0000d 	mov	r0, sp
  60e1b8:	ebf939ce 	bl	45c8f8 <_ZN8SaveGame12MiniSaveLoadEv>
  60e1bc:	eafffff8 	b	60e1a4 <_ZN14ScriptCommands16ScriptRewindStop5setupEv+0x38>
