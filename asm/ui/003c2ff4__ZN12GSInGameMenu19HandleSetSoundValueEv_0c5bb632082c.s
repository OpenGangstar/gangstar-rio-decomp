/* _ZN12GSInGameMenu19HandleSetSoundValueEv
 * GSInGameMenu::HandleSetSoundValue()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5752
 * Address: 0x003c2ff4  Size: 0x68
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 5752
 * Status: analysis listing
 */

003c2ff4 <_ZN12GSInGameMenu19HandleSetSoundValueEv>:
  3c2ff4:	e92d4030 	push	{r4, r5, lr}
  3c2ff8:	e1a04000 	mov	r4, r0
  3c2ffc:	e24dd02c 	sub	sp, sp, #44	; 0x2c
  3c3000:	e2844008 	add	r4, r4, #8	; 0x8
  3c3004:	ebff3749 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c3008:	e1a01004 	mov	r1, r4
  3c300c:	eb05fcf3 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  3c3010:	e3500000 	cmp	r0, #0	; 0x0
  3c3014:	1a00000c 	bne	3c304c <_ZN12GSInGameMenu19HandleSetSoundValueEv+0x58>
  3c3018:	ebff3744 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c301c:	e59f2034 	ldr	r2, [pc, #52]	; 3c3058 <_ZN12GSInGameMenu19HandleSetSoundValueEv+0x64>
  3c3020:	e3a03001 	mov	r3, #1	; 0x1
  3c3024:	e1a0500d 	mov	r5, sp
  3c3028:	e08f2002 	add	r2, pc, r2
  3c302c:	e1a01000 	mov	r1, r0
  3c3030:	e1a0000d 	mov	r0, sp
  3c3034:	eb015c59 	bl	41a1a0 <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1988>
  3c3038:	e1a00004 	mov	r0, r4
  3c303c:	e1a0100d 	mov	r1, sp
  3c3040:	eb15564f 	bl	918984 <_ZN3vox13EmitterHandleaSERKS0_>
  3c3044:	e1a0000d 	mov	r0, sp
  3c3048:	eb1555ea 	bl	9187f8 <_ZN3vox13EmitterHandleD1Ev>
  3c304c:	e3a00001 	mov	r0, #1	; 0x1
  3c3050:	e28dd02c 	add	sp, sp, #44	; 0x2c
  3c3054:	e8bd8030 	pop	{r4, r5, pc}
  3c3058:	009a3c7c 	.word	0x009a3c7c
