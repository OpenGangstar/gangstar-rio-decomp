/* _ZN11CHudManager8pokeCashEv
 * CHudManager::pokeCash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26212
 * Address: 0x00424928  Size: 0x18
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 26212
 * Status: analysis listing
 */

00424928 <_ZN11CHudManager8pokeCashEv>:
  424928:	e59030e4 	ldr	r3, [r0, #228]
  42492c:	e3a020ff 	mov	r2, #255	; 0xff
  424930:	e5832054 	str	r2, [r3, #84]
  424934:	e3a02000 	mov	r2, #0	; 0x0
  424938:	e5832040 	str	r2, [r3, #64]
  42493c:	e12fff1e 	bx	lr
