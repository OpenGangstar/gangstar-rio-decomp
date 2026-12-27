/* _ZN11FileManager17_GetIdFromDvdNameEPKc
 * FileManager::_GetIdFromDvdName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34753
 * Address: 0x003902a8  Size: 0x58
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 34753
 * Status: analysis listing
 */

003902a8 <_ZN11FileManager17_GetIdFromDvdNameEPKc>:
  3902a8:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  3902ac:	e5903000 	ldr	r3, [r0]
  3902b0:	e1a06001 	mov	r6, r1
  3902b4:	e5935000 	ldr	r5, [r3]
  3902b8:	e3550000 	cmp	r5, #0	; 0x0
  3902bc:	da00000c 	ble	3902f4 <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x4c>
  3902c0:	e5937004 	ldr	r7, [r3, #4]
  3902c4:	e3a04000 	mov	r4, #0	; 0x0
  3902c8:	ea000002 	b	3902d8 <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x30>
  3902cc:	e2844001 	add	r4, r4, #1	; 0x1
  3902d0:	e1540005 	cmp	r4, r5
  3902d4:	0a000006 	beq	3902f4 <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x4c>
  3902d8:	e7970184 	ldr	r0, [r7, r4, lsl #3]
  3902dc:	e1a01006 	mov	r1, r6
  3902e0:	ebff82ca 	bl	370e10 <_ZN3glf11GlobalsBaseD1Ev-0x738>
  3902e4:	e3500000 	cmp	r0, #0	; 0x0
  3902e8:	1afffff7 	bne	3902cc <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x24>
  3902ec:	e1a00004 	mov	r0, r4
  3902f0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  3902f4:	e3e04000 	mvn	r4, #0	; 0x0
  3902f8:	e1a00004 	mov	r0, r4
  3902fc:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
