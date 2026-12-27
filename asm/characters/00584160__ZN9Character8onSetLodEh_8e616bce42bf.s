/* _ZN9Character8onSetLodEh
 * Character::onSetLod(unsigned char)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 28314
 * Address: 0x00584160  Size: 0x164
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 28314
 * Status: analysis listing
 */

00584160 <_ZN9Character8onSetLodEh>:
  584160:	e92d4070 	push	{r4, r5, r6, lr}
  584164:	e5902434 	ldr	r2, [r0, #1076]
  584168:	e1a06000 	mov	r6, r0
  58416c:	e1a05001 	mov	r5, r1
  584170:	e5923000 	ldr	r3, [r2]
  584174:	e3530000 	cmp	r3, #0	; 0x0
  584178:	0a000005 	beq	584194 <_ZN9Character8onSetLodEh+0x34>
  58417c:	e1a00003 	mov	r0, r3
  584180:	e3a01000 	mov	r1, #0	; 0x0
  584184:	e5933000 	ldr	r3, [r3]
  584188:	e1a0e00f 	mov	lr, pc
  58418c:	e593f054 	ldr	pc, [r3, #84]
  584190:	e5962434 	ldr	r2, [r6, #1076]
  584194:	e5923008 	ldr	r3, [r2, #8]
  584198:	e3530000 	cmp	r3, #0	; 0x0
  58419c:	0a000005 	beq	5841b8 <_ZN9Character8onSetLodEh+0x58>
  5841a0:	e1a00003 	mov	r0, r3
  5841a4:	e3a01000 	mov	r1, #0	; 0x0
  5841a8:	e5933000 	ldr	r3, [r3]
  5841ac:	e1a0e00f 	mov	lr, pc
  5841b0:	e593f054 	ldr	pc, [r3, #84]
  5841b4:	e5962434 	ldr	r2, [r6, #1076]
  5841b8:	e5923010 	ldr	r3, [r2, #16]
  5841bc:	e3530000 	cmp	r3, #0	; 0x0
  5841c0:	0a000005 	beq	5841dc <_ZN9Character8onSetLodEh+0x7c>
  5841c4:	e1a00003 	mov	r0, r3
  5841c8:	e3a01000 	mov	r1, #0	; 0x0
  5841cc:	e5933000 	ldr	r3, [r3]
  5841d0:	e1a0e00f 	mov	lr, pc
  5841d4:	e593f054 	ldr	pc, [r3, #84]
  5841d8:	e5962434 	ldr	r2, [r6, #1076]
  5841dc:	e5923018 	ldr	r3, [r2, #24]
  5841e0:	e3530000 	cmp	r3, #0	; 0x0
  5841e4:	0a000005 	beq	584200 <_ZN9Character8onSetLodEh+0xa0>
  5841e8:	e1a00003 	mov	r0, r3
  5841ec:	e3a01000 	mov	r1, #0	; 0x0
  5841f0:	e5933000 	ldr	r3, [r3]
  5841f4:	e1a0e00f 	mov	lr, pc
  5841f8:	e593f054 	ldr	pc, [r3, #84]
  5841fc:	e5962434 	ldr	r2, [r6, #1076]
  584200:	e5923020 	ldr	r3, [r2, #32]
  584204:	e3530000 	cmp	r3, #0	; 0x0
  584208:	0a000005 	beq	584224 <_ZN9Character8onSetLodEh+0xc4>
  58420c:	e1a00003 	mov	r0, r3
  584210:	e3a01000 	mov	r1, #0	; 0x0
  584214:	e5933000 	ldr	r3, [r3]
  584218:	e1a0e00f 	mov	lr, pc
  58421c:	e593f054 	ldr	pc, [r3, #84]
  584220:	e5962434 	ldr	r2, [r6, #1076]
  584224:	e5923028 	ldr	r3, [r2, #40]
  584228:	e3530000 	cmp	r3, #0	; 0x0
  58422c:	0a000005 	beq	584248 <_ZN9Character8onSetLodEh+0xe8>
  584230:	e1a00003 	mov	r0, r3
  584234:	e3a01000 	mov	r1, #0	; 0x0
  584238:	e5933000 	ldr	r3, [r3]
  58423c:	e1a0e00f 	mov	lr, pc
  584240:	e593f054 	ldr	pc, [r3, #84]
  584244:	e5962434 	ldr	r2, [r6, #1076]
  584248:	e1a04185 	lsl	r4, r5, #3
  58424c:	e1a00005 	mov	r0, r5
  584250:	e1a01004 	mov	r1, r4
  584254:	e7923001 	ldr	r3, [r2, r1]
  584258:	e3530000 	cmp	r3, #0	; 0x0
  58425c:	0a00000d 	beq	584298 <_ZN9Character8onSetLodEh+0x138>
  584260:	e1a00003 	mov	r0, r3
  584264:	e3a01001 	mov	r1, #1	; 0x1
  584268:	e5933000 	ldr	r3, [r3]
  58426c:	e1a0e00f 	mov	lr, pc
  584270:	e593f054 	ldr	pc, [r3, #84]
  584274:	e5961434 	ldr	r1, [r6, #1076]
  584278:	e2850001 	add	r0, r5, #1	; 0x1
  58427c:	e3a02000 	mov	r2, #0	; 0x0
  584280:	e7913004 	ldr	r3, [r1, r4]
  584284:	e3530000 	cmp	r3, #0	; 0x0
  584288:	0a000007 	beq	5842ac <_ZN9Character8onSetLodEh+0x14c>
  58428c:	e0625005 	rsb	r5, r2, r5
  584290:	e6ef0075 	uxtb	r0, r5
  584294:	e8bd8070 	pop	{r4, r5, r6, pc}
  584298:	e2400001 	sub	r0, r0, #1	; 0x1
  58429c:	e2411008 	sub	r1, r1, #8	; 0x8
  5842a0:	e3700001 	cmn	r0, #1	; 0x1
  5842a4:	1affffea 	bne	584254 <_ZN9Character8onSetLodEh+0xf4>
  5842a8:	eaffffec 	b	584260 <_ZN9Character8onSetLodEh+0x100>
  5842ac:	e2822001 	add	r2, r2, #1	; 0x1
  5842b0:	e2444008 	sub	r4, r4, #8	; 0x8
  5842b4:	e1520000 	cmp	r2, r0
  5842b8:	1afffff0 	bne	584280 <_ZN9Character8onSetLodEh+0x120>
  5842bc:	e3a000ff 	mov	r0, #255	; 0xff
  5842c0:	e8bd8070 	pop	{r4, r5, r6, pc}
