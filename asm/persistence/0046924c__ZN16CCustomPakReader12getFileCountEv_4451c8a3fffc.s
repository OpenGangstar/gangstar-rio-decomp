/* _ZN16CCustomPakReader12getFileCountEv
 * CCustomPakReader::getFileCount()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24259
 * Address: 0x0046924c  Size: 0x14
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 24259
 * Status: analysis listing
 */

0046924c <_ZN16CCustomPakReader12getFileCountEv>:
  46924c:	e5903020 	ldr	r3, [r0, #32]
  469250:	e5900024 	ldr	r0, [r0, #36]
  469254:	e0630000 	rsb	r0, r3, r0
  469258:	e1a00240 	asr	r0, r0, #4
  46925c:	e12fff1e 	bx	lr
