/* _ZN12SoundManager11setPlaylistEi
 * SoundManager::setPlaylist(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 361
 * Address: 0x00541bdc  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 361
 * Status: analysis listing
 */

00541bdc <_ZN12SoundManager11setPlaylistEi>:
  541bdc:	e59030c4 	ldr	r3, [r0, #196]
  541be0:	e3710001 	cmn	r1, #1	; 0x1
  541be4:	b3e02001 	mvnlt	r2, #1	; 0x1
  541be8:	a58010d0 	strge	r1, [r0, #208]
  541bec:	a3833020 	orrge	r3, r3, #32	; 0x20
  541bf0:	b3c33020 	biclt	r3, r3, #32	; 0x20
  541bf4:	b58020d0 	strlt	r2, [r0, #208]
  541bf8:	e58030c4 	str	r3, [r0, #196]
  541bfc:	e12fff1e 	bx	lr
