/* _ZN10DataStream9SkipWhiteEv
 * DataStream::SkipWhite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 33683
 * Address: 0x00535508  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 33683
 * Status: analysis listing
 */

00535508 <_ZN10DataStream9SkipWhiteEv>:
  535508:	e92d4010 	push	{r4, lr}
  53550c:	e1a04000 	mov	r4, r0
  535510:	ea000000 	b	535518 <_ZN10DataStream9SkipWhiteEv+0x10>
  535514:	ebffff88 	bl	53533c <_ZN10DataStream4SkipEi>
  535518:	e1a00004 	mov	r0, r4
  53551c:	eb0000f5 	bl	5358f8 <_ZN10DataStream5Peek1Ev>
  535520:	e3a01001 	mov	r1, #1	; 0x1
  535524:	e3500000 	cmp	r0, #0	; 0x0
  535528:	e1a00004 	mov	r0, r4
  53552c:	0afffff8 	beq	535514 <_ZN10DataStream9SkipWhiteEv+0xc>
  535530:	e8bd8010 	pop	{r4, pc}
