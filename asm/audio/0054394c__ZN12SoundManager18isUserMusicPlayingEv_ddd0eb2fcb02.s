/* _ZN12SoundManager18isUserMusicPlayingEv
 * SoundManager::isUserMusicPlaying()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9645
 * Address: 0x0054394c  Size: 0x5c
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 9645
 * Status: analysis listing
 */

0054394c <_ZN12SoundManager18isUserMusicPlayingEv>:
  54394c:	e52de004 	push	{lr}		; (str lr, [sp, #-4]!)
  543950:	e24dd00c 	sub	sp, sp, #12	; 0xc
  543954:	e3a03000 	mov	r3, #0	; 0x0
  543958:	e5cd3007 	strb	r3, [sp, #7]
  54395c:	eb000c4e 	bl	546a9c <_ZN7Android18isUserMusicPlayingEv>
  543960:	e5cd0007 	strb	r0, [sp, #7]
  543964:	e5dd3007 	ldrb	r3, [sp, #7]
  543968:	e3530000 	cmp	r3, #0	; 0x0
  54396c:	1a000007 	bne	543990 <_ZN12SoundManager18isUserMusicPlayingEv+0x44>
  543970:	e59f1024 	ldr	r1, [pc, #36]	; 54399c <_ZN12SoundManager18isUserMusicPlayingEv+0x50>
  543974:	e08f1001 	add	r1, pc, r1
  543978:	e59f0020 	ldr	r0, [pc, #32]	; 5439a0 <_ZN12SoundManager18isUserMusicPlayingEv+0x54>
  54397c:	e08f0000 	add	r0, pc, r0
  543980:	eb0f0560 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  543984:	e5dd0007 	ldrb	r0, [sp, #7]
  543988:	e28dd00c 	add	sp, sp, #12	; 0xc
  54398c:	e8bd8000 	pop	{pc}
  543990:	e59f100c 	ldr	r1, [pc, #12]	; 5439a4 <_ZN12SoundManager18isUserMusicPlayingEv+0x58>
  543994:	e08f1001 	add	r1, pc, r1
  543998:	eafffff6 	b	543978 <_ZN12SoundManager18isUserMusicPlayingEv+0x2c>
  54399c:	0084d23c 	.word	0x0084d23c
  5439a0:	00803030 	.word	0x00803030
  5439a4:	0084d210 	.word	0x0084d210
