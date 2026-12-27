/* _ZN17GameObjectManager19GetMetatypeFromNameEPKc
 * GameObjectManager::GetMetatypeFromName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 306
 * Address: 0x005dbd08  Size: 0x98
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager; source candidate from embedded path
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Alias symbol indices: 306
 * Status: analysis listing
 */

005dbd08 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc>:
  5dbd08:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  5dbd0c:	e5908014 	ldr	r8, [r0, #20]
  5dbd10:	e5906010 	ldr	r6, [r0, #16]
  5dbd14:	e3063db7 	movw	r3, #28087	; 0x6db7
  5dbd18:	e34b36db 	movt	r3, #46811	; 0xb6db
  5dbd1c:	e1a09001 	mov	r9, r1
  5dbd20:	e0668008 	rsb	r8, r6, r8
  5dbd24:	e1a081c8 	asr	r8, r8, #3
  5dbd28:	e0080893 	mul	r8, r3, r8
  5dbd2c:	e3580000 	cmp	r8, #0	; 0x0
  5dbd30:	03e00000 	mvneq	r0, #0	; 0x0
  5dbd34:	08bd87f0 	popeq	{r4, r5, r6, r7, r8, r9, sl, pc}
  5dbd38:	e3a03000 	mov	r3, #0	; 0x0
  5dbd3c:	e3e0a000 	mvn	sl, #0	; 0x0
  5dbd40:	e1a04003 	mov	r4, r3
  5dbd44:	e1a07003 	mov	r7, r3
  5dbd48:	e1a02303 	lsl	r2, r3, #6
  5dbd4c:	e0423183 	sub	r3, r2, r3, lsl #3
  5dbd50:	e0862003 	add	r2, r6, r3
  5dbd54:	e5921010 	ldr	r1, [r2, #16]
  5dbd58:	e3710001 	cmn	r1, #1	; 0x1
  5dbd5c:	0a000009 	beq	5dbd88 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x80>
  5dbd60:	e5925004 	ldr	r5, [r2, #4]
  5dbd64:	e1a00009 	mov	r0, r9
  5dbd68:	e1550007 	cmp	r5, r7
  5dbd6c:	e1a02005 	mov	r2, r5
  5dbd70:	9a000004 	bls	5dbd88 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x80>
  5dbd74:	e7961003 	ldr	r1, [r6, r3]
  5dbd78:	ebf651db 	bl	3704ec <_ZN3glf11GlobalsBaseD1Ev-0x105c>
  5dbd7c:	e3500000 	cmp	r0, #0	; 0x0
  5dbd80:	01a0a004 	moveq	sl, r4
  5dbd84:	01a07005 	moveq	r7, r5
  5dbd88:	e2844001 	add	r4, r4, #1	; 0x1
  5dbd8c:	e1540008 	cmp	r4, r8
  5dbd90:	e1a03004 	mov	r3, r4
  5dbd94:	1affffeb 	bne	5dbd48 <_ZN17GameObjectManager19GetMetatypeFromNameEPKc+0x40>
  5dbd98:	e1a0000a 	mov	r0, sl
  5dbd9c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
