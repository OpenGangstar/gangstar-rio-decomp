/* _ZN11CHudManager10pokeCarBarEb
 * CHudManager::pokeCarBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6245
 * Address: 0x004248a4  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 6245
 * Status: analysis listing
 */

004248a4 <_ZN11CHudManager10pokeCarBarEb>:
  4248a4:	e59030d8 	ldr	r3, [r0, #216]
  4248a8:	e3510000 	cmp	r1, #0	; 0x0
  4248ac:	e3a020ff 	mov	r2, #255	; 0xff
  4248b0:	e5832054 	str	r2, [r3, #84]
  4248b4:	e3a02000 	mov	r2, #0	; 0x0
  4248b8:	e5832040 	str	r2, [r3, #64]
  4248bc:	012fff1e 	bxeq	lr
  4248c0:	e59000d8 	ldr	r0, [r0, #216]
  4248c4:	e3a010fa 	mov	r1, #250	; 0xfa
  4248c8:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  4248cc:	ea0017d1 	b	42a818 <_ZN5Gauge12triggerFlashEii>
