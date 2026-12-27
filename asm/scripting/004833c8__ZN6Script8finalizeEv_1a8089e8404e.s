/* _ZN6Script8finalizeEv
 * Script::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15644
 * Address: 0x004833c8  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 15644
 * Status: analysis listing
 */

004833c8 <_ZN6Script8finalizeEv>:
  4833c8:	e92d4010 	push	{r4, lr}
  4833cc:	e590300c 	ldr	r3, [r0, #12]
  4833d0:	e1a04000 	mov	r4, r0
  4833d4:	e24dd008 	sub	sp, sp, #8	; 0x8
  4833d8:	e2833001 	add	r3, r3, #1	; 0x1
  4833dc:	e3e01000 	mvn	r1, #0	; 0x0
  4833e0:	e580300c 	str	r3, [r0, #12]
  4833e4:	e3a02000 	mov	r2, #0	; 0x0
  4833e8:	ebffff3c 	bl	4830e0 <_ZN6Script6rewindEib>
  4833ec:	e1a00004 	mov	r0, r4
  4833f0:	e3a01000 	mov	r1, #0	; 0x0
  4833f4:	e3e02000 	mvn	r2, #0	; 0x0
  4833f8:	eb00003c 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  4833fc:	e5940020 	ldr	r0, [r4, #32]
  483400:	e3500000 	cmp	r0, #0	; 0x0
  483404:	0a000002 	beq	483414 <_ZN6Script8finalizeEv+0x4c>
  483408:	e3a01002 	mov	r1, #2	; 0x2
  48340c:	e3e02000 	mvn	r2, #0	; 0x0
  483410:	eb000036 	bl	4834f0 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  483414:	ebfc3601 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  483418:	eb03522f 	bl	557cdc <_ZNK13ScriptManager18getSaveOnScriptEndEv>
  48341c:	e1540000 	cmp	r4, r0
  483420:	0a000001 	beq	48342c <_ZN6Script8finalizeEv+0x64>
  483424:	e28dd008 	add	sp, sp, #8	; 0x8
  483428:	e8bd8010 	pop	{r4, pc}
  48342c:	ebfc35fb 	bl	390c20 <_ZN13ScriptManager11getInstanceEv>
  483430:	e3a01000 	mov	r1, #0	; 0x0
  483434:	eb03522a 	bl	557ce4 <_ZN13ScriptManager18setSaveOnScriptEndEPK6Script>
  483438:	e1a0000d 	mov	r0, sp
  48343c:	ebff502f 	bl	457500 <_ZN8SaveGameC1Ev>
  483440:	e1a0400d 	mov	r4, sp
  483444:	ebff63e0 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  483448:	e1a01000 	mov	r1, r0
  48344c:	e1a0000d 	mov	r0, sp
  483450:	ebff5084 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  483454:	ebff63e0 	bl	45c3dc <_ZN8SaveGame25GetDefaultScriptsFilenameEv>
  483458:	e1a01000 	mov	r1, r0
  48345c:	e1a0000d 	mov	r0, sp
  483460:	ebff5664 	bl	458df8 <_ZN8SaveGame20SampleAndSaveScriptsEPKc>
  483464:	e1a0000d 	mov	r0, sp
  483468:	ebff503f 	bl	45756c <_ZN8SaveGameD1Ev>
  48346c:	eaffffec 	b	483424 <_ZN6Script8finalizeEv+0x5c>
