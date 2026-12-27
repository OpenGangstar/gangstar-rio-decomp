/* _ZN11FileManager6_GetIdEPKc
 * FileManager::_GetId(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 10294
 * Address: 0x0038fe58  Size: 0x74
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 10294
 * Status: analysis listing
 */

0038fe58 <_ZN11FileManager6_GetIdEPKc>:
  38fe58:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38fe5c:	e5903000 	ldr	r3, [r0]
  38fe60:	e1a06001 	mov	r6, r1
  38fe64:	e5937000 	ldr	r7, [r3]
  38fe68:	e3570000 	cmp	r7, #0	; 0x0
  38fe6c:	da000013 	ble	38fec0 <_ZN11FileManager6_GetIdEPKc+0x68>
  38fe70:	e5938004 	ldr	r8, [r3, #4]
  38fe74:	e3a04000 	mov	r4, #0	; 0x0
  38fe78:	ea000005 	b	38fe94 <_ZN11FileManager6_GetIdEPKc+0x3c>
  38fe7c:	ebff83e3 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  38fe80:	e3500000 	cmp	r0, #0	; 0x0
  38fe84:	0a00000b 	beq	38feb8 <_ZN11FileManager6_GetIdEPKc+0x60>
  38fe88:	e2844001 	add	r4, r4, #1	; 0x1
  38fe8c:	e1540007 	cmp	r4, r7
  38fe90:	0a00000a 	beq	38fec0 <_ZN11FileManager6_GetIdEPKc+0x68>
  38fe94:	e0883184 	add	r3, r8, r4, lsl #3
  38fe98:	e1a01006 	mov	r1, r6
  38fe9c:	e5935004 	ldr	r5, [r3, #4]
  38fea0:	e1a00005 	mov	r0, r5
  38fea4:	ebff82e3 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  38fea8:	e1a01006 	mov	r1, r6
  38feac:	e3500000 	cmp	r0, #0	; 0x0
  38feb0:	e1a00005 	mov	r0, r5
  38feb4:	1afffff0 	bne	38fe7c <_ZN11FileManager6_GetIdEPKc+0x24>
  38feb8:	e1a00004 	mov	r0, r4
  38febc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  38fec0:	e3e04000 	mvn	r4, #0	; 0x0
  38fec4:	e1a00004 	mov	r0, r4
  38fec8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
