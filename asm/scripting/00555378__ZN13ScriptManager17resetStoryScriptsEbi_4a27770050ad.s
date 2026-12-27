/* _ZN13ScriptManager17resetStoryScriptsEbi
 * ScriptManager::resetStoryScripts(bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17930
 * Address: 0x00555378  Size: 0x94
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager; source candidate from embedded path
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Alias symbol indices: 17930
 * Status: analysis listing
 */

00555378 <_ZN13ScriptManager17resetStoryScriptsEbi>:
  555378:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  55537c:	e5906470 	ldr	r6, [r0, #1136]
  555380:	e1a07000 	mov	r7, r0
  555384:	e1a0a001 	mov	sl, r1
  555388:	e3560000 	cmp	r6, #0	; 0x0
  55538c:	e1a08002 	mov	r8, r2
  555390:	da000018 	ble	5553f8 <_ZN13ScriptManager17resetStoryScriptsEbi+0x80>
  555394:	e3a04000 	mov	r4, #0	; 0x0
  555398:	ea000002 	b	5553a8 <_ZN13ScriptManager17resetStoryScriptsEbi+0x30>
  55539c:	e2844001 	add	r4, r4, #1	; 0x1
  5553a0:	e1540006 	cmp	r4, r6
  5553a4:	0a000013 	beq	5553f8 <_ZN13ScriptManager17resetStoryScriptsEbi+0x80>
  5553a8:	e1a01004 	mov	r1, r4
  5553ac:	e3a02000 	mov	r2, #0	; 0x0
  5553b0:	e1a00007 	mov	r0, r7
  5553b4:	eb0004d1 	bl	556700 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  5553b8:	e3e01000 	mvn	r1, #0	; 0x0
  5553bc:	e3a02000 	mov	r2, #0	; 0x0
  5553c0:	e2505000 	subs	r5, r0, #0	; 0x0
  5553c4:	0afffff4 	beq	55539c <_ZN13ScriptManager17resetStoryScriptsEbi+0x24>
  5553c8:	ebfcb744 	bl	4830e0 <_ZN6Script6rewindEib>
  5553cc:	e1a00005 	mov	r0, r5
  5553d0:	ebfcb89a 	bl	483640 <_ZN6Script4lockEv>
  5553d4:	e1540008 	cmp	r4, r8
  5553d8:	1affffef 	bne	55539c <_ZN13ScriptManager17resetStoryScriptsEbi+0x24>
  5553dc:	e1a00005 	mov	r0, r5
  5553e0:	e3a01002 	mov	r1, #2	; 0x2
  5553e4:	e3e02000 	mvn	r2, #0	; 0x0
  5553e8:	e2844001 	add	r4, r4, #1	; 0x1
  5553ec:	ebfcb83f 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  5553f0:	e1540006 	cmp	r4, r6
  5553f4:	1affffeb 	bne	5553a8 <_ZN13ScriptManager17resetStoryScriptsEbi+0x30>
  5553f8:	e35a0000 	cmp	sl, #0	; 0x0
  5553fc:	18bd87f0 	popne	{r4, r5, r6, r7, r8, r9, sl, pc}
  555400:	ebf8ee06 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  555404:	e8bd47f0 	pop	{r4, r5, r6, r7, r8, r9, sl, lr}
  555408:	eafffede 	b	554f88 <_ZN13ScriptManager18unlockStoryScriptsEv>
