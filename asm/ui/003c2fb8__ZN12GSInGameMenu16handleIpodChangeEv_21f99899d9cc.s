/* _ZN12GSInGameMenu16handleIpodChangeEv
 * GSInGameMenu::handleIpodChange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2598
 * Address: 0x003c2fb8  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInGameMenu
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2598
 * Status: analysis listing
 */

003c2fb8 <_ZN12GSInGameMenu16handleIpodChangeEv>:
  3c2fb8:	e92d4010 	push	{r4, lr}
  3c2fbc:	e1a04000 	mov	r4, r0
  3c2fc0:	ebff375a 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c2fc4:	e2844008 	add	r4, r4, #8	; 0x8
  3c2fc8:	e1a01004 	mov	r1, r4
  3c2fcc:	eb05fd03 	bl	5423e0 <_ZN12SoundManager14isSoundPlayingERN3vox13EmitterHandleE>
  3c2fd0:	e3500000 	cmp	r0, #0	; 0x0
  3c2fd4:	18bd8010 	popne	{r4, pc}
  3c2fd8:	ebff3754 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  3c2fdc:	e1a01004 	mov	r1, r4
  3c2fe0:	e3a02001 	mov	r2, #1	; 0x1
  3c2fe4:	e3a03000 	mov	r3, #0	; 0x0
  3c2fe8:	e8bd4010 	pop	{r4, lr}
  3c2fec:	ea06026d 	b	5439a8 <_ZN12SoundManager4playERN3vox13EmitterHandleEbf>
