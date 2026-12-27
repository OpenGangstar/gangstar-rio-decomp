/* _ZN11FileManager21_GetFirstIdFromPrefixEPKc
 * FileManager::_GetFirstIdFromPrefix(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7342
 * Address: 0x0038fee8  Size: 0x88
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 7342
 * Status: analysis listing
 */

0038fee8 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc>:
  38fee8:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
  38feec:	e5903000 	ldr	r3, [r0]
  38fef0:	e1a06001 	mov	r6, r1
  38fef4:	e5938000 	ldr	r8, [r3]
  38fef8:	e3580000 	cmp	r8, #0	; 0x0
  38fefc:	da000018 	ble	38ff64 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x7c>
  38ff00:	e1a00001 	mov	r0, r1
  38ff04:	e593a004 	ldr	sl, [r3, #4]
  38ff08:	ebff8195 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  38ff0c:	e3a04000 	mov	r4, #0	; 0x0
  38ff10:	e1a07000 	mov	r7, r0
  38ff14:	ea000005 	b	38ff30 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x48>
  38ff18:	ebff8173 	bl	3704ec <_ZN3glf11GlobalsBaseD1Ev-0x105c>
  38ff1c:	e3500000 	cmp	r0, #0	; 0x0
  38ff20:	0a00000d 	beq	38ff5c <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x74>
  38ff24:	e2844001 	add	r4, r4, #1	; 0x1
  38ff28:	e1540008 	cmp	r4, r8
  38ff2c:	0a00000c 	beq	38ff64 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x7c>
  38ff30:	e08a3184 	add	r3, sl, r4, lsl #3
  38ff34:	e1a01006 	mov	r1, r6
  38ff38:	e1a02007 	mov	r2, r7
  38ff3c:	e5935004 	ldr	r5, [r3, #4]
  38ff40:	e1a00005 	mov	r0, r5
  38ff44:	ebff8519 	bl	3713b0 <_ZN3glf11GlobalsBaseD1Ev-0x198>
  38ff48:	e1a01006 	mov	r1, r6
  38ff4c:	e1a02007 	mov	r2, r7
  38ff50:	e3500000 	cmp	r0, #0	; 0x0
  38ff54:	e1a00005 	mov	r0, r5
  38ff58:	1affffee 	bne	38ff18 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x30>
  38ff5c:	e1a00004 	mov	r0, r4
  38ff60:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
  38ff64:	e3e04000 	mvn	r4, #0	; 0x0
  38ff68:	e1a00004 	mov	r0, r4
  38ff6c:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
