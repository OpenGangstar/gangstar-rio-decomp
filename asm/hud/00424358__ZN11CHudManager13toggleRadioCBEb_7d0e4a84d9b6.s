/* _ZN11CHudManager13toggleRadioCBEb
 * CHudManager::toggleRadioCB(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 27058
 * Address: 0x00424358  Size: 0x20
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 27058
 * Status: analysis listing
 */

00424358 <_ZN11CHudManager13toggleRadioCBEb>:
  424358:	e3510000 	cmp	r1, #0	; 0x0
  42435c:	1a000002 	bne	42436c <_ZN11CHudManager13toggleRadioCBEb+0x14>
  424360:	e59000c4 	ldr	r0, [r0, #196]
  424364:	e3a0101c 	mov	r1, #28	; 0x1c
  424368:	ea000f54 	b	4280c0 <_ZN14AnimatedButton7setAnimEi>
  42436c:	e59000c4 	ldr	r0, [r0, #196]
  424370:	e3a0101d 	mov	r1, #29	; 0x1d
  424374:	ea000f51 	b	4280c0 <_ZN14AnimatedButton7setAnimEi>
