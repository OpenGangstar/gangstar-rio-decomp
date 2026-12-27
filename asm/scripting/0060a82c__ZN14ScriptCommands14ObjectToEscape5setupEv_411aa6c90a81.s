/* _ZN14ScriptCommands14ObjectToEscape5setupEv
 * ScriptCommands::ObjectToEscape::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19168
 * Address: 0x0060a82c  Size: 0x70
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 19168
 * Status: analysis listing
 */

0060a82c <_ZN14ScriptCommands14ObjectToEscape5setupEv>:
  60a82c:	e92d4070 	push	{r4, r5, r6, lr}
  60a830:	e2801018 	add	r1, r0, #24	; 0x18
  60a834:	e1a04000 	mov	r4, r0
  60a838:	e5900004 	ldr	r0, [r0, #4]
  60a83c:	ebf9e08e 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60a840:	e5d43010 	ldrb	r3, [r4, #16]
  60a844:	e3530000 	cmp	r3, #0	; 0x0
  60a848:	e1a05000 	mov	r5, r0
  60a84c:	1a000004 	bne	60a864 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x38>
  60a850:	ebf95991 	bl	460e9c <_ZN12StoryManager11getInstanceEv>
  60a854:	e1a01005 	mov	r1, r5
  60a858:	e5942014 	ldr	r2, [r4, #20]
  60a85c:	e8bd4070 	pop	{r4, r5, r6, lr}
  60a860:	eaf95d32 	b	461d30 <_ZN12StoryManager15addEscapeTargetEP11LevelObjecti>
  60a864:	ebff883b 	bl	5ec958 <_ZNK11LevelObject12hasHighlightEv>
  60a868:	e3500000 	cmp	r0, #0	; 0x0
  60a86c:	1afffff7 	bne	60a850 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x24>
  60a870:	e1a00005 	mov	r0, r5
  60a874:	e3a01002 	mov	r1, #2	; 0x2
  60a878:	ebf70360 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60a87c:	e3a01001 	mov	r1, #1	; 0x1
  60a880:	e1a02001 	mov	r2, r1
  60a884:	e1a00005 	mov	r0, r5
  60a888:	ebf8571e 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60a88c:	ebf6185e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60a890:	e1a01005 	mov	r1, r5
  60a894:	ebf92c1a 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  60a898:	eaffffec 	b	60a850 <_ZN14ScriptCommands14ObjectToEscape5setupEv+0x24>
