/* _ZN11CByteStream10GetStringWEi
 * CByteStream::GetStringW(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 8018
 * Address: 0x0053515c  Size: 0xb0
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CByteStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 8018
 * Status: analysis listing
 */

0053515c <_ZN11CByteStream10GetStringWEi>:
  53515c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  535160:	e59f6090 	ldr	r6, [pc, #144]	; 5351f8 <_ZN11CByteStream10GetStringWEi+0x9c>
  535164:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535168:	e1a05000 	mov	r5, r0
  53516c:	e08f6006 	add	r6, pc, r6
  535170:	e1a04001 	mov	r4, r1
  535174:	e5963000 	ldr	r3, [r6]
  535178:	e3130001 	tst	r3, #1	; 0x1
  53517c:	0a00000b 	beq	5351b0 <_ZN11CByteStream10GetStringWEi+0x54>
  535180:	e3540000 	cmp	r4, #0	; 0x0
  535184:	ba000005 	blt	5351a0 <_ZN11CByteStream10GetStringWEi+0x44>
  535188:	e5950028 	ldr	r0, [r5, #40]
  53518c:	e595302c 	ldr	r3, [r5, #44]
  535190:	e0603003 	rsb	r3, r0, r3
  535194:	e1540143 	cmp	r4, r3, asr #2
  535198:	30800104 	addcc	r0, r0, r4, lsl #2
  53519c:	3a000001 	bcc	5351a8 <_ZN11CByteStream10GetStringWEi+0x4c>
  5351a0:	e59f0054 	ldr	r0, [pc, #84]	; 5351fc <_ZN11CByteStream10GetStringWEi+0xa0>
  5351a4:	e08f0000 	add	r0, pc, r0
  5351a8:	e28dd00c 	add	sp, sp, #12	; 0xc
  5351ac:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  5351b0:	e1a00006 	mov	r0, r6
  5351b4:	ebf8ef3f 	bl	370eb8 <__cxa_guard_acquire@plt>
  5351b8:	e3500000 	cmp	r0, #0	; 0x0
  5351bc:	0affffef 	beq	535180 <_ZN11CByteStream10GetStringWEi+0x24>
  5351c0:	e59f7038 	ldr	r7, [pc, #56]	; 535200 <_ZN11CByteStream10GetStringWEi+0xa4>
  5351c4:	e28d1004 	add	r1, sp, #4	; 0x4
  5351c8:	e08f7007 	add	r7, pc, r7
  5351cc:	e1a00007 	mov	r0, r7
  5351d0:	eb00651d 	bl	54e64c <_ZNSt6vectorIP12DebugProfile13GameAllocatorIS1_EED1Ev+0x2b0>
  5351d4:	e1a00006 	mov	r0, r6
  5351d8:	ebf8efe4 	bl	371170 <__cxa_guard_release@plt>
  5351dc:	e59f3020 	ldr	r3, [pc, #32]	; 535204 <_ZN11CByteStream10GetStringWEi+0xa8>
  5351e0:	e1a00007 	mov	r0, r7
  5351e4:	e79f1003 	ldr	r1, [pc, r3]
  5351e8:	e59f3018 	ldr	r3, [pc, #24]	; 535208 <_ZN11CByteStream10GetStringWEi+0xac>
  5351ec:	e79f2003 	ldr	r2, [pc, r3]
  5351f0:	ebf8ee0a 	bl	370a20 <__aeabi_atexit@plt>
  5351f4:	eaffffe1 	b	535180 <_ZN11CByteStream10GetStringWEi+0x24>
  5351f8:	00afae04 	.word	0x00afae04
  5351fc:	00afadd0 	.word	0x00afadd0
  535200:	00afadac 	.word	0x00afadac
  535204:	009509c8 	.word	0x009509c8
  535208:	00951af0 	.word	0x00951af0
