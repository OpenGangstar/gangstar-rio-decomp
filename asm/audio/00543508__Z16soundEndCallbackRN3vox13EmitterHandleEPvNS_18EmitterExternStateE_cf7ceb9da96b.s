/* _Z16soundEndCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE
 * soundEndCallback(vox::EmitterHandle&, void*, vox::EmitterExternState)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 30710
 * Address: 0x00543508  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:soundEndCallback
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 30710
 * Status: analysis listing
 */

00543508 <_Z16soundEndCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE>:
  543508:	e3520004 	cmp	r2, #4	; 0x4
  54350c:	e92d4010 	push	{r4, lr}
  543510:	18bd8010 	popne	{r4, pc}
  543514:	e59f3018 	ldr	r3, [pc, #24]	; 543534 <_Z16soundEndCallbackRN3vox13EmitterHandleEPvNS_18EmitterExternStateE+0x2c>
  543518:	e79f3003 	ldr	r3, [pc, r3]
  54351c:	e5933000 	ldr	r3, [r3]
  543520:	e3530000 	cmp	r3, #0	; 0x0
  543524:	d8bd8010 	pople	{r4, pc}
  543528:	ebf93600 	bl	390d30 <_ZN12SoundManager11getInstanceEv>
  54352c:	e8bd4010 	pop	{r4, lr}
  543530:	eafffceb 	b	5428e4 <_ZN12SoundManager11endCutsceneEv>
  543534:	009460d0 	.word	0x009460d0
