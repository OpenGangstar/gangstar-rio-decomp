/* _ZN16SceneNodeManager6updateEi
 * SceneNodeManager::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9075
 * Address: 0x003e58b8  Size: 0x2c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager; source candidate from embedded path
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Alias symbol indices: 9075
 * Status: analysis listing
 */

003e58b8 <_ZN16SceneNodeManager6updateEi>:
  3e58b8:	e5902428 	ldr	r2, [r0, #1064]
  3e58bc:	e3520000 	cmp	r2, #0	; 0x0
  3e58c0:	d12fff1e 	bxle	lr
  3e58c4:	e590c424 	ldr	ip, [r0, #1060]
  3e58c8:	e061100c 	rsb	r1, r1, ip
  3e58cc:	e5801424 	str	r1, [r0, #1060]
  3e58d0:	e3510000 	cmp	r1, #0	; 0x0
  3e58d4:	a12fff1e 	bxge	lr
  3e58d8:	e5802424 	str	r2, [r0, #1060]
  3e58dc:	e3a01000 	mov	r1, #0	; 0x0
  3e58e0:	ea000454 	b	3e6a38 <_ZN16SceneNodeManager14reclaimGarbageEb>
