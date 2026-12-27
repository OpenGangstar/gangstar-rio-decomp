/* _Z9cloudCompPN6glitch7collada14CMeshSceneNodeES2_
 * cloudComp(glitch::collada::CMeshSceneNode*, glitch::collada::CMeshSceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2727
 * Address: 0x0046efe4  Size: 0x80
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:cloudComp
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 2727
 * Status: analysis listing
 */

0046efe4 <_Z9cloudCompPN6glitch7collada14CMeshSceneNodeES2_>:
  46efe4:	e1a03000 	mov	r3, r0
  46efe8:	e3a02000 	mov	r2, #0	; 0x0
  46efec:	e92d4010 	push	{r4, lr}
  46eff0:	e1a04001 	mov	r4, r1
  46eff4:	e24dd008 	sub	sp, sp, #8	; 0x8
  46eff8:	e1a01000 	mov	r1, r0
  46effc:	e5933000 	ldr	r3, [r3]
  46f000:	e28d0004 	add	r0, sp, #4	; 0x4
  46f004:	e1a0e00f 	mov	lr, pc
  46f008:	e593f08c 	ldr	pc, [r3, #140]
  46f00c:	e5943000 	ldr	r3, [r4]
  46f010:	e1a01004 	mov	r1, r4
  46f014:	e1a0000d 	mov	r0, sp
  46f018:	e3a02000 	mov	r2, #0	; 0x0
  46f01c:	e1a0e00f 	mov	lr, pc
  46f020:	e593f08c 	ldr	pc, [r3, #140]
  46f024:	e59d3000 	ldr	r3, [sp]
  46f028:	e59d0004 	ldr	r0, [sp, #4]
  46f02c:	e1500003 	cmp	r0, r3
  46f030:	23a04000 	movcs	r4, #0	; 0x0
  46f034:	33a04001 	movcc	r4, #1	; 0x1
  46f038:	e3530000 	cmp	r3, #0	; 0x0
  46f03c:	0a000002 	beq	46f04c <_Z9cloudCompPN6glitch7collada14CMeshSceneNodeES2_+0x68>
  46f040:	e1a00003 	mov	r0, r3
  46f044:	ebfebf36 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46f048:	e59d0004 	ldr	r0, [sp, #4]
  46f04c:	e3500000 	cmp	r0, #0	; 0x0
  46f050:	0a000000 	beq	46f058 <_Z9cloudCompPN6glitch7collada14CMeshSceneNodeES2_+0x74>
  46f054:	ebfebf32 	bl	41ed24 <_ZN6glitch5video21intrusive_ptr_releaseEPKNS0_9CMaterialE>
  46f058:	e1a00004 	mov	r0, r4
  46f05c:	e28dd008 	add	sp, sp, #8	; 0x8
  46f060:	e8bd8010 	pop	{r4, pc}
