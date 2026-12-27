/* _ZN14ScriptCommands15ObjectToProtect6revertEv
 * ScriptCommands::ObjectToProtect::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5405
 * Address: 0x0060aa3c  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 5405
 * Status: analysis listing
 */

0060aa3c <_ZN14ScriptCommands15ObjectToProtect6revertEv>:
  60aa3c:	e92d4070 	push	{r4, r5, r6, lr}
  60aa40:	e2801018 	add	r1, r0, #24	; 0x18
  60aa44:	e1a04000 	mov	r4, r0
  60aa48:	e5900004 	ldr	r0, [r0, #4]
  60aa4c:	ebf9e00a 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60aa50:	e5d43014 	ldrb	r3, [r4, #20]
  60aa54:	e3530000 	cmp	r3, #0	; 0x0
  60aa58:	e1a05000 	mov	r5, r0
  60aa5c:	1a000004 	bne	60aa74 <_ZN14ScriptCommands15ObjectToProtect6revertEv+0x38>
  60aa60:	ebf9590d 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60aa64:	e1a01005 	mov	r1, r5
  60aa68:	e5942010 	ldr	r2, [r4, #16]
  60aa6c:	e8bd4070 	pop	{r4, r5, r6, lr}
  60aa70:	eaf95e36 	b	462350 <_ZN12StoryManager16addProtectTargetEP11LevelObjecti>
  60aa74:	ebf95908 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60aa78:	e1a01005 	mov	r1, r5
  60aa7c:	e8bd4070 	pop	{r4, r5, r6, lr}
  60aa80:	eaf95e3b 	b	462374 <_ZN12StoryManager19removeProtectTargetEP11LevelObject>
