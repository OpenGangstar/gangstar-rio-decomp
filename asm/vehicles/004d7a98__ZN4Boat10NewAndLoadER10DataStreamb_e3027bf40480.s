/* _ZN4Boat10NewAndLoadER10DataStreamb
 * Boat::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19513
 * Address: 0x004d7a98  Size: 0xc8
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat; source candidate from embedded path
 * Source file candidate: Boat.cpp
 * Section: .text
 * Alias symbol indices: 19513
 * Status: analysis listing
 */

004d7a98 <_ZN4Boat10NewAndLoadER10DataStreamb>:
  4d7a98:	e59f20b8 	ldr	r2, [pc, #184]	; 4d7b58 <_ZN4Boat10NewAndLoadER10DataStreamb+0xc0>
  4d7a9c:	e59f30b8 	ldr	r3, [pc, #184]	; 4d7b5c <_ZN4Boat10NewAndLoadER10DataStreamb+0xc4>
  4d7aa0:	e08f2002 	add	r2, pc, r2
  4d7aa4:	e92d4070 	push	{r4, r5, r6, lr}
  4d7aa8:	e7923003 	ldr	r3, [r2, r3]
  4d7aac:	e24ddf5e 	sub	sp, sp, #376	; 0x178
  4d7ab0:	e1a04000 	mov	r4, r0
  4d7ab4:	e1a06001 	mov	r6, r1
  4d7ab8:	e1a0000d 	mov	r0, sp
  4d7abc:	e1a01004 	mov	r1, r4
  4d7ac0:	e283300c 	add	r3, r3, #12	; 0xc
  4d7ac4:	e3a02000 	mov	r2, #0	; 0x0
  4d7ac8:	e58d3124 	str	r3, [sp, #292]
  4d7acc:	e58d20a4 	str	r2, [sp, #164]
  4d7ad0:	e1a0500d 	mov	r5, sp
  4d7ad4:	e58d3004 	str	r3, [sp, #4]
  4d7ad8:	e58d200c 	str	r2, [sp, #12]
  4d7adc:	e58d2010 	str	r2, [sp, #16]
  4d7ae0:	e58d2014 	str	r2, [sp, #20]
  4d7ae4:	e58d3028 	str	r3, [sp, #40]
  4d7ae8:	e58d3030 	str	r3, [sp, #48]
  4d7aec:	e58d3034 	str	r3, [sp, #52]
  4d7af0:	e58d209c 	str	r2, [sp, #156]
  4d7af4:	e58d20a0 	str	r2, [sp, #160]
  4d7af8:	e58d30d4 	str	r3, [sp, #212]
  4d7afc:	e58d3104 	str	r3, [sp, #260]
  4d7b00:	ebffde6a 	bl	4cf4b0 <_ZN7Structs7Vehicle4ReadER10DataStream>
  4d7b04:	e1a00004 	mov	r0, r4
  4d7b08:	eb017636 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4d7b0c:	e58d0168 	str	r0, [sp, #360]
  4d7b10:	e1a00004 	mov	r0, r4
  4d7b14:	eb01760e 	bl	535354 <_ZN10DataStream11ReadBooleanEv>
  4d7b18:	e5cd016c 	strb	r0, [sp, #364]
  4d7b1c:	e1a00004 	mov	r0, r4
  4d7b20:	eb017630 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4d7b24:	e58d0170 	str	r0, [sp, #368]
  4d7b28:	e1a00004 	mov	r0, r4
  4d7b2c:	eb01762d 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  4d7b30:	e1a01006 	mov	r1, r6
  4d7b34:	e58d0174 	str	r0, [sp, #372]
  4d7b38:	e1a0000d 	mov	r0, sp
  4d7b3c:	eb000007 	bl	4d7b60 <_ZN4Boat10NewAndLoadERKN7Structs4BoatEb>
  4d7b40:	e1a04000 	mov	r4, r0
  4d7b44:	e1a0000d 	mov	r0, sp
  4d7b48:	eb00f367 	bl	5148ec <_ZN7Structs7VehicleD2Ev>
  4d7b4c:	e1a00004 	mov	r0, r4
  4d7b50:	e28ddf5e 	add	sp, sp, #376	; 0x178
  4d7b54:	e8bd8070 	pop	{r4, r5, r6, pc}
  4d7b58:	009ada04 	.word	0x009ada04
  4d7b5c:	000041b8 	.word	0x000041b8
