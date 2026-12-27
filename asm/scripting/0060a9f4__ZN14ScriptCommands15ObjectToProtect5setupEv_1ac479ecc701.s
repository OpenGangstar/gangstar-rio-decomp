/* _ZN14ScriptCommands15ObjectToProtect5setupEv
 * ScriptCommands::ObjectToProtect::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10137
 * Address: 0x0060a9f4  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 10137
 * Status: analysis listing
 */

0060a9f4 <_ZN14ScriptCommands15ObjectToProtect5setupEv>:
  60a9f4:	e92d4070 	push	{r4, r5, r6, lr}
  60a9f8:	e2801018 	add	r1, r0, #24	; 0x18
  60a9fc:	e1a04000 	mov	r4, r0
  60aa00:	e5900004 	ldr	r0, [r0, #4]
  60aa04:	ebf9e01c 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60aa08:	e5d43014 	ldrb	r3, [r4, #20]
  60aa0c:	e3530000 	cmp	r3, #0	; 0x0
  60aa10:	e1a05000 	mov	r5, r0
  60aa14:	1a000003 	bne	60aa28 <_ZN14ScriptCommands15ObjectToProtect5setupEv+0x34>
  60aa18:	ebf9591f 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60aa1c:	e1a01005 	mov	r1, r5
  60aa20:	e8bd4070 	pop	{r4, r5, r6, lr}
  60aa24:	eaf95e52 	b	462374 <_ZN12StoryManager19removeProtectTargetEP11LevelObject>
  60aa28:	ebf9591b 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60aa2c:	e1a01005 	mov	r1, r5
  60aa30:	e5942010 	ldr	r2, [r4, #16]
  60aa34:	e8bd4070 	pop	{r4, r5, r6, lr}
  60aa38:	eaf95e44 	b	462350 <_ZN12StoryManager16addProtectTargetEP11LevelObjecti>
