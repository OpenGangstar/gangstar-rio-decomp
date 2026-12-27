/* _ZN11CHudManager18pokeWeaponSelectorEv
 * CHudManager::pokeWeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 17649
 * Address: 0x00424910  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 17649
 * Status: analysis listing
 */

00424910 <_ZN11CHudManager18pokeWeaponSelectorEv>:
  424910:	e59030f8 	ldr	r3, [r0, #248]
  424914:	e3a020ff 	mov	r2, #255	; 0xff
  424918:	e5832054 	str	r2, [r3, #84]
  42491c:	e3a02000 	mov	r2, #0	; 0x0
  424920:	e5832040 	str	r2, [r3, #64]
  424924:	e12fff1e 	bx	lr
