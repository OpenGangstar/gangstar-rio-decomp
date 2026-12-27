/* _ZN14ScriptCommands10StoryTimer5setupEv
 * ScriptCommands::StoryTimer::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19128
 * Address: 0x0060f034  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19128
 * Status: analysis listing
 */

0060f034 <_ZN14ScriptCommands10StoryTimer5setupEv>:
  60f034:	e92d4070 	push	{r4, r5, r6, lr}
  60f038:	e5903014 	ldr	r3, [r0, #20]
  60f03c:	e1a04000 	mov	r4, r0
  60f040:	e5803018 	str	r3, [r0, #24]
  60f044:	ebf94794 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60f048:	e59f1034 	ldr	r1, [pc, #52]	; 60f084 <_ZN14ScriptCommands10StoryTimer5setupEv+0x50>
  60f04c:	e3a03001 	mov	r3, #1	; 0x1
  60f050:	e30127b6 	movw	r2, #6070	; 0x17b6
  60f054:	e08f1001 	add	r1, pc, r1
  60f058:	e5905004 	ldr	r5, [r0, #4]
  60f05c:	e3a0000c 	mov	r0, #12	; 0xc
  60f060:	ebf5f491 	bl	38c2ac <_Z11CustomAllocjPKcii>
  60f064:	e5941018 	ldr	r1, [r4, #24]
  60f068:	e5942010 	ldr	r2, [r4, #16]
  60f06c:	e1a06000 	mov	r6, r0
  60f070:	ebf9ba3c 	bl	47d968 <_ZN23MissionConditionBeQuickC1Eii>
  60f074:	e1a00005 	mov	r0, r5
  60f078:	e1a01006 	mov	r1, r6
  60f07c:	e8bd4070 	pop	{r4, r5, r6, lr}
  60f080:	eafef4f0 	b	5cc448 <_ZN7Mission17registerConditionEP17IMissionCondition>
  60f084:	00744390 	.word	0x00744390
