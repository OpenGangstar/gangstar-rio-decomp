/* _ZN6Script10addCommandEP14IScriptCommand
 * Script::addCommand(IScriptCommand*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12488
 * Address: 0x00482ed0  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 12488
 * Status: analysis listing
 */

00482ed0 <_ZN6Script10addCommandEP14IScriptCommand>:
  482ed0:	e890000c 	ldm	r0, {r2, r3}
  482ed4:	e1530002 	cmp	r3, r2
  482ed8:	b2832001 	addlt	r2, r3, #1	; 0x1
  482edc:	b590c014 	ldrlt	ip, [r0, #20]
  482ee0:	b78c1103 	strlt	r1, [ip, r3, lsl #2]
  482ee4:	b5802004 	strlt	r2, [r0, #4]
  482ee8:	e12fff1e 	bx	lr
