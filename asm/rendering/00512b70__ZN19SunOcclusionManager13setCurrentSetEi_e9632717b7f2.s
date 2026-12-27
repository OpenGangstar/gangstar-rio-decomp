/* _ZN19SunOcclusionManager13setCurrentSetEi
 * SunOcclusionManager::setCurrentSet(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16257
 * Address: 0x00512b70  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunOcclusionManager; source candidate from embedded path
 * Source file candidate: SunOcclusionManager.cpp
 * Section: .text
 * Alias symbol indices: 16257
 * Status: analysis listing
 */

00512b70 <_ZN19SunOcclusionManager13setCurrentSetEi>:
  512b70:	e590300c 	ldr	r3, [r0, #12]
  512b74:	e1530001 	cmp	r3, r1
  512b78:	012fff1e 	bxeq	lr
  512b7c:	eef77a00 	fconsts	s15, #112
  512b80:	e5803010 	str	r3, [r0, #16]
  512b84:	e580100c 	str	r1, [r0, #12]
  512b88:	e3a03ffa 	mov	r3, #1000	; 0x3e8
  512b8c:	e5803014 	str	r3, [r0, #20]
  512b90:	edc07a06 	fsts	s15, [r0, #24]
  512b94:	e12fff1e 	bx	lr
