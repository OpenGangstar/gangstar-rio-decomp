/* _ZNK10HitWarning6draw2dEv
 * HitWarning::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14894
 * Address: 0x00431ff0  Size: 0x21c
 * Instruction mode: ARM
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 14894
 * Status: analysis listing
 */

00431ff0 <_ZNK10HitWarning6draw2dEv>:
  431ff0:	e92d40f0 	push	{r4, r5, r6, r7, lr}
  431ff4:	e5901068 	ldr	r1, [r0, #104]
  431ff8:	e59f5204 	ldr	r5, [pc, #516]	; 432204 <_ZNK10HitWarning6draw2dEv+0x214>
  431ffc:	e24dd00c 	sub	sp, sp, #12	; 0xc
  432000:	e3510000 	cmp	r1, #0	; 0x0
  432004:	e1a04000 	mov	r4, r0
  432008:	e08f5005 	add	r5, pc, r5
  43200c:	da00007a 	ble	4321fc <_ZNK10HitWarning6draw2dEv+0x20c>
  432010:	e59f61f0 	ldr	r6, [pc, #496]	; 432208 <_ZNK10HitWarning6draw2dEv+0x218>
  432014:	e3a0c000 	mov	ip, #0	; 0x0
  432018:	e3e00000 	mvn	r0, #0	; 0x0
  43201c:	e5c41053 	strb	r1, [r4, #83]
  432020:	e5c40052 	strb	r0, [r4, #82]
  432024:	e2847044 	add	r7, r4, #68	; 0x44
  432028:	e795e006 	ldr	lr, [r5, r6]
  43202c:	e1a0200c 	mov	r2, ip
  432030:	e5c41047 	strb	r1, [r4, #71]
  432034:	e1a0300c 	mov	r3, ip
  432038:	e5c40044 	strb	r0, [r4, #68]
  43203c:	e5c40045 	strb	r0, [r4, #69]
  432040:	e5c40046 	strb	r0, [r4, #70]
  432044:	e5c4104b 	strb	r1, [r4, #75]
  432048:	e5c40048 	strb	r0, [r4, #72]
  43204c:	e5c40049 	strb	r0, [r4, #73]
  432050:	e5c4004a 	strb	r0, [r4, #74]
  432054:	e5c4104f 	strb	r1, [r4, #79]
  432058:	e5c4004c 	strb	r0, [r4, #76]
  43205c:	e5c4004d 	strb	r0, [r4, #77]
  432060:	e5c4004e 	strb	r0, [r4, #78]
  432064:	e5c40050 	strb	r0, [r4, #80]
  432068:	e5c40051 	strb	r0, [r4, #81]
  43206c:	e58e7000 	str	r7, [lr]
  432070:	e594002c 	ldr	r0, [r4, #44]
  432074:	e5941078 	ldr	r1, [r4, #120]
  432078:	e58dc000 	str	ip, [sp]
  43207c:	eb06e660 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  432080:	e594106c 	ldr	r1, [r4, #108]
  432084:	e3510000 	cmp	r1, #0	; 0x0
  432088:	da00001a 	ble	4320f8 <_ZNK10HitWarning6draw2dEv+0x108>
  43208c:	e795e006 	ldr	lr, [r5, r6]
  432090:	e3a0c000 	mov	ip, #0	; 0x0
  432094:	e3e00000 	mvn	r0, #0	; 0x0
  432098:	e5c41053 	strb	r1, [r4, #83]
  43209c:	e5c40052 	strb	r0, [r4, #82]
  4320a0:	e2847044 	add	r7, r4, #68	; 0x44
  4320a4:	e5c41047 	strb	r1, [r4, #71]
  4320a8:	e1a0200c 	mov	r2, ip
  4320ac:	e5c40044 	strb	r0, [r4, #68]
  4320b0:	e1a0300c 	mov	r3, ip
  4320b4:	e5c40045 	strb	r0, [r4, #69]
  4320b8:	e5c40046 	strb	r0, [r4, #70]
  4320bc:	e5c4104b 	strb	r1, [r4, #75]
  4320c0:	e5c40048 	strb	r0, [r4, #72]
  4320c4:	e5c40049 	strb	r0, [r4, #73]
  4320c8:	e5c4004a 	strb	r0, [r4, #74]
  4320cc:	e5c4104f 	strb	r1, [r4, #79]
  4320d0:	e5c4004c 	strb	r0, [r4, #76]
  4320d4:	e5c4004d 	strb	r0, [r4, #77]
  4320d8:	e5c4004e 	strb	r0, [r4, #78]
  4320dc:	e5c40050 	strb	r0, [r4, #80]
  4320e0:	e5c40051 	strb	r0, [r4, #81]
  4320e4:	e58e7000 	str	r7, [lr]
  4320e8:	e594002c 	ldr	r0, [r4, #44]
  4320ec:	e594107c 	ldr	r1, [r4, #124]
  4320f0:	e58dc000 	str	ip, [sp]
  4320f4:	eb06e642 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  4320f8:	e5941070 	ldr	r1, [r4, #112]
  4320fc:	e3510000 	cmp	r1, #0	; 0x0
  432100:	da00001a 	ble	432170 <_ZNK10HitWarning6draw2dEv+0x180>
  432104:	e795e006 	ldr	lr, [r5, r6]
  432108:	e3a0c000 	mov	ip, #0	; 0x0
  43210c:	e3e00000 	mvn	r0, #0	; 0x0
  432110:	e5c41053 	strb	r1, [r4, #83]
  432114:	e5c40052 	strb	r0, [r4, #82]
  432118:	e2847044 	add	r7, r4, #68	; 0x44
  43211c:	e5c41047 	strb	r1, [r4, #71]
  432120:	e1a0200c 	mov	r2, ip
  432124:	e5c40044 	strb	r0, [r4, #68]
  432128:	e1a0300c 	mov	r3, ip
  43212c:	e5c40045 	strb	r0, [r4, #69]
  432130:	e5c40046 	strb	r0, [r4, #70]
  432134:	e5c4104b 	strb	r1, [r4, #75]
  432138:	e5c40048 	strb	r0, [r4, #72]
  43213c:	e5c40049 	strb	r0, [r4, #73]
  432140:	e5c4004a 	strb	r0, [r4, #74]
  432144:	e5c4104f 	strb	r1, [r4, #79]
  432148:	e5c4004c 	strb	r0, [r4, #76]
  43214c:	e5c4004d 	strb	r0, [r4, #77]
  432150:	e5c4004e 	strb	r0, [r4, #78]
  432154:	e5c40050 	strb	r0, [r4, #80]
  432158:	e5c40051 	strb	r0, [r4, #81]
  43215c:	e58e7000 	str	r7, [lr]
  432160:	e594002c 	ldr	r0, [r4, #44]
  432164:	e5941080 	ldr	r1, [r4, #128]
  432168:	e58dc000 	str	ip, [sp]
  43216c:	eb06e624 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  432170:	e5941074 	ldr	r1, [r4, #116]
  432174:	e3510000 	cmp	r1, #0	; 0x0
  432178:	da00001a 	ble	4321e8 <_ZNK10HitWarning6draw2dEv+0x1f8>
  43217c:	e795e006 	ldr	lr, [r5, r6]
  432180:	e3a0c000 	mov	ip, #0	; 0x0
  432184:	e3e00000 	mvn	r0, #0	; 0x0
  432188:	e5c41053 	strb	r1, [r4, #83]
  43218c:	e5c40052 	strb	r0, [r4, #82]
  432190:	e2847044 	add	r7, r4, #68	; 0x44
  432194:	e5c41047 	strb	r1, [r4, #71]
  432198:	e1a0200c 	mov	r2, ip
  43219c:	e5c40044 	strb	r0, [r4, #68]
  4321a0:	e1a0300c 	mov	r3, ip
  4321a4:	e5c40045 	strb	r0, [r4, #69]
  4321a8:	e5c40046 	strb	r0, [r4, #70]
  4321ac:	e5c4104b 	strb	r1, [r4, #75]
  4321b0:	e5c40048 	strb	r0, [r4, #72]
  4321b4:	e5c40049 	strb	r0, [r4, #73]
  4321b8:	e5c4004a 	strb	r0, [r4, #74]
  4321bc:	e5c4104f 	strb	r1, [r4, #79]
  4321c0:	e5c4004c 	strb	r0, [r4, #76]
  4321c4:	e5c4004d 	strb	r0, [r4, #77]
  4321c8:	e5c4004e 	strb	r0, [r4, #78]
  4321cc:	e5c40050 	strb	r0, [r4, #80]
  4321d0:	e5c40051 	strb	r0, [r4, #81]
  4321d4:	e58e7000 	str	r7, [lr]
  4321d8:	e5941084 	ldr	r1, [r4, #132]
  4321dc:	e594002c 	ldr	r0, [r4, #44]
  4321e0:	e58dc000 	str	ip, [sp]
  4321e4:	eb06e606 	bl	5eba04 <_ZNK7ASprite10PaintFrameEiiii>
  4321e8:	e7953006 	ldr	r3, [r5, r6]
  4321ec:	e3a02000 	mov	r2, #0	; 0x0
  4321f0:	e5832000 	str	r2, [r3]
  4321f4:	e28dd00c 	add	sp, sp, #12	; 0xc
  4321f8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
  4321fc:	e59f6004 	ldr	r6, [pc, #4]	; 432208 <_ZNK10HitWarning6draw2dEv+0x218>
  432200:	eaffff9e 	b	432080 <_ZNK10HitWarning6draw2dEv+0x90>
  432204:	00a5349c 	.word	0x00a5349c
  432208:	000020a0 	.word	0x000020a0
