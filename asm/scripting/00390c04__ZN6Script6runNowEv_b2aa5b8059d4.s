/* _ZN6Script6runNowEv
 * Script::runNow()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4876
 * Address: 0x00390c04  Size: 0x1c
 * Instruction mode: ARM
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script; source candidate from embedded path
 * Source file candidate: Script.cpp
 * Section: .text
 * Alias symbol indices: 4876
 * Status: analysis listing
 */

00390c04 <_ZN6Script6runNowEv>:
  390c04:	e92d4010 	push	{r4, lr}
  390c08:	e1a04000 	mov	r4, r0
  390c0c:	eb03ca9e 	bl	48368c <_ZN6Script3runEv>
  390c10:	e1a00004 	mov	r0, r4
  390c14:	e3a01000 	mov	r1, #0	; 0x0
  390c18:	e8bd4010 	pop	{r4, lr}
  390c1c:	ea03c984 	b	483234 <_ZN6Script6updateEi>
