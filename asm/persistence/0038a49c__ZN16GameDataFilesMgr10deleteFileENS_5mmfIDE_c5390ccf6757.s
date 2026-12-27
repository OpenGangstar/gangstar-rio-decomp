/* _ZN16GameDataFilesMgr10deleteFileENS_5mmfIDE
 * GameDataFilesMgr::deleteFile(GameDataFilesMgr::mmfID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 31215
 * Address: 0x0038a49c  Size: 0x28
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 31215
 * Status: analysis listing
 */

0038a49c <_ZN16GameDataFilesMgr10deleteFileENS_5mmfIDE>:
  38a49c:	e92d4010 	push	{r4, lr}
  38a4a0:	ebffffbb 	bl	38a394 <_ZN16GameDataFilesMgr7getFileENS_5mmfIDE>
  38a4a4:	e3500000 	cmp	r0, #0	; 0x0
  38a4a8:	0a000003 	beq	38a4bc <_ZN16GameDataFilesMgr10deleteFileENS_5mmfIDE+0x20>
  38a4ac:	e590200c 	ldr	r2, [r0, #12]
  38a4b0:	e3a01000 	mov	r1, #0	; 0x0
  38a4b4:	e5900008 	ldr	r0, [r0, #8]
  38a4b8:	ebff99ac 	bl	370b70 <_ZN3glf11GlobalsBaseD1Ev-0x9d8>
  38a4bc:	e3a00000 	mov	r0, #0	; 0x0
  38a4c0:	e8bd8010 	pop	{r4, pc}
