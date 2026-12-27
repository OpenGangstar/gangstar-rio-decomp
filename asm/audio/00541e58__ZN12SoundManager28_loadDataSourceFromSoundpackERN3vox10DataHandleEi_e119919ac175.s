/* _ZN12SoundManager28_loadDataSourceFromSoundpackERN3vox10DataHandleEi
 * SoundManager::_loadDataSourceFromSoundpack(vox::DataHandle&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15321
 * Address: 0x00541e58  Size: 0xa8
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source candidate from embedded path
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Alias symbol indices: 15321
 * Status: analysis listing
 */

00541e58 <_ZN12SoundManager28_loadDataSourceFromSoundpackERN3vox10DataHandleEi>:
  541e58:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  541e5c:	e24dd054 	sub	sp, sp, #84	; 0x54
  541e60:	e1a05002 	mov	r5, r2
  541e64:	e1a04000 	mov	r4, r0
  541e68:	e1a06001 	mov	r6, r1
  541e6c:	e2800004 	add	r0, r0, #4	; 0x4
  541e70:	e1a01002 	mov	r1, r2
  541e74:	e28d3040 	add	r3, sp, #64	; 0x40
  541e78:	e28d2044 	add	r2, sp, #68	; 0x44
  541e7c:	e28dc04c 	add	ip, sp, #76	; 0x4c
  541e80:	e58dc000 	str	ip, [sp]
  541e84:	e28dc048 	add	ip, sp, #72	; 0x48
  541e88:	e58dc004 	str	ip, [sp, #4]
  541e8c:	e28dc03c 	add	ip, sp, #60	; 0x3c
  541e90:	e58dc008 	str	ip, [sp, #8]
  541e94:	eb1006db 	bl	943a08 <_ZNK3vox15VoxSoundPackXML17GetDataSourceInfoEiRPKcRNS_11FormatTypesERiS6_RNS_21VoxSourceLoadingFlagsE>
  541e98:	e3500000 	cmp	r0, #0	; 0x0
  541e9c:	0a000015 	beq	541ef8 <_ZN12SoundManager28_loadDataSourceFromSoundpackERN3vox10DataHandleEi+0xa0>
  541ea0:	e59dc04c 	ldr	ip, [sp, #76]
  541ea4:	e28d7010 	add	r7, sp, #16	; 0x10
  541ea8:	e59d303c 	ldr	r3, [sp, #60]
  541eac:	e1a00007 	mov	r0, r7
  541eb0:	e59d2040 	ldr	r2, [sp, #64]
  541eb4:	e59d1044 	ldr	r1, [sp, #68]
  541eb8:	e58dc000 	str	ip, [sp]
  541ebc:	eb0f7334 	bl	91eb94 <_ZN3vox8VoxUtils24LoadDataSourceFromFileExEPKciNS_21VoxSourceLoadingFlagsEi>
  541ec0:	e1a01007 	mov	r1, r7
  541ec4:	e1a00006 	mov	r0, r6
  541ec8:	eb0f59ca 	bl	9185f8 <_ZN3vox10DataHandleaSERKS0_>
  541ecc:	e1a00007 	mov	r0, r7
  541ed0:	eb0f5965 	bl	91846c <_ZN3vox10DataHandleD1Ev>
  541ed4:	e59400cc 	ldr	r0, [r4, #204]
  541ed8:	e1a01006 	mov	r1, r6
  541edc:	e59d2048 	ldr	r2, [sp, #72]
  541ee0:	eb0f3be0 	bl	910e68 <_ZN3vox9VoxEngine17SetPriorityBankIdERNS_10DataHandleEi>
  541ee4:	e59400cc 	ldr	r0, [r4, #204]
  541ee8:	e1a01006 	mov	r1, r6
  541eec:	e1a02005 	mov	r2, r5
  541ef0:	eb0f3be3 	bl	910e84 <_ZN3vox9VoxEngine6SetUidERNS_10DataHandleEi>
  541ef4:	e3a00001 	mov	r0, #1	; 0x1
  541ef8:	e28dd054 	add	sp, sp, #84	; 0x54
  541efc:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
