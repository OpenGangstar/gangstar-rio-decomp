/* _ZN11FileManager7_UnloadEPv
 * FileManager::_Unload(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18981
 * Address: 0x0038ffa0  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 18981
 * Status: analysis listing
 */

0038ffa0 <_ZN11FileManager7_UnloadEPv>:
  38ffa0:	e3510000 	cmp	r1, #0	; 0x0
  38ffa4:	e92d4070 	push	{r4, r5, r6, lr}
  38ffa8:	08bd8070 	popeq	{r4, r5, r6, pc}
  38ffac:	e5903000 	ldr	r3, [r0]
  38ffb0:	e593c000 	ldr	ip, [r3]
  38ffb4:	e35c0000 	cmp	ip, #0	; 0x0
  38ffb8:	d8bd8070 	pople	{r4, r5, r6, pc}
  38ffbc:	e5904008 	ldr	r4, [r0, #8]
  38ffc0:	e5940004 	ldr	r0, [r4, #4]
  38ffc4:	e1500001 	cmp	r0, r1
  38ffc8:	13a03000 	movne	r3, #0	; 0x0
  38ffcc:	1a000003 	bne	38ffe0 <_ZN11FileManager7_UnloadEPv+0x40>
  38ffd0:	ea000009 	b	38fffc <_ZN11FileManager7_UnloadEPv+0x5c>
  38ffd4:	e5920004 	ldr	r0, [r2, #4]
  38ffd8:	e1500001 	cmp	r0, r1
  38ffdc:	0a000004 	beq	38fff4 <_ZN11FileManager7_UnloadEPv+0x54>
  38ffe0:	e2833001 	add	r3, r3, #1	; 0x1
  38ffe4:	e153000c 	cmp	r3, ip
  38ffe8:	e0842203 	add	r2, r4, r3, lsl #4
  38ffec:	1afffff8 	bne	38ffd4 <_ZN11FileManager7_UnloadEPv+0x34>
  38fff0:	e8bd8070 	pop	{r4, r5, r6, pc}
  38fff4:	e1a00001 	mov	r0, r1
  38fff8:	e1a04002 	mov	r4, r2
  38fffc:	e5945000 	ldr	r5, [r4]
  390000:	e2455001 	sub	r5, r5, #1	; 0x1
  390004:	e5845000 	str	r5, [r4]
  390008:	e3550000 	cmp	r5, #0	; 0x0
  39000c:	18bd8070 	popne	{r4, r5, r6, pc}
  390010:	eb069832 	bl	5360e0 <_ZN10FileStream6UnloadEPv>
  390014:	e5845004 	str	r5, [r4, #4]
  390018:	e8bd8070 	pop	{r4, r5, r6, pc}
