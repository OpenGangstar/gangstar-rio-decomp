/* _ZN12BufferStreamC1EiiPv
 * BufferStream::BufferStream(int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 29988
 * Address: 0x005325b4  Size: 0x6c
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream; source candidate from embedded path
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Alias symbol indices: 29988
 * Status: analysis listing
 */

005325b4 <_ZN12BufferStreamC1EiiPv>:
  5325b4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  5325b8:	e59f5058 	ldr	r5, [pc, #88]	; 532618 <_ZN12BufferStreamC1EiiPv+0x64>
  5325bc:	e1a04000 	mov	r4, r0
  5325c0:	e1a08001 	mov	r8, r1
  5325c4:	e1a07002 	mov	r7, r2
  5325c8:	e1a06003 	mov	r6, r3
  5325cc:	eb000f66 	bl	53636c <_ZN6StreamC2Ev>
  5325d0:	e59fe044 	ldr	lr, [pc, #68]	; 53261c <_ZN12BufferStreamC1EiiPv+0x68>
  5325d4:	e08f5005 	add	r5, pc, r5
  5325d8:	e3a0c000 	mov	ip, #0	; 0x0
  5325dc:	e1a03006 	mov	r3, r6
  5325e0:	e1a00004 	mov	r0, r4
  5325e4:	e795e00e 	ldr	lr, [r5, lr]
  5325e8:	e1a01008 	mov	r1, r8
  5325ec:	e1a02007 	mov	r2, r7
  5325f0:	e584c418 	str	ip, [r4, #1048]
  5325f4:	e28ee008 	add	lr, lr, #8	; 0x8
  5325f8:	e3a06001 	mov	r6, #1	; 0x1
  5325fc:	e584e000 	str	lr, [r4]
  532600:	e5c4641c 	strb	r6, [r4, #1052]
  532604:	e584c40c 	str	ip, [r4, #1036]
  532608:	e584c414 	str	ip, [r4, #1044]
  53260c:	eb00002a 	bl	5326bc <_ZN12BufferStream4OpenEiiPv>
  532610:	e1a00004 	mov	r0, r4
  532614:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  532618:	00952ed0 	.word	0x00952ed0
  53261c:	00001858 	.word	0x00001858
