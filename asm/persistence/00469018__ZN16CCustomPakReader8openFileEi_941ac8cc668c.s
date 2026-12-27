/* _ZN16CCustomPakReader8openFileEi
 * CCustomPakReader::openFile(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 12951
 * Address: 0x00469018  Size: 0x234
 * Instruction mode: ARM
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomPakReader; source candidate from embedded path
 * Source file candidate: CCustomPakReader.cpp
 * Section: .text
 * Alias symbol indices: 12951
 * Status: analysis listing
 */

00469018 <_ZN16CCustomPakReader8openFileEi>:
  469018:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  46901c:	e5913008 	ldr	r3, [r1, #8]
  469020:	e24dd010 	sub	sp, sp, #16	; 0x10
  469024:	e1a04001 	mov	r4, r1
  469028:	e3530000 	cmp	r3, #0	; 0x0
  46902c:	e1a05000 	mov	r5, r0
  469030:	e1a07002 	mov	r7, r2
  469034:	0a00006e 	beq	4691f4 <_ZN16CCustomPakReader8openFileEi+0x1dc>
  469038:	e5941020 	ldr	r1, [r4, #32]
  46903c:	e1a00003 	mov	r0, r3
  469040:	e3a02000 	mov	r2, #0	; 0x0
  469044:	e5933000 	ldr	r3, [r3]
  469048:	e1a06207 	lsl	r6, r7, #4
  46904c:	e7911207 	ldr	r1, [r1, r7, lsl #4]
  469050:	e1a0e00f 	mov	lr, pc
  469054:	e593f018 	ldr	pc, [r3, #24]
  469058:	e5941020 	ldr	r1, [r4, #32]
  46905c:	e0811006 	add	r1, r1, r6
  469060:	e591300c 	ldr	r3, [r1, #12]
  469064:	e3130801 	tst	r3, #65536	; 0x10000
  469068:	0a00003d 	beq	469164 <_ZN16CCustomPakReader8openFileEi+0x14c>
  46906c:	e5943008 	ldr	r3, [r4, #8]
  469070:	e3530000 	cmp	r3, #0	; 0x0
  469074:	0a00004a 	beq	4691a4 <_ZN16CCustomPakReader8openFileEi+0x18c>
  469078:	e1a00003 	mov	r0, r3
  46907c:	e28d100e 	add	r1, sp, #14	; 0xe
  469080:	e5933000 	ldr	r3, [r3]
  469084:	e3a02002 	mov	r2, #2	; 0x2
  469088:	e1a0e00f 	mov	lr, pc
  46908c:	e593f00c 	ldr	pc, [r3, #12]
  469090:	e1dd00fe 	ldrsh	r0, [sp, #14]
  469094:	ebfc8d71 	bl	38c660 <_Znaj>
  469098:	e5943008 	ldr	r3, [r4, #8]
  46909c:	e3530000 	cmp	r3, #0	; 0x0
  4690a0:	e1a07000 	mov	r7, r0
  4690a4:	0a000048 	beq	4691cc <_ZN16CCustomPakReader8openFileEi+0x1b4>
  4690a8:	e1dd20fe 	ldrsh	r2, [sp, #14]
  4690ac:	e1a00003 	mov	r0, r3
  4690b0:	e1a01007 	mov	r1, r7
  4690b4:	e5933000 	ldr	r3, [r3]
  4690b8:	e28d8008 	add	r8, sp, #8	; 0x8
  4690bc:	e1a0e00f 	mov	lr, pc
  4690c0:	e593f00c 	ldr	pc, [r3, #12]
  4690c4:	e1a00008 	mov	r0, r8
  4690c8:	e1a01007 	mov	r1, r7
  4690cc:	eb09b765 	bl	6d6e68 <_ZN6glitch2io14createReadFileEPKc>
  4690d0:	e5942020 	ldr	r2, [r4, #32]
  4690d4:	e59d3008 	ldr	r3, [sp, #8]
  4690d8:	e0826006 	add	r6, r2, r6
  4690dc:	e3530000 	cmp	r3, #0	; 0x0
  4690e0:	e5964008 	ldr	r4, [r6, #8]
  4690e4:	0a000024 	beq	46917c <_ZN16CCustomPakReader8openFileEi+0x164>
  4690e8:	e1a00003 	mov	r0, r3
  4690ec:	e5933000 	ldr	r3, [r3]
  4690f0:	e1a0e00f 	mov	lr, pc
  4690f4:	e593f020 	ldr	pc, [r3, #32]
  4690f8:	e1a01004 	mov	r1, r4
  4690fc:	e1a02008 	mov	r2, r8
  469100:	e1a03000 	mov	r3, r0
  469104:	e28d0004 	add	r0, sp, #4	; 0x4
  469108:	eb09ba9d 	bl	6d7b84 <_ZN6glitch2io19createLimitReadFileEPKcRKN5boost13intrusive_ptrINS0_9IReadFileEEEl>
  46910c:	e3570000 	cmp	r7, #0	; 0x0
  469110:	0a000001 	beq	46911c <_ZN16CCustomPakReader8openFileEi+0x104>
  469114:	e1a00007 	mov	r0, r7
  469118:	ebfc8d53 	bl	38c66c <_ZdaPv>
  46911c:	e59d0004 	ldr	r0, [sp, #4]
  469120:	e3500000 	cmp	r0, #0	; 0x0
  469124:	e5850000 	str	r0, [r5]
  469128:	0a000003 	beq	46913c <_ZN16CCustomPakReader8openFileEi+0x124>
  46912c:	e2800004 	add	r0, r0, #4	; 0x4
  469130:	e3a01001 	mov	r1, #1	; 0x1
  469134:	ebfc76c1 	bl	386c40 <__aeabi_uwrite8+0x610>
  469138:	e59d0004 	ldr	r0, [sp, #4]
  46913c:	e3500000 	cmp	r0, #0	; 0x0
  469140:	0a000000 	beq	469148 <_ZN16CCustomPakReader8openFileEi+0x130>
  469144:	ebfc8124 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  469148:	e59d0008 	ldr	r0, [sp, #8]
  46914c:	e3500000 	cmp	r0, #0	; 0x0
  469150:	0a000000 	beq	469158 <_ZN16CCustomPakReader8openFileEi+0x140>
  469154:	ebfc8120 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  469158:	e1a00005 	mov	r0, r5
  46915c:	e28dd010 	add	sp, sp, #16	; 0x10
  469160:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  469164:	e5913004 	ldr	r3, [r1, #4]
  469168:	e2842008 	add	r2, r4, #8	; 0x8
  46916c:	e1a00005 	mov	r0, r5
  469170:	e5911008 	ldr	r1, [r1, #8]
  469174:	eb09ba82 	bl	6d7b84 <_ZN6glitch2io19createLimitReadFileEPKcRKN5boost13intrusive_ptrINS0_9IReadFileEEEl>
  469178:	eafffff6 	b	469158 <_ZN16CCustomPakReader8openFileEi+0x140>
  46917c:	e59f0098 	ldr	r0, [pc, #152]	; 46921c <_ZN16CCustomPakReader8openFileEi+0x204>
  469180:	e3a010a6 	mov	r1, #166	; 0xa6
  469184:	e59f2094 	ldr	r2, [pc, #148]	; 469220 <_ZN16CCustomPakReader8openFileEi+0x208>
  469188:	e59f3094 	ldr	r3, [pc, #148]	; 469224 <_ZN16CCustomPakReader8openFileEi+0x20c>
  46918c:	e08f0000 	add	r0, pc, r0
  469190:	e08f2002 	add	r2, pc, r2
  469194:	e08f3003 	add	r3, pc, r3
  469198:	ebfc2078 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  46919c:	e59d3008 	ldr	r3, [sp, #8]
  4691a0:	eaffffd0 	b	4690e8 <_ZN16CCustomPakReader8openFileEi+0xd0>
  4691a4:	e59f007c 	ldr	r0, [pc, #124]	; 469228 <_ZN16CCustomPakReader8openFileEi+0x210>
  4691a8:	e3a010a6 	mov	r1, #166	; 0xa6
  4691ac:	e59f2078 	ldr	r2, [pc, #120]	; 46922c <_ZN16CCustomPakReader8openFileEi+0x214>
  4691b0:	e59f3078 	ldr	r3, [pc, #120]	; 469230 <_ZN16CCustomPakReader8openFileEi+0x218>
  4691b4:	e08f0000 	add	r0, pc, r0
  4691b8:	e08f2002 	add	r2, pc, r2
  4691bc:	e08f3003 	add	r3, pc, r3
  4691c0:	ebfc206e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4691c4:	e5943008 	ldr	r3, [r4, #8]
  4691c8:	eaffffaa 	b	469078 <_ZN16CCustomPakReader8openFileEi+0x60>
  4691cc:	e59f0060 	ldr	r0, [pc, #96]	; 469234 <_ZN16CCustomPakReader8openFileEi+0x21c>
  4691d0:	e3a010a6 	mov	r1, #166	; 0xa6
  4691d4:	e59f205c 	ldr	r2, [pc, #92]	; 469238 <_ZN16CCustomPakReader8openFileEi+0x220>
  4691d8:	e59f305c 	ldr	r3, [pc, #92]	; 46923c <_ZN16CCustomPakReader8openFileEi+0x224>
  4691dc:	e08f0000 	add	r0, pc, r0
  4691e0:	e08f2002 	add	r2, pc, r2
  4691e4:	e08f3003 	add	r3, pc, r3
  4691e8:	ebfc2064 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  4691ec:	e5943008 	ldr	r3, [r4, #8]
  4691f0:	eaffffac 	b	4690a8 <_ZN16CCustomPakReader8openFileEi+0x90>
  4691f4:	e59f0044 	ldr	r0, [pc, #68]	; 469240 <_ZN16CCustomPakReader8openFileEi+0x228>
  4691f8:	e3a010a6 	mov	r1, #166	; 0xa6
  4691fc:	e59f2040 	ldr	r2, [pc, #64]	; 469244 <_ZN16CCustomPakReader8openFileEi+0x22c>
  469200:	e59f3040 	ldr	r3, [pc, #64]	; 469248 <_ZN16CCustomPakReader8openFileEi+0x230>
  469204:	e08f0000 	add	r0, pc, r0
  469208:	e08f2002 	add	r2, pc, r2
  46920c:	e08f3003 	add	r3, pc, r3
  469210:	ebfc205a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  469214:	e5943008 	ldr	r3, [r4, #8]
  469218:	eaffff86 	b	469038 <_ZN16CCustomPakReader8openFileEi+0x20>
  46921c:	008c0c08 	.word	0x008c0c08
  469220:	008d0f64 	.word	0x008d0f64
  469224:	008c0c3c 	.word	0x008c0c3c
  469228:	008c0be0 	.word	0x008c0be0
  46922c:	008d0f3c 	.word	0x008d0f3c
  469230:	008c0c14 	.word	0x008c0c14
  469234:	008c0bb8 	.word	0x008c0bb8
  469238:	008d0f14 	.word	0x008d0f14
  46923c:	008c0bec 	.word	0x008c0bec
  469240:	008c0b90 	.word	0x008c0b90
  469244:	008d0eec 	.word	0x008d0eec
  469248:	008c0bc4 	.word	0x008c0bc4
