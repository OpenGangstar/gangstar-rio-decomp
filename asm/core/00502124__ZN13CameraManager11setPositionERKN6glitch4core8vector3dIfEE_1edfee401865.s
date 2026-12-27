/* _ZN13CameraManager11setPositionERKN6glitch4core8vector3dIfEE
 * CameraManager::setPosition(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12758
 * Address: 0x00502124  Size: 0x34
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 12758
 * Status: analysis listing
 */

00502124 <_ZN13CameraManager11setPositionERKN6glitch4core8vector3dIfEE>:
  502124:	e92d4010 	push	{r4, lr}
  502128:	e590301c 	ldr	r3, [r0, #28]
  50212c:	e3530000 	cmp	r3, #0	; 0x0
  502130:	0a000002 	beq	502140 <_ZN13CameraManager11setPositionERKN6glitch4core8vector3dIfEE+0x1c>
  502134:	e1a00003 	mov	r0, r3
  502138:	e8bd4010 	pop	{r4, lr}
  50213c:	eafffbda 	b	5010ac <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  502140:	e5903004 	ldr	r3, [r0, #4]
  502144:	e1a00003 	mov	r0, r3
  502148:	e5933000 	ldr	r3, [r3]
  50214c:	e1a0e00f 	mov	lr, pc
  502150:	e593f0a8 	ldr	pc, [r3, #168]
  502154:	e8bd8010 	pop	{r4, pc}
