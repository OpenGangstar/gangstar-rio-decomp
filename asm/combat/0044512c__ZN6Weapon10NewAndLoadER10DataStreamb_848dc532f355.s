/* _ZN6Weapon10NewAndLoadER10DataStreamb
 * Weapon::NewAndLoad(DataStream&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 26829
 * Address: 0x0044512c  Size: 0x2e0
 * Instruction mode: ARM
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 26829
 * Status: analysis listing
 */

0044512c <_ZN6Weapon10NewAndLoadER10DataStreamb>:
  44512c:	e59f32d0 	ldr	r3, [pc, #720]	; 445404 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x2d8>
  445130:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  445134:	e59f42cc 	ldr	r4, [pc, #716]	; 445408 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x2dc>
  445138:	e08f3003 	add	r3, pc, r3
  44513c:	e24ddf45 	sub	sp, sp, #276	; 0x114
  445140:	e28d6004 	add	r6, sp, #4	; 0x4
  445144:	e1a07001 	mov	r7, r1
  445148:	e7934004 	ldr	r4, [r3, r4]
  44514c:	e1a01000 	mov	r1, r0
  445150:	e1a00006 	mov	r0, r6
  445154:	e3a05000 	mov	r5, #0	; 0x0
  445158:	e58d5010 	str	r5, [sp, #16]
  44515c:	e284300c 	add	r3, r4, #12	; 0xc
  445160:	e58d5014 	str	r5, [sp, #20]
  445164:	e58d30f4 	str	r3, [sp, #244]
  445168:	e58d3008 	str	r3, [sp, #8]
  44516c:	e58d302c 	str	r3, [sp, #44]
  445170:	e58d3034 	str	r3, [sp, #52]
  445174:	e58d3038 	str	r3, [sp, #56]
  445178:	e58d3098 	str	r3, [sp, #152]
  44517c:	e58d30c0 	str	r3, [sp, #192]
  445180:	e58d30c4 	str	r3, [sp, #196]
  445184:	e58d30c8 	str	r3, [sp, #200]
  445188:	e58d30e0 	str	r3, [sp, #224]
  44518c:	e58d30e8 	str	r3, [sp, #232]
  445190:	e58d5018 	str	r5, [sp, #24]
  445194:	ebfff7c4 	bl	4430ac <_ZN7Structs6Weapon4ReadER10DataStream>
  445198:	e1a00006 	mov	r0, r6
  44519c:	e1a01007 	mov	r1, r7
  4451a0:	eb000099 	bl	44540c <_ZN6Weapon10NewAndLoadERKN7Structs6WeaponEb>
  4451a4:	e59d70f4 	ldr	r7, [sp, #244]
  4451a8:	e247700c 	sub	r7, r7, #12	; 0xc
  4451ac:	e1570004 	cmp	r7, r4
  4451b0:	e1a06000 	mov	r6, r0
  4451b4:	1a00002f 	bne	445278 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x14c>
  4451b8:	e59d50e8 	ldr	r5, [sp, #232]
  4451bc:	e245500c 	sub	r5, r5, #12	; 0xc
  4451c0:	e1550004 	cmp	r5, r4
  4451c4:	1a000085 	bne	4453e0 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x2b4>
  4451c8:	e59d50e0 	ldr	r5, [sp, #224]
  4451cc:	e245500c 	sub	r5, r5, #12	; 0xc
  4451d0:	e1550004 	cmp	r5, r4
  4451d4:	1a000078 	bne	4453bc <_ZN6Weapon10NewAndLoadER10DataStreamb+0x290>
  4451d8:	e59d50c8 	ldr	r5, [sp, #200]
  4451dc:	e245500c 	sub	r5, r5, #12	; 0xc
  4451e0:	e1550004 	cmp	r5, r4
  4451e4:	1a00006b 	bne	445398 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x26c>
  4451e8:	e59d50c4 	ldr	r5, [sp, #196]
  4451ec:	e245500c 	sub	r5, r5, #12	; 0xc
  4451f0:	e1550004 	cmp	r5, r4
  4451f4:	1a00005e 	bne	445374 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x248>
  4451f8:	e59d50c0 	ldr	r5, [sp, #192]
  4451fc:	e245500c 	sub	r5, r5, #12	; 0xc
  445200:	e1550004 	cmp	r5, r4
  445204:	1a000051 	bne	445350 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x224>
  445208:	e59d5098 	ldr	r5, [sp, #152]
  44520c:	e245500c 	sub	r5, r5, #12	; 0xc
  445210:	e1550004 	cmp	r5, r4
  445214:	1a000044 	bne	44532c <_ZN6Weapon10NewAndLoadER10DataStreamb+0x200>
  445218:	e59d5038 	ldr	r5, [sp, #56]
  44521c:	e245500c 	sub	r5, r5, #12	; 0xc
  445220:	e1540005 	cmp	r4, r5
  445224:	1a000037 	bne	445308 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x1dc>
  445228:	e59d5034 	ldr	r5, [sp, #52]
  44522c:	e245500c 	sub	r5, r5, #12	; 0xc
  445230:	e1540005 	cmp	r4, r5
  445234:	1a00002a 	bne	4452e4 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x1b8>
  445238:	e59d502c 	ldr	r5, [sp, #44]
  44523c:	e245500c 	sub	r5, r5, #12	; 0xc
  445240:	e1540005 	cmp	r4, r5
  445244:	1a00001d 	bne	4452c0 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x194>
  445248:	e59d0010 	ldr	r0, [sp, #16]
  44524c:	e3500000 	cmp	r0, #0	; 0x0
  445250:	0a000001 	beq	44525c <_ZN6Weapon10NewAndLoadER10DataStreamb+0x130>
  445254:	e3a01000 	mov	r1, #0	; 0x0
  445258:	ebfd1c48 	bl	38c380 <_Z10CustomFreePvi>
  44525c:	e59d5008 	ldr	r5, [sp, #8]
  445260:	e245500c 	sub	r5, r5, #12	; 0xc
  445264:	e1540005 	cmp	r4, r5
  445268:	1a00000b 	bne	44529c <_ZN6Weapon10NewAndLoadER10DataStreamb+0x170>
  44526c:	e1a00006 	mov	r0, r6
  445270:	e28ddf45 	add	sp, sp, #276	; 0x114
  445274:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  445278:	e2870008 	add	r0, r7, #8	; 0x8
  44527c:	e3e01000 	mvn	r1, #0	; 0x0
  445280:	eb20fb16 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  445284:	e1500005 	cmp	r0, r5
  445288:	caffffca 	bgt	4451b8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x8c>
  44528c:	e1a00007 	mov	r0, r7
  445290:	e1a01005 	mov	r1, r5
  445294:	ebfd1c39 	bl	38c380 <_Z10CustomFreePvi>
  445298:	eaffffc6 	b	4451b8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x8c>
  44529c:	e2850008 	add	r0, r5, #8	; 0x8
  4452a0:	e3e01000 	mvn	r1, #0	; 0x0
  4452a4:	eb20fb0d 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4452a8:	e3500000 	cmp	r0, #0	; 0x0
  4452ac:	caffffee 	bgt	44526c <_ZN6Weapon10NewAndLoadER10DataStreamb+0x140>
  4452b0:	e1a00005 	mov	r0, r5
  4452b4:	e3a01000 	mov	r1, #0	; 0x0
  4452b8:	ebfd1c30 	bl	38c380 <_Z10CustomFreePvi>
  4452bc:	eaffffea 	b	44526c <_ZN6Weapon10NewAndLoadER10DataStreamb+0x140>
  4452c0:	e2850008 	add	r0, r5, #8	; 0x8
  4452c4:	e3e01000 	mvn	r1, #0	; 0x0
  4452c8:	eb20fb04 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4452cc:	e3500000 	cmp	r0, #0	; 0x0
  4452d0:	caffffdc 	bgt	445248 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x11c>
  4452d4:	e1a00005 	mov	r0, r5
  4452d8:	e3a01000 	mov	r1, #0	; 0x0
  4452dc:	ebfd1c27 	bl	38c380 <_Z10CustomFreePvi>
  4452e0:	eaffffd8 	b	445248 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x11c>
  4452e4:	e2850008 	add	r0, r5, #8	; 0x8
  4452e8:	e3e01000 	mvn	r1, #0	; 0x0
  4452ec:	eb20fafb 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4452f0:	e3500000 	cmp	r0, #0	; 0x0
  4452f4:	caffffcf 	bgt	445238 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x10c>
  4452f8:	e1a00005 	mov	r0, r5
  4452fc:	e3a01000 	mov	r1, #0	; 0x0
  445300:	ebfd1c1e 	bl	38c380 <_Z10CustomFreePvi>
  445304:	eaffffcb 	b	445238 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x10c>
  445308:	e2850008 	add	r0, r5, #8	; 0x8
  44530c:	e3e01000 	mvn	r1, #0	; 0x0
  445310:	eb20faf2 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  445314:	e3500000 	cmp	r0, #0	; 0x0
  445318:	caffffc2 	bgt	445228 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xfc>
  44531c:	e1a00005 	mov	r0, r5
  445320:	e3a01000 	mov	r1, #0	; 0x0
  445324:	ebfd1c15 	bl	38c380 <_Z10CustomFreePvi>
  445328:	eaffffbe 	b	445228 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xfc>
  44532c:	e2850008 	add	r0, r5, #8	; 0x8
  445330:	e3e01000 	mvn	r1, #0	; 0x0
  445334:	eb20fae9 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  445338:	e3500000 	cmp	r0, #0	; 0x0
  44533c:	caffffb5 	bgt	445218 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xec>
  445340:	e1a00005 	mov	r0, r5
  445344:	e3a01000 	mov	r1, #0	; 0x0
  445348:	ebfd1c0c 	bl	38c380 <_Z10CustomFreePvi>
  44534c:	eaffffb1 	b	445218 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xec>
  445350:	e2850008 	add	r0, r5, #8	; 0x8
  445354:	e3e01000 	mvn	r1, #0	; 0x0
  445358:	eb20fae0 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  44535c:	e3500000 	cmp	r0, #0	; 0x0
  445360:	caffffa8 	bgt	445208 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xdc>
  445364:	e1a00005 	mov	r0, r5
  445368:	e3a01000 	mov	r1, #0	; 0x0
  44536c:	ebfd1c03 	bl	38c380 <_Z10CustomFreePvi>
  445370:	eaffffa4 	b	445208 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xdc>
  445374:	e2850008 	add	r0, r5, #8	; 0x8
  445378:	e3e01000 	mvn	r1, #0	; 0x0
  44537c:	eb20fad7 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  445380:	e3500000 	cmp	r0, #0	; 0x0
  445384:	caffff9b 	bgt	4451f8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xcc>
  445388:	e1a00005 	mov	r0, r5
  44538c:	e3a01000 	mov	r1, #0	; 0x0
  445390:	ebfd1bfa 	bl	38c380 <_Z10CustomFreePvi>
  445394:	eaffff97 	b	4451f8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xcc>
  445398:	e2850008 	add	r0, r5, #8	; 0x8
  44539c:	e3e01000 	mvn	r1, #0	; 0x0
  4453a0:	eb20face 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4453a4:	e3500000 	cmp	r0, #0	; 0x0
  4453a8:	caffff8e 	bgt	4451e8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xbc>
  4453ac:	e1a00005 	mov	r0, r5
  4453b0:	e3a01000 	mov	r1, #0	; 0x0
  4453b4:	ebfd1bf1 	bl	38c380 <_Z10CustomFreePvi>
  4453b8:	eaffff8a 	b	4451e8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xbc>
  4453bc:	e2850008 	add	r0, r5, #8	; 0x8
  4453c0:	e3e01000 	mvn	r1, #0	; 0x0
  4453c4:	eb20fac5 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4453c8:	e3500000 	cmp	r0, #0	; 0x0
  4453cc:	caffff81 	bgt	4451d8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xac>
  4453d0:	e1a00005 	mov	r0, r5
  4453d4:	e3a01000 	mov	r1, #0	; 0x0
  4453d8:	ebfd1be8 	bl	38c380 <_Z10CustomFreePvi>
  4453dc:	eaffff7d 	b	4451d8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0xac>
  4453e0:	e2850008 	add	r0, r5, #8	; 0x8
  4453e4:	e3e01000 	mvn	r1, #0	; 0x0
  4453e8:	eb20fabc 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  4453ec:	e3500000 	cmp	r0, #0	; 0x0
  4453f0:	caffff74 	bgt	4451c8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x9c>
  4453f4:	e1a00005 	mov	r0, r5
  4453f8:	e3a01000 	mov	r1, #0	; 0x0
  4453fc:	ebfd1bdf 	bl	38c380 <_Z10CustomFreePvi>
  445400:	eaffff70 	b	4451c8 <_ZN6Weapon10NewAndLoadER10DataStreamb+0x9c>
  445404:	00a4036c 	.word	0x00a4036c
  445408:	000041b8 	.word	0x000041b8
