/* _ZN12SoundManager9iPodPauseEv
 * SoundManager::iPodPause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25613
 * Address: 0x00543a10  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 25613
 * Status: analysis listing
 */

00543a10 <_ZN12SoundManager9iPodPauseEv>:
  543a10:	e92d4010 	push	{r4, lr}
  543a14:	e1a04000 	mov	r4, r0
  543a18:	eb000bd1 	bl	546964 <_ZN7Android14pauseUserMusicEv>
  543a1c:	e59f2024 	ldr	r2, [pc, #36]	; 543a48 <_ZN12SoundManager9iPodPauseEv+0x38>
  543a20:	e3a03001 	mov	r3, #1	; 0x1
  543a24:	e79f2002 	ldr	r2, [pc, r2]
  543a28:	e5823000 	str	r3, [r2]
  543a2c:	e59420c4 	ldr	r2, [r4, #196]
  543a30:	e3822c01 	orr	r2, r2, #256	; 0x100
  543a34:	e58420c4 	str	r2, [r4, #196]
  543a38:	e59f200c 	ldr	r2, [pc, #12]	; 543a4c <_ZN12SoundManager9iPodPauseEv+0x3c>
  543a3c:	e79f2002 	ldr	r2, [pc, r2]
  543a40:	e5c23000 	strb	r3, [r2]
  543a44:	e8bd8010 	pop	{r4, pc}
  543a48:	009441c8 	.word	0x009441c8
  543a4c:	00943118 	.word	0x00943118
