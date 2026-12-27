/* _ZN12SoundManager9stopRadioEv
 * SoundManager::stopRadio()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19748
 * Address: 0x005436a8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 19748
 * Status: analysis listing
 */

005436a8 <_ZN12SoundManager9stopRadioEv>:
  5436a8:	e92d4010 	push	{r4, lr}
  5436ac:	e59030c4 	ldr	r3, [r0, #196]
  5436b0:	e1a04000 	mov	r4, r0
  5436b4:	e3130001 	tst	r3, #1	; 0x1
  5436b8:	08bd8010 	popeq	{r4, pc}
  5436bc:	e3130020 	tst	r3, #32	; 0x20
  5436c0:	1a000009 	bne	5436ec <_ZN12SoundManager9stopRadioEv+0x44>
  5436c4:	eb00005c 	bl	54383c <_ZN12SoundManager24recordRadioListeningTimeEv>
  5436c8:	e30c2ccd 	movw	r2, #52429	; 0xcccd
  5436cc:	e1a00004 	mov	r0, r4
  5436d0:	e2841098 	add	r1, r4, #152	; 0x98
  5436d4:	e3432e4c 	movt	r2, #15948	; 0x3e4c
  5436d8:	ebfff779 	bl	5414c4 <_ZN12SoundManager4stopERN3vox13EmitterHandleEf>
  5436dc:	e59430c4 	ldr	r3, [r4, #196]
  5436e0:	e3c33001 	bic	r3, r3, #1	; 0x1
  5436e4:	e58430c4 	str	r3, [r4, #196]
  5436e8:	e8bd8010 	pop	{r4, pc}
  5436ec:	eb0000c7 	bl	543a10 <_ZN12SoundManager9iPodPauseEv>
  5436f0:	e59430c4 	ldr	r3, [r4, #196]
  5436f4:	e3c33001 	bic	r3, r3, #1	; 0x1
  5436f8:	e58430c4 	str	r3, [r4, #196]
  5436fc:	e8bd8010 	pop	{r4, pc}
