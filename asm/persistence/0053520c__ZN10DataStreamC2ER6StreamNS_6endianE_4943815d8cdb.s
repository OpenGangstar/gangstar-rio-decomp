/* _ZN10DataStreamC2ER6StreamNS_6endianE
 * DataStream::DataStream(Stream&, DataStream::endian)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 23350
 * Address: 0x0053520c  Size: 0x60
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 23350
 * Status: analysis listing
 */

0053520c <_ZN10DataStreamC2ER6StreamNS_6endianE>:
  53520c:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  535210:	e59f404c 	ldr	r4, [pc, #76]	; 535264 <_ZN10DataStreamC2ER6StreamNS_6endianE+0x58>
  535214:	e24dd00c 	sub	sp, sp, #12	; 0xc
  535218:	e1a06000 	mov	r6, r0
  53521c:	e1a05001 	mov	r5, r1
  535220:	e1a07002 	mov	r7, r2
  535224:	eb000450 	bl	53636c <_ZN6StreamC2Ev>
  535228:	e59f3038 	ldr	r3, [pc, #56]	; 535268 <_ZN10DataStreamC2ER6StreamNS_6endianE+0x5c>
  53522c:	e08f4004 	add	r4, pc, r4
  535230:	e5865008 	str	r5, [r6, #8]
  535234:	e3570001 	cmp	r7, #1	; 0x1
  535238:	13a02000 	movne	r2, #0	; 0x0
  53523c:	03a02001 	moveq	r2, #1	; 0x1
  535240:	e1a00006 	mov	r0, r6
  535244:	e7943003 	ldr	r3, [r4, r3]
  535248:	e2833008 	add	r3, r3, #8	; 0x8
  53524c:	e5863000 	str	r3, [r6]
  535250:	e5d53004 	ldrb	r3, [r5, #4]
  535254:	e5c6200c 	strb	r2, [r6, #12]
  535258:	e5c63004 	strb	r3, [r6, #4]
  53525c:	e28dd00c 	add	sp, sp, #12	; 0xc
  535260:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  535264:	00950278 	.word	0x00950278
  535268:	0000299c 	.word	0x0000299c
