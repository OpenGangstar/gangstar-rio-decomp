/* _ZNK13CameraManager11getPositionEv
 * CameraManager::getPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22320
 * Address: 0x005020d8  Size: 0x4c
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 22320
 * Status: analysis listing
 */

005020d8 <_ZNK13CameraManager11getPositionEv>:
  5020d8:	e92d4010 	push	{r4, lr}
  5020dc:	e5d03035 	ldrb	r3, [r0, #53]
  5020e0:	e3530000 	cmp	r3, #0	; 0x0
  5020e4:	12800050 	addne	r0, r0, #80	; 0x50
  5020e8:	18bd8010 	popne	{r4, pc}
  5020ec:	e590301c 	ldr	r3, [r0, #28]
  5020f0:	e3530000 	cmp	r3, #0	; 0x0
  5020f4:	0a000004 	beq	50210c <_ZNK13CameraManager11getPositionEv+0x34>
  5020f8:	e1a00003 	mov	r0, r3
  5020fc:	e5933000 	ldr	r3, [r3]
  502100:	e1a0e00f 	mov	lr, pc
  502104:	e593f008 	ldr	pc, [r3, #8]
  502108:	e8bd8010 	pop	{r4, pc}
  50210c:	e5903004 	ldr	r3, [r0, #4]
  502110:	e1a00003 	mov	r0, r3
  502114:	e5933000 	ldr	r3, [r3]
  502118:	e1a0e00f 	mov	lr, pc
  50211c:	e593f0a4 	ldr	pc, [r3, #164]
  502120:	e8bd8010 	pop	{r4, pc}
