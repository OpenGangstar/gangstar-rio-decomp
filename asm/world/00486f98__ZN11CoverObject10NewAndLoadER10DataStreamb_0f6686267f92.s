/* _ZN11CoverObject10NewAndLoadER10DataStreamb
 * CoverObject::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 32248
 * Address: 0x00486f98  Size: 0x7c
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject; source candidate from embedded path
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Alias symbol indices: 32248
 * Status: analysis listing
 */

00486f98 <_ZN11CoverObject10NewAndLoadER10DataStreamb>:
  486f98:	e59f206c 	ldr	r2, [pc, #108]	; 48700c <_ZN11CoverObject10NewAndLoadER10DataStreamb+0x74>
  486f9c:	e59f306c 	ldr	r3, [pc, #108]	; 487010 <_ZN11CoverObject10NewAndLoadER10DataStreamb+0x78>
  486fa0:	e08f2002 	add	r2, pc, r2
  486fa4:	e92d4030 	push	{r4, r5, lr}
  486fa8:	e24dd06c 	sub	sp, sp, #108	; 0x6c
  486fac:	e28d4004 	add	r4, sp, #4	; 0x4
  486fb0:	e7923003 	ldr	r3, [r2, r3]
  486fb4:	e1a05001 	mov	r5, r1
  486fb8:	e1a01000 	mov	r1, r0
  486fbc:	e1a00004 	mov	r0, r4
  486fc0:	e283300c 	add	r3, r3, #12	; 0xc
  486fc4:	e3a02000 	mov	r2, #0	; 0x0
  486fc8:	e58d3038 	str	r3, [sp, #56]
  486fcc:	e58d2018 	str	r2, [sp, #24]
  486fd0:	e58d3008 	str	r3, [sp, #8]
  486fd4:	e58d2010 	str	r2, [sp, #16]
  486fd8:	e58d2014 	str	r2, [sp, #20]
  486fdc:	e58d302c 	str	r3, [sp, #44]
  486fe0:	e58d3034 	str	r3, [sp, #52]
  486fe4:	ebfe62d4 	bl	41fb3c <_ZN7Structs15GameObjectBasic4ReadER10DataStream>
  486fe8:	e1a01005 	mov	r1, r5
  486fec:	e1a00004 	mov	r0, r4
  486ff0:	eb000007 	bl	487014 <_ZN11CoverObject10NewAndLoadERKN7Structs11CoverObjectEb>
  486ff4:	e1a05000 	mov	r5, r0
  486ff8:	e1a00004 	mov	r0, r4
  486ffc:	eb002818 	bl	491064 <_ZN7Structs15GameObjectBasicD2Ev>
  487000:	e1a00005 	mov	r0, r5
  487004:	e28dd06c 	add	sp, sp, #108	; 0x6c
  487008:	e8bd8030 	pop	{r4, r5, pc}
  48700c:	009fe504 	.word	0x009fe504
  487010:	000041b8 	.word	0x000041b8
