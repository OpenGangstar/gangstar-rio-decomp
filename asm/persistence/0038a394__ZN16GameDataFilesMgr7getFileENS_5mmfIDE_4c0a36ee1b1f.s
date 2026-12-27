/* _ZN16GameDataFilesMgr7getFileENS_5mmfIDE
 * GameDataFilesMgr::getFile(GameDataFilesMgr::mmfID)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9881
 * Address: 0x0038a394  Size: 0x38
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:GameDataFilesMgr; source candidate from embedded path
 * Source file candidate: GameDataFilesMgr.cpp
 * Section: .text
 * Alias symbol indices: 9881
 * Status: analysis listing
 */

0038a394 <_ZN16GameDataFilesMgr7getFileENS_5mmfIDE>:
  38a394:	e5d03005 	ldrb	r3, [r0, #5]
  38a398:	e3530000 	cmp	r3, #0	; 0x0
  38a39c:	1a000001 	bne	38a3a8 <_ZN16GameDataFilesMgr7getFileENS_5mmfIDE+0x14>
  38a3a0:	e3a00000 	mov	r0, #0	; 0x0
  38a3a4:	e12fff1e 	bx	lr
  38a3a8:	e5903008 	ldr	r3, [r0, #8]
  38a3ac:	e590000c 	ldr	r0, [r0, #12]
  38a3b0:	e1500003 	cmp	r0, r3
  38a3b4:	0afffff9 	beq	38a3a0 <_ZN16GameDataFilesMgr7getFileENS_5mmfIDE+0xc>
  38a3b8:	e4932014 	ldr	r2, [r3], #20
  38a3bc:	e1520001 	cmp	r2, r1
  38a3c0:	1afffffa 	bne	38a3b0 <_ZN16GameDataFilesMgr7getFileENS_5mmfIDE+0x1c>
  38a3c4:	e5130004 	ldr	r0, [r3, #-4]
  38a3c8:	e12fff1e 	bx	lr
