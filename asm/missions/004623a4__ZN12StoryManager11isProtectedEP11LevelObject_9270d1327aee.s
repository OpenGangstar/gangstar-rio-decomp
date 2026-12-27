/* _ZN12StoryManager11isProtectedEP11LevelObject
 * StoryManager::isProtected(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20256
 * Address: 0x004623a4  Size: 0x30
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager; source candidate from embedded path
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Alias symbol indices: 20256
 * Status: analysis listing
 */

004623a4 <_ZN12StoryManager11isProtectedEP11LevelObject>:
  4623a4:	e5903018 	ldr	r3, [r0, #24]
  4623a8:	e590001c 	ldr	r0, [r0, #28]
  4623ac:	ea000002 	b	4623bc <_ZN12StoryManager11isProtectedEP11LevelObject+0x18>
  4623b0:	e4932008 	ldr	r2, [r3], #8
  4623b4:	e1520001 	cmp	r2, r1
  4623b8:	0a000003 	beq	4623cc <_ZN12StoryManager11isProtectedEP11LevelObject+0x28>
  4623bc:	e1500003 	cmp	r0, r3
  4623c0:	1afffffa 	bne	4623b0 <_ZN12StoryManager11isProtectedEP11LevelObject+0xc>
  4623c4:	e3a00000 	mov	r0, #0	; 0x0
  4623c8:	e12fff1e 	bx	lr
  4623cc:	e3a00001 	mov	r0, #1	; 0x1
  4623d0:	e12fff1e 	bx	lr
