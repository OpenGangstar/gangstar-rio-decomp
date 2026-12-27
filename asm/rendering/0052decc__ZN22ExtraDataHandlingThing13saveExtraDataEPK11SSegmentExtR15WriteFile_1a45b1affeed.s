/* _ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream
 * ExtraDataHandlingThing::saveExtraData(SSegmentExt const*, WriteFileStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25468
 * Address: 0x0052decc  Size: 0x54
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ExtraDataHandlingThing
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 25468
 * Status: analysis listing
 */

0052decc <_ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream>:
  52decc:	e92d4030 	push	{r4, r5, lr}
  52ded0:	e2504000 	subs	r4, r0, #0	; 0x0
  52ded4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  52ded8:	e1a05001 	mov	r5, r1
  52dedc:	01a03004 	moveq	r3, r4
  52dee0:	0a000002 	beq	52def0 <_ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream+0x24>
  52dee4:	e1d430f0 	ldrsh	r3, [r4]
  52dee8:	e2933001 	adds	r3, r3, #1	; 0x1
  52deec:	13a03001 	movne	r3, #1	; 0x1
  52def0:	e28d1008 	add	r1, sp, #8	; 0x8
  52def4:	e1a00005 	mov	r0, r5
  52def8:	e5613001 	strb	r3, [r1, #-1]!
  52defc:	ebfff24a 	bl	52a82c <_ZlsIbER11WriteStreamS1_RKT_>
  52df00:	e5dd3007 	ldrb	r3, [sp, #7]
  52df04:	e3530000 	cmp	r3, #0	; 0x0
  52df08:	0a000002 	beq	52df18 <_ZN22ExtraDataHandlingThing13saveExtraDataEPK11SSegmentExtR15WriteFileStream+0x4c>
  52df0c:	e1a00005 	mov	r0, r5
  52df10:	e1a01004 	mov	r1, r4
  52df14:	ebfff5ac 	bl	52b5cc <_ZlsI11SSegmentExtER11WriteStreamS2_RKT_>
  52df18:	e28dd00c 	add	sp, sp, #12	; 0xc
  52df1c:	e8bd8030 	pop	{r4, r5, pc}
