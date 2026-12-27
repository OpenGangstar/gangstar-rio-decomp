/* _ZN11FileManager31_Debug_GetLoadedRessourcesCountEv
 * FileManager::_Debug_GetLoadedRessourcesCount()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15428
 * Address: 0x003903ec  Size: 0x40
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 15428
 * Status: analysis listing
 */

003903ec <_ZN11FileManager31_Debug_GetLoadedRessourcesCountEv>:
  3903ec:	e5903000 	ldr	r3, [r0]
  3903f0:	e5931000 	ldr	r1, [r3]
  3903f4:	e3510000 	cmp	r1, #0	; 0x0
  3903f8:	d3a00000 	movle	r0, #0	; 0x0
  3903fc:	d12fff1e 	bxle	lr
  390400:	e3a03000 	mov	r3, #0	; 0x0
  390404:	e590c008 	ldr	ip, [r0, #8]
  390408:	e1a00003 	mov	r0, r3
  39040c:	e08c2203 	add	r2, ip, r3, lsl #4
  390410:	e2833001 	add	r3, r3, #1	; 0x1
  390414:	e5d2200c 	ldrb	r2, [r2, #12]
  390418:	e3520000 	cmp	r2, #0	; 0x0
  39041c:	12800001 	addne	r0, r0, #1	; 0x1
  390420:	e1530001 	cmp	r3, r1
  390424:	1afffff8 	bne	39040c <_ZN11FileManager31_Debug_GetLoadedRessourcesCountEv+0x20>
  390428:	e12fff1e 	bx	lr
