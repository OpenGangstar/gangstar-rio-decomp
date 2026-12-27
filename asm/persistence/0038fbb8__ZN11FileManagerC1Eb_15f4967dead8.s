/* _ZN11FileManagerC1Eb
 * FileManager::FileManager(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18673
 * Address: 0x0038fbb8  Size: 0x228
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager; source candidate from embedded path
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Alias symbol indices: 18673
 * Status: analysis listing
 */

0038fbb8 <_ZN11FileManagerC1Eb>:
  38fbb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  38fbbc:	e59f6200 	ldr	r6, [pc, #512]	; 38fdc4 <_ZN11FileManagerC1Eb+0x20c>
  38fbc0:	e59f2200 	ldr	r2, [pc, #512]	; 38fdc8 <_ZN11FileManagerC1Eb+0x210>
  38fbc4:	e24ddd11 	sub	sp, sp, #1088	; 0x440
  38fbc8:	e08f6006 	add	r6, pc, r6
  38fbcc:	e24dd004 	sub	sp, sp, #4	; 0x4
  38fbd0:	e1a05000 	mov	r5, r0
  38fbd4:	e59f01f0 	ldr	r0, [pc, #496]	; 38fdcc <_ZN11FileManagerC1Eb+0x214>
  38fbd8:	e7963002 	ldr	r3, [r6, r2]
  38fbdc:	e28da020 	add	sl, sp, #32	; 0x20
  38fbe0:	e58d2004 	str	r2, [sp, #4]
  38fbe4:	e24a1008 	sub	r1, sl, #8	; 0x8
  38fbe8:	e3a0b000 	mov	fp, #0	; 0x0
  38fbec:	e08f0000 	add	r0, pc, r0
  38fbf0:	e5933000 	ldr	r3, [r3]
  38fbf4:	e24aa004 	sub	sl, sl, #4	; 0x4
  38fbf8:	e585b000 	str	fp, [r5]
  38fbfc:	e28d4010 	add	r4, sp, #16	; 0x10
  38fc00:	e59f81c8 	ldr	r8, [pc, #456]	; 38fdd0 <_ZN11FileManagerC1Eb+0x218>
  38fc04:	e2444008 	sub	r4, r4, #8	; 0x8
  38fc08:	e58d343c 	str	r3, [sp, #1084]
  38fc0c:	eb0698fb 	bl	536000 <_ZN10FileStream4LoadEPKcPi>
  38fc10:	e3a01001 	mov	r1, #1	; 0x1
  38fc14:	e59d2018 	ldr	r2, [sp, #24]
  38fc18:	e08f8008 	add	r8, pc, r8
  38fc1c:	e1a03000 	mov	r3, r0
  38fc20:	e1a09000 	mov	r9, r0
  38fc24:	e1a0000a 	mov	r0, sl
  38fc28:	eb068a61 	bl	5325b4 <_ZN12BufferStreamC1EiiPv>
  38fc2c:	e1a0100a 	mov	r1, sl
  38fc30:	e3a02001 	mov	r2, #1	; 0x1
  38fc34:	e1a00004 	mov	r0, r4
  38fc38:	eb06958b 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  38fc3c:	e1a01008 	mov	r1, r8
  38fc40:	e3a02059 	mov	r2, #89	; 0x59
  38fc44:	e3a03001 	mov	r3, #1	; 0x1
  38fc48:	e3a00008 	mov	r0, #8	; 0x8
  38fc4c:	ebfff196 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38fc50:	e1a07000 	mov	r7, r0
  38fc54:	e5850000 	str	r0, [r5]
  38fc58:	e1a00004 	mov	r0, r4
  38fc5c:	eb0695e1 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  38fc60:	e3a0205b 	mov	r2, #91	; 0x5b
  38fc64:	e3a03002 	mov	r3, #2	; 0x2
  38fc68:	e1a01008 	mov	r1, r8
  38fc6c:	e5870000 	str	r0, [r7]
  38fc70:	e5950000 	ldr	r0, [r5]
  38fc74:	e5907000 	ldr	r7, [r0]
  38fc78:	e2870001 	add	r0, r7, #1	; 0x1
  38fc7c:	e1a00180 	lsl	r0, r0, #3
  38fc80:	ebfff189 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38fc84:	e157000b 	cmp	r7, fp
  38fc88:	e3a03008 	mov	r3, #8	; 0x8
  38fc8c:	e0802003 	add	r2, r0, r3
  38fc90:	e8800088 	stm	r0, {r3, r7}
  38fc94:	0a000008 	beq	38fcbc <_ZN11FileManagerC1Eb+0x104>
  38fc98:	e59f3134 	ldr	r3, [pc, #308]	; 38fdd4 <_ZN11FileManagerC1Eb+0x21c>
  38fc9c:	e7963003 	ldr	r3, [r6, r3]
  38fca0:	e283300c 	add	r3, r3, #12	; 0xc
  38fca4:	e28bb001 	add	fp, fp, #1	; 0x1
  38fca8:	e5803008 	str	r3, [r0, #8]
  38fcac:	e157000b 	cmp	r7, fp
  38fcb0:	e580300c 	str	r3, [r0, #12]
  38fcb4:	e2800008 	add	r0, r0, #8	; 0x8
  38fcb8:	1afffff9 	bne	38fca4 <_ZN11FileManagerC1Eb+0xec>
  38fcbc:	e5953000 	ldr	r3, [r5]
  38fcc0:	e5832004 	str	r2, [r3, #4]
  38fcc4:	e5953000 	ldr	r3, [r5]
  38fcc8:	e5932000 	ldr	r2, [r3]
  38fccc:	e3520000 	cmp	r2, #0	; 0x0
  38fcd0:	da00000d 	ble	38fd0c <_ZN11FileManagerC1Eb+0x154>
  38fcd4:	e3a07000 	mov	r7, #0	; 0x0
  38fcd8:	e5938004 	ldr	r8, [r3, #4]
  38fcdc:	e1a00004 	mov	r0, r4
  38fce0:	e0888187 	add	r8, r8, r7, lsl #3
  38fce4:	e2877001 	add	r7, r7, #1	; 0x1
  38fce8:	e1a01008 	mov	r1, r8
  38fcec:	eb069658 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  38fcf0:	e1a00004 	mov	r0, r4
  38fcf4:	e2881004 	add	r1, r8, #4	; 0x4
  38fcf8:	eb069655 	bl	535654 <_ZN10DataStream10ReadStringERSbIcSt11char_traitsIcE13GameAllocatorIcEE>
  38fcfc:	e5953000 	ldr	r3, [r5]
  38fd00:	e5932000 	ldr	r2, [r3]
  38fd04:	e1520007 	cmp	r2, r7
  38fd08:	cafffff2 	bgt	38fcd8 <_ZN11FileManagerC1Eb+0x120>
  38fd0c:	e1a00004 	mov	r0, r4
  38fd10:	eb0699ab 	bl	5363c4 <_ZN6Stream5CloseEv>
  38fd14:	e1a0000a 	mov	r0, sl
  38fd18:	eb068a87 	bl	53273c <_ZN12BufferStream5CloseEv>
  38fd1c:	e1a00009 	mov	r0, r9
  38fd20:	eb0698ee 	bl	5360e0 <_ZN10FileStream6UnloadEPv>
  38fd24:	e5951000 	ldr	r1, [r5]
  38fd28:	e3a02063 	mov	r2, #99	; 0x63
  38fd2c:	e3a03002 	mov	r3, #2	; 0x2
  38fd30:	e5914000 	ldr	r4, [r1]
  38fd34:	e59f109c 	ldr	r1, [pc, #156]	; 38fdd8 <_ZN11FileManagerC1Eb+0x220>
  38fd38:	e1a00204 	lsl	r0, r4, #4
  38fd3c:	e08f1001 	add	r1, pc, r1
  38fd40:	ebfff159 	bl	38c2ac <_Z11CustomAllocjPKcii>
  38fd44:	e3540000 	cmp	r4, #0	; 0x0
  38fd48:	e1a02000 	mov	r2, r0
  38fd4c:	0a00000a 	beq	38fd7c <_ZN11FileManagerC1Eb+0x1c4>
  38fd50:	e3a00000 	mov	r0, #0	; 0x0
  38fd54:	e1a03002 	mov	r3, r2
  38fd58:	e1a01000 	mov	r1, r0
  38fd5c:	e2800001 	add	r0, r0, #1	; 0x1
  38fd60:	e5831000 	str	r1, [r3]
  38fd64:	e1540000 	cmp	r4, r0
  38fd68:	e5831004 	str	r1, [r3, #4]
  38fd6c:	e5831008 	str	r1, [r3, #8]
  38fd70:	e5c3100c 	strb	r1, [r3, #12]
  38fd74:	e2833010 	add	r3, r3, #16	; 0x10
  38fd78:	1afffff7 	bne	38fd5c <_ZN11FileManagerC1Eb+0x1a4>
  38fd7c:	e59f3058 	ldr	r3, [pc, #88]	; 38fddc <_ZN11FileManagerC1Eb+0x224>
  38fd80:	e1a0000a 	mov	r0, sl
  38fd84:	e5852008 	str	r2, [r5, #8]
  38fd88:	e7963003 	ldr	r3, [r6, r3]
  38fd8c:	e2833008 	add	r3, r3, #8	; 0x8
  38fd90:	e58d3008 	str	r3, [sp, #8]
  38fd94:	eb068a2e 	bl	532654 <_ZN12BufferStreamD1Ev>
  38fd98:	e59d2004 	ldr	r2, [sp, #4]
  38fd9c:	e1a00005 	mov	r0, r5
  38fda0:	e7963002 	ldr	r3, [r6, r2]
  38fda4:	e59d243c 	ldr	r2, [sp, #1084]
  38fda8:	e5933000 	ldr	r3, [r3]
  38fdac:	e1520003 	cmp	r2, r3
  38fdb0:	1a000002 	bne	38fdc0 <_ZN11FileManagerC1Eb+0x208>
  38fdb4:	e28dd044 	add	sp, sp, #68	; 0x44
  38fdb8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  38fdbc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  38fdc0:	ebff8319 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  38fdc4:	00af58dc 	.word	0x00af58dc
  38fdc8:	00004038 	.word	0x00004038
  38fdcc:	0099a310 	.word	0x0099a310
  38fdd0:	0099a29c 	.word	0x0099a29c
  38fdd4:	000041b8 	.word	0x000041b8
  38fdd8:	0099a178 	.word	0x0099a178
  38fddc:	00003058 	.word	0x00003058
