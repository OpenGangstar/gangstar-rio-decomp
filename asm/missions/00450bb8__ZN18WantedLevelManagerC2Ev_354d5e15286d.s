/* _ZN18WantedLevelManagerC2Ev
 * WantedLevelManager::WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16845
 * Address: 0x00450bb8  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 16845
 * Status: analysis listing
 */

00450bb8 <_ZN18WantedLevelManagerC2Ev>:
  450bb8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  450bbc:	e59f22b4 	ldr	r2, [pc, #692]	; 450e78 <_ZN18WantedLevelManagerC2Ev+0x2c0>
  450bc0:	e24dde45 	sub	sp, sp, #1104	; 0x450
  450bc4:	e59f12b0 	ldr	r1, [pc, #688]	; 450e7c <_ZN18WantedLevelManagerC2Ev+0x2c4>
  450bc8:	e24dd004 	sub	sp, sp, #4	; 0x4
  450bcc:	e1a06000 	mov	r6, r0
  450bd0:	e08f1001 	add	r1, pc, r1
  450bd4:	ed9f7b99 	vldr	d7, [pc, #612]	; 450e40 <_ZN18WantedLevelManagerC2Ev+0x288>
  450bd8:	e58d2014 	str	r2, [sp, #20]
  450bdc:	e28d9030 	add	r9, sp, #48	; 0x30
  450be0:	e59d0014 	ldr	r0, [sp, #20]
  450be4:	e3a07000 	mov	r7, #0	; 0x0
  450be8:	e58d1008 	str	r1, [sp, #8]
  450bec:	e28d5020 	add	r5, sp, #32	; 0x20
  450bf0:	e59f2288 	ldr	r2, [pc, #648]	; 450e80 <_ZN18WantedLevelManagerC2Ev+0x2c8>
  450bf4:	e2455008 	sub	r5, r5, #8	; 0x8
  450bf8:	e7913000 	ldr	r3, [r1, r0]
  450bfc:	e2491004 	sub	r1, r9, #4	; 0x4
  450c00:	e59d0008 	ldr	r0, [sp, #8]
  450c04:	e58d1010 	str	r1, [sp, #16]
  450c08:	e5933000 	ldr	r3, [r3]
  450c0c:	ed867b18 	vstr	d7, [r6, #96]
  450c10:	ed867b16 	vstr	d7, [r6, #88]
  450c14:	eef77a00 	fconsts	s15, #112
  450c18:	e7902002 	ldr	r2, [r0, r2]
  450c1c:	e3a00005 	mov	r0, #5	; 0x5
  450c20:	e59f125c 	ldr	r1, [pc, #604]	; 450e84 <_ZN18WantedLevelManagerC2Ev+0x2cc>
  450c24:	e5867004 	str	r7, [r6, #4]
  450c28:	e2822008 	add	r2, r2, #8	; 0x8
  450c2c:	e5867008 	str	r7, [r6, #8]
  450c30:	e08f1001 	add	r1, pc, r1
  450c34:	e5862000 	str	r2, [r6]
  450c38:	e3a02001 	mov	r2, #1	; 0x1
  450c3c:	e586700c 	str	r7, [r6, #12]
  450c40:	e5867018 	str	r7, [r6, #24]
  450c44:	e586701c 	str	r7, [r6, #28]
  450c48:	e5867020 	str	r7, [r6, #32]
  450c4c:	edc67a09 	fsts	s15, [r6, #36]
  450c50:	ed9f7b7c 	vldr	d7, [pc, #496]	; 450e48 <_ZN18WantedLevelManagerC2Ev+0x290>
  450c54:	e5860078 	str	r0, [r6, #120]
  450c58:	e5c67068 	strb	r7, [r6, #104]
  450c5c:	ed867b0a 	vstr	d7, [r6, #40]
  450c60:	ed9f7b7a 	vldr	d7, [pc, #488]	; 450e50 <_ZN18WantedLevelManagerC2Ev+0x298>
  450c64:	e5c67069 	strb	r7, [r6, #105]
  450c68:	e5c6706a 	strb	r7, [r6, #106]
  450c6c:	ed867b0c 	vstr	d7, [r6, #48]
  450c70:	ed9f7b78 	vldr	d7, [pc, #480]	; 450e58 <_ZN18WantedLevelManagerC2Ev+0x2a0>
  450c74:	e5c6706c 	strb	r7, [r6, #108]
  450c78:	e5867074 	str	r7, [r6, #116]
  450c7c:	ed867b0e 	vstr	d7, [r6, #56]
  450c80:	ed9f7b76 	vldr	d7, [pc, #472]	; 450e60 <_ZN18WantedLevelManagerC2Ev+0x2a8>
  450c84:	e59fa1fc 	ldr	sl, [pc, #508]	; 450e88 <_ZN18WantedLevelManagerC2Ev+0x2d0>
  450c88:	ed867b10 	vstr	d7, [r6, #64]
  450c8c:	e08fa00a 	add	sl, pc, sl
  450c90:	ed9f7b74 	vldr	d7, [pc, #464]	; 450e68 <_ZN18WantedLevelManagerC2Ev+0x2b0>
  450c94:	ed867b12 	vstr	d7, [r6, #72]
  450c98:	ed9f7b74 	vldr	d7, [pc, #464]	; 450e70 <_ZN18WantedLevelManagerC2Ev+0x2b8>
  450c9c:	ed867b14 	vstr	d7, [r6, #80]
  450ca0:	e59d0010 	ldr	r0, [sp, #16]
  450ca4:	e58d344c 	str	r3, [sp, #1100]
  450ca8:	eb039562 	bl	536238 <_ZN9ResStreamC1EPKci>
  450cac:	e59d1010 	ldr	r1, [sp, #16]
  450cb0:	e1a02007 	mov	r2, r7
  450cb4:	e1a00005 	mov	r0, r5
  450cb8:	eb03916b 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  450cbc:	e1a00005 	mov	r0, r5
  450cc0:	eb0391c8 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  450cc4:	e3a03002 	mov	r3, #2	; 0x2
  450cc8:	e3a0204f 	mov	r2, #79	; 0x4f
  450ccc:	e1a0100a 	mov	r1, sl
  450cd0:	e5860010 	str	r0, [r6, #16]
  450cd4:	e1a00100 	lsl	r0, r0, #2
  450cd8:	ebfced73 	bl	38c2ac <_Z11CustomAllocjPKcii>
  450cdc:	e5963010 	ldr	r3, [r6, #16]
  450ce0:	e1530007 	cmp	r3, r7
  450ce4:	e5860014 	str	r0, [r6, #20]
  450ce8:	da00003c 	ble	450de0 <_ZN18WantedLevelManagerC2Ev+0x228>
  450cec:	e1a08007 	mov	r8, r7
  450cf0:	e2499008 	sub	r9, r9, #8	; 0x8
  450cf4:	e58da004 	str	sl, [sp, #4]
  450cf8:	e58d900c 	str	r9, [sp, #12]
  450cfc:	e59d1004 	ldr	r1, [sp, #4]
  450d00:	e3a02054 	mov	r2, #84	; 0x54
  450d04:	e3a03001 	mov	r3, #1	; 0x1
  450d08:	e3a0000c 	mov	r0, #12	; 0xc
  450d0c:	ebfced66 	bl	38c2ac <_Z11CustomAllocjPKcii>
  450d10:	e1a04000 	mov	r4, r0
  450d14:	e1a00005 	mov	r0, r5
  450d18:	e5848000 	str	r8, [r4]
  450d1c:	e5848004 	str	r8, [r4, #4]
  450d20:	e5848008 	str	r8, [r4, #8]
  450d24:	eb0391af 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  450d28:	e58d8028 	str	r8, [sp, #40]
  450d2c:	e5941004 	ldr	r1, [r4, #4]
  450d30:	e5943000 	ldr	r3, [r4]
  450d34:	e0632001 	rsb	r2, r3, r1
  450d38:	e1a02142 	asr	r2, r2, #2
  450d3c:	e1500002 	cmp	r0, r2
  450d40:	30830100 	addcc	r0, r3, r0, lsl #2
  450d44:	35840004 	strcc	r0, [r4, #4]
  450d48:	3a000005 	bcc	450d64 <_ZN18WantedLevelManagerC2Ev+0x1ac>
  450d4c:	e0622000 	rsb	r2, r2, r0
  450d50:	e59d300c 	ldr	r3, [sp, #12]
  450d54:	e1a00004 	mov	r0, r4
  450d58:	eb000bb2 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  450d5c:	e5940004 	ldr	r0, [r4, #4]
  450d60:	e5943000 	ldr	r3, [r4]
  450d64:	e0630000 	rsb	r0, r3, r0
  450d68:	e1b00120 	lsrs	r0, r0, #2
  450d6c:	0a000015 	beq	450dc8 <_ZN18WantedLevelManagerC2Ev+0x210>
  450d70:	e3a02000 	mov	r2, #0	; 0x0
  450d74:	e1a0a007 	mov	sl, r7
  450d78:	e1a09006 	mov	r9, r6
  450d7c:	e1a07005 	mov	r7, r5
  450d80:	e1a06004 	mov	r6, r4
  450d84:	e1a0b002 	mov	fp, r2
  450d88:	e1a04003 	mov	r4, r3
  450d8c:	e1a05002 	mov	r5, r2
  450d90:	e1a00007 	mov	r0, r7
  450d94:	e28bb001 	add	fp, fp, #1	; 0x1
  450d98:	eb039192 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  450d9c:	e7840105 	str	r0, [r4, r5, lsl #2]
  450da0:	e1a0500b 	mov	r5, fp
  450da4:	e5964000 	ldr	r4, [r6]
  450da8:	e5963004 	ldr	r3, [r6, #4]
  450dac:	e0643003 	rsb	r3, r4, r3
  450db0:	e15b0143 	cmp	fp, r3, asr #2
  450db4:	3afffff5 	bcc	450d90 <_ZN18WantedLevelManagerC2Ev+0x1d8>
  450db8:	e1a04006 	mov	r4, r6
  450dbc:	e1a05007 	mov	r5, r7
  450dc0:	e1a06009 	mov	r6, r9
  450dc4:	e1a0700a 	mov	r7, sl
  450dc8:	e5963014 	ldr	r3, [r6, #20]
  450dcc:	e7834107 	str	r4, [r3, r7, lsl #2]
  450dd0:	e2877001 	add	r7, r7, #1	; 0x1
  450dd4:	e5963010 	ldr	r3, [r6, #16]
  450dd8:	e1530007 	cmp	r3, r7
  450ddc:	caffffc6 	bgt	450cfc <_ZN18WantedLevelManagerC2Ev+0x144>
  450de0:	e1a00005 	mov	r0, r5
  450de4:	eb039576 	bl	5363c4 <_ZN6Stream5CloseEv>
  450de8:	e59d0010 	ldr	r0, [sp, #16]
  450dec:	eb038652 	bl	53273c <_ZN12BufferStream5CloseEv>
  450df0:	e59d1008 	ldr	r1, [sp, #8]
  450df4:	e59f3090 	ldr	r3, [pc, #144]	; 450e8c <_ZN18WantedLevelManagerC2Ev+0x2d4>
  450df8:	e59d0010 	ldr	r0, [sp, #16]
  450dfc:	e7913003 	ldr	r3, [r1, r3]
  450e00:	e2833008 	add	r3, r3, #8	; 0x8
  450e04:	e58d3018 	str	r3, [sp, #24]
  450e08:	eb03953d 	bl	536304 <_ZN9ResStreamD1Ev>
  450e0c:	e59d2014 	ldr	r2, [sp, #20]
  450e10:	e59d1008 	ldr	r1, [sp, #8]
  450e14:	e1a00006 	mov	r0, r6
  450e18:	e7913002 	ldr	r3, [r1, r2]
  450e1c:	e59d244c 	ldr	r2, [sp, #1100]
  450e20:	e5933000 	ldr	r3, [r3]
  450e24:	e1520003 	cmp	r2, r3
  450e28:	1a000002 	bne	450e38 <_ZN18WantedLevelManagerC2Ev+0x280>
  450e2c:	e28dd054 	add	sp, sp, #84	; 0x54
  450e30:	e28ddb01 	add	sp, sp, #1024	; 0x400
  450e34:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  450e38:	ebfc7efb 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  450e3c:	e320f000 	nop	{0}
  450e40:	00000000 	.word	0x00000000
  450e44:	00000000 	.word	0x00000000
  450e48:	00000000 	.word	0x00000000
  450e4c:	40dd4c00 	.word	0x40dd4c00
  450e50:	00000000 	.word	0x00000000
  450e54:	40c96400 	.word	0x40c96400
  450e58:	00000000 	.word	0x00000000
  450e5c:	40d48200 	.word	0x40d48200
  450e60:	00000000 	.word	0x00000000
  450e64:	40dc5200 	.word	0x40dc5200
  450e68:	00000000 	.word	0x00000000
  450e6c:	40e21100 	.word	0x40e21100
  450e70:	00000000 	.word	0x00000000
  450e74:	40e5f900 	.word	0x40e5f900
  450e78:	00004038 	.word	0x00004038
  450e7c:	00a348d4 	.word	0x00a348d4
  450e80:	00001c0c 	.word	0x00001c0c
  450e84:	008e61b0 	.word	0x008e61b0
  450e88:	008e6164 	.word	0x008e6164
  450e8c:	00003058 	.word	0x00003058
