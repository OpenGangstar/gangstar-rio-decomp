/* _ZN14ScriptCommands14StoryWaitPhoto5setupEv
 * ScriptCommands::StoryWaitPhoto::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13665
 * Address: 0x006117d4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 13665
 * Status: analysis listing
 */

006117d4 <_ZN14ScriptCommands14StoryWaitPhoto5setupEv>:
  6117d4:	e92d4070 	push	{r4, r5, r6, lr}
  6117d8:	e2801010 	add	r1, r0, #16	; 0x10
  6117dc:	e1a04000 	mov	r4, r0
  6117e0:	e5900004 	ldr	r0, [r0, #4]
  6117e4:	ebf9c4a4 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  6117e8:	e3a01000 	mov	r1, #0	; 0x0
  6117ec:	e5943004 	ldr	r3, [r4, #4]
  6117f0:	e5830018 	str	r0, [r3, #24]
  6117f4:	e1a05000 	mov	r5, r0
  6117f8:	ebf6e780 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  6117fc:	e3a01001 	mov	r1, #1	; 0x1
  611800:	e1a02001 	mov	r2, r1
  611804:	e1a00005 	mov	r0, r5
  611808:	ebf83b3e 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  61180c:	ebf5fc7e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  611810:	e1a01005 	mov	r1, r5
  611814:	ebf9103a 	bl	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  611818:	e59f3030 	ldr	r3, [pc, #48]	; 611850 <_ZN14ScriptCommands14StoryWaitPhoto5setupEv+0x7c>
  61181c:	e79f3003 	ldr	r3, [pc, r3]
  611820:	e5933000 	ldr	r3, [r3]
  611824:	e1a00003 	mov	r0, r3
  611828:	e5933000 	ldr	r3, [r3]
  61182c:	e1a0e00f 	mov	lr, pc
  611830:	e593f164 	ldr	pc, [r3, #356]
  611834:	e3a02e7d 	mov	r2, #2000	; 0x7d0
  611838:	e590309c 	ldr	r3, [r0, #156]
  61183c:	e5842014 	str	r2, [r4, #20]
  611840:	e3a02000 	mov	r2, #0	; 0x0
  611844:	e5c4201c 	strb	r2, [r4, #28]
  611848:	e5843018 	str	r3, [r4, #24]
  61184c:	e8bd8070 	pop	{r4, r5, r6, pc}
  611850:	008773d0 	.word	0x008773d0
