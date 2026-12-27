/* _ZN12SoundManager16nextRadioStationEv
 * SoundManager::nextRadioStation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8481
 * Address: 0x005437f0  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 8481
 * Status: analysis listing
 */

005437f0 <_ZN12SoundManager16nextRadioStationEv>:
  5437f0:	e59020c4 	ldr	r2, [r0, #196]
  5437f4:	e3120001 	tst	r2, #1	; 0x1
  5437f8:	012fff1e 	bxeq	lr
  5437fc:	e59010c0 	ldr	r1, [r0, #192]
  543800:	e3a02001 	mov	r2, #1	; 0x1
  543804:	e5903124 	ldr	r3, [r0, #292]
  543808:	e0811002 	add	r1, r1, r2
  54380c:	e1510003 	cmp	r1, r3
  543810:	a3a01000 	movge	r1, #0	; 0x0
  543814:	eaffffb9 	b	543700 <_ZN12SoundManager18changeRadioStationEib>
