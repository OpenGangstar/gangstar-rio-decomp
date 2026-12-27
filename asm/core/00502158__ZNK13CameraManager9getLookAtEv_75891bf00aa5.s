/* _ZNK13CameraManager9getLookAtEv
 * CameraManager::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12521
 * Address: 0x00502158  Size: 0x48
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager; source candidate from embedded path
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Alias symbol indices: 12521
 * Status: analysis listing
 */

00502158 <_ZNK13CameraManager9getLookAtEv>:
  502158:	e92d4010 	push	{r4, lr}
  50215c:	e591301c 	ldr	r3, [r1, #28]
  502160:	e1a04000 	mov	r4, r0
  502164:	e3530000 	cmp	r3, #0	; 0x0
  502168:	0a000005 	beq	502184 <_ZNK13CameraManager9getLookAtEv+0x2c>
  50216c:	e1a01003 	mov	r1, r3
  502170:	e5933000 	ldr	r3, [r3]
  502174:	e1a0e00f 	mov	lr, pc
  502178:	e593f00c 	ldr	pc, [r3, #12]
  50217c:	e1a00004 	mov	r0, r4
  502180:	e8bd8010 	pop	{r4, pc}
  502184:	eddf7a04 	flds	s15, [pc, #16]
  502188:	edc07a02 	fsts	s15, [r0, #8]
  50218c:	edc07a00 	fsts	s15, [r0]
  502190:	edc07a01 	fsts	s15, [r0, #4]
  502194:	e1a00004 	mov	r0, r4
  502198:	e8bd8010 	pop	{r4, pc}
  50219c:	00000000 	.word	0x00000000
