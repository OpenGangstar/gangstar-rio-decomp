/* _ZN14ScriptCommands15ObjectHighlight5setupEv
 * ScriptCommands::ObjectHighlight::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2568
 * Address: 0x0060b0f0  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 2568
 * Status: analysis listing
 */

0060b0f0 <_ZN14ScriptCommands15ObjectHighlight5setupEv>:
  60b0f0:	e92d4070 	push	{r4, r5, r6, lr}
  60b0f4:	e2801014 	add	r1, r0, #20	; 0x14
  60b0f8:	e1a05000 	mov	r5, r0
  60b0fc:	e5900004 	ldr	r0, [r0, #4]
  60b100:	ebf9de5d 	bl	482a7c <_ZNK6Script10findObjectERKSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  60b104:	e5951010 	ldr	r1, [r5, #16]
  60b108:	e1a04000 	mov	r4, r0
  60b10c:	ebf7013b 	bl	3cb600 <_ZN11LevelObject13showHighlightEi>
  60b110:	e5953010 	ldr	r3, [r5, #16]
  60b114:	e3730001 	cmn	r3, #1	; 0x1
  60b118:	0a000007 	beq	60b13c <_ZN14ScriptCommands15ObjectHighlight5setupEv+0x4c>
  60b11c:	e3a01001 	mov	r1, #1	; 0x1
  60b120:	e1a00004 	mov	r0, r4
  60b124:	e1a02001 	mov	r2, r1
  60b128:	ebf854f6 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60b12c:	ebf61636 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60b130:	e1a01004 	mov	r1, r4
  60b134:	e8bd4070 	pop	{r4, r5, r6, lr}
  60b138:	eaf929f1 	b	455904 <_ZN7MenuMgr15AddTrackingSpotEP11LevelObject>
  60b13c:	e1a00004 	mov	r0, r4
  60b140:	e3a01000 	mov	r1, #0	; 0x0
  60b144:	e3a02001 	mov	r2, #1	; 0x1
  60b148:	ebf854ee 	bl	420508 <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  60b14c:	ebf6162e 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  60b150:	e1a01004 	mov	r1, r4
  60b154:	e8bd4070 	pop	{r4, r5, r6, lr}
  60b158:	eaf92a0f 	b	45599c <_ZN7MenuMgr19ReleaseTrackingSpotEP11LevelObject>
