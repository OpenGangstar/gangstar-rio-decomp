/* _ZN12StreamReader11writeStringEP11IStreamBasePKcy
 * StreamReader::writeString(IStreamBase*, char const*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15992
 * Address: 0x0038f3c0  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 15992
 * Status: analysis listing
 */

0038f3c0 <_ZN12StreamReader11writeStringEP11IStreamBasePKcy>:
  38f3c0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  38f3c4:	e24dd00c 	sub	sp, sp, #12	; 0xc
  38f3c8:	e28dc008 	add	ip, sp, #8	; 0x8
  38f3cc:	e1a04000 	mov	r4, r0
  38f3d0:	e1a05002 	mov	r5, r2
  38f3d4:	e1a06001 	mov	r6, r1
  38f3d8:	e52c2004 	str	r2, [ip, #-4]!
  38f3dc:	e1a07003 	mov	r7, r3
  38f3e0:	e1a0100c 	mov	r1, ip
  38f3e4:	e3a02004 	mov	r2, #4	; 0x4
  38f3e8:	e3a03000 	mov	r3, #0	; 0x0
  38f3ec:	e590c000 	ldr	ip, [r0]
  38f3f0:	e1a0e00f 	mov	lr, pc
  38f3f4:	e59cf018 	ldr	pc, [ip, #24]
  38f3f8:	e1a00004 	mov	r0, r4
  38f3fc:	e1a01006 	mov	r1, r6
  38f400:	e1a02005 	mov	r2, r5
  38f404:	e1a03007 	mov	r3, r7
  38f408:	e594c000 	ldr	ip, [r4]
  38f40c:	e1a0e00f 	mov	lr, pc
  38f410:	e59cf018 	ldr	pc, [ip, #24]
  38f414:	e3a00001 	mov	r0, #1	; 0x1
  38f418:	e28dd00c 	add	sp, sp, #12	; 0xc
  38f41c:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
