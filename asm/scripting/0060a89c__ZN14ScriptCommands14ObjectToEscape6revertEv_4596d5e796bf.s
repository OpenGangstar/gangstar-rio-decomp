/* _ZN14ScriptCommands14ObjectToEscape6revertEv
 * ScriptCommands::ObjectToEscape::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33147
 * Address: 0x0060a89c  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 33147
 * Status: analysis listing
 */

0060a89c <_ZN14ScriptCommands14ObjectToEscape6revertEv>:
  60a89c:	e92d4070 	push	{r4, r5, r6, lr}
  60a8a0:	e2801018 	add	r1, r0, #24	; 0x18
  60a8a4:	e1a05000 	mov	r5, r0
  60a8a8:	e5900004 	ldr	r0, [r0, #4]
  60a8ac:	ebf9e072 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60a8b0:	e5d53010 	ldrb	r3, [r5, #16]
  60a8b4:	e3530000 	cmp	r3, #0	; 0x0
  60a8b8:	e1a04000 	mov	r4, r0
  60a8bc:	0a000008 	beq	60a8e4 <_ZN14ScriptCommands14ObjectToEscape6revertEv+0x48>
  60a8c0:	e3e01000 	mvn	r1, #0	; 0x0
  60a8c4:	ebf7034d 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60a8c8:	e3a01000 	mov	r1, #0	; 0x0
  60a8cc:	e1a00004 	mov	r0, r4
  60a8d0:	e3a02001 	mov	r2, #1	; 0x1
  60a8d4:	ebf8570b 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60a8d8:	ebf6184b 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60a8dc:	e1a01004 	mov	r1, r4
  60a8e0:	ebf92c2d 	bl	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
  60a8e4:	ebf9596c 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60a8e8:	e1a01004 	mov	r1, r4
  60a8ec:	e8bd4070 	pop	{r4, r5, r6, lr}
  60a8f0:	eaf95d17 	b	461d54 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject>
