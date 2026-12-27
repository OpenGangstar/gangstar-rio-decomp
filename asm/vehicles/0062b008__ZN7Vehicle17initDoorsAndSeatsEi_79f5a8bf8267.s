/* _ZN7Vehicle17initDoorsAndSeatsEi
 * Vehicle::initDoorsAndSeats(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18063
 * Address: 0x0062b008  Size: 0x284
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 18063
 * Status: analysis listing
 */

0062b008 <_ZN7Vehicle17initDoorsAndSeatsEi>:
  62b008:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  62b00c:	e1a06001 	mov	r6, r1
  62b010:	e1a04000 	mov	r4, r0
  62b014:	ebffb987 	bl	619638 <_ZN7Vehicle13DoorsAndSeats11getInstanceEv>
  62b018:	e1a01006 	mov	r1, r6
  62b01c:	ebffb9ac 	bl	6196d4 <_ZNK7Vehicle13DoorsAndSeats16getDoorsAndSeatsEi>
  62b020:	e58467cc 	str	r6, [r4, #1996]
  62b024:	e3a03002 	mov	r3, #2	; 0x2
  62b028:	e3012d7f 	movw	r2, #7551	; 0x1d7f
  62b02c:	e590103c 	ldr	r1, [r0, #60]
  62b030:	e1a05000 	mov	r5, r0
  62b034:	e5906040 	ldr	r6, [r0, #64]
  62b038:	e0616006 	rsb	r6, r1, r6
  62b03c:	e59f1240 	ldr	r1, [pc, #576]	; 62b284 <_ZN7Vehicle17initDoorsAndSeatsEi+0x27c>
  62b040:	e1a06356 	asr	r6, r6, r3
  62b044:	e08f1001 	add	r1, pc, r1
  62b048:	e58467d0 	str	r6, [r4, #2000]
  62b04c:	e0860106 	add	r0, r6, r6, lsl #2
  62b050:	e1a00310 	lsl	r0, r0, r3
  62b054:	e2800008 	add	r0, r0, #8	; 0x8
  62b058:	ebf58493 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62b05c:	e3560000 	cmp	r6, #0	; 0x0
  62b060:	e3a03014 	mov	r3, #20	; 0x14
  62b064:	e2801008 	add	r1, r0, #8	; 0x8
  62b068:	e8800048 	stm	r0, {r3, r6}
  62b06c:	0a000007 	beq	62b090 <_ZN7Vehicle17initDoorsAndSeatsEi+0x88>
  62b070:	e3a03000 	mov	r3, #0	; 0x0
  62b074:	e1a02003 	mov	r2, r3
  62b078:	e2833001 	add	r3, r3, #1	; 0x1
  62b07c:	e580200c 	str	r2, [r0, #12]
  62b080:	e1560003 	cmp	r6, r3
  62b084:	e5802008 	str	r2, [r0, #8]
  62b088:	e2800014 	add	r0, r0, #20	; 0x14
  62b08c:	1afffff9 	bne	62b078 <_ZN7Vehicle17initDoorsAndSeatsEi+0x70>
  62b090:	e59437d0 	ldr	r3, [r4, #2000]
  62b094:	e58417dc 	str	r1, [r4, #2012]
  62b098:	e3530000 	cmp	r3, #0	; 0x0
  62b09c:	da000027 	ble	62b140 <_ZN7Vehicle17initDoorsAndSeatsEi+0x138>
  62b0a0:	e3a02000 	mov	r2, #0	; 0x0
  62b0a4:	e1a03002 	mov	r3, r2
  62b0a8:	e1a00002 	mov	r0, r2
  62b0ac:	ea000007 	b	62b0d0 <_ZN7Vehicle17initDoorsAndSeatsEi+0xc8>
  62b0b0:	e5c1c010 	strb	ip, [r1, #16]
  62b0b4:	e2800001 	add	r0, r0, #1	; 0x1
  62b0b8:	e59417d0 	ldr	r1, [r4, #2000]
  62b0bc:	e2833014 	add	r3, r3, #20	; 0x14
  62b0c0:	e282200c 	add	r2, r2, #12	; 0xc
  62b0c4:	e1510000 	cmp	r1, r0
  62b0c8:	da00001c 	ble	62b140 <_ZN7Vehicle17initDoorsAndSeatsEi+0x138>
  62b0cc:	e59417dc 	ldr	r1, [r4, #2012]
  62b0d0:	e595e030 	ldr	lr, [r5, #48]
  62b0d4:	e0811003 	add	r1, r1, r3
  62b0d8:	e3a0c000 	mov	ip, #0	; 0x0
  62b0dc:	e79ee002 	ldr	lr, [lr, r2]
  62b0e0:	e59ee000 	ldr	lr, [lr]
  62b0e4:	e581e008 	str	lr, [r1, #8]
  62b0e8:	e595e030 	ldr	lr, [r5, #48]
  62b0ec:	e59417dc 	ldr	r1, [r4, #2012]
  62b0f0:	e79ee002 	ldr	lr, [lr, r2]
  62b0f4:	e0811003 	add	r1, r1, r3
  62b0f8:	e59ee004 	ldr	lr, [lr, #4]
  62b0fc:	e581e00c 	str	lr, [r1, #12]
  62b100:	e59417dc 	ldr	r1, [r4, #2012]
  62b104:	e0811003 	add	r1, r1, r3
  62b108:	e591e008 	ldr	lr, [r1, #8]
  62b10c:	e37e0001 	cmn	lr, #1	; 0x1
  62b110:	1affffe6 	bne	62b0b0 <_ZN7Vehicle17initDoorsAndSeatsEi+0xa8>
  62b114:	e591c00c 	ldr	ip, [r1, #12]
  62b118:	e2800001 	add	r0, r0, #1	; 0x1
  62b11c:	e2833014 	add	r3, r3, #20	; 0x14
  62b120:	e282200c 	add	r2, r2, #12	; 0xc
  62b124:	e37c0001 	cmn	ip, #1	; 0x1
  62b128:	13a0c000 	movne	ip, #0	; 0x0
  62b12c:	03a0c001 	moveq	ip, #1	; 0x1
  62b130:	e5c1c010 	strb	ip, [r1, #16]
  62b134:	e59417d0 	ldr	r1, [r4, #2000]
  62b138:	e1510000 	cmp	r1, r0
  62b13c:	caffffe2 	bgt	62b0cc <_ZN7Vehicle17initDoorsAndSeatsEi+0xc4>
  62b140:	e5951010 	ldr	r1, [r5, #16]
  62b144:	e3a03002 	mov	r3, #2	; 0x2
  62b148:	e5956014 	ldr	r6, [r5, #20]
  62b14c:	e3a0702c 	mov	r7, #44	; 0x2c
  62b150:	e3012d89 	movw	r2, #7561	; 0x1d89
  62b154:	e0616006 	rsb	r6, r1, r6
  62b158:	e59f1128 	ldr	r1, [pc, #296]	; 62b288 <_ZN7Vehicle17initDoorsAndSeatsEi+0x280>
  62b15c:	e1a06356 	asr	r6, r6, r3
  62b160:	e08f1001 	add	r1, pc, r1
  62b164:	e58467d4 	str	r6, [r4, #2004]
  62b168:	e0000697 	mul	r0, r7, r6
  62b16c:	e2800008 	add	r0, r0, #8	; 0x8
  62b170:	ebf5844d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  62b174:	e3560000 	cmp	r6, #0	; 0x0
  62b178:	e280c008 	add	ip, r0, #8	; 0x8
  62b17c:	e5807000 	str	r7, [r0]
  62b180:	e5806004 	str	r6, [r0, #4]
  62b184:	0a00000d 	beq	62b1c0 <_ZN7Vehicle17initDoorsAndSeatsEi+0x1b8>
  62b188:	e3a02000 	mov	r2, #0	; 0x0
  62b18c:	e3e01000 	mvn	r1, #0	; 0x0
  62b190:	e1a03002 	mov	r3, r2
  62b194:	e2822001 	add	r2, r2, #1	; 0x1
  62b198:	e5801014 	str	r1, [r0, #20]
  62b19c:	e1560002 	cmp	r6, r2
  62b1a0:	e5801018 	str	r1, [r0, #24]
  62b1a4:	e5803024 	str	r3, [r0, #36]
  62b1a8:	e5803028 	str	r3, [r0, #40]
  62b1ac:	e580302c 	str	r3, [r0, #44]
  62b1b0:	e5c03030 	strb	r3, [r0, #48]
  62b1b4:	e5803010 	str	r3, [r0, #16]
  62b1b8:	e280002c 	add	r0, r0, #44	; 0x2c
  62b1bc:	1afffff4 	bne	62b194 <_ZN7Vehicle17initDoorsAndSeatsEi+0x18c>
  62b1c0:	e59437d4 	ldr	r3, [r4, #2004]
  62b1c4:	e584c7e8 	str	ip, [r4, #2024]
  62b1c8:	e3530000 	cmp	r3, #0	; 0x0
  62b1cc:	da000015 	ble	62b228 <_ZN7Vehicle17initDoorsAndSeatsEi+0x220>
  62b1d0:	e3a03000 	mov	r3, #0	; 0x0
  62b1d4:	e1a02003 	mov	r2, r3
  62b1d8:	e1a01003 	mov	r1, r3
  62b1dc:	ea000000 	b	62b1e4 <_ZN7Vehicle17initDoorsAndSeatsEi+0x1dc>
  62b1e0:	e594c7e8 	ldr	ip, [r4, #2024]
  62b1e4:	e5950020 	ldr	r0, [r5, #32]
  62b1e8:	e08cc002 	add	ip, ip, r2
  62b1ec:	e2811001 	add	r1, r1, #1	; 0x1
  62b1f0:	e7900003 	ldr	r0, [r0, r3]
  62b1f4:	e5900000 	ldr	r0, [r0]
  62b1f8:	e58c0014 	str	r0, [ip, #20]
  62b1fc:	e595c020 	ldr	ip, [r5, #32]
  62b200:	e59407e8 	ldr	r0, [r4, #2024]
  62b204:	e79cc003 	ldr	ip, [ip, r3]
  62b208:	e0800002 	add	r0, r0, r2
  62b20c:	e283300c 	add	r3, r3, #12	; 0xc
  62b210:	e282202c 	add	r2, r2, #44	; 0x2c
  62b214:	e59cc004 	ldr	ip, [ip, #4]
  62b218:	e580c018 	str	ip, [r0, #24]
  62b21c:	e59407d4 	ldr	r0, [r4, #2004]
  62b220:	e1500001 	cmp	r0, r1
  62b224:	caffffed 	bgt	62b1e0 <_ZN7Vehicle17initDoorsAndSeatsEi+0x1d8>
  62b228:	e3a03000 	mov	r3, #0	; 0x0
  62b22c:	e5c437d8 	strb	r3, [r4, #2008]
  62b230:	e5950004 	ldr	r0, [r5, #4]
  62b234:	e5951000 	ldr	r1, [r5]
  62b238:	e0610000 	rsb	r0, r1, r0
  62b23c:	e1b00140 	asrs	r0, r0, #2
  62b240:	08bd81f0 	popeq	{r4, r5, r6, r7, r8, pc}
  62b244:	e5913000 	ldr	r3, [r1]
  62b248:	e513300c 	ldr	r3, [r3, #-12]
  62b24c:	e3530000 	cmp	r3, #0	; 0x0
  62b250:	0a000004 	beq	62b268 <_ZN7Vehicle17initDoorsAndSeatsEi+0x260>
  62b254:	ea000007 	b	62b278 <_ZN7Vehicle17initDoorsAndSeatsEi+0x270>
  62b258:	e7912103 	ldr	r2, [r1, r3, lsl #2]
  62b25c:	e512200c 	ldr	r2, [r2, #-12]
  62b260:	e3520000 	cmp	r2, #0	; 0x0
  62b264:	1a000003 	bne	62b278 <_ZN7Vehicle17initDoorsAndSeatsEi+0x270>
  62b268:	e2833001 	add	r3, r3, #1	; 0x1
  62b26c:	e1530000 	cmp	r3, r0
  62b270:	1afffff8 	bne	62b258 <_ZN7Vehicle17initDoorsAndSeatsEi+0x250>
  62b274:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62b278:	e3a03001 	mov	r3, #1	; 0x1
  62b27c:	e5c437d8 	strb	r3, [r4, #2008]
  62b280:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  62b284:	0072a204 	.word	0x0072a204
  62b288:	0072a0e8 	.word	0x0072a0e8
