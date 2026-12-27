/* _ZNK11LevelObject9IsVisibleEv
 * LevelObject::IsVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16781
 * Address: 0x0038a92c  Size: 0x24
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject; source candidate from embedded path
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Alias symbol indices: 16781
 * Status: analysis listing
 */

0038a92c <_ZNK11LevelObject9IsVisibleEv>:
  38a92c:	e5900024 	ldr	r0, [r0, #36]
  38a930:	e3500000 	cmp	r0, #0	; 0x0
  38a934:	012fff1e 	bxeq	lr
  38a938:	e59000f8 	ldr	r0, [r0, #248]
  38a93c:	e2000018 	and	r0, r0, #24	; 0x18
  38a940:	e3500018 	cmp	r0, #24	; 0x18
  38a944:	13a00000 	movne	r0, #0	; 0x0
  38a948:	03a00001 	moveq	r0, #1	; 0x1
  38a94c:	e12fff1e 	bx	lr
