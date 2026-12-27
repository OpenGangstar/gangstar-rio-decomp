/* _ZN11CByteStream10GetStringCEi
 * CByteStream::GetStringC(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16697
 * Address: 0x00534fe0  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 16697
 * Status: analysis listing
 */

00534fe0 <_ZN11CByteStream10GetStringCEi>:
  534fe0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  534fe4:	e59f6090 	ldr	r6, [pc, #144]	; 53507c <_ZN11CByteStream10GetStringCEi+0x9c>
  534fe8:	e24dd00c 	sub	sp, sp, #12	; 0xc
  534fec:	e1a05000 	mov	r5, r0
  534ff0:	e08f6006 	add	r6, pc, r6
  534ff4:	e1a04001 	mov	r4, r1
  534ff8:	e5963000 	ldr	r3, [r6]
  534ffc:	e3130001 	tst	r3, #1	; 0x1
  535000:	0a00000b 	beq	535034 <_ZN11CByteStream10GetStringCEi+0x54>
  535004:	e3540000 	cmp	r4, #0	; 0x0
  535008:	ba000005 	blt	535024 <_ZN11CByteStream10GetStringCEi+0x44>
  53500c:	e595001c 	ldr	r0, [r5, #28]
  535010:	e5953020 	ldr	r3, [r5, #32]
  535014:	e0603003 	rsb	r3, r0, r3
  535018:	e1540143 	cmp	r4, r3, asr #2
  53501c:	30800104 	addcc	r0, r0, r4, lsl #2
  535020:	3a000001 	bcc	53502c <_ZN11CByteStream10GetStringCEi+0x4c>
  535024:	e59f0054 	ldr	r0, [pc, #84]	; 535080 <_ZN11CByteStream10GetStringCEi+0xa0>
  535028:	e08f0000 	add	r0, pc, r0
  53502c:	e28dd00c 	add	sp, sp, #12	; 0xc
  535030:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  535034:	e1a00006 	mov	r0, r6
  535038:	ebf8ef9e 	bl	370eb8 <__cxa_guard_acquire@plt>
  53503c:	e3500000 	cmp	r0, #0	; 0x0
  535040:	0affffef 	beq	535004 <_ZN11CByteStream10GetStringCEi+0x24>
  535044:	e59f7038 	ldr	r7, [pc, #56]	; 535084 <_ZN11CByteStream10GetStringCEi+0xa4>
  535048:	e28d1004 	add	r1, sp, #4	; 0x4
  53504c:	e08f7007 	add	r7, pc, r7
  535050:	e1a00007 	mov	r0, r7
  535054:	eb006573 	bl	54e628 <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x28c>
  535058:	e1a00006 	mov	r0, r6
  53505c:	ebf8f043 	bl	371170 <__cxa_guard_release@plt>
  535060:	e59f3020 	ldr	r3, [pc, #32]	; 535088 <_ZN11CByteStream10GetStringCEi+0xa8>
  535064:	e1a00007 	mov	r0, r7
  535068:	e79f1003 	ldr	r1, [pc, r3]
  53506c:	e59f3018 	ldr	r3, [pc, #24]	; 53508c <_ZN11CByteStream10GetStringCEi+0xac>
  535070:	e79f2003 	ldr	r2, [pc, r3]
  535074:	ebf8ee69 	bl	370a20 <__aeabi_atexit@plt>
  535078:	eaffffe1 	b	535004 <_ZN11CByteStream10GetStringCEi+0x24>
  53507c:	00afaf7c 	.word	0x00afaf7c
  535080:	00afaf50 	.word	0x00afaf50
  535084:	00afaf2c 	.word	0x00afaf2c
  535088:	00950fe4 	.word	0x00950fe4
  53508c:	00951c6c 	.word	0x00951c6c
