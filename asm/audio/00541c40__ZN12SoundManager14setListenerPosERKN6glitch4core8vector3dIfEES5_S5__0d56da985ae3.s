/* _ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_
 * SoundManager::setListenerPos(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2427
 * Address: 0x00541c40  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 2427
 * Status: analysis listing
 */

00541c40 <_ZN12SoundManager14setListenerPosERKN6glitch4core8vector3dIfEES5_S5_>:
  541c40:	e1a0c001 	mov	ip, r1
  541c44:	e92d4070 	push	{r4, r5, r6, lr}
  541c48:	e1a05002 	mov	r5, r2
  541c4c:	e1a06000 	mov	r6, r0
  541c50:	e24dd010 	sub	sp, sp, #16	; 0x10
  541c54:	e1a04003 	mov	r4, r3
  541c58:	e59c2004 	ldr	r2, [ip, #4]
  541c5c:	e5913008 	ldr	r3, [r1, #8]
  541c60:	e59000cc 	ldr	r0, [r0, #204]
  541c64:	e5911000 	ldr	r1, [r1]
  541c68:	eb0f3e6f 	bl	91162c <_ZN3vox9VoxEngine21Set3DListenerPositionEfff>
  541c6c:	e59600cc 	ldr	r0, [r6, #204]
  541c70:	e5953008 	ldr	r3, [r5, #8]
  541c74:	edd47a02 	flds	s15, [r4, #8]
  541c78:	e5951000 	ldr	r1, [r5]
  541c7c:	e5952004 	ldr	r2, [r5, #4]
  541c80:	edcd7a02 	fsts	s15, [sp, #8]
  541c84:	edd47a00 	flds	s15, [r4]
  541c88:	edcd7a00 	fsts	s15, [sp]
  541c8c:	edd47a01 	flds	s15, [r4, #4]
  541c90:	edcd7a01 	fsts	s15, [sp, #4]
  541c94:	eb0f3e72 	bl	911664 <_ZN3vox9VoxEngine24Set3DListenerOrientationEffffff>
  541c98:	e28dd010 	add	sp, sp, #16	; 0x10
  541c9c:	e8bd8070 	pop	{r4, r5, r6, pc}
