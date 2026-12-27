/* _ZN10DataStream9WriteByteEi
 * DataStream::WriteByte(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10524
 * Address: 0x00535760  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 10524
 * Status: analysis listing
 */

00535760 <_ZN10DataStream9WriteByteEi>:
  535760:	e5900008 	ldr	r0, [r0, #8]
  535764:	e6af1071 	sxtb	r1, r1
  535768:	ea000322 	b	5363f8 <_ZN6Stream5WriteEc>
