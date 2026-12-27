/* _ZNK15CControlManager9getTargetEv
 * CControlManager::getTarget() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 25967
 * Address: 0x0043e798  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager; source candidate from embedded path
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Alias symbol indices: 25967
 * Status: analysis listing
 */

0043e798 <_ZNK15CControlManager9getTargetEv>:
  43e798:	e5903000 	ldr	r3, [r0]
  43e79c:	e3530000 	cmp	r3, #0	; 0x0
  43e7a0:	0a000010 	beq	43e7e8 <_ZNK15CControlManager9getTargetEv+0x50>
  43e7a4:	e5902004 	ldr	r2, [r0, #4]
  43e7a8:	e1530002 	cmp	r3, r2
  43e7ac:	0a000008 	beq	43e7d4 <_ZNK15CControlManager9getTargetEv+0x3c>
  43e7b0:	e5902008 	ldr	r2, [r0, #8]
  43e7b4:	e1530002 	cmp	r3, r2
  43e7b8:	0a000005 	beq	43e7d4 <_ZNK15CControlManager9getTargetEv+0x3c>
  43e7bc:	e590200c 	ldr	r2, [r0, #12]
  43e7c0:	e1530002 	cmp	r3, r2
  43e7c4:	0a000002 	beq	43e7d4 <_ZNK15CControlManager9getTargetEv+0x3c>
  43e7c8:	e5902010 	ldr	r2, [r0, #16]
  43e7cc:	e1530002 	cmp	r3, r2
  43e7d0:	1a000001 	bne	43e7dc <_ZNK15CControlManager9getTargetEv+0x44>
  43e7d4:	e5930004 	ldr	r0, [r3, #4]
  43e7d8:	e12fff1e 	bx	lr
  43e7dc:	e5902018 	ldr	r2, [r0, #24]
  43e7e0:	e1530002 	cmp	r3, r2
  43e7e4:	0afffffa 	beq	43e7d4 <_ZNK15CControlManager9getTargetEv+0x3c>
  43e7e8:	e3a00000 	mov	r0, #0	; 0x0
  43e7ec:	e12fff1e 	bx	lr
