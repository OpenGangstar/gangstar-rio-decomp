/* _Z24saveStateAfterItemBoughtv
 * saveStateAfterItemBought()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 1998
 * Address: 0x003baeec  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:saveStateAfterItemBought
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 1998
 * Status: analysis listing
 */

003baeec <_Z24saveStateAfterItemBoughtv>:
  3baeec:	e92d4010 	push	{r4, lr}
  3baef0:	e24dd008 	sub	sp, sp, #8	; 0x8
  3baef4:	e1a0000d 	mov	r0, sp
  3baef8:	e1a0400d 	mov	r4, sp
  3baefc:	eb02717f 	bl	457500 <_ZN8SaveGameC1Ev>
  3baf00:	eb028531 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  3baf04:	e1a01000 	mov	r1, r0
  3baf08:	e1a0000d 	mov	r0, sp
  3baf0c:	eb0271d5 	bl	457668 <_ZN8SaveGame13SampleAndSaveEPKc>
  3baf10:	e1a0000d 	mov	r0, sp
  3baf14:	eb027194 	bl	45756c <_ZN8SaveGameD1Ev>
  3baf18:	e28dd008 	add	sp, sp, #8	; 0x8
  3baf1c:	e8bd8010 	pop	{r4, pc}
