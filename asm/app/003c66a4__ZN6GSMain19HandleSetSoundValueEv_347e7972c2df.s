/* _ZN6GSMain19HandleSetSoundValueEv
 * GSMain::HandleSetSoundValue()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15643
 * Address: 0x003c66a4  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15643
 * Status: analysis listing
 */

003c66a4 <_ZN6GSMain19HandleSetSoundValueEv>:
  3c66a4:	e92d4010 	push	{r4, lr}
  3c66a8:	ebff29a0 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c66ac:	eb05ea26 	bl	540f4c <_ZN12SoundManager20isLowFpsMusicPlayingEv>
  3c66b0:	e3500000 	cmp	r0, #0	; 0x0
  3c66b4:	1a000004 	bne	3c66cc <_ZN6GSMain19HandleSetSoundValueEv+0x28>
  3c66b8:	ebff299c 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c66bc:	e59f1010 	ldr	r1, [pc, #16]	; 3c66d4 <_ZN6GSMain19HandleSetSoundValueEv+0x30>
  3c66c0:	e3a02001 	mov	r2, #1	; 0x1
  3c66c4:	e08f1001 	add	r1, pc, r1
  3c66c8:	eb05e9f9 	bl	540eb4 <_ZN12SoundManager15playLowFpsMusicEPKcb>
  3c66cc:	e3a00001 	mov	r0, #1	; 0x1
  3c66d0:	e8bd8010 	pop	{r4, pc}
  3c66d4:	0096712c 	.word	0x0096712c
