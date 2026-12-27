/* _ZNK4Shop8unlockedEv
 * Shop::unlocked() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19028
 * Address: 0x0062fcd8  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 19028
 * Status: analysis listing
 */

0062fcd8 <_ZNK4Shop8unlockedEv>:
  62fcd8:	e5900008 	ldr	r0, [r0, #8]
  62fcdc:	e2000001 	and	r0, r0, #1	; 0x1
  62fce0:	e12fff1e 	bx	lr
