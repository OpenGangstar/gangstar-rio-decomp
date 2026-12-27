/* _ZN13ScriptManager20endCinematicCallbackEPN6glitch5scene19ITimelineControllerEPv
 * ScriptManager::endCinematicCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26310
 * Address: 0x00559518  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 26310
 * Status: analysis listing
 */

00559518 <_ZN13ScriptManager20endCinematicCallbackEPN6glitch5scene19ITimelineControllerEPv>:
  559518:	e92d4010 	push	{r4, lr}
  55951c:	e5d13574 	ldrb	r3, [r1, #1396]
  559520:	e3a02001 	mov	r2, #1	; 0x1
  559524:	e1a04001 	mov	r4, r1
  559528:	e3530000 	cmp	r3, #0	; 0x0
  55952c:	e5c12576 	strb	r2, [r1, #1398]
  559530:	08bd8010 	popeq	{r4, pc}
  559534:	e5d13575 	ldrb	r3, [r1, #1397]
  559538:	e3530000 	cmp	r3, #0	; 0x0
  55953c:	08bd8010 	popeq	{r4, pc}
  559540:	ebf8ddfa 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  559544:	e5941570 	ldr	r1, [r4, #1392]
  559548:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  55954c:	e8bd4010 	pop	{r4, lr}
  559550:	eaff9feb 	b	541504 <_ZN12SoundManager4stopEPKcf>
