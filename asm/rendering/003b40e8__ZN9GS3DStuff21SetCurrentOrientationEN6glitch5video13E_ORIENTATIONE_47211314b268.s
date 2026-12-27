/* _ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE
 * GS3DStuff::SetCurrentOrientation(glitch::video::E_ORIENTATION)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34243
 * Address: 0x003b40e8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff; source candidate from embedded path
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Alias symbol indices: 34243
 * Status: analysis listing
 */

003b40e8 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>:
  3b40e8:	e59f3020 	ldr	r3, [pc, #32]	; 3b4110 <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE+0x28>
  3b40ec:	e92d4010 	push	{r4, lr}
  3b40f0:	e79f4003 	ldr	r4, [pc, r3]
  3b40f4:	e5840000 	str	r0, [r4]
  3b40f8:	ebff7532 	bl	3915c8 <_Z14GetVideoDriverv>
  3b40fc:	e5941000 	ldr	r1, [r4]
  3b4100:	e3510002 	cmp	r1, #2	; 0x2
  3b4104:	13a01000 	movne	r1, #0	; 0x0
  3b4108:	e8bd4010 	pop	{r4, lr}
  3b410c:	ea0f2226 	b	77c9ac <_ZN6glitch5video12IVideoDriver14setOrientationENS0_13E_ORIENTATIONE>
  3b4110:	00ad1fc0 	.word	0x00ad1fc0
