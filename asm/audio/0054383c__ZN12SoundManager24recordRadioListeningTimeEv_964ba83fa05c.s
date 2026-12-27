/* _ZN12SoundManager24recordRadioListeningTimeEv
 * SoundManager::recordRadioListeningTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7331
 * Address: 0x0054383c  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 7331
 * Status: analysis listing
 */

0054383c <_ZN12SoundManager24recordRadioListeningTimeEv>:
  54383c:	e59f2064 	ldr	r2, [pc, #100]	; 5438a8 <_ZN12SoundManager24recordRadioListeningTimeEv+0x6c>
  543840:	e3073abc 	movw	r3, #31420	; 0x7abc
  543844:	e92d4070 	push	{r4, r5, r6, lr}
  543848:	e79f2002 	ldr	r2, [pc, r2]
  54384c:	e3403001 	movt	r3, #1	; 0x1
  543850:	e1a04000 	mov	r4, r0
  543854:	e5922000 	ldr	r2, [r2]
  543858:	e5906134 	ldr	r6, [r0, #308]
  54385c:	e7923003 	ldr	r3, [r2, r3]
  543860:	e593301c 	ldr	r3, [r3, #28]
  543864:	e1a00003 	mov	r0, r3
  543868:	e5933000 	ldr	r3, [r3]
  54386c:	e1a0e00f 	mov	lr, pc
  543870:	e593f010 	ldr	pc, [r3, #16]
  543874:	e5942140 	ldr	r2, [r4, #320]
  543878:	e3043dd3 	movw	r3, #19923	; 0x4dd3
  54387c:	e1a01006 	mov	r1, r6
  543880:	e3413062 	movt	r3, #4194	; 0x1062
  543884:	e0622000 	rsb	r2, r2, r0
  543888:	e1a05000 	mov	r5, r0
  54388c:	e59f0018 	ldr	r0, [pc, #24]	; 5438ac <_ZN12SoundManager24recordRadioListeningTimeEv+0x70>
  543890:	e083c293 	umull	ip, r3, r3, r2
  543894:	e79f0000 	ldr	r0, [pc, r0]
  543898:	e1a02323 	lsr	r2, r3, #6
  54389c:	ebfc6c5d 	bl	45ea18 <_ZN18AchievementManager20recordRadioListeningEij>
  5438a0:	e5845140 	str	r5, [r4, #320]
  5438a4:	e8bd8070 	pop	{r4, r5, r6, pc}
  5438a8:	0094643c 	.word	0x0094643c
  5438ac:	00943280 	.word	0x00943280
