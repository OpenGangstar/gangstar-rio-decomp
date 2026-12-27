/* _ZN18WantedLevelManagerC1Ev
 * WantedLevelManager::WantedLevelManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 9148
 * Address: 0x00450e90  Size: 0x2d8
 * Instruction mode: ARM
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager; source candidate from embedded path
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Alias symbol indices: 9148
 * Status: analysis listing
 */

00450e90 <_ZN18WantedLevelManagerC1Ev>:
  450e90:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  450e94:	e59f22b4 	ldr	r2, [pc, #692]	; 451150 <_ZN18WantedLevelManagerC1Ev+0x2c0>
  450e98:	e24dde45 	sub	sp, sp, #1104	; 0x450
  450e9c:	e59f12b0 	ldr	r1, [pc, #688]	; 451154 <_ZN18WantedLevelManagerC1Ev+0x2c4>
  450ea0:	e24dd004 	sub	sp, sp, #4	; 0x4
  450ea4:	e1a06000 	mov	r6, r0
  450ea8:	e08f1001 	add	r1, pc, r1
  450eac:	ed9f7b99 	vldr	d7, [pc, #612]	; 451118 <_ZN18WantedLevelManagerC1Ev+0x288>
  450eb0:	e58d2014 	str	r2, [sp, #20]
  450eb4:	e28d9030 	add	r9, sp, #48	; 0x30
  450eb8:	e59d0014 	ldr	r0, [sp, #20]
  450ebc:	e3a07000 	mov	r7, #0	; 0x0
  450ec0:	e58d1008 	str	r1, [sp, #8]
  450ec4:	e28d5020 	add	r5, sp, #32	; 0x20
  450ec8:	e59f2288 	ldr	r2, [pc, #648]	; 451158 <_ZN18WantedLevelManagerC1Ev+0x2c8>
  450ecc:	e2455008 	sub	r5, r5, #8	; 0x8
  450ed0:	e7913000 	ldr	r3, [r1, r0]
  450ed4:	e2491004 	sub	r1, r9, #4	; 0x4
  450ed8:	e59d0008 	ldr	r0, [sp, #8]
  450edc:	e58d1010 	str	r1, [sp, #16]
  450ee0:	e5933000 	ldr	r3, [r3]
  450ee4:	ed867b18 	vstr	d7, [r6, #96]
  450ee8:	ed867b16 	vstr	d7, [r6, #88]
  450eec:	eef77a00 	fconsts	s15, #112
  450ef0:	e7902002 	ldr	r2, [r0, r2]
  450ef4:	e3a00005 	mov	r0, #5	; 0x5
  450ef8:	e59f125c 	ldr	r1, [pc, #604]	; 45115c <_ZN18WantedLevelManagerC1Ev+0x2cc>
  450efc:	e5867004 	str	r7, [r6, #4]
  450f00:	e2822008 	add	r2, r2, #8	; 0x8
  450f04:	e5867008 	str	r7, [r6, #8]
  450f08:	e08f1001 	add	r1, pc, r1
  450f0c:	e5862000 	str	r2, [r6]
  450f10:	e3a02001 	mov	r2, #1	; 0x1
  450f14:	e586700c 	str	r7, [r6, #12]
  450f18:	e5867018 	str	r7, [r6, #24]
  450f1c:	e586701c 	str	r7, [r6, #28]
  450f20:	e5867020 	str	r7, [r6, #32]
  450f24:	edc67a09 	fsts	s15, [r6, #36]
  450f28:	ed9f7b7c 	vldr	d7, [pc, #496]	; 451120 <_ZN18WantedLevelManagerC1Ev+0x290>
  450f2c:	e5860078 	str	r0, [r6, #120]
  450f30:	e5c67068 	strb	r7, [r6, #104]
  450f34:	ed867b0a 	vstr	d7, [r6, #40]
  450f38:	ed9f7b7a 	vldr	d7, [pc, #488]	; 451128 <_ZN18WantedLevelManagerC1Ev+0x298>
  450f3c:	e5c67069 	strb	r7, [r6, #105]
  450f40:	e5c6706a 	strb	r7, [r6, #106]
  450f44:	ed867b0c 	vstr	d7, [r6, #48]
  450f48:	ed9f7b78 	vldr	d7, [pc, #480]	; 451130 <_ZN18WantedLevelManagerC1Ev+0x2a0>
  450f4c:	e5c6706c 	strb	r7, [r6, #108]
  450f50:	e5867074 	str	r7, [r6, #116]
  450f54:	ed867b0e 	vstr	d7, [r6, #56]
  450f58:	ed9f7b76 	vldr	d7, [pc, #472]	; 451138 <_ZN18WantedLevelManagerC1Ev+0x2a8>
  450f5c:	e59fa1fc 	ldr	sl, [pc, #508]	; 451160 <_ZN18WantedLevelManagerC1Ev+0x2d0>
  450f60:	ed867b10 	vstr	d7, [r6, #64]
  450f64:	e08fa00a 	add	sl, pc, sl
  450f68:	ed9f7b74 	vldr	d7, [pc, #464]	; 451140 <_ZN18WantedLevelManagerC1Ev+0x2b0>
  450f6c:	ed867b12 	vstr	d7, [r6, #72]
  450f70:	ed9f7b74 	vldr	d7, [pc, #464]	; 451148 <_ZN18WantedLevelManagerC1Ev+0x2b8>
  450f74:	ed867b14 	vstr	d7, [r6, #80]
  450f78:	e59d0010 	ldr	r0, [sp, #16]
  450f7c:	e58d344c 	str	r3, [sp, #1100]
  450f80:	eb0394ac 	bl	536238 <_ZN9ResStreamC1EPKci>
  450f84:	e59d1010 	ldr	r1, [sp, #16]
  450f88:	e1a02007 	mov	r2, r7
  450f8c:	e1a00005 	mov	r0, r5
  450f90:	eb0390b5 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  450f94:	e1a00005 	mov	r0, r5
  450f98:	eb039112 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  450f9c:	e3a03002 	mov	r3, #2	; 0x2
  450fa0:	e3a0204f 	mov	r2, #79	; 0x4f
  450fa4:	e1a0100a 	mov	r1, sl
  450fa8:	e5860010 	str	r0, [r6, #16]
  450fac:	e1a00100 	lsl	r0, r0, #2
  450fb0:	ebfcecbd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  450fb4:	e5963010 	ldr	r3, [r6, #16]
  450fb8:	e1530007 	cmp	r3, r7
  450fbc:	e5860014 	str	r0, [r6, #20]
  450fc0:	da00003c 	ble	4510b8 <_ZN18WantedLevelManagerC1Ev+0x228>
  450fc4:	e1a08007 	mov	r8, r7
  450fc8:	e2499008 	sub	r9, r9, #8	; 0x8
  450fcc:	e58da004 	str	sl, [sp, #4]
  450fd0:	e58d900c 	str	r9, [sp, #12]
  450fd4:	e59d1004 	ldr	r1, [sp, #4]
  450fd8:	e3a02054 	mov	r2, #84	; 0x54
  450fdc:	e3a03001 	mov	r3, #1	; 0x1
  450fe0:	e3a0000c 	mov	r0, #12	; 0xc
  450fe4:	ebfcecb0 	bl	38c2ac <_Z11CustomAllocjPKcii>
  450fe8:	e1a04000 	mov	r4, r0
  450fec:	e1a00005 	mov	r0, r5
  450ff0:	e5848000 	str	r8, [r4]
  450ff4:	e5848004 	str	r8, [r4, #4]
  450ff8:	e5848008 	str	r8, [r4, #8]
  450ffc:	eb0390f9 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  451000:	e58d8028 	str	r8, [sp, #40]
  451004:	e5941004 	ldr	r1, [r4, #4]
  451008:	e5943000 	ldr	r3, [r4]
  45100c:	e0632001 	rsb	r2, r3, r1
  451010:	e1a02142 	asr	r2, r2, #2
  451014:	e1500002 	cmp	r0, r2
  451018:	30830100 	addcc	r0, r3, r0, lsl #2
  45101c:	35840004 	strcc	r0, [r4, #4]
  451020:	3a000005 	bcc	45103c <_ZN18WantedLevelManagerC1Ev+0x1ac>
  451024:	e0622000 	rsb	r2, r2, r0
  451028:	e59d300c 	ldr	r3, [sp, #12]
  45102c:	e1a00004 	mov	r0, r4
  451030:	eb000afc 	bl	453c28 <_ZNSt6vectorIi13GameAllocatorIiEE14_M_fill_insertEN9__gnu_cxx17__normal_iteratorIPiS2_EEjRKi>
  451034:	e5940004 	ldr	r0, [r4, #4]
  451038:	e5943000 	ldr	r3, [r4]
  45103c:	e0630000 	rsb	r0, r3, r0
  451040:	e1b00120 	lsrs	r0, r0, #2
  451044:	0a000015 	beq	4510a0 <_ZN18WantedLevelManagerC1Ev+0x210>
  451048:	e3a02000 	mov	r2, #0	; 0x0
  45104c:	e1a0a007 	mov	sl, r7
  451050:	e1a09006 	mov	r9, r6
  451054:	e1a07005 	mov	r7, r5
  451058:	e1a06004 	mov	r6, r4
  45105c:	e1a0b002 	mov	fp, r2
  451060:	e1a04003 	mov	r4, r3
  451064:	e1a05002 	mov	r5, r2
  451068:	e1a00007 	mov	r0, r7
  45106c:	e28bb001 	add	fp, fp, #1	; 0x1
  451070:	eb0390dc 	bl	5353e8 <_ZN10DataStream7ReadIntEv>
  451074:	e7840105 	str	r0, [r4, r5, lsl #2]
  451078:	e1a0500b 	mov	r5, fp
  45107c:	e5964000 	ldr	r4, [r6]
  451080:	e5963004 	ldr	r3, [r6, #4]
  451084:	e0643003 	rsb	r3, r4, r3
  451088:	e15b0143 	cmp	fp, r3, asr #2
  45108c:	3afffff5 	bcc	451068 <_ZN18WantedLevelManagerC1Ev+0x1d8>
  451090:	e1a04006 	mov	r4, r6
  451094:	e1a05007 	mov	r5, r7
  451098:	e1a06009 	mov	r6, r9
  45109c:	e1a0700a 	mov	r7, sl
  4510a0:	e5963014 	ldr	r3, [r6, #20]
  4510a4:	e7834107 	str	r4, [r3, r7, lsl #2]
  4510a8:	e2877001 	add	r7, r7, #1	; 0x1
  4510ac:	e5963010 	ldr	r3, [r6, #16]
  4510b0:	e1530007 	cmp	r3, r7
  4510b4:	caffffc6 	bgt	450fd4 <_ZN18WantedLevelManagerC1Ev+0x144>
  4510b8:	e1a00005 	mov	r0, r5
  4510bc:	eb0394c0 	bl	5363c4 <_ZN6Stream5CloseEv>
  4510c0:	e59d0010 	ldr	r0, [sp, #16]
  4510c4:	eb03859c 	bl	53273c <_ZN12BufferStream5CloseEv>
  4510c8:	e59d1008 	ldr	r1, [sp, #8]
  4510cc:	e59f3090 	ldr	r3, [pc, #144]	; 451164 <_ZN18WantedLevelManagerC1Ev+0x2d4>
  4510d0:	e59d0010 	ldr	r0, [sp, #16]
  4510d4:	e7913003 	ldr	r3, [r1, r3]
  4510d8:	e2833008 	add	r3, r3, #8	; 0x8
  4510dc:	e58d3018 	str	r3, [sp, #24]
  4510e0:	eb039487 	bl	536304 <_ZN9ResStreamD1Ev>
  4510e4:	e59d2014 	ldr	r2, [sp, #20]
  4510e8:	e59d1008 	ldr	r1, [sp, #8]
  4510ec:	e1a00006 	mov	r0, r6
  4510f0:	e7913002 	ldr	r3, [r1, r2]
  4510f4:	e59d244c 	ldr	r2, [sp, #1100]
  4510f8:	e5933000 	ldr	r3, [r3]
  4510fc:	e1520003 	cmp	r2, r3
  451100:	1a000002 	bne	451110 <_ZN18WantedLevelManagerC1Ev+0x280>
  451104:	e28dd054 	add	sp, sp, #84	; 0x54
  451108:	e28ddb01 	add	sp, sp, #1024	; 0x400
  45110c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  451110:	ebfc7e45 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  451114:	e320f000 	nop	{0}
  451118:	00000000 	.word	0x00000000
  45111c:	00000000 	.word	0x00000000
  451120:	00000000 	.word	0x00000000
  451124:	40dd4c00 	.word	0x40dd4c00
  451128:	00000000 	.word	0x00000000
  45112c:	40c96400 	.word	0x40c96400
  451130:	00000000 	.word	0x00000000
  451134:	40d48200 	.word	0x40d48200
  451138:	00000000 	.word	0x00000000
  45113c:	40dc5200 	.word	0x40dc5200
  451140:	00000000 	.word	0x00000000
  451144:	40e21100 	.word	0x40e21100
  451148:	00000000 	.word	0x00000000
  45114c:	40e5f900 	.word	0x40e5f900
  451150:	00004038 	.word	0x00004038
  451154:	00a345fc 	.word	0x00a345fc
  451158:	00001c0c 	.word	0x00001c0c
  45115c:	008e5ed8 	.word	0x008e5ed8
  451160:	008e5e8c 	.word	0x008e5e8c
  451164:	00003058 	.word	0x00003058
