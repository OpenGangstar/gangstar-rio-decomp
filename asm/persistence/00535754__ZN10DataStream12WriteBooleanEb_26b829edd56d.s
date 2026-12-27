/* _ZN10DataStream12WriteBooleanEb
 * DataStream::WriteBoolean(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 11574
 * Address: 0x00535754  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 11574
 * Status: analysis listing
 */

00535754 <_ZN10DataStream12WriteBooleanEb>:
  535754:	e5900008 	ldr	r0, [r0, #8]
  535758:	e6af1071 	sxtb	r1, r1
  53575c:	ea000325 	b	5363f8 <_ZN6Stream5WriteEc>
