/* _ZN12SoundManager8iPodStopEv
 * SoundManager::iPodStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33219
 * Address: 0x005439dc  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 33219
 * Status: analysis listing
 */

005439dc <_ZN12SoundManager8iPodStopEv>:
  5439dc:	e92d4010 	push	{r4, lr}
  5439e0:	eb000b91 	bl	54682c <_ZN7Android13stopUserMusicEv>
  5439e4:	e59f301c 	ldr	r3, [pc, #28]	; 543a08 <_ZN12SoundManager8iPodStopEv+0x2c>
  5439e8:	e3a02002 	mov	r2, #2	; 0x2
  5439ec:	e79f3003 	ldr	r3, [pc, r3]
  5439f0:	e5832000 	str	r2, [r3]
  5439f4:	e3a02001 	mov	r2, #1	; 0x1
  5439f8:	e59f300c 	ldr	r3, [pc, #12]	; 543a0c <_ZN12SoundManager8iPodStopEv+0x30>
  5439fc:	e79f3003 	ldr	r3, [pc, r3]
  543a00:	e5c32000 	strb	r2, [r3]
  543a04:	e8bd8010 	pop	{r4, pc}
  543a08:	00944200 	.word	0x00944200
  543a0c:	00943158 	.word	0x00943158
