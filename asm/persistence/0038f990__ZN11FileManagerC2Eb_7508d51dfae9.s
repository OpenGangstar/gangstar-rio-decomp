/* _ZN11FileManagerC2Eb
 * FileManager::FileManager(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 7650
 * Address: 0x0038f990  Size: 0x228
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 7650
 * Status: analysis listing
 */

0038f990 <_ZN11FileManagerC2Eb>:
  38f990:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  38f994:	e59f6200 	ldr	r6, [pc, #512]	; 38fb9c <_ZN11FileManagerC2Eb+0x20c>
  38f998:	e59f2200 	ldr	r2, [pc, #512]	; 38fba0 <_ZN11FileManagerC2Eb+0x210>
  38f99c:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  38f9a0:	e08f6006 	add	r6, pc, r6
  38f9a4:	e24dd004 	sub	sp, sp, #4	; 0x4
  38f9a8:	e1a05000 	mov	r5, r0
  38f9ac:	e59f01f0 	ldr	r0, [pc, #496]	; 38fba4 <_ZN11FileManagerC2Eb+0x214>
  38f9b0:	e7963002 	ldr	r3, [r6, r2]
  38f9b4:	e28da020 	add	sl, sp, #32	; 0x20
  38f9b8:	e58d2004 	str	r2, [sp, #4]
  38f9bc:	e24a1008 	sub	r1, sl, #8	; 0x8
  38f9c0:	e3a0b000 	mov	fp, #0	; 0x0
  38f9c4:	e08f0000 	add	r0, pc, r0
  38f9c8:	e5933000 	ldr	r3, [r3]
  38f9cc:	e24aa004 	sub	sl, sl, #4	; 0x4
  38f9d0:	e585b000 	str	fp, [r5]
  38f9d4:	e28d4010 	add	r4, sp, #16	; 0x10
  38f9d8:	e59f81c8 	ldr	r8, [pc, #456]	; 38fba8 <_ZN11FileManagerC2Eb+0x218>
  38f9dc:	e2444008 	sub	r4, r4, #8	; 0x8
  38f9e0:	e58d343c 	str	r3, [sp, #1084]
  38f9e4:	eb069985 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  38f9e8:	e3a01001 	mov	r1, #1	; 0x1
  38f9ec:	e59d2018 	ldr	r2, [sp, #24]
  38f9f0:	e08f8008 	add	r8, pc, r8
  38f9f4:	e1a03000 	mov	r3, r0
  38f9f8:	e1a09000 	mov	r9, r0
  38f9fc:	e1a0000a 	mov	r0, sl
  38fa00:	eb068aeb 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  38fa04:	e1a0100a 	mov	r1, sl
  38fa08:	e3a02001 	mov	r2, #1	; 0x1
  38fa0c:	e1a00004 	mov	r0, r4
  38fa10:	eb069615 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  38fa14:	e1a01008 	mov	r1, r8
  38fa18:	e3a02059 	mov	r2, #89	; 0x59
  38fa1c:	e3a03001 	mov	r3, #1	; 0x1
  38fa20:	e3a00008 	mov	r0, #8	; 0x8
  38fa24:	ebfff220 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38fa28:	e1a07000 	mov	r7, r0
  38fa2c:	e5850000 	str	r0, [r5]
  38fa30:	e1a00004 	mov	r0, r4
  38fa34:	eb06966b 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  38fa38:	e3a0205b 	mov	r2, #91	; 0x5b
  38fa3c:	e3a03002 	mov	r3, #2	; 0x2
  38fa40:	e1a01008 	mov	r1, r8
  38fa44:	e5870000 	str	r0, [r7]
  38fa48:	e5950000 	ldr	r0, [r5]
  38fa4c:	e5907000 	ldr	r7, [r0]
  38fa50:	e2870001 	add	r0, r7, #1	; 0x1
  38fa54:	e1a00180 	lsl	r0, r0, #3
  38fa58:	ebfff213 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38fa5c:	e157000b 	cmp	r7, fp
  38fa60:	e3a03008 	mov	r3, #8	; 0x8
  38fa64:	e0802003 	add	r2, r0, r3
  38fa68:	e8800088 	stm	r0, {r3, r7}
  38fa6c:	0a000008 	beq	38fa94 <_ZN11FileManagerC2Eb+0x104>
  38fa70:	e59f3134 	ldr	r3, [pc, #308]	; 38fbac <_ZN11FileManagerC2Eb+0x21c>
  38fa74:	e7963003 	ldr	r3, [r6, r3]
  38fa78:	e283300c 	add	r3, r3, #12	; 0xc
  38fa7c:	e28bb001 	add	fp, fp, #1	; 0x1
  38fa80:	e5803008 	str	r3, [r0, #8]
  38fa84:	e157000b 	cmp	r7, fp
  38fa88:	e580300c 	str	r3, [r0, #12]
  38fa8c:	e2800008 	add	r0, r0, #8	; 0x8
  38fa90:	1afffff9 	bne	38fa7c <_ZN11FileManagerC2Eb+0xec>
  38fa94:	e5953000 	ldr	r3, [r5]
  38fa98:	e5832004 	str	r2, [r3, #4]
  38fa9c:	e5953000 	ldr	r3, [r5]
  38faa0:	e5932000 	ldr	r2, [r3]
  38faa4:	e3520000 	cmp	r2, #0	; 0x0
  38faa8:	da00000d 	ble	38fae4 <_ZN11FileManagerC2Eb+0x154>
  38faac:	e3a07000 	mov	r7, #0	; 0x0
  38fab0:	e5938004 	ldr	r8, [r3, #4]
  38fab4:	e1a00004 	mov	r0, r4
  38fab8:	e0888187 	add	r8, r8, r7, lsl #3
  38fabc:	e2877001 	add	r7, r7, #1	; 0x1
  38fac0:	e1a01008 	mov	r1, r8
  38fac4:	eb0696e2 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  38fac8:	e1a00004 	mov	r0, r4
  38facc:	e2881004 	add	r1, r8, #4	; 0x4
  38fad0:	eb0696df 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  38fad4:	e5953000 	ldr	r3, [r5]
  38fad8:	e5932000 	ldr	r2, [r3]
  38fadc:	e1520007 	cmp	r2, r7
  38fae0:	cafffff2 	bgt	38fab0 <_ZN11FileManagerC2Eb+0x120>
  38fae4:	e1a00004 	mov	r0, r4
  38fae8:	eb069a35 	bl	5363c4 <_ZN6Stream5CloseEv>
  38faec:	e1a0000a 	mov	r0, sl
  38faf0:	eb068b11 	bl	53273c <_ZN12BufferStream5CloseEv>
  38faf4:	e1a00009 	mov	r0, r9
  38faf8:	eb069978 	bl	5360e0 <_ZN10FileStream6UnloadEPv>
  38fafc:	e5951000 	ldr	r1, [r5]
  38fb00:	e3a02063 	mov	r2, #99	; 0x63
  38fb04:	e3a03002 	mov	r3, #2	; 0x2
  38fb08:	e5914000 	ldr	r4, [r1]
  38fb0c:	e59f109c 	ldr	r1, [pc, #156]	; 38fbb0 <_ZN11FileManagerC2Eb+0x220>
  38fb10:	e1a00204 	lsl	r0, r4, #4
  38fb14:	e08f1001 	add	r1, pc, r1
  38fb18:	ebfff1e3 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38fb1c:	e3540000 	cmp	r4, #0	; 0x0
  38fb20:	e1a02000 	mov	r2, r0
  38fb24:	0a00000a 	beq	38fb54 <_ZN11FileManagerC2Eb+0x1c4>
  38fb28:	e3a00000 	mov	r0, #0	; 0x0
  38fb2c:	e1a03002 	mov	r3, r2
  38fb30:	e1a01000 	mov	r1, r0
  38fb34:	e2800001 	add	r0, r0, #1	; 0x1
  38fb38:	e5831000 	str	r1, [r3]
  38fb3c:	e1540000 	cmp	r4, r0
  38fb40:	e5831004 	str	r1, [r3, #4]
  38fb44:	e5831008 	str	r1, [r3, #8]
  38fb48:	e5c3100c 	strb	r1, [r3, #12]
  38fb4c:	e2833010 	add	r3, r3, #16	; 0x10
  38fb50:	1afffff7 	bne	38fb34 <_ZN11FileManagerC2Eb+0x1a4>
  38fb54:	e59f3058 	ldr	r3, [pc, #88]	; 38fbb4 <_ZN11FileManagerC2Eb+0x224>
  38fb58:	e1a0000a 	mov	r0, sl
  38fb5c:	e5852008 	str	r2, [r5, #8]
  38fb60:	e7963003 	ldr	r3, [r6, r3]
  38fb64:	e2833008 	add	r3, r3, #8	; 0x8
  38fb68:	e58d3008 	str	r3, [sp, #8]
  38fb6c:	eb068ab8 	bl	532654 <_ZN12BufferStreamD1Ev>
  38fb70:	e59d2004 	ldr	r2, [sp, #4]
  38fb74:	e1a00005 	mov	r0, r5
  38fb78:	e7963002 	ldr	r3, [r6, r2]
  38fb7c:	e59d243c 	ldr	r2, [sp, #1084]
  38fb80:	e5933000 	ldr	r3, [r3]
  38fb84:	e1520003 	cmp	r2, r3
  38fb88:	1a000002 	bne	38fb98 <_ZN11FileManagerC2Eb+0x208>
  38fb8c:	e28dd044 	add	sp, sp, #68	; 0x44
  38fb90:	e28ddb01 	add	sp, sp, #1024	; 0x400
  38fb94:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  38fb98:	ebff83a3 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  38fb9c:	00af5b04 	.word	0x00af5b04
  38fba0:	00004038 	.word	0x00004038
  38fba4:	0099a538 	.word	0x0099a538
  38fba8:	0099a4c4 	.word	0x0099a4c4
  38fbac:	000041b8 	.word	0x000041b8
  38fbb0:	0099a3a0 	.word	0x0099a3a0
  38fbb4:	00003058 	.word	0x00003058
