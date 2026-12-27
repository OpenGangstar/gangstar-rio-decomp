/* _ZN11Application7loadXMLEPKcRi
 * Application::loadXML(char const*, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20887
 * Address: 0x0039fd38  Size: 0xcc
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 20887
 * Status: analysis listing
 */

0039fd38 <_ZN11Application7loadXMLEPKcRi>:
  39fd38:	e92d45f0 	push	{r4, r5, r6, r7, r8, sl, lr}
  39fd3c:	e59f40b4 	ldr	r4, [pc, #180]	; 39fdf8 <_ZN11Application7loadXMLEPKcRi+0xc0>
  39fd40:	e59f30b4 	ldr	r3, [pc, #180]	; 39fdfc <_ZN11Application7loadXMLEPKcRi+0xc4>
  39fd44:	e24dde43 	sub	sp, sp, #1072	; 0x430
  39fd48:	e08f4004 	add	r4, pc, r4
  39fd4c:	e24dd00c 	sub	sp, sp, #12	; 0xc
  39fd50:	e28d6018 	add	r6, sp, #24	; 0x18
  39fd54:	e28d8008 	add	r8, sp, #8	; 0x8
  39fd58:	e794a003 	ldr	sl, [r4, r3]
  39fd5c:	e2466004 	sub	r6, r6, #4	; 0x4
  39fd60:	e1a07002 	mov	r7, r2
  39fd64:	e2488004 	sub	r8, r8, #4	; 0x4
  39fd68:	e3a02001 	mov	r2, #1	; 0x1
  39fd6c:	e1a00006 	mov	r0, r6
  39fd70:	e59a3000 	ldr	r3, [sl]
  39fd74:	e58d3434 	str	r3, [sp, #1076]
  39fd78:	eb06592e 	bl	536238 <_ZN9ResStreamC1EPKci>
  39fd7c:	e3a02000 	mov	r2, #0	; 0x0
  39fd80:	e1a01006 	mov	r1, r6
  39fd84:	e1a00008 	mov	r0, r8
  39fd88:	eb065537 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  39fd8c:	e1a00008 	mov	r0, r8
  39fd90:	eb065594 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  39fd94:	e5870000 	str	r0, [r7]
  39fd98:	ebffb230 	bl	38c660 <_Znaj>
  39fd9c:	e5972000 	ldr	r2, [r7]
  39fda0:	e1a05000 	mov	r5, r0
  39fda4:	e1a00008 	mov	r0, r8
  39fda8:	e1a01005 	mov	r1, r5
  39fdac:	eb065546 	bl	5352cc <_ZN10DataStream4ReadEPvi>
  39fdb0:	e59f3048 	ldr	r3, [pc, #72]	; 39fe00 <_ZN11Application7loadXMLEPKcRi+0xc8>
  39fdb4:	e5972000 	ldr	r2, [r7]
  39fdb8:	e3a01000 	mov	r1, #0	; 0x0
  39fdbc:	e1a00006 	mov	r0, r6
  39fdc0:	e7943003 	ldr	r3, [r4, r3]
  39fdc4:	e7c51002 	strb	r1, [r5, r2]
  39fdc8:	e2833008 	add	r3, r3, #8	; 0x8
  39fdcc:	e58d3004 	str	r3, [sp, #4]
  39fdd0:	eb06594b 	bl	536304 <_ZN9ResStreamD1Ev>
  39fdd4:	e59d2434 	ldr	r2, [sp, #1076]
  39fdd8:	e59a3000 	ldr	r3, [sl]
  39fddc:	e1a00005 	mov	r0, r5
  39fde0:	e1520003 	cmp	r2, r3
  39fde4:	1a000002 	bne	39fdf4 <_ZN11Application7loadXMLEPKcRi+0xbc>
  39fde8:	e28dd03c 	add	sp, sp, #60	; 0x3c
  39fdec:	e28ddb01 	add	sp, sp, #1024	; 0x400
  39fdf0:	e8bd85f0 	pop	{r4, r5, r6, r7, r8, sl, pc}
  39fdf4:	ebff430c 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  39fdf8:	00ae575c 	.word	0x00ae575c
  39fdfc:	00004038 	.word	0x00004038
  39fe00:	00003058 	.word	0x00003058
