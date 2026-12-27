/* _ZN11CByteStream8ReadDataEi
 * CByteStream::ReadData(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2309
 * Address: 0x00534268  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2309
 * Status: analysis listing
 */

00534268 <_ZN11CByteStream8ReadDataEi>:
  534268:	e590300c 	ldr	r3, [r0, #12]
  53426c:	e5902000 	ldr	r2, [r0]
  534270:	e0813003 	add	r3, r1, r3
  534274:	e580300c 	str	r3, [r0, #12]
  534278:	e0611003 	rsb	r1, r1, r3
  53427c:	e0820001 	add	r0, r2, r1
  534280:	e12fff1e 	bx	lr
