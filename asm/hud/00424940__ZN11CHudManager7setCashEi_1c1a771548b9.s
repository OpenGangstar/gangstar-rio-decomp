/* _ZN11CHudManager7setCashEi
 * CHudManager::setCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7964
 * Address: 0x00424940  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source candidate from embedded path
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Alias symbol indices: 7964
 * Status: analysis listing
 */

00424940 <_ZN11CHudManager7setCashEi>:
  424940:	e59030e4 	ldr	r3, [r0, #228]
  424944:	e3510000 	cmp	r1, #0	; 0x0
  424948:	e3a020ff 	mov	r2, #255	; 0xff
  42494c:	e5832054 	str	r2, [r3, #84]
  424950:	e3a02000 	mov	r2, #0	; 0x0
  424954:	e5832040 	str	r2, [r3, #64]
  424958:	012fff1e 	bxeq	lr
  42495c:	e59000e8 	ldr	r0, [r0, #232]
  424960:	ea001298 	b	4293c8 <_ZN4Cash7setCashEi>
