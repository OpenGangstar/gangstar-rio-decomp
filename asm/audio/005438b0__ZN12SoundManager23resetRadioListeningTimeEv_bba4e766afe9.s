/* _ZN12SoundManager23resetRadioListeningTimeEv
 * SoundManager::resetRadioListeningTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2996
 * Address: 0x005438b0  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 2996
 * Status: analysis listing
 */

005438b0 <_ZN12SoundManager23resetRadioListeningTimeEv>:
  5438b0:	e59f2034 	ldr	r2, [pc, #52]	; 5438ec <_ZN12SoundManager23resetRadioListeningTimeEv+0x3c>
  5438b4:	e3073abc 	movw	r3, #31420	; 0x7abc
  5438b8:	e92d4010 	push	{r4, lr}
  5438bc:	e79f2002 	ldr	r2, [pc, r2]
  5438c0:	e3403001 	movt	r3, #1	; 0x1
  5438c4:	e1a04000 	mov	r4, r0
  5438c8:	e5922000 	ldr	r2, [r2]
  5438cc:	e7923003 	ldr	r3, [r2, r3]
  5438d0:	e593301c 	ldr	r3, [r3, #28]
  5438d4:	e1a00003 	mov	r0, r3
  5438d8:	e5933000 	ldr	r3, [r3]
  5438dc:	e1a0e00f 	mov	lr, pc
  5438e0:	e593f010 	ldr	pc, [r3, #16]
  5438e4:	e5840140 	str	r0, [r4, #320]
  5438e8:	e8bd8010 	pop	{r4, pc}
  5438ec:	009463c8 	.word	0x009463c8
