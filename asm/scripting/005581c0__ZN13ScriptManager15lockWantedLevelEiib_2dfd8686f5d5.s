/* _ZN13ScriptManager15lockWantedLevelEiib
 * ScriptManager::lockWantedLevel(int, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5389
 * Address: 0x005581c0  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 5389
 * Status: analysis listing
 */

005581c0 <_ZN13ScriptManager15lockWantedLevelEiib>:
  5581c0:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5581c4:	e59f4078 	ldr	r4, [pc, #120]	; 558244 <_ZN13ScriptManager15lockWantedLevelEiib+0x84>
  5581c8:	e1a06003 	mov	r6, r3
  5581cc:	e59f3074 	ldr	r3, [pc, #116]	; 558248 <_ZN13ScriptManager15lockWantedLevelEiib+0x88>
  5581d0:	e08f4004 	add	r4, pc, r4
  5581d4:	e59f5070 	ldr	r5, [pc, #112]	; 55824c <_ZN13ScriptManager15lockWantedLevelEiib+0x8c>
  5581d8:	e1a07002 	mov	r7, r2
  5581dc:	e7948003 	ldr	r8, [r4, r3]
  5581e0:	e7943005 	ldr	r3, [r4, r5]
  5581e4:	e598a000 	ldr	sl, [r8]
  5581e8:	e5831000 	str	r1, [r3]
  5581ec:	e35a0000 	cmp	sl, #0	; 0x0
  5581f0:	0a000008 	beq	558218 <_ZN13ScriptManager15lockWantedLevelEiib+0x58>
  5581f4:	e59a2004 	ldr	r2, [sl, #4]
  5581f8:	e3a01000 	mov	r1, #0	; 0x0
  5581fc:	e583700c 	str	r7, [r3, #12]
  558200:	e5c31010 	strb	r1, [r3, #16]
  558204:	e5832004 	str	r2, [r3, #4]
  558208:	e3a02001 	mov	r2, #1	; 0x1
  55820c:	e5c36011 	strb	r6, [r3, #17]
  558210:	e5c32012 	strb	r2, [r3, #18]
  558214:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  558218:	e59f1030 	ldr	r1, [pc, #48]	; 558250 <_ZN13ScriptManager15lockWantedLevelEiib+0x90>
  55821c:	e3a03001 	mov	r3, #1	; 0x1
  558220:	e3a02085 	mov	r2, #133	; 0x85
  558224:	e3a00080 	mov	r0, #128	; 0x80
  558228:	e08f1001 	add	r1, pc, r1
  55822c:	ebf8d01e 	bl	38c2ac <_Z11CustomAllocjPKcii>
  558230:	e1a0a000 	mov	sl, r0
  558234:	ebfbe315 	bl	450e90 <_ZN18WantedLevelManagerC1Ev>
  558238:	e588a000 	str	sl, [r8]
  55823c:	e7943005 	ldr	r3, [r4, r5]
  558240:	eaffffeb 	b	5581f4 <_ZN13ScriptManager15lockWantedLevelEiib+0x34>
  558244:	0092d2d4 	.word	0x0092d2d4
  558248:	00002c54 	.word	0x00002c54
  55824c:	000038a8 	.word	0x000038a8
  558250:	007d1d3c 	.word	0x007d1d3c
