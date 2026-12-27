/* _ZN12SoundManager16lastRadioStationEv
 * SoundManager::lastRadioStation()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24807
 * Address: 0x00543818  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 24807
 * Status: analysis listing
 */

00543818 <_ZN12SoundManager16lastRadioStationEv>:
  543818:	e59030c4 	ldr	r3, [r0, #196]
  54381c:	e3130001 	tst	r3, #1	; 0x1
  543820:	012fff1e 	bxeq	lr
  543824:	e59010c0 	ldr	r1, [r0, #192]
  543828:	e3a02001 	mov	r2, #1	; 0x1
  54382c:	e2511001 	subs	r1, r1, #1	; 0x1
  543830:	45901124 	ldrmi	r1, [r0, #292]
  543834:	42411001 	submi	r1, r1, #1	; 0x1
  543838:	eaffffb0 	b	543700 <_ZN12SoundManager18changeRadioStationEib>
