/* _ZN10DataStream9ReadShortEv
 * DataStream::ReadShort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22424
 * Address: 0x0053538c  Size: 0x10
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22424
 * Status: analysis listing
 */

0053538c <_ZN10DataStream9ReadShortEv>:
  53538c:	e92d4010 	push	{r4, lr}
  535390:	eb000001 	bl	53539c <_ZN10DataStream17ReadUnsignedShortEv>
  535394:	e6bf0070 	sxth	r0, r0
  535398:	e8bd8010 	pop	{r4, pc}
