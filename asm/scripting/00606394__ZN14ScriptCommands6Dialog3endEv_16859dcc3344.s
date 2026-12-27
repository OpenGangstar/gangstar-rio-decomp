/* _ZN14ScriptCommands6Dialog3endEv
 * ScriptCommands::Dialog::end()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16940
 * Address: 0x00606394  Size: 0xc4
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands; source candidate from embedded path
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Alias symbol indices: 16940
 * Status: analysis listing
 */

00606394 <_ZN14ScriptCommands6Dialog3endEv>:
  606394:	e92d4070 	push	{r4, r5, r6, lr}
  606398:	e1a04000 	mov	r4, r0
  60639c:	ebf62a63 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  6063a0:	e2845038 	add	r5, r4, #56	; 0x38
  6063a4:	e3a02000 	mov	r2, #0	; 0x0
  6063a8:	e1a01005 	mov	r1, r5
  6063ac:	e1a06000 	mov	r6, r0
  6063b0:	ebfcec43 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  6063b4:	e1a01005 	mov	r1, r5
  6063b8:	e1a00006 	mov	r0, r6
  6063bc:	ebfceba3 	bl	541250 <_ZN12SoundManager18resetEmitterHandleERN3vox13EmitterHandleE>
  6063c0:	e3e05000 	mvn	r5, #0	; 0x0
  6063c4:	e3a03001 	mov	r3, #1	; 0x1
  6063c8:	e5845030 	str	r5, [r4, #48]
  6063cc:	e5c43064 	strb	r3, [r4, #100]
  6063d0:	e5845060 	str	r5, [r4, #96]
  6063d4:	e5845034 	str	r5, [r4, #52]
  6063d8:	ebf62a10 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  6063dc:	ebfd4633 	bl	557cb0 <_ZNK13ScriptManager16getCurrentDialogEv>
  6063e0:	e1540000 	cmp	r4, r0
  6063e4:	18bd8070 	popne	{r4, r5, r6, pc}
  6063e8:	ebf62987 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6063ec:	e5903008 	ldr	r3, [r0, #8]
  6063f0:	e3530000 	cmp	r3, #0	; 0x0
  6063f4:	0a000003 	beq	606408 <_ZN14ScriptCommands6Dialog3endEv+0x74>
  6063f8:	ebf62983 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  6063fc:	e1a01005 	mov	r1, r5
  606400:	e5900008 	ldr	r0, [r0, #8]
  606404:	ebfee436 	bl	5bf4e4 <_ZN15CinematicLayout7setNameEi>
  606408:	ebf62a04 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  60640c:	e3a01000 	mov	r1, #0	; 0x0
  606410:	ebfd4628 	bl	557cb8 <_ZN13ScriptManager16setCurrentDialogEP14IScriptCommand>
  606414:	ebf6297c 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606418:	e5903004 	ldr	r3, [r0, #4]
  60641c:	e3530000 	cmp	r3, #0	; 0x0
  606420:	08bd8070 	popeq	{r4, r5, r6, pc}
  606424:	ebf629fd 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  606428:	ebfd4137 	bl	55690c <_ZNK13ScriptManager13isInCinematicEv>
  60642c:	e3500000 	cmp	r0, #0	; 0x0
  606430:	18bd8070 	popne	{r4, r5, r6, pc}
  606434:	ebf62974 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606438:	e3e01000 	mvn	r1, #0	; 0x0
  60643c:	e5900004 	ldr	r0, [r0, #4]
  606440:	ebfeddd2 	bl	5bdb90 <_ZN16InGameTextLayout19setInGameTextDialogEi>
  606444:	ebf62970 	bl	390a0c <_ZN7MenuMgr11getInstanceEv>
  606448:	e3e01000 	mvn	r1, #0	; 0x0
  60644c:	e5900004 	ldr	r0, [r0, #4]
  606450:	e8bd4070 	pop	{r4, r5, r6, lr}
  606454:	eafede1f 	b	5bdcd8 <_ZN16InGameTextLayout20setInGameTextSpeakerEi>
