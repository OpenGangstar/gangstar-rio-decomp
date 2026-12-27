/* _ZN11CHudManager12pokeThrowBarEb
 * CHudManager::pokeThrowBar(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25341
 * Address: 0x004248d0  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 25341
 * Status: analysis listing
 */

004248d0 <_ZN11CHudManager12pokeThrowBarEb>:
  4248d0:	e59030dc 	ldr	r3, [r0, #220]
  4248d4:	e2512000 	subs	r2, r1, #0	; 0x0
  4248d8:	e3a0c0ff 	mov	ip, #255	; 0xff
  4248dc:	e583c054 	str	ip, [r3, #84]
  4248e0:	e3a0c000 	mov	ip, #0	; 0x0
  4248e4:	e583c040 	str	ip, [r3, #64]
  4248e8:	1a000001 	bne	4248f4 <_ZN11CHudManager12pokeThrowBarEb+0x24>
  4248ec:	e59000dc 	ldr	r0, [r0, #220]
  4248f0:	ea0017c8 	b	42a818 <_ZN5Gauge12triggerFlashEii>
  4248f4:	e59000dc 	ldr	r0, [r0, #220]
  4248f8:	e3a010fa 	mov	r1, #250	; 0xfa
  4248fc:	e3a02ffa 	mov	r2, #1000	; 0x3e8
  424900:	ea0017c4 	b	42a818 <_ZN5Gauge12triggerFlashEii>
