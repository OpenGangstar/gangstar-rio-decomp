/* _ZN18WantedLevelManager17reduceWantedLevelEi
 * WantedLevelManager::reduceWantedLevel(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 24251
 * Address: 0x00451568  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 24251
 * Status: analysis listing
 */

00451568 <_ZN18WantedLevelManager17reduceWantedLevelEi>:
  451568:	e590200c 	ldr	r2, [r0, #12]
  45156c:	e3e0c063 	mvn	ip, #99	; 0x63
  451570:	e5903004 	ldr	r3, [r0, #4]
  451574:	ed906b18 	vldr	d6, [r0, #96]
  451578:	e022219c 	mla	r2, ip, r1, r2
  45157c:	e0611003 	rsb	r1, r1, r3
  451580:	e0803183 	add	r3, r0, r3, lsl #3
  451584:	ed935b0a 	vldr	d5, [r3, #40]
  451588:	e0803181 	add	r3, r0, r1, lsl #3
  45158c:	e5801004 	str	r1, [r0, #4]
  451590:	e580200c 	str	r2, [r0, #12]
  451594:	ed937b0a 	vldr	d7, [r3, #40]
  451598:	ee357b47 	fsubd	d7, d5, d7
  45159c:	ee367b47 	fsubd	d7, d6, d7
  4515a0:	eeb57bc0 	fcmpezd	d7
  4515a4:	ed807b18 	vstr	d7, [r0, #96]
  4515a8:	eef1fa10 	fmstat
  4515ac:	4d9f7b01 	vldrmi	d7, [pc, #4]	; 4515b8 <_ZN18WantedLevelManager17reduceWantedLevelEi+0x50>
  4515b0:	4d807b18 	vstrmi	d7, [r0, #96]
  4515b4:	e12fff1e 	bx	lr
  4515b8:	00000000 	.word	0x00000000
  4515bc:	00000000 	.word	0x00000000
