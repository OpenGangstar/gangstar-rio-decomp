/* _ZN6GSMain17playMainMenuMusicEv
 * GSMain::playMainMenuMusic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16468
 * Address: 0x003c6648  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMain
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16468
 * Status: analysis listing
 */

003c6648 <_ZN6GSMain17playMainMenuMusicEv>:
  3c6648:	e92d4010 	push	{r4, lr}
  3c664c:	e1a04000 	mov	r4, r0
  3c6650:	ebff2bbc 	bl	391548 <_Z10isInGLLivev>
  3c6654:	e3500000 	cmp	r0, #0	; 0x0
  3c6658:	1a00000c 	bne	3c6690 <_ZN6GSMain17playMainMenuMusicEv+0x48>
  3c665c:	e5943008 	ldr	r3, [r4, #8]
  3c6660:	e5d300b5 	ldrb	r0, [r3, #181]
  3c6664:	e3500000 	cmp	r0, #0	; 0x0
  3c6668:	08bd8010 	popeq	{r4, pc}
  3c666c:	ebff29af 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6670:	eb05ea2b 	bl	540f24 <_ZN12SoundManager15stopLowFpsMusicEv>
  3c6674:	ebff29ad 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6678:	e59f1020 	ldr	r1, [pc, #32]	; 3c66a0 <_ZN6GSMain17playMainMenuMusicEv+0x58>
  3c667c:	e3a02001 	mov	r2, #1	; 0x1
  3c6680:	e08f1001 	add	r1, pc, r1
  3c6684:	eb05ea0a 	bl	540eb4 <_ZN12SoundManager15playLowFpsMusicEPKcb>
  3c6688:	e3a00001 	mov	r0, #1	; 0x1
  3c668c:	e8bd8010 	pop	{r4, pc}
  3c6690:	ebff29a6 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c6694:	eb05ea22 	bl	540f24 <_ZN12SoundManager15stopLowFpsMusicEv>
  3c6698:	e3a00000 	mov	r0, #0	; 0x0
  3c669c:	e8bd8010 	pop	{r4, pc}
  3c66a0:	00967170 	.word	0x00967170
