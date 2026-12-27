/* _ZNK16GameDataFilesMgr28getSpaceRequiredForGameFilesEv
 * GameDataFilesMgr::getSpaceRequiredForGameFiles() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4361
 * Address: 0x0038a460  Size: 0x3c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 4361
 * Status: analysis listing
 */

0038a460 <_ZNK16GameDataFilesMgr28getSpaceRequiredForGameFilesEv>:
  38a460:	e3a02000 	mov	r2, #0	; 0x0
  38a464:	e3a03000 	mov	r3, #0	; 0x0
  38a468:	e5901008 	ldr	r1, [r0, #8]
  38a46c:	e590c00c 	ldr	ip, [r0, #12]
  38a470:	ea000004 	b	38a488 <_ZNK16GameDataFilesMgr28getSpaceRequiredForGameFilesEv+0x28>
  38a474:	e5910008 	ldr	r0, [r1, #8]
  38a478:	e2811014 	add	r1, r1, #20	; 0x14
  38a47c:	e1a00500 	lsl	r0, r0, #10
  38a480:	e0922000 	adds	r2, r2, r0
  38a484:	e2a33000 	adc	r3, r3, #0	; 0x0
  38a488:	e15c0001 	cmp	ip, r1
  38a48c:	1afffff8 	bne	38a474 <_ZNK16GameDataFilesMgr28getSpaceRequiredForGameFilesEv+0x14>
  38a490:	e1a01003 	mov	r1, r3
  38a494:	e1a00002 	mov	r0, r2
  38a498:	e12fff1e 	bx	lr
