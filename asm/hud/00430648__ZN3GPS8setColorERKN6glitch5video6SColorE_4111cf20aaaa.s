/* _ZN3GPS8setColorERKN6glitch5video6SColorE
 * GPS::setColor(glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31632
 * Address: 0x00430648  Size: 0xc
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:GPS; source candidate from embedded path
 * Source file candidate: GPS.cpp
 * Section: .text
 * Alias symbol indices: 31632
 * Status: analysis listing
 */

00430648 <_ZN3GPS8setColorERKN6glitch5video6SColorE>:
  430648:	e5913000 	ldr	r3, [r1]
  43064c:	e5803048 	str	r3, [r0, #72]
  430650:	e12fff1e 	bx	lr
