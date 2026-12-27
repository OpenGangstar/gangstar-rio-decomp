/* _ZN14ScriptCommands15ObjectHighlight6revertEv
 * ScriptCommands::ObjectHighlight::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26766
 * Address: 0x0060b15c  Size: 0x78
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 26766
 * Status: analysis listing
 */

0060b15c <_ZN14ScriptCommands15ObjectHighlight6revertEv>:
  60b15c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  60b160:	e2801014 	add	r1, r0, #20	; 0x14
  60b164:	e5900004 	ldr	r0, [r0, #4]
  60b168:	ebf9de43 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b16c:	e3e01000 	mvn	r1, #0	; 0x0
  60b170:	e1a04000 	mov	r4, r0
  60b174:	ebf70121 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60b178:	e1a00004 	mov	r0, r4
  60b17c:	e3a01000 	mov	r1, #0	; 0x0
  60b180:	e3a02001 	mov	r2, #1	; 0x1
  60b184:	ebf854df 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60b188:	ebf6161f 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60b18c:	e1a06000 	mov	r6, r0
  60b190:	e5b670fc 	ldr	r7, [r6, #252]!
  60b194:	e1570006 	cmp	r7, r6
  60b198:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  60b19c:	e5973008 	ldr	r3, [r7, #8]
  60b1a0:	e5975000 	ldr	r5, [r7]
  60b1a4:	e1540003 	cmp	r4, r3
  60b1a8:	0a000003 	beq	60b1bc <_ZN14ScriptCommands15ObjectHighlight6revertEv+0x60>
  60b1ac:	e1560005 	cmp	r6, r5
  60b1b0:	e1a07005 	mov	r7, r5
  60b1b4:	1afffff8 	bne	60b19c <_ZN14ScriptCommands15ObjectHighlight6revertEv+0x40>
  60b1b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  60b1bc:	e1a00007 	mov	r0, r7
  60b1c0:	eb18c09c 	bl	c3b438 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fc>
  60b1c4:	e1a00007 	mov	r0, r7
  60b1c8:	e3a01000 	mov	r1, #0	; 0x0
  60b1cc:	ebf6046b 	bl	38c380 <_Z10CustomFreePvi>
  60b1d0:	eafffff5 	b	60b1ac <_ZN14ScriptCommands15ObjectHighlight6revertEv+0x50>
