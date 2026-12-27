/* _Z15PVRTCDecompressPKviiiPh
 * PVRTCDecompress(void const*, int, int, int, unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6554
 * Address: 0x00831f04  Size: 0x1edc
 * Instruction mode: ARM
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PVRTCDecompress
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 6554
 * Status: analysis listing
 */

00831f04 <_Z15PVRTCDecompressPKviiiPh>:
  831f04:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  831f08:	e24dde63 	sub	sp, sp, #1584	; 0x630
  831f0c:	e24dd004 	sub	sp, sp, #4	; 0x4
  831f10:	e2514000 	subs	r4, r1, #0	; 0x0
  831f14:	13a01008 	movne	r1, #8	; 0x8
  831f18:	03a01004 	moveq	r1, #4	; 0x4
  831f1c:	e58d009c 	str	r0, [sp, #156]
  831f20:	e1a00002 	mov	r0, r2
  831f24:	e58d20bc 	str	r2, [sp, #188]
  831f28:	13e02003 	mvnne	r2, #3	; 0x3
  831f2c:	03e02001 	mvneq	r2, #1	; 0x1
  831f30:	e58d3164 	str	r3, [sp, #356]
  831f34:	e58d1040 	str	r1, [sp, #64]
  831f38:	e58d2150 	str	r2, [sp, #336]
  831f3c:	ebed3d7b 	bl	381530 <__aeabi_idiv>
  831f40:	e59d3164 	ldr	r3, [sp, #356]
  831f44:	e3500002 	cmp	r0, #2	; 0x2
  831f48:	b3a00002 	movlt	r0, #2	; 0x2
  831f4c:	e3530007 	cmp	r3, #7	; 0x7
  831f50:	c1a05143 	asrgt	r5, r3, #2
  831f54:	e58d0020 	str	r0, [sp, #32]
  831f58:	c58d5028 	strgt	r5, [sp, #40]
  831f5c:	ca000004 	bgt	831f74 <_Z15PVRTCDecompressPKviiiPh+0x70>
  831f60:	e59d7164 	ldr	r7, [sp, #356]
  831f64:	e3570000 	cmp	r7, #0	; 0x0
  831f68:	da000410 	ble	832fb0 <_Z15PVRTCDecompressPKviiiPh+0x10ac>
  831f6c:	e3a09002 	mov	r9, #2	; 0x2
  831f70:	e58d9028 	str	r9, [sp, #40]
  831f74:	e3a03000 	mov	r3, #0	; 0x0
  831f78:	e58d30c0 	str	r3, [sp, #192]
  831f7c:	e0544003 	subs	r4, r4, r3
  831f80:	13a04001 	movne	r4, #1	; 0x1
  831f84:	e58d3610 	str	r3, [sp, #1552]
  831f88:	e58d403c 	str	r4, [sp, #60]
  831f8c:	e58d3614 	str	r3, [sp, #1556]
  831f90:	e58d315c 	str	r3, [sp, #348]
  831f94:	e58d3618 	str	r3, [sp, #1560]
  831f98:	e58d361c 	str	r3, [sp, #1564]
  831f9c:	e59d10bc 	ldr	r1, [sp, #188]
  831fa0:	e3510000 	cmp	r1, #0	; 0x0
  831fa4:	da0003f7 	ble	832f88 <_Z15PVRTCDecompressPKviiiPh+0x1084>
  831fa8:	e59d515c 	ldr	r5, [sp, #348]
  831fac:	e28d7e57 	add	r7, sp, #1392	; 0x570
  831fb0:	e59d2164 	ldr	r2, [sp, #356]
  831fb4:	e28dae37 	add	sl, sp, #880	; 0x370
  831fb8:	e2453002 	sub	r3, r5, #2	; 0x2
  831fbc:	e59db028 	ldr	fp, [sp, #40]
  831fc0:	e2424001 	sub	r4, r2, #1	; 0x1
  831fc4:	e58d7064 	str	r7, [sp, #100]
  831fc8:	e0044003 	and	r4, r4, r3
  831fcc:	e1e03005 	mvn	r3, r5
  831fd0:	e2842003 	add	r2, r4, #3	; 0x3
  831fd4:	e2033002 	and	r3, r3, #2	; 0x2
  831fd8:	e3540000 	cmp	r4, #0	; 0x0
  831fdc:	e59d70bc 	ldr	r7, [sp, #188]
  831fe0:	b1a04002 	movlt	r4, r2
  831fe4:	e2052003 	and	r2, r5, #3	; 0x3
  831fe8:	e1822083 	orr	r2, r2, r3, lsl #1
  831fec:	e58d2158 	str	r2, [sp, #344]
  831ff0:	e59d9158 	ldr	r9, [sp, #344]
  831ff4:	e1a04144 	asr	r4, r4, #2
  831ff8:	e2422001 	sub	r2, r2, #1	; 0x1
  831ffc:	e28d5e17 	add	r5, sp, #368	; 0x170
  832000:	e2893001 	add	r3, r9, #1	; 0x1
  832004:	e24b1001 	sub	r1, fp, #1	; 0x1
  832008:	e1a0c309 	lsl	ip, r9, #6
  83200c:	e59d9020 	ldr	r9, [sp, #32]
  832010:	e2840001 	add	r0, r4, #1	; 0x1
  832014:	e08a2302 	add	r2, sl, r2, lsl #6
  832018:	e08a3303 	add	r3, sl, r3, lsl #6
  83201c:	e58da048 	str	sl, [sp, #72]
  832020:	e58dc14c 	str	ip, [sp, #332]
  832024:	e085a00c 	add	sl, r5, ip
  832028:	e58d5054 	str	r5, [sp, #84]
  83202c:	e0001001 	and	r1, r0, r1
  832030:	e58d2168 	str	r2, [sp, #360]
  832034:	e2477001 	sub	r7, r7, #1	; 0x1
  832038:	e58d106c 	str	r1, [sp, #108]
  83203c:	e2499001 	sub	r9, r9, #1	; 0x1
  832040:	e58d316c 	str	r3, [sp, #364]
  832044:	e58d7120 	str	r7, [sp, #288]
  832048:	e58d9124 	str	r9, [sp, #292]
  83204c:	e58da144 	str	sl, [sp, #324]
  832050:	e59db064 	ldr	fp, [sp, #100]
  832054:	e59dc064 	ldr	ip, [sp, #100]
  832058:	e59d1064 	ldr	r1, [sp, #100]
  83205c:	e28bb004 	add	fp, fp, #4	; 0x4
  832060:	e59d2064 	ldr	r2, [sp, #100]
  832064:	e28cc020 	add	ip, ip, #32	; 0x20
  832068:	e59d3064 	ldr	r3, [sp, #100]
  83206c:	e2811024 	add	r1, r1, #36	; 0x24
  832070:	e59d5064 	ldr	r5, [sp, #100]
  832074:	e2822040 	add	r2, r2, #64	; 0x40
  832078:	e59d7064 	ldr	r7, [sp, #100]
  83207c:	e2833044 	add	r3, r3, #68	; 0x44
  832080:	e59d9064 	ldr	r9, [sp, #100]
  832084:	e2855060 	add	r5, r5, #96	; 0x60
  832088:	e59da064 	ldr	sl, [sp, #100]
  83208c:	e2877064 	add	r7, r7, #100	; 0x64
  832090:	e58db140 	str	fp, [sp, #320]
  832094:	e2899008 	add	r9, r9, #8	; 0x8
  832098:	e58dc128 	str	ip, [sp, #296]
  83209c:	e28aa028 	add	sl, sl, #40	; 0x28
  8320a0:	e58d111c 	str	r1, [sp, #284]
  8320a4:	e58d212c 	str	r2, [sp, #300]
  8320a8:	e58d3118 	str	r3, [sp, #280]
  8320ac:	e58d5134 	str	r5, [sp, #308]
  8320b0:	e58d7114 	str	r7, [sp, #276]
  8320b4:	e58d9110 	str	r9, [sp, #272]
  8320b8:	e58da10c 	str	sl, [sp, #268]
  8320bc:	e59db064 	ldr	fp, [sp, #100]
  8320c0:	e59dc064 	ldr	ip, [sp, #100]
  8320c4:	e59d1064 	ldr	r1, [sp, #100]
  8320c8:	e28bb048 	add	fp, fp, #72	; 0x48
  8320cc:	e59d2064 	ldr	r2, [sp, #100]
  8320d0:	e28cc068 	add	ip, ip, #104	; 0x68
  8320d4:	e59d3064 	ldr	r3, [sp, #100]
  8320d8:	e281100c 	add	r1, r1, #12	; 0xc
  8320dc:	e59d5064 	ldr	r5, [sp, #100]
  8320e0:	e282202c 	add	r2, r2, #44	; 0x2c
  8320e4:	e59d7064 	ldr	r7, [sp, #100]
  8320e8:	e283304c 	add	r3, r3, #76	; 0x4c
  8320ec:	e59d9064 	ldr	r9, [sp, #100]
  8320f0:	e285506c 	add	r5, r5, #108	; 0x6c
  8320f4:	e58db108 	str	fp, [sp, #264]
  8320f8:	e2877010 	add	r7, r7, #16	; 0x10
  8320fc:	e58dc104 	str	ip, [sp, #260]
  832100:	e2899014 	add	r9, r9, #20	; 0x14
  832104:	e58d1100 	str	r1, [sp, #256]
  832108:	e58d20fc 	str	r2, [sp, #252]
  83210c:	e58d30f8 	str	r3, [sp, #248]
  832110:	e58d50f4 	str	r5, [sp, #244]
  832114:	e58d7130 	str	r7, [sp, #304]
  832118:	e58d90f0 	str	r9, [sp, #240]
  83211c:	e59da064 	ldr	sl, [sp, #100]
  832120:	e59db064 	ldr	fp, [sp, #100]
  832124:	e59dc064 	ldr	ip, [sp, #100]
  832128:	e28aa030 	add	sl, sl, #48	; 0x30
  83212c:	e59d1064 	ldr	r1, [sp, #100]
  832130:	e28bb034 	add	fp, fp, #52	; 0x34
  832134:	e59d2064 	ldr	r2, [sp, #100]
  832138:	e28cc050 	add	ip, ip, #80	; 0x50
  83213c:	e59d3064 	ldr	r3, [sp, #100]
  832140:	e2811054 	add	r1, r1, #84	; 0x54
  832144:	e59d5064 	ldr	r5, [sp, #100]
  832148:	e2822070 	add	r2, r2, #112	; 0x70
  83214c:	e59d7064 	ldr	r7, [sp, #100]
  832150:	e2833074 	add	r3, r3, #116	; 0x74
  832154:	e59d9064 	ldr	r9, [sp, #100]
  832158:	e2855018 	add	r5, r5, #24	; 0x18
  83215c:	e58da148 	str	sl, [sp, #328]
  832160:	e2877038 	add	r7, r7, #56	; 0x38
  832164:	e58db0ec 	str	fp, [sp, #236]
  832168:	e2899058 	add	r9, r9, #88	; 0x58
  83216c:	e58dc138 	str	ip, [sp, #312]
  832170:	e58d10e8 	str	r1, [sp, #232]
  832174:	e58d213c 	str	r2, [sp, #316]
  832178:	e58d30e4 	str	r3, [sp, #228]
  83217c:	e58d50e0 	str	r5, [sp, #224]
  832180:	e3a05000 	mov	r5, #0	; 0x0
  832184:	e58d70dc 	str	r7, [sp, #220]
  832188:	e28d7e61 	add	r7, sp, #1552	; 0x610
  83218c:	e58d90d8 	str	r9, [sp, #216]
  832190:	e28d9e62 	add	r9, sp, #1568	; 0x620
  832194:	e59da064 	ldr	sl, [sp, #100]
  832198:	e59db064 	ldr	fp, [sp, #100]
  83219c:	e28aa078 	add	sl, sl, #120	; 0x78
  8321a0:	e58da0d4 	str	sl, [sp, #212]
  8321a4:	e59fafd4 	ldr	sl, [pc, #4052]	; 833180 <_Z15PVRTCDecompressPKviiiPh+0x127c>
  8321a8:	e28bb01c 	add	fp, fp, #28	; 0x1c
  8321ac:	e59dc064 	ldr	ip, [sp, #100]
  8321b0:	e59d1064 	ldr	r1, [sp, #100]
  8321b4:	e59d2064 	ldr	r2, [sp, #100]
  8321b8:	e28cc03c 	add	ip, ip, #60	; 0x3c
  8321bc:	e59d3158 	ldr	r3, [sp, #344]
  8321c0:	e281105c 	add	r1, r1, #92	; 0x5c
  8321c4:	e282207c 	add	r2, r2, #124	; 0x7c
  8321c8:	e58db0d0 	str	fp, [sp, #208]
  8321cc:	e2433002 	sub	r3, r3, #2	; 0x2
  8321d0:	e58dc0cc 	str	ip, [sp, #204]
  8321d4:	e58d10c8 	str	r1, [sp, #200]
  8321d8:	e58d20c4 	str	r2, [sp, #196]
  8321dc:	e58d3044 	str	r3, [sp, #68]
  8321e0:	e58d5038 	str	r5, [sp, #56]
  8321e4:	e58d7098 	str	r7, [sp, #152]
  8321e8:	e58d9094 	str	r9, [sp, #148]
  8321ec:	e58da160 	str	sl, [sp, #352]
  8321f0:	e59dc150 	ldr	ip, [sp, #336]
  8321f4:	e59db038 	ldr	fp, [sp, #56]
  8321f8:	e59d2120 	ldr	r2, [sp, #288]
  8321fc:	e08b000c 	add	r0, fp, ip
  832200:	e59d1040 	ldr	r1, [sp, #64]
  832204:	e0020000 	and	r0, r2, r0
  832208:	ebed3cc8 	bl	381530 <__aeabi_idiv>
  83220c:	e59d3028 	ldr	r3, [sp, #40]
  832210:	e59d7124 	ldr	r7, [sp, #292]
  832214:	e1540003 	cmp	r4, r3
  832218:	e2806001 	add	r6, r0, #1	; 0x1
  83221c:	e1a05000 	mov	r5, r0
  832220:	e0066007 	and	r6, r6, r7
  832224:	2a0006a0 	bcs	833cac <_Z15PVRTCDecompressPKviiiPh+0x1da8>
  832228:	e59da020 	ldr	sl, [sp, #32]
  83222c:	e155000a 	cmp	r5, sl
  832230:	2a00067c 	bcs	833c28 <_Z15PVRTCDecompressPKviiiPh+0x1d24>
  832234:	e59d0028 	ldr	r0, [sp, #40]
  832238:	eb0006e8 	bl	833de0 <_Z22util_number_is_power_2j>
  83223c:	e3500000 	cmp	r0, #0	; 0x0
  832240:	0a000684 	beq	833c58 <_Z15PVRTCDecompressPKviiiPh+0x1d54>
  832244:	e59d0020 	ldr	r0, [sp, #32]
  832248:	eb0006e4 	bl	833de0 <_Z22util_number_is_power_2j>
  83224c:	e3500000 	cmp	r0, #0	; 0x0
  832250:	0a00068c 	beq	833c88 <_Z15PVRTCDecompressPKviiiPh+0x1d84>
  832254:	e59db028 	ldr	fp, [sp, #40]
  832258:	e3a01000 	mov	r1, #0	; 0x0
  83225c:	e59dc020 	ldr	ip, [sp, #32]
  832260:	e3a02001 	mov	r2, #1	; 0x1
  832264:	e1a00001 	mov	r0, r1
  832268:	e1a03002 	mov	r3, r2
  83226c:	e15b000c 	cmp	fp, ip
  832270:	21a0e004 	movcs	lr, r4
  832274:	31a0c00b 	movcc	ip, fp
  832278:	31a0e005 	movcc	lr, r5
  83227c:	e1130004 	tst	r3, r4
  832280:	e2811001 	add	r1, r1, #1	; 0x1
  832284:	11800002 	orrne	r0, r0, r2
  832288:	e1130005 	tst	r3, r5
  83228c:	e1a03083 	lsl	r3, r3, #1
  832290:	11800082 	orrne	r0, r0, r2, lsl #1
  832294:	e153000c 	cmp	r3, ip
  832298:	e1a02102 	lsl	r2, r2, #2
  83229c:	3afffff6 	bcc	83227c <_Z15PVRTCDecompressPKviiiPh+0x378>
  8322a0:	e1a0e13e 	lsr	lr, lr, r1
  8322a4:	e59d2028 	ldr	r2, [sp, #40]
  8322a8:	e1a01081 	lsl	r1, r1, #1
  8322ac:	e59d309c 	ldr	r3, [sp, #156]
  8322b0:	e180111e 	orr	r1, r0, lr, lsl r1
  8322b4:	e1540002 	cmp	r4, r2
  8322b8:	e0831181 	add	r1, r3, r1, lsl #3
  8322bc:	e58d1620 	str	r1, [sp, #1568]
  8322c0:	3a000007 	bcc	8322e4 <_Z15PVRTCDecompressPKviiiPh+0x3e0>
  8322c4:	e59f0eb8 	ldr	r0, [pc, #3768]	; 833184 <_Z15PVRTCDecompressPKviiiPh+0x1280>
  8322c8:	e300123d 	movw	r1, #573	; 0x23d
  8322cc:	e59f2eb4 	ldr	r2, [pc, #3764]	; 833188 <_Z15PVRTCDecompressPKviiiPh+0x1284>
  8322d0:	e59f3eb4 	ldr	r3, [pc, #3764]	; 83318c <_Z15PVRTCDecompressPKviiiPh+0x1288>
  8322d4:	e08f0000 	add	r0, pc, r0
  8322d8:	e08f2002 	add	r2, pc, r2
  8322dc:	e08f3003 	add	r3, pc, r3
  8322e0:	ebecfc26 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  8322e4:	e59d7020 	ldr	r7, [sp, #32]
  8322e8:	e1560007 	cmp	r6, r7
  8322ec:	2a000644 	bcs	833c04 <_Z15PVRTCDecompressPKviiiPh+0x1d00>
  8322f0:	e59d0028 	ldr	r0, [sp, #40]
  8322f4:	eb0006b9 	bl	833de0 <_Z22util_number_is_power_2j>
  8322f8:	e3500000 	cmp	r0, #0	; 0x0
  8322fc:	0a000637 	beq	833be0 <_Z15PVRTCDecompressPKviiiPh+0x1cdc>
  832300:	e59d0020 	ldr	r0, [sp, #32]
  832304:	eb0006b5 	bl	833de0 <_Z22util_number_is_power_2j>
  832308:	e3500000 	cmp	r0, #0	; 0x0
  83230c:	0a0005c1 	beq	833a18 <_Z15PVRTCDecompressPKviiiPh+0x1b14>
  832310:	e59d9028 	ldr	r9, [sp, #40]
  832314:	e3a01000 	mov	r1, #0	; 0x0
  832318:	e59da020 	ldr	sl, [sp, #32]
  83231c:	e3a02001 	mov	r2, #1	; 0x1
  832320:	e1a00001 	mov	r0, r1
  832324:	e1a03002 	mov	r3, r2
  832328:	e159000a 	cmp	r9, sl
  83232c:	21a0e004 	movcs	lr, r4
  832330:	21a0c00a 	movcs	ip, sl
  832334:	31a0c009 	movcc	ip, r9
  832338:	31a0e006 	movcc	lr, r6
  83233c:	e1130004 	tst	r3, r4
  832340:	e2811001 	add	r1, r1, #1	; 0x1
  832344:	11800002 	orrne	r0, r0, r2
  832348:	e1130006 	tst	r3, r6
  83234c:	e1a03083 	lsl	r3, r3, #1
  832350:	11800082 	orrne	r0, r0, r2, lsl #1
  832354:	e153000c 	cmp	r3, ip
  832358:	e1a02102 	lsl	r2, r2, #2
  83235c:	3afffff6 	bcc	83233c <_Z15PVRTCDecompressPKviiiPh+0x438>
  832360:	e1a0e13e 	lsr	lr, lr, r1
  832364:	e59db06c 	ldr	fp, [sp, #108]
  832368:	e59dc028 	ldr	ip, [sp, #40]
  83236c:	e1a01081 	lsl	r1, r1, #1
  832370:	e180111e 	orr	r1, r0, lr, lsl r1
  832374:	e59d209c 	ldr	r2, [sp, #156]
  832378:	e15b000c 	cmp	fp, ip
  83237c:	e0821181 	add	r1, r2, r1, lsl #3
  832380:	e58d1624 	str	r1, [sp, #1572]
  832384:	3a000007 	bcc	8323a8 <_Z15PVRTCDecompressPKviiiPh+0x4a4>
  832388:	e59f0e00 	ldr	r0, [pc, #3584]	; 833190 <_Z15PVRTCDecompressPKviiiPh+0x128c>
  83238c:	e300123d 	movw	r1, #573	; 0x23d
  832390:	e59f2dfc 	ldr	r2, [pc, #3580]	; 833194 <_Z15PVRTCDecompressPKviiiPh+0x1290>
  832394:	e59f3dfc 	ldr	r3, [pc, #3580]	; 833198 <_Z15PVRTCDecompressPKviiiPh+0x1294>
  832398:	e08f0000 	add	r0, pc, r0
  83239c:	e08f2002 	add	r2, pc, r2
  8323a0:	e08f3003 	add	r3, pc, r3
  8323a4:	ebecfbf5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  8323a8:	e59d3020 	ldr	r3, [sp, #32]
  8323ac:	e1550003 	cmp	r5, r3
  8323b0:	2a00058f 	bcs	8339f4 <_Z15PVRTCDecompressPKviiiPh+0x1af0>
  8323b4:	e59d0028 	ldr	r0, [sp, #40]
  8323b8:	eb000688 	bl	833de0 <_Z22util_number_is_power_2j>
  8323bc:	e3500000 	cmp	r0, #0	; 0x0
  8323c0:	0a000582 	beq	8339d0 <_Z15PVRTCDecompressPKviiiPh+0x1acc>
  8323c4:	e59d0020 	ldr	r0, [sp, #32]
  8323c8:	eb000684 	bl	833de0 <_Z22util_number_is_power_2j>
  8323cc:	e3500000 	cmp	r0, #0	; 0x0
  8323d0:	0a000575 	beq	8339ac <_Z15PVRTCDecompressPKviiiPh+0x1aa8>
  8323d4:	e59d7028 	ldr	r7, [sp, #40]
  8323d8:	e3a01000 	mov	r1, #0	; 0x0
  8323dc:	e59d9020 	ldr	r9, [sp, #32]
  8323e0:	e3a02001 	mov	r2, #1	; 0x1
  8323e4:	e1a00001 	mov	r0, r1
  8323e8:	e1a03002 	mov	r3, r2
  8323ec:	e1570009 	cmp	r7, r9
  8323f0:	31a0c007 	movcc	ip, r7
  8323f4:	21a0c009 	movcs	ip, r9
  8323f8:	259de06c 	ldrcs	lr, [sp, #108]
  8323fc:	31a0e005 	movcc	lr, r5
  832400:	359d706c 	ldrcc	r7, [sp, #108]
  832404:	21a0700e 	movcs	r7, lr
  832408:	e1130007 	tst	r3, r7
  83240c:	e2811001 	add	r1, r1, #1	; 0x1
  832410:	11800002 	orrne	r0, r0, r2
  832414:	e1130005 	tst	r3, r5
  832418:	e1a03083 	lsl	r3, r3, #1
  83241c:	11800082 	orrne	r0, r0, r2, lsl #1
  832420:	e153000c 	cmp	r3, ip
  832424:	e1a02102 	lsl	r2, r2, #2
  832428:	3afffff6 	bcc	832408 <_Z15PVRTCDecompressPKviiiPh+0x504>
  83242c:	e1a0e13e 	lsr	lr, lr, r1
  832430:	e59da06c 	ldr	sl, [sp, #108]
  832434:	e59db028 	ldr	fp, [sp, #40]
  832438:	e1a01081 	lsl	r1, r1, #1
  83243c:	e180111e 	orr	r1, r0, lr, lsl r1
  832440:	e59dc09c 	ldr	ip, [sp, #156]
  832444:	e15a000b 	cmp	sl, fp
  832448:	e08c1181 	add	r1, ip, r1, lsl #3
  83244c:	e58d1628 	str	r1, [sp, #1576]
  832450:	3a000007 	bcc	832474 <_Z15PVRTCDecompressPKviiiPh+0x570>
  832454:	e59f0d40 	ldr	r0, [pc, #3392]	; 83319c <_Z15PVRTCDecompressPKviiiPh+0x1298>
  832458:	e300123d 	movw	r1, #573	; 0x23d
  83245c:	e59f2d3c 	ldr	r2, [pc, #3388]	; 8331a0 <_Z15PVRTCDecompressPKviiiPh+0x129c>
  832460:	e59f3d3c 	ldr	r3, [pc, #3388]	; 8331a4 <_Z15PVRTCDecompressPKviiiPh+0x12a0>
  832464:	e08f0000 	add	r0, pc, r0
  832468:	e08f2002 	add	r2, pc, r2
  83246c:	e08f3003 	add	r3, pc, r3
  832470:	ebecfbc2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  832474:	e59d1020 	ldr	r1, [sp, #32]
  832478:	e1560001 	cmp	r6, r1
  83247c:	2a000583 	bcs	833a90 <_Z15PVRTCDecompressPKviiiPh+0x1b8c>
  832480:	e59d0028 	ldr	r0, [sp, #40]
  832484:	eb000655 	bl	833de0 <_Z22util_number_is_power_2j>
  832488:	e3500000 	cmp	r0, #0	; 0x0
  83248c:	0a00056a 	beq	833a3c <_Z15PVRTCDecompressPKviiiPh+0x1b38>
  832490:	e59d0020 	ldr	r0, [sp, #32]
  832494:	eb000651 	bl	833de0 <_Z22util_number_is_power_2j>
  832498:	e3500000 	cmp	r0, #0	; 0x0
  83249c:	0a000572 	beq	833a6c <_Z15PVRTCDecompressPKviiiPh+0x1b68>
  8324a0:	e59d2028 	ldr	r2, [sp, #40]
  8324a4:	e3a00001 	mov	r0, #1	; 0x1
  8324a8:	e59d3020 	ldr	r3, [sp, #32]
  8324ac:	e1a01000 	mov	r1, r0
  8324b0:	e1520003 	cmp	r2, r3
  8324b4:	21a0e003 	movcs	lr, r3
  8324b8:	e3a03000 	mov	r3, #0	; 0x0
  8324bc:	259dc06c 	ldrcs	ip, [sp, #108]
  8324c0:	31a0e002 	movcc	lr, r2
  8324c4:	359d506c 	ldrcc	r5, [sp, #108]
  8324c8:	31a0c006 	movcc	ip, r6
  8324cc:	21a0500c 	movcs	r5, ip
  8324d0:	e1a02003 	mov	r2, r3
  8324d4:	e1110005 	tst	r1, r5
  8324d8:	e2833001 	add	r3, r3, #1	; 0x1
  8324dc:	11822000 	orrne	r2, r2, r0
  8324e0:	e1110006 	tst	r1, r6
  8324e4:	e1a01081 	lsl	r1, r1, #1
  8324e8:	11822080 	orrne	r2, r2, r0, lsl #1
  8324ec:	e151000e 	cmp	r1, lr
  8324f0:	e1a00100 	lsl	r0, r0, #2
  8324f4:	3afffff6 	bcc	8324d4 <_Z15PVRTCDecompressPKviiiPh+0x5d0>
  8324f8:	e1a0c33c 	lsr	ip, ip, r3
  8324fc:	e1a03083 	lsl	r3, r3, #1
  832500:	e59d509c 	ldr	r5, [sp, #156]
  832504:	e182331c 	orr	r3, r2, ip, lsl r3
  832508:	e59d0098 	ldr	r0, [sp, #152]
  83250c:	e59d1094 	ldr	r1, [sp, #148]
  832510:	e3a02010 	mov	r2, #16	; 0x10
  832514:	e0853183 	add	r3, r5, r3, lsl #3
  832518:	e58d362c 	str	r3, [sp, #1580]
  83251c:	ebecf9fc 	bl	370d14 <_ZN3glf11GlobalsBaseD1Ev-0x834>
  832520:	e3500000 	cmp	r0, #0	; 0x0
  832524:	0a000127 	beq	8329c8 <_Z15PVRTCDecompressPKviiiPh+0xac4>
  832528:	e59d9054 	ldr	r9, [sp, #84]
  83252c:	e3a07000 	mov	r7, #0	; 0x0
  832530:	e59da048 	ldr	sl, [sp, #72]
  832534:	e3a0c040 	mov	ip, #64	; 0x40
  832538:	e59db094 	ldr	fp, [sp, #148]
  83253c:	e3a01080 	mov	r1, #128	; 0x80
  832540:	e3a020c0 	mov	r2, #192	; 0xc0
  832544:	e58d701c 	str	r7, [sp, #28]
  832548:	e58d902c 	str	r9, [sp, #44]
  83254c:	e58da030 	str	sl, [sp, #48]
  832550:	e58db068 	str	fp, [sp, #104]
  832554:	e58dc060 	str	ip, [sp, #96]
  832558:	e58d1034 	str	r1, [sp, #52]
  83255c:	e58d2024 	str	r2, [sp, #36]
  832560:	e58d7078 	str	r7, [sp, #120]
  832564:	e58d4154 	str	r4, [sp, #340]
  832568:	e59db02c 	ldr	fp, [sp, #44]
  83256c:	e3a08000 	mov	r8, #0	; 0x0
  832570:	e59d2030 	ldr	r2, [sp, #48]
  832574:	e3a04002 	mov	r4, #2	; 0x2
  832578:	e59d9078 	ldr	r9, [sp, #120]
  83257c:	e28bb040 	add	fp, fp, #64	; 0x40
  832580:	e2822080 	add	r2, r2, #128	; 0x80
  832584:	e59d7064 	ldr	r7, [sp, #100]
  832588:	e59da054 	ldr	sl, [sp, #84]
  83258c:	e1a00008 	mov	r0, r8
  832590:	e58db084 	str	fp, [sp, #132]
  832594:	e59dc030 	ldr	ip, [sp, #48]
  832598:	e59d102c 	ldr	r1, [sp, #44]
  83259c:	e58d2088 	str	r2, [sp, #136]
  8325a0:	e28cc040 	add	ip, ip, #64	; 0x40
  8325a4:	e59d5030 	ldr	r5, [sp, #48]
  8325a8:	e2811080 	add	r1, r1, #128	; 0x80
  8325ac:	e59db01c 	ldr	fp, [sp, #28]
  8325b0:	e59d2060 	ldr	r2, [sp, #96]
  8325b4:	e28550c0 	add	r5, r5, #192	; 0xc0
  8325b8:	e58dc090 	str	ip, [sp, #144]
  8325bc:	e3a0c001 	mov	ip, #1	; 0x1
  8325c0:	e58d108c 	str	r1, [sp, #140]
  8325c4:	e08a6002 	add	r6, sl, r2
  8325c8:	e59d302c 	ldr	r3, [sp, #44]
  8325cc:	e0871309 	add	r1, r7, r9, lsl #6
  8325d0:	e58d5080 	str	r5, [sp, #128]
  8325d4:	e08a700b 	add	r7, sl, fp
  8325d8:	e3a05003 	mov	r5, #3	; 0x3
  8325dc:	e28330c0 	add	r3, r3, #192	; 0xc0
  8325e0:	e58d307c 	str	r3, [sp, #124]
  8325e4:	e59d9068 	ldr	r9, [sp, #104]
  8325e8:	e30f3ffe 	movw	r3, #65534	; 0xfffe
  8325ec:	e3403000 	movt	r3, #0	; 0x0
  8325f0:	e799a008 	ldr	sl, [r9, r8]
  8325f4:	e59ab004 	ldr	fp, [sl, #4]
  8325f8:	e31b0902 	tst	fp, #32768	; 0x8000
  8325fc:	e00b3003 	and	r3, fp, r3
  832600:	e1a0282b 	lsr	r2, fp, #16
  832604:	1a000343 	bne	833318 <_Z15PVRTCDecompressPKviiiPh+0x1414>
  832608:	e20bb00e 	and	fp, fp, #14	; 0xe
  83260c:	e58db00c 	str	fp, [sp, #12]
  832610:	e1a0b1a3 	lsr	fp, r3, #3
  832614:	e1a093a3 	lsr	r9, r3, #7
  832618:	e20bb01e 	and	fp, fp, #30	; 0x1e
  83261c:	e58db010 	str	fp, [sp, #16]
  832620:	e59db00c 	ldr	fp, [sp, #12]
  832624:	e209901e 	and	r9, r9, #30	; 0x1e
  832628:	e1a035a3 	lsr	r3, r3, #11
  83262c:	e58d3014 	str	r3, [sp, #20]
  832630:	e1899229 	orr	r9, r9, r9, lsr #4
  832634:	e1a0b08b 	lsl	fp, fp, #1
  832638:	e58db00c 	str	fp, [sp, #12]
  83263c:	e5819000 	str	r9, [r1]
  832640:	e59d3010 	ldr	r3, [sp, #16]
  832644:	e183b223 	orr	fp, r3, r3, lsr #4
  832648:	e581b004 	str	fp, [r1, #4]
  83264c:	e59db00c 	ldr	fp, [sp, #12]
  832650:	e18b91ab 	orr	r9, fp, fp, lsr #3
  832654:	e5819008 	str	r9, [r1, #8]
  832658:	e59d9014 	ldr	r9, [sp, #20]
  83265c:	e209300e 	and	r3, r9, #14	; 0xe
  832660:	e581300c 	str	r3, [r1, #12]
  832664:	e3120902 	tst	r2, #32768	; 0x8000
  832668:	1a000253 	bne	832fbc <_Z15PVRTCDecompressPKviiiPh+0x10b8>
  83266c:	e1a093a2 	lsr	r9, r2, #7
  832670:	e1a031a2 	lsr	r3, r2, #3
  832674:	e209901e 	and	r9, r9, #30	; 0x1e
  832678:	e202b00f 	and	fp, r2, #15	; 0xf
  83267c:	e203301e 	and	r3, r3, #30	; 0x1e
  832680:	e1a025a2 	lsr	r2, r2, #11
  832684:	e1899229 	orr	r9, r9, r9, lsr #4
  832688:	e5819010 	str	r9, [r1, #16]
  83268c:	e5919008 	ldr	r9, [r1, #8]
  832690:	e1833223 	orr	r3, r3, r3, lsr #4
  832694:	e202200e 	and	r2, r2, #14	; 0xe
  832698:	e5813014 	str	r3, [r1, #20]
  83269c:	e581201c 	str	r2, [r1, #28]
  8326a0:	e1a0b08b 	lsl	fp, fp, #1
  8326a4:	e1893249 	orr	r3, r9, r9, asr #4
  8326a8:	e581b018 	str	fp, [r1, #24]
  8326ac:	e5813008 	str	r3, [r1, #8]
  8326b0:	e59a3004 	ldr	r3, [sl, #4]
  8326b4:	e59d903c 	ldr	r9, [sp, #60]
  8326b8:	e2033001 	and	r3, r3, #1	; 0x1
  8326bc:	e59a2000 	ldr	r2, [sl]
  8326c0:	e1190003 	tst	r9, r3
  8326c4:	0a00024a 	beq	832ff4 <_Z15PVRTCDecompressPKviiiPh+0x10f0>
  8326c8:	e59db034 	ldr	fp, [sp, #52]
  8326cc:	e59d9024 	ldr	r9, [sp, #36]
  8326d0:	e59da054 	ldr	sl, [sp, #84]
  8326d4:	e59d3054 	ldr	r3, [sp, #84]
  8326d8:	e08aa00b 	add	sl, sl, fp
  8326dc:	e280b005 	add	fp, r0, #5	; 0x5
  8326e0:	e58da004 	str	sl, [sp, #4]
  8326e4:	e0833009 	add	r3, r3, r9
  8326e8:	e58db014 	str	fp, [sp, #20]
  8326ec:	e280a004 	add	sl, r0, #4	; 0x4
  8326f0:	e59db01c 	ldr	fp, [sp, #28]
  8326f4:	e2809007 	add	r9, r0, #7	; 0x7
  8326f8:	e58d3000 	str	r3, [sp]
  8326fc:	e2803006 	add	r3, r0, #6	; 0x6
  832700:	e58da018 	str	sl, [sp, #24]
  832704:	e58d3010 	str	r3, [sp, #16]
  832708:	e58d900c 	str	r9, [sp, #12]
  83270c:	e59da048 	ldr	sl, [sp, #72]
  832710:	e59d9060 	ldr	r9, [sp, #96]
  832714:	e59d3048 	ldr	r3, [sp, #72]
  832718:	e08aa00b 	add	sl, sl, fp
  83271c:	e59db034 	ldr	fp, [sp, #52]
  832720:	e58da04c 	str	sl, [sp, #76]
  832724:	e0833009 	add	r3, r3, r9
  832728:	e59da048 	ldr	sl, [sp, #72]
  83272c:	e59d9024 	ldr	r9, [sp, #36]
  832730:	e58d3058 	str	r3, [sp, #88]
  832734:	e08aa00b 	add	sl, sl, fp
  832738:	e59d3048 	ldr	r3, [sp, #72]
  83273c:	e58da050 	str	sl, [sp, #80]
  832740:	e1a0af22 	lsr	sl, r2, #30
  832744:	e0833009 	add	r3, r3, r9
  832748:	e58da0b8 	str	sl, [sp, #184]
  83274c:	e58d305c 	str	r3, [sp, #92]
  832750:	e3a03001 	mov	r3, #1	; 0x1
  832754:	e7873100 	str	r3, [r7, r0, lsl #2]
  832758:	e202a003 	and	sl, r2, #3	; 0x3
  83275c:	e59db04c 	ldr	fp, [sp, #76]
  832760:	e7e19252 	ubfx	r9, r2, #4, #2
  832764:	e78ba100 	str	sl, [fp, r0, lsl #2]
  832768:	e7e1a152 	ubfx	sl, r2, #2, #2
  83276c:	e787310c 	str	r3, [r7, ip, lsl #2]
  832770:	e7e1b352 	ubfx	fp, r2, #6, #2
  832774:	e58d9070 	str	r9, [sp, #112]
  832778:	e7873104 	str	r3, [r7, r4, lsl #2]
  83277c:	e59d904c 	ldr	r9, [sp, #76]
  832780:	e58db074 	str	fp, [sp, #116]
  832784:	e7e1b552 	ubfx	fp, r2, #10, #2
  832788:	e789a104 	str	sl, [r9, r4, lsl #2]
  83278c:	e7e1a452 	ubfx	sl, r2, #8, #2
  832790:	e58da0a0 	str	sl, [sp, #160]
  832794:	e7e1a652 	ubfx	sl, r2, #12, #2
  832798:	e7873105 	str	r3, [r7, r5, lsl #2]
  83279c:	e59d9018 	ldr	r9, [sp, #24]
  8327a0:	e58db0a4 	str	fp, [sp, #164]
  8327a4:	e7873109 	str	r3, [r7, r9, lsl #2]
  8327a8:	e59db070 	ldr	fp, [sp, #112]
  8327ac:	e58da0a8 	str	sl, [sp, #168]
  8327b0:	e59da04c 	ldr	sl, [sp, #76]
  8327b4:	e78ab109 	str	fp, [sl, r9, lsl #2]
  8327b8:	e7e1b752 	ubfx	fp, r2, #14, #2
  8327bc:	e59d9014 	ldr	r9, [sp, #20]
  8327c0:	e7e1a852 	ubfx	sl, r2, #16, #2
  8327c4:	e58db070 	str	fp, [sp, #112]
  8327c8:	e7873109 	str	r3, [r7, r9, lsl #2]
  8327cc:	e7e19952 	ubfx	r9, r2, #18, #2
  8327d0:	e59db010 	ldr	fp, [sp, #16]
  8327d4:	e58da0ac 	str	sl, [sp, #172]
  8327d8:	e787310b 	str	r3, [r7, fp, lsl #2]
  8327dc:	e59da074 	ldr	sl, [sp, #116]
  8327e0:	e58d90b0 	str	r9, [sp, #176]
  8327e4:	e59d904c 	ldr	r9, [sp, #76]
  8327e8:	e789a10b 	str	sl, [r9, fp, lsl #2]
  8327ec:	e7e1bb52 	ubfx	fp, r2, #22, #2
  8327f0:	e59da00c 	ldr	sl, [sp, #12]
  8327f4:	e7e19a52 	ubfx	r9, r2, #20, #2
  8327f8:	e787310a 	str	r3, [r7, sl, lsl #2]
  8327fc:	e7e1ac52 	ubfx	sl, r2, #24, #2
  832800:	e58db04c 	str	fp, [sp, #76]
  832804:	e7e1bd52 	ubfx	fp, r2, #26, #2
  832808:	e7863100 	str	r3, [r6, r0, lsl #2]
  83280c:	e7e12e52 	ubfx	r2, r2, #28, #2
  832810:	e58da074 	str	sl, [sp, #116]
  832814:	e786310c 	str	r3, [r6, ip, lsl #2]
  832818:	e59da0a0 	ldr	sl, [sp, #160]
  83281c:	e58db0b4 	str	fp, [sp, #180]
  832820:	e59db058 	ldr	fp, [sp, #88]
  832824:	e78ba10c 	str	sl, [fp, ip, lsl #2]
  832828:	e58d20a0 	str	r2, [sp, #160]
  83282c:	e7863104 	str	r3, [r6, r4, lsl #2]
  832830:	e7863105 	str	r3, [r6, r5, lsl #2]
  832834:	e59d20a4 	ldr	r2, [sp, #164]
  832838:	e78b2105 	str	r2, [fp, r5, lsl #2]
  83283c:	e59da018 	ldr	sl, [sp, #24]
  832840:	e786310a 	str	r3, [r6, sl, lsl #2]
  832844:	e59db014 	ldr	fp, [sp, #20]
  832848:	e786310b 	str	r3, [r6, fp, lsl #2]
  83284c:	e59d20a8 	ldr	r2, [sp, #168]
  832850:	e59da058 	ldr	sl, [sp, #88]
  832854:	e78a210b 	str	r2, [sl, fp, lsl #2]
  832858:	e59db010 	ldr	fp, [sp, #16]
  83285c:	e786310b 	str	r3, [r6, fp, lsl #2]
  832860:	e59d200c 	ldr	r2, [sp, #12]
  832864:	e7863102 	str	r3, [r6, r2, lsl #2]
  832868:	e59db070 	ldr	fp, [sp, #112]
  83286c:	e78ab102 	str	fp, [sl, r2, lsl #2]
  832870:	e59d2004 	ldr	r2, [sp, #4]
  832874:	e7823100 	str	r3, [r2, r0, lsl #2]
  832878:	e59da0ac 	ldr	sl, [sp, #172]
  83287c:	e59db050 	ldr	fp, [sp, #80]
  832880:	e78ba100 	str	sl, [fp, r0, lsl #2]
  832884:	e782310c 	str	r3, [r2, ip, lsl #2]
  832888:	e7823104 	str	r3, [r2, r4, lsl #2]
  83288c:	e59d20b0 	ldr	r2, [sp, #176]
  832890:	e78b2104 	str	r2, [fp, r4, lsl #2]
  832894:	e59da004 	ldr	sl, [sp, #4]
  832898:	e78a3105 	str	r3, [sl, r5, lsl #2]
  83289c:	e59db018 	ldr	fp, [sp, #24]
  8328a0:	e78a310b 	str	r3, [sl, fp, lsl #2]
  8328a4:	e59d2050 	ldr	r2, [sp, #80]
  8328a8:	e782910b 	str	r9, [r2, fp, lsl #2]
  8328ac:	e59d9014 	ldr	r9, [sp, #20]
  8328b0:	e78a3109 	str	r3, [sl, r9, lsl #2]
  8328b4:	e59db010 	ldr	fp, [sp, #16]
  8328b8:	e78a310b 	str	r3, [sl, fp, lsl #2]
  8328bc:	e59d904c 	ldr	r9, [sp, #76]
  8328c0:	e782910b 	str	r9, [r2, fp, lsl #2]
  8328c4:	e59db00c 	ldr	fp, [sp, #12]
  8328c8:	e78a310b 	str	r3, [sl, fp, lsl #2]
  8328cc:	e59d2000 	ldr	r2, [sp]
  8328d0:	e7823100 	str	r3, [r2, r0, lsl #2]
  8328d4:	e782310c 	str	r3, [r2, ip, lsl #2]
  8328d8:	e59d9074 	ldr	r9, [sp, #116]
  8328dc:	e59da05c 	ldr	sl, [sp, #92]
  8328e0:	e78a910c 	str	r9, [sl, ip, lsl #2]
  8328e4:	e7823104 	str	r3, [r2, r4, lsl #2]
  8328e8:	e7823105 	str	r3, [r2, r5, lsl #2]
  8328ec:	e59db0b4 	ldr	fp, [sp, #180]
  8328f0:	e78ab105 	str	fp, [sl, r5, lsl #2]
  8328f4:	e59d9018 	ldr	r9, [sp, #24]
  8328f8:	e7823109 	str	r3, [r2, r9, lsl #2]
  8328fc:	e59da014 	ldr	sl, [sp, #20]
  832900:	e782310a 	str	r3, [r2, sl, lsl #2]
  832904:	e59db0a0 	ldr	fp, [sp, #160]
  832908:	e59d205c 	ldr	r2, [sp, #92]
  83290c:	e782b10a 	str	fp, [r2, sl, lsl #2]
  832910:	e59d9010 	ldr	r9, [sp, #16]
  832914:	e59da000 	ldr	sl, [sp]
  832918:	e78a3109 	str	r3, [sl, r9, lsl #2]
  83291c:	e59db00c 	ldr	fp, [sp, #12]
  832920:	e78a310b 	str	r3, [sl, fp, lsl #2]
  832924:	e59d30b8 	ldr	r3, [sp, #184]
  832928:	e782310b 	str	r3, [r2, fp, lsl #2]
  83292c:	e2888004 	add	r8, r8, #4	; 0x4
  832930:	e59db040 	ldr	fp, [sp, #64]
  832934:	e3580008 	cmp	r8, #8	; 0x8
  832938:	e2811020 	add	r1, r1, #32	; 0x20
  83293c:	e08cc00b 	add	ip, ip, fp
  832940:	e084400b 	add	r4, r4, fp
  832944:	e085500b 	add	r5, r5, fp
  832948:	1a00020a 	bne	833178 <_Z15PVRTCDecompressPKviiiPh+0x1274>
  83294c:	e59dc01c 	ldr	ip, [sp, #28]
  832950:	e59d1078 	ldr	r1, [sp, #120]
  832954:	e28ccc01 	add	ip, ip, #256	; 0x100
  832958:	e59d202c 	ldr	r2, [sp, #44]
  83295c:	e59d3030 	ldr	r3, [sp, #48]
  832960:	e35c0c02 	cmp	ip, #512	; 0x200
  832964:	e59d5068 	ldr	r5, [sp, #104]
  832968:	e2811001 	add	r1, r1, #1	; 0x1
  83296c:	e59d7024 	ldr	r7, [sp, #36]
  832970:	e2822c01 	add	r2, r2, #256	; 0x100
  832974:	e59d9034 	ldr	r9, [sp, #52]
  832978:	e2833c01 	add	r3, r3, #256	; 0x100
  83297c:	e59da060 	ldr	sl, [sp, #96]
  832980:	e2855008 	add	r5, r5, #8	; 0x8
  832984:	e2877c01 	add	r7, r7, #256	; 0x100
  832988:	e2899c01 	add	r9, r9, #256	; 0x100
  83298c:	e28aac01 	add	sl, sl, #256	; 0x100
  832990:	e58dc01c 	str	ip, [sp, #28]
  832994:	e58d1078 	str	r1, [sp, #120]
  832998:	e58d202c 	str	r2, [sp, #44]
  83299c:	e58d3030 	str	r3, [sp, #48]
  8329a0:	e58d5068 	str	r5, [sp, #104]
  8329a4:	e58d7024 	str	r7, [sp, #36]
  8329a8:	e58d9034 	str	r9, [sp, #52]
  8329ac:	e58da060 	str	sl, [sp, #96]
  8329b0:	1afffeec 	bne	832568 <_Z15PVRTCDecompressPKviiiPh+0x664>
  8329b4:	e59d5094 	ldr	r5, [sp, #148]
  8329b8:	e59d7098 	ldr	r7, [sp, #152]
  8329bc:	e59d4154 	ldr	r4, [sp, #340]
  8329c0:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  8329c4:	e887000f 	stm	r7, {r0, r1, r2, r3}
  8329c8:	e59db128 	ldr	fp, [sp, #296]
  8329cc:	e59da064 	ldr	sl, [sp, #100]
  8329d0:	e59d311c 	ldr	r3, [sp, #284]
  8329d4:	e59bb000 	ldr	fp, [fp]
  8329d8:	e59a8000 	ldr	r8, [sl]
  8329dc:	e59dc12c 	ldr	ip, [sp, #300]
  8329e0:	e58db04c 	str	fp, [sp, #76]
  8329e4:	e59d1134 	ldr	r1, [sp, #308]
  8329e8:	e5933000 	ldr	r3, [r3]
  8329ec:	e59d2140 	ldr	r2, [sp, #320]
  8329f0:	e59da114 	ldr	sl, [sp, #276]
  8329f4:	e59d903c 	ldr	r9, [sp, #60]
  8329f8:	e59c7000 	ldr	r7, [ip]
  8329fc:	e591b000 	ldr	fp, [r1]
  832a00:	e3590000 	cmp	r9, #0	; 0x0
  832a04:	e5926000 	ldr	r6, [r2]
  832a08:	e59d9118 	ldr	r9, [sp, #280]
  832a0c:	e58d301c 	str	r3, [sp, #28]
  832a10:	e59d210c 	ldr	r2, [sp, #268]
  832a14:	e59aa000 	ldr	sl, [sl]
  832a18:	e5995000 	ldr	r5, [r9]
  832a1c:	e59d1110 	ldr	r1, [sp, #272]
  832a20:	e58da018 	str	sl, [sp, #24]
  832a24:	e59d9104 	ldr	r9, [sp, #260]
  832a28:	e5922000 	ldr	r2, [r2]
  832a2c:	e591c000 	ldr	ip, [r1]
  832a30:	e59d3108 	ldr	r3, [sp, #264]
  832a34:	e58d2014 	str	r2, [sp, #20]
  832a38:	e59d20fc 	ldr	r2, [sp, #252]
  832a3c:	e5999000 	ldr	r9, [r9]
  832a40:	e5930000 	ldr	r0, [r3]
  832a44:	e59da100 	ldr	sl, [sp, #256]
  832a48:	e58d9010 	str	r9, [sp, #16]
  832a4c:	e5922000 	ldr	r2, [r2]
  832a50:	e59a1000 	ldr	r1, [sl]
  832a54:	e58d200c 	str	r2, [sp, #12]
  832a58:	e59d90f4 	ldr	r9, [sp, #244]
  832a5c:	e59d30f8 	ldr	r3, [sp, #248]
  832a60:	e5999000 	ldr	r9, [r9]
  832a64:	e593a000 	ldr	sl, [r3]
  832a68:	e58d902c 	str	r9, [sp, #44]
  832a6c:	0a0003c1 	beq	833978 <_Z15PVRTCDecompressPKviiiPh+0x1a74>
  832a70:	e59d2038 	ldr	r2, [sp, #56]
  832a74:	e59d3038 	ldr	r3, [sp, #56]
  832a78:	e1e02002 	mvn	r2, r2
  832a7c:	e58d2030 	str	r2, [sp, #48]
  832a80:	e2029004 	and	r9, r2, #4	; 0x4
  832a84:	e2033007 	and	r3, r3, #7	; 0x7
  832a88:	e3a02008 	mov	r2, #8	; 0x8
  832a8c:	e1833089 	orr	r3, r3, r9, lsl #1
  832a90:	e58d3024 	str	r3, [sp, #36]
  832a94:	e2433004 	sub	r3, r3, #4	; 0x4
  832a98:	e067b00b 	rsb	fp, r7, fp
  832a9c:	e58db034 	str	fp, [sp, #52]
  832aa0:	e59db01c 	ldr	fp, [sp, #28]
  832aa4:	e59d904c 	ldr	r9, [sp, #76]
  832aa8:	e066b00b 	rsb	fp, r6, fp
  832aac:	e58db01c 	str	fp, [sp, #28]
  832ab0:	e59db014 	ldr	fp, [sp, #20]
  832ab4:	e0689009 	rsb	r9, r8, r9
  832ab8:	e58d9024 	str	r9, [sp, #36]
  832abc:	e06cb00b 	rsb	fp, ip, fp
  832ac0:	e59d9018 	ldr	r9, [sp, #24]
  832ac4:	e58db014 	str	fp, [sp, #20]
  832ac8:	e59db00c 	ldr	fp, [sp, #12]
  832acc:	e0659009 	rsb	r9, r5, r9
  832ad0:	e58d9018 	str	r9, [sp, #24]
  832ad4:	e061b00b 	rsb	fp, r1, fp
  832ad8:	e59d9010 	ldr	r9, [sp, #16]
  832adc:	e58db00c 	str	fp, [sp, #12]
  832ae0:	e59db02c 	ldr	fp, [sp, #44]
  832ae4:	e0609009 	rsb	r9, r0, r9
  832ae8:	e0080298 	mul	r8, r8, r2
  832aec:	e58d9010 	str	r9, [sp, #16]
  832af0:	e0070297 	mul	r7, r7, r2
  832af4:	e06a900b 	rsb	r9, sl, fp
  832af8:	e0060296 	mul	r6, r6, r2
  832afc:	e59db03c 	ldr	fp, [sp, #60]
  832b00:	e00a029a 	mul	sl, sl, r2
  832b04:	e35b0000 	cmp	fp, #0	; 0x0
  832b08:	e0050295 	mul	r5, r5, r2
  832b0c:	e59db014 	ldr	fp, [sp, #20]
  832b10:	e00c029c 	mul	ip, ip, r2
  832b14:	e0000290 	mul	r0, r0, r2
  832b18:	e0020291 	mul	r2, r1, r2
  832b1c:	e59d1024 	ldr	r1, [sp, #36]
  832b20:	e02aa399 	mla	sl, r9, r3, sl
  832b24:	e59d901c 	ldr	r9, [sp, #28]
  832b28:	e0288391 	mla	r8, r1, r3, r8
  832b2c:	e59d100c 	ldr	r1, [sp, #12]
  832b30:	e0266399 	mla	r6, r9, r3, r6
  832b34:	e59d9034 	ldr	r9, [sp, #52]
  832b38:	e02cc39b 	mla	ip, fp, r3, ip
  832b3c:	e59db018 	ldr	fp, [sp, #24]
  832b40:	e0222391 	mla	r2, r1, r3, r2
  832b44:	e59d1010 	ldr	r1, [sp, #16]
  832b48:	e0277399 	mla	r7, r9, r3, r7
  832b4c:	e025539b 	mla	r5, fp, r3, r5
  832b50:	e062a00a 	rsb	sl, r2, sl
  832b54:	e0200391 	mla	r0, r1, r3, r0
  832b58:	e59d3044 	ldr	r3, [sp, #68]
  832b5c:	e0687007 	rsb	r7, r8, r7
  832b60:	e0665005 	rsb	r5, r6, r5
  832b64:	e06c0000 	rsb	r0, ip, r0
  832b68:	e0070793 	mul	r7, r3, r7
  832b6c:	e0050593 	mul	r5, r3, r5
  832b70:	e0000093 	mul	r0, r3, r0
  832b74:	e0877108 	add	r7, r7, r8, lsl #2
  832b78:	e00a0a93 	mul	sl, r3, sl
  832b7c:	e0855106 	add	r5, r5, r6, lsl #2
  832b80:	e080010c 	add	r0, r0, ip, lsl #2
  832b84:	e08a2102 	add	r2, sl, r2, lsl #2
  832b88:	e58d260c 	str	r2, [sp, #1548]
  832b8c:	1a000343 	bne	8338a0 <_Z15PVRTCDecompressPKviiiPh+0x199c>
  832b90:	e1a070c7 	asr	r7, r7, #1
  832b94:	e1a050c5 	asr	r5, r5, #1
  832b98:	e1a03007 	mov	r3, r7
  832b9c:	e1a000c0 	asr	r0, r0, #1
  832ba0:	e35300ff 	cmp	r3, #255	; 0xff
  832ba4:	e58d7600 	str	r7, [sp, #1536]
  832ba8:	e58d5604 	str	r5, [sp, #1540]
  832bac:	e58d0608 	str	r0, [sp, #1544]
  832bb0:	ca000345 	bgt	8338cc <_Z15PVRTCDecompressPKviiiPh+0x19c8>
  832bb4:	e59d3604 	ldr	r3, [sp, #1540]
  832bb8:	e35300ff 	cmp	r3, #255	; 0xff
  832bbc:	ca00034d 	bgt	8338f8 <_Z15PVRTCDecompressPKviiiPh+0x19f4>
  832bc0:	e59d3608 	ldr	r3, [sp, #1544]
  832bc4:	e35300ff 	cmp	r3, #255	; 0xff
  832bc8:	ca000355 	bgt	833924 <_Z15PVRTCDecompressPKviiiPh+0x1a20>
  832bcc:	e59d060c 	ldr	r0, [sp, #1548]
  832bd0:	e35000ff 	cmp	r0, #255	; 0xff
  832bd4:	ca00035d 	bgt	833950 <_Z15PVRTCDecompressPKviiiPh+0x1a4c>
  832bd8:	e59d3600 	ldr	r3, [sp, #1536]
  832bdc:	e0800240 	add	r0, r0, r0, asr #4
  832be0:	e59d1604 	ldr	r1, [sp, #1540]
  832be4:	e59d2608 	ldr	r2, [sp, #1544]
  832be8:	e08332c3 	add	r3, r3, r3, asr #5
  832bec:	e58d060c 	str	r0, [sp, #1548]
  832bf0:	e35300ff 	cmp	r3, #255	; 0xff
  832bf4:	e08112c1 	add	r1, r1, r1, asr #5
  832bf8:	e08222c2 	add	r2, r2, r2, asr #5
  832bfc:	e58d3600 	str	r3, [sp, #1536]
  832c00:	e58d2608 	str	r2, [sp, #1544]
  832c04:	e58d1604 	str	r1, [sp, #1540]
  832c08:	ca0003c4 	bgt	833b20 <_Z15PVRTCDecompressPKviiiPh+0x1c1c>
  832c0c:	e35100ff 	cmp	r1, #255	; 0xff
  832c10:	ca0003b9 	bgt	833afc <_Z15PVRTCDecompressPKviiiPh+0x1bf8>
  832c14:	e59d3608 	ldr	r3, [sp, #1544]
  832c18:	e35300ff 	cmp	r3, #255	; 0xff
  832c1c:	ca0003ad 	bgt	833ad8 <_Z15PVRTCDecompressPKviiiPh+0x1bd4>
  832c20:	e59d360c 	ldr	r3, [sp, #1548]
  832c24:	e35300ff 	cmp	r3, #255	; 0xff
  832c28:	ca0003a1 	bgt	833ab4 <_Z15PVRTCDecompressPKviiiPh+0x1bb0>
  832c2c:	e59d9148 	ldr	r9, [sp, #328]
  832c30:	e59d7130 	ldr	r7, [sp, #304]
  832c34:	e59d20ec 	ldr	r2, [sp, #236]
  832c38:	e5999000 	ldr	r9, [r9]
  832c3c:	e5978000 	ldr	r8, [r7]
  832c40:	e59da138 	ldr	sl, [sp, #312]
  832c44:	e58d904c 	str	r9, [sp, #76]
  832c48:	e59dc13c 	ldr	ip, [sp, #316]
  832c4c:	e5922000 	ldr	r2, [r2]
  832c50:	e59d10f0 	ldr	r1, [sp, #240]
  832c54:	e59d90e4 	ldr	r9, [sp, #228]
  832c58:	e59a7000 	ldr	r7, [sl]
  832c5c:	e59cb000 	ldr	fp, [ip]
  832c60:	e5916000 	ldr	r6, [r1]
  832c64:	e59d30e8 	ldr	r3, [sp, #232]
  832c68:	e58d201c 	str	r2, [sp, #28]
  832c6c:	e59d10dc 	ldr	r1, [sp, #220]
  832c70:	e5999000 	ldr	r9, [r9]
  832c74:	e59d503c 	ldr	r5, [sp, #60]
  832c78:	e59da0e0 	ldr	sl, [sp, #224]
  832c7c:	e3550000 	cmp	r5, #0	; 0x0
  832c80:	e5935000 	ldr	r5, [r3]
  832c84:	e58d9018 	str	r9, [sp, #24]
  832c88:	e59d30d4 	ldr	r3, [sp, #212]
  832c8c:	e5911000 	ldr	r1, [r1]
  832c90:	e59ac000 	ldr	ip, [sl]
  832c94:	e59d20d8 	ldr	r2, [sp, #216]
  832c98:	e58d1014 	str	r1, [sp, #20]
  832c9c:	e59da0cc 	ldr	sl, [sp, #204]
  832ca0:	e5933000 	ldr	r3, [r3]
  832ca4:	e5920000 	ldr	r0, [r2]
  832ca8:	e59d90d0 	ldr	r9, [sp, #208]
  832cac:	e58d3010 	str	r3, [sp, #16]
  832cb0:	e59aa000 	ldr	sl, [sl]
  832cb4:	e5991000 	ldr	r1, [r9]
  832cb8:	e58da00c 	str	sl, [sp, #12]
  832cbc:	e59d30c4 	ldr	r3, [sp, #196]
  832cc0:	e59d20c8 	ldr	r2, [sp, #200]
  832cc4:	e5933000 	ldr	r3, [r3]
  832cc8:	e592a000 	ldr	sl, [r2]
  832ccc:	e58d302c 	str	r3, [sp, #44]
  832cd0:	0a0002e6 	beq	833870 <_Z15PVRTCDecompressPKviiiPh+0x196c>
  832cd4:	e59d2038 	ldr	r2, [sp, #56]
  832cd8:	e59d9030 	ldr	r9, [sp, #48]
  832cdc:	e2022007 	and	r2, r2, #7	; 0x7
  832ce0:	e58d2024 	str	r2, [sp, #36]
  832ce4:	e2099004 	and	r9, r9, #4	; 0x4
  832ce8:	e59d3024 	ldr	r3, [sp, #36]
  832cec:	e3a02008 	mov	r2, #8	; 0x8
  832cf0:	e58d9034 	str	r9, [sp, #52]
  832cf4:	e1833089 	orr	r3, r3, r9, lsl #1
  832cf8:	e58d3024 	str	r3, [sp, #36]
  832cfc:	e2433004 	sub	r3, r3, #4	; 0x4
  832d00:	e067b00b 	rsb	fp, r7, fp
  832d04:	e58db034 	str	fp, [sp, #52]
  832d08:	e59db01c 	ldr	fp, [sp, #28]
  832d0c:	e59d904c 	ldr	r9, [sp, #76]
  832d10:	e066b00b 	rsb	fp, r6, fp
  832d14:	e58db01c 	str	fp, [sp, #28]
  832d18:	e59db014 	ldr	fp, [sp, #20]
  832d1c:	e0689009 	rsb	r9, r8, r9
  832d20:	e58d9024 	str	r9, [sp, #36]
  832d24:	e06cb00b 	rsb	fp, ip, fp
  832d28:	e59d9018 	ldr	r9, [sp, #24]
  832d2c:	e58db014 	str	fp, [sp, #20]
  832d30:	e59db00c 	ldr	fp, [sp, #12]
  832d34:	e0659009 	rsb	r9, r5, r9
  832d38:	e58d9018 	str	r9, [sp, #24]
  832d3c:	e061b00b 	rsb	fp, r1, fp
  832d40:	e59d9010 	ldr	r9, [sp, #16]
  832d44:	e58db00c 	str	fp, [sp, #12]
  832d48:	e59db02c 	ldr	fp, [sp, #44]
  832d4c:	e0609009 	rsb	r9, r0, r9
  832d50:	e0080298 	mul	r8, r8, r2
  832d54:	e58d9010 	str	r9, [sp, #16]
  832d58:	e0070297 	mul	r7, r7, r2
  832d5c:	e06a900b 	rsb	r9, sl, fp
  832d60:	e0060296 	mul	r6, r6, r2
  832d64:	e59db03c 	ldr	fp, [sp, #60]
  832d68:	e00a029a 	mul	sl, sl, r2
  832d6c:	e35b0000 	cmp	fp, #0	; 0x0
  832d70:	e0050295 	mul	r5, r5, r2
  832d74:	e59db014 	ldr	fp, [sp, #20]
  832d78:	e00c029c 	mul	ip, ip, r2
  832d7c:	e0000290 	mul	r0, r0, r2
  832d80:	e0020291 	mul	r2, r1, r2
  832d84:	e59d1024 	ldr	r1, [sp, #36]
  832d88:	e02aa399 	mla	sl, r9, r3, sl
  832d8c:	e59d901c 	ldr	r9, [sp, #28]
  832d90:	e0288391 	mla	r8, r1, r3, r8
  832d94:	e59d100c 	ldr	r1, [sp, #12]
  832d98:	e0266399 	mla	r6, r9, r3, r6
  832d9c:	e59d9034 	ldr	r9, [sp, #52]
  832da0:	e02cc39b 	mla	ip, fp, r3, ip
  832da4:	e59db018 	ldr	fp, [sp, #24]
  832da8:	e0222391 	mla	r2, r1, r3, r2
  832dac:	e59d1010 	ldr	r1, [sp, #16]
  832db0:	e0277399 	mla	r7, r9, r3, r7
  832db4:	e025539b 	mla	r5, fp, r3, r5
  832db8:	e062a00a 	rsb	sl, r2, sl
  832dbc:	e0200391 	mla	r0, r1, r3, r0
  832dc0:	e59d3044 	ldr	r3, [sp, #68]
  832dc4:	e0687007 	rsb	r7, r8, r7
  832dc8:	e0665005 	rsb	r5, r6, r5
  832dcc:	e06c0000 	rsb	r0, ip, r0
  832dd0:	e0070793 	mul	r7, r3, r7
  832dd4:	e0050593 	mul	r5, r3, r5
  832dd8:	e0000093 	mul	r0, r3, r0
  832ddc:	e0877108 	add	r7, r7, r8, lsl #2
  832de0:	e00a0a93 	mul	sl, r3, sl
  832de4:	e0855106 	add	r5, r5, r6, lsl #2
  832de8:	e080010c 	add	r0, r0, ip, lsl #2
  832dec:	e08a2102 	add	r2, sl, r2, lsl #2
  832df0:	e58d25fc 	str	r2, [sp, #1532]
  832df4:	1a000267 	bne	833798 <_Z15PVRTCDecompressPKviiiPh+0x1894>
  832df8:	e1a070c7 	asr	r7, r7, #1
  832dfc:	e1a050c5 	asr	r5, r5, #1
  832e00:	e1a03007 	mov	r3, r7
  832e04:	e1a000c0 	asr	r0, r0, #1
  832e08:	e35300ff 	cmp	r3, #255	; 0xff
  832e0c:	e58d75f0 	str	r7, [sp, #1520]
  832e10:	e58d55f4 	str	r5, [sp, #1524]
  832e14:	e58d05f8 	str	r0, [sp, #1528]
  832e18:	ca000269 	bgt	8337c4 <_Z15PVRTCDecompressPKviiiPh+0x18c0>
  832e1c:	e59d35f4 	ldr	r3, [sp, #1524]
  832e20:	e35300ff 	cmp	r3, #255	; 0xff
  832e24:	ca000271 	bgt	8337f0 <_Z15PVRTCDecompressPKviiiPh+0x18ec>
  832e28:	e59d35f8 	ldr	r3, [sp, #1528]
  832e2c:	e35300ff 	cmp	r3, #255	; 0xff
  832e30:	ca000279 	bgt	83381c <_Z15PVRTCDecompressPKviiiPh+0x1918>
  832e34:	e59d05fc 	ldr	r0, [sp, #1532]
  832e38:	e35000ff 	cmp	r0, #255	; 0xff
  832e3c:	ca000281 	bgt	833848 <_Z15PVRTCDecompressPKviiiPh+0x1944>
  832e40:	e59d35f0 	ldr	r3, [sp, #1520]
  832e44:	e0800240 	add	r0, r0, r0, asr #4
  832e48:	e59d15f4 	ldr	r1, [sp, #1524]
  832e4c:	e59d25f8 	ldr	r2, [sp, #1528]
  832e50:	e08332c3 	add	r3, r3, r3, asr #5
  832e54:	e58d05fc 	str	r0, [sp, #1532]
  832e58:	e35300ff 	cmp	r3, #255	; 0xff
  832e5c:	e08112c1 	add	r1, r1, r1, asr #5
  832e60:	e08222c2 	add	r2, r2, r2, asr #5
  832e64:	e58d35f0 	str	r3, [sp, #1520]
  832e68:	e58d25f8 	str	r2, [sp, #1528]
  832e6c:	e58d15f4 	str	r1, [sp, #1524]
  832e70:	ca000350 	bgt	833bb8 <_Z15PVRTCDecompressPKviiiPh+0x1cb4>
  832e74:	e35100ff 	cmp	r1, #255	; 0xff
  832e78:	ca000345 	bgt	833b94 <_Z15PVRTCDecompressPKviiiPh+0x1c90>
  832e7c:	e59d35f8 	ldr	r3, [sp, #1528]
  832e80:	e35300ff 	cmp	r3, #255	; 0xff
  832e84:	ca000339 	bgt	833b70 <_Z15PVRTCDecompressPKviiiPh+0x1c6c>
  832e88:	e59d15fc 	ldr	r1, [sp, #1532]
  832e8c:	e35100ff 	cmp	r1, #255	; 0xff
  832e90:	ca00032c 	bgt	833b48 <_Z15PVRTCDecompressPKviiiPh+0x1c44>
  832e94:	e59d503c 	ldr	r5, [sp, #60]
  832e98:	e59dc144 	ldr	ip, [sp, #324]
  832e9c:	e3550000 	cmp	r5, #0	; 0x0
  832ea0:	159d7030 	ldrne	r7, [sp, #48]
  832ea4:	059da030 	ldreq	sl, [sp, #48]
  832ea8:	159d9038 	ldrne	r9, [sp, #56]
  832eac:	12070004 	andne	r0, r7, #4	; 0x4
  832eb0:	059db038 	ldreq	fp, [sp, #56]
  832eb4:	020a0002 	andeq	r0, sl, #2	; 0x2
  832eb8:	12093007 	andne	r3, r9, #7	; 0x7
  832ebc:	020b3003 	andeq	r3, fp, #3	; 0x3
  832ec0:	e1830080 	orr	r0, r3, r0, lsl #1
  832ec4:	e79c2100 	ldr	r2, [ip, r0, lsl #2]
  832ec8:	e3520000 	cmp	r2, #0	; 0x0
  832ecc:	1a00011b 	bne	833340 <_Z15PVRTCDecompressPKviiiPh+0x143c>
  832ed0:	e59d314c 	ldr	r3, [sp, #332]
  832ed4:	e59d5048 	ldr	r5, [sp, #72]
  832ed8:	e0830100 	add	r0, r3, r0, lsl #2
  832edc:	e59f32c4 	ldr	r3, [pc, #708]	; 8331a8 <_Z15PVRTCDecompressPKviiiPh+0x12a4>
  832ee0:	e7950000 	ldr	r0, [r5, r0]
  832ee4:	e08f3003 	add	r3, pc, r3
  832ee8:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  832eec:	e59d5600 	ldr	r5, [sp, #1536]
  832ef0:	e3520000 	cmp	r2, #0	; 0x0
  832ef4:	e59d75f0 	ldr	r7, [sp, #1520]
  832ef8:	e59d0604 	ldr	r0, [sp, #1540]
  832efc:	e59d2608 	ldr	r2, [sp, #1544]
  832f00:	e0657007 	rsb	r7, r5, r7
  832f04:	e59d85f8 	ldr	r8, [sp, #1528]
  832f08:	e1a06185 	lsl	r6, r5, #3
  832f0c:	e59d55f4 	ldr	r5, [sp, #1524]
  832f10:	e1a0c180 	lsl	ip, r0, #3
  832f14:	e0266397 	mla	r6, r7, r3, r6
  832f18:	e0605005 	rsb	r5, r0, r5
  832f1c:	e1a00182 	lsl	r0, r2, #3
  832f20:	e0622008 	rsb	r2, r2, r8
  832f24:	e59d860c 	ldr	r8, [sp, #1548]
  832f28:	e0220392 	mla	r2, r2, r3, r0
  832f2c:	00681001 	rsbeq	r1, r8, r1
  832f30:	01a08188 	lsleq	r8, r8, #3
  832f34:	e59db0c0 	ldr	fp, [sp, #192]
  832f38:	e02cc395 	mla	ip, r5, r3, ip
  832f3c:	e59d7658 	ldr	r7, [sp, #1624]
  832f40:	00238391 	mlaeq	r3, r1, r3, r8
  832f44:	e59d50bc 	ldr	r5, [sp, #188]
  832f48:	13a00000 	movne	r0, #0	; 0x0
  832f4c:	e1a061c6 	asr	r6, r6, #3
  832f50:	e1a021c2 	asr	r2, r2, #3
  832f54:	07e701d3 	ubfxeq	r0, r3, #3, #8
  832f58:	e59d3038 	ldr	r3, [sp, #56]
  832f5c:	e1a0c1cc 	asr	ip, ip, #3
  832f60:	e08b1003 	add	r1, fp, r3
  832f64:	e2833001 	add	r3, r3, #1	; 0x1
  832f68:	e1530005 	cmp	r3, r5
  832f6c:	e58d3038 	str	r3, [sp, #56]
  832f70:	e0873101 	add	r3, r7, r1, lsl #2
  832f74:	e7c76101 	strb	r6, [r7, r1, lsl #2]
  832f78:	e5c30003 	strb	r0, [r3, #3]
  832f7c:	e5c3c001 	strb	ip, [r3, #1]
  832f80:	e5c32002 	strb	r2, [r3, #2]
  832f84:	1afffc99 	bne	8321f0 <_Z15PVRTCDecompressPKviiiPh+0x2ec>
  832f88:	e59d915c 	ldr	r9, [sp, #348]
  832f8c:	e59dc164 	ldr	ip, [sp, #356]
  832f90:	e2899001 	add	r9, r9, #1	; 0x1
  832f94:	e59da0c0 	ldr	sl, [sp, #192]
  832f98:	e59db0bc 	ldr	fp, [sp, #188]
  832f9c:	e159000c 	cmp	r9, ip
  832fa0:	e58d915c 	str	r9, [sp, #348]
  832fa4:	e08aa00b 	add	sl, sl, fp
  832fa8:	e58da0c0 	str	sl, [sp, #192]
  832fac:	1afffbfa 	bne	831f9c <_Z15PVRTCDecompressPKviiiPh+0x98>
  832fb0:	e28ddf8d 	add	sp, sp, #564	; 0x234
  832fb4:	e28ddb01 	add	sp, sp, #1024	; 0x400
  832fb8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  832fbc:	e202301f 	and	r3, r2, #31	; 0x1f
  832fc0:	e3a0b00f 	mov	fp, #15	; 0xf
  832fc4:	e5813018 	str	r3, [r1, #24]
  832fc8:	e7e43552 	ubfx	r3, r2, #10, #5
  832fcc:	e581b01c 	str	fp, [r1, #28]
  832fd0:	e7e422d2 	ubfx	r2, r2, #5, #5
  832fd4:	e5813010 	str	r3, [r1, #16]
  832fd8:	e5812014 	str	r2, [r1, #20]
  832fdc:	e59a3004 	ldr	r3, [sl, #4]
  832fe0:	e59d903c 	ldr	r9, [sp, #60]
  832fe4:	e2033001 	and	r3, r3, #1	; 0x1
  832fe8:	e59a2000 	ldr	r2, [sl]
  832fec:	e1190003 	tst	r9, r3
  832ff0:	1afffdb4 	bne	8326c8 <_Z15PVRTCDecompressPKviiiPh+0x7c4>
  832ff4:	e3590000 	cmp	r9, #0	; 0x0
  832ff8:	1a0000e0 	bne	833380 <_Z15PVRTCDecompressPKviiiPh+0x147c>
  832ffc:	e59da02c 	ldr	sl, [sp, #44]
  833000:	e1a0bf22 	lsr	fp, r2, #30
  833004:	e2888004 	add	r8, r8, #4	; 0x4
  833008:	e2811020 	add	r1, r1, #32	; 0x20
  83300c:	e3580008 	cmp	r8, #8	; 0x8
  833010:	e78a3100 	str	r3, [sl, r0, lsl #2]
  833014:	e202a003 	and	sl, r2, #3	; 0x3
  833018:	e59d9030 	ldr	r9, [sp, #48]
  83301c:	e58db050 	str	fp, [sp, #80]
  833020:	e789a100 	str	sl, [r9, r0, lsl #2]
  833024:	e59da02c 	ldr	sl, [sp, #44]
  833028:	e78a310c 	str	r3, [sl, ip, lsl #2]
  83302c:	e7e1a152 	ubfx	sl, r2, #2, #2
  833030:	e789a10c 	str	sl, [r9, ip, lsl #2]
  833034:	e7e19252 	ubfx	r9, r2, #4, #2
  833038:	e59db02c 	ldr	fp, [sp, #44]
  83303c:	e7e1a352 	ubfx	sl, r2, #6, #2
  833040:	e78b3104 	str	r3, [fp, r4, lsl #2]
  833044:	e59db030 	ldr	fp, [sp, #48]
  833048:	e78b9104 	str	r9, [fp, r4, lsl #2]
  83304c:	e7e19452 	ubfx	r9, r2, #8, #2
  833050:	e59db02c 	ldr	fp, [sp, #44]
  833054:	e78b3105 	str	r3, [fp, r5, lsl #2]
  833058:	e7e1b552 	ubfx	fp, r2, #10, #2
  83305c:	e58db018 	str	fp, [sp, #24]
  833060:	e59db030 	ldr	fp, [sp, #48]
  833064:	e78ba105 	str	sl, [fp, r5, lsl #2]
  833068:	e7e1a652 	ubfx	sl, r2, #12, #2
  83306c:	e59db084 	ldr	fp, [sp, #132]
  833070:	e78b3100 	str	r3, [fp, r0, lsl #2]
  833074:	e7e1b752 	ubfx	fp, r2, #14, #2
  833078:	e58db00c 	str	fp, [sp, #12]
  83307c:	e59db090 	ldr	fp, [sp, #144]
  833080:	e78b9100 	str	r9, [fp, r0, lsl #2]
  833084:	e7e19852 	ubfx	r9, r2, #16, #2
  833088:	e59db084 	ldr	fp, [sp, #132]
  83308c:	e58d9010 	str	r9, [sp, #16]
  833090:	e7e19952 	ubfx	r9, r2, #18, #2
  833094:	e78b310c 	str	r3, [fp, ip, lsl #2]
  833098:	e59db018 	ldr	fp, [sp, #24]
  83309c:	e58d9014 	str	r9, [sp, #20]
  8330a0:	e59d9090 	ldr	r9, [sp, #144]
  8330a4:	e789b10c 	str	fp, [r9, ip, lsl #2]
  8330a8:	e7e1ba52 	ubfx	fp, r2, #20, #2
  8330ac:	e59d9084 	ldr	r9, [sp, #132]
  8330b0:	e7893104 	str	r3, [r9, r4, lsl #2]
  8330b4:	e7e19b52 	ubfx	r9, r2, #22, #2
  8330b8:	e58d9018 	str	r9, [sp, #24]
  8330bc:	e59d9090 	ldr	r9, [sp, #144]
  8330c0:	e789a104 	str	sl, [r9, r4, lsl #2]
  8330c4:	e7e1ac52 	ubfx	sl, r2, #24, #2
  8330c8:	e59d9084 	ldr	r9, [sp, #132]
  8330cc:	e58da04c 	str	sl, [sp, #76]
  8330d0:	e7e1ad52 	ubfx	sl, r2, #26, #2
  8330d4:	e7e12e52 	ubfx	r2, r2, #28, #2
  8330d8:	e7893105 	str	r3, [r9, r5, lsl #2]
  8330dc:	e59d900c 	ldr	r9, [sp, #12]
  8330e0:	e58da058 	str	sl, [sp, #88]
  8330e4:	e59da090 	ldr	sl, [sp, #144]
  8330e8:	e78a9105 	str	r9, [sl, r5, lsl #2]
  8330ec:	e59d908c 	ldr	r9, [sp, #140]
  8330f0:	e7893100 	str	r3, [r9, r0, lsl #2]
  8330f4:	e59da010 	ldr	sl, [sp, #16]
  8330f8:	e59d9088 	ldr	r9, [sp, #136]
  8330fc:	e789a100 	str	sl, [r9, r0, lsl #2]
  833100:	e59da08c 	ldr	sl, [sp, #140]
  833104:	e78a310c 	str	r3, [sl, ip, lsl #2]
  833108:	e59da014 	ldr	sl, [sp, #20]
  83310c:	e789a10c 	str	sl, [r9, ip, lsl #2]
  833110:	e59d908c 	ldr	r9, [sp, #140]
  833114:	e7893104 	str	r3, [r9, r4, lsl #2]
  833118:	e59da088 	ldr	sl, [sp, #136]
  83311c:	e78ab104 	str	fp, [sl, r4, lsl #2]
  833120:	e7893105 	str	r3, [r9, r5, lsl #2]
  833124:	e59db018 	ldr	fp, [sp, #24]
  833128:	e78ab105 	str	fp, [sl, r5, lsl #2]
  83312c:	e59d907c 	ldr	r9, [sp, #124]
  833130:	e7893100 	str	r3, [r9, r0, lsl #2]
  833134:	e59db080 	ldr	fp, [sp, #128]
  833138:	e59da04c 	ldr	sl, [sp, #76]
  83313c:	e78ba100 	str	sl, [fp, r0, lsl #2]
  833140:	e789310c 	str	r3, [r9, ip, lsl #2]
  833144:	e59d9058 	ldr	r9, [sp, #88]
  833148:	e78b910c 	str	r9, [fp, ip, lsl #2]
  83314c:	e59da07c 	ldr	sl, [sp, #124]
  833150:	e78a3104 	str	r3, [sl, r4, lsl #2]
  833154:	e78b2104 	str	r2, [fp, r4, lsl #2]
  833158:	e78a3105 	str	r3, [sl, r5, lsl #2]
  83315c:	e59d2050 	ldr	r2, [sp, #80]
  833160:	e78b2105 	str	r2, [fp, r5, lsl #2]
  833164:	e59db040 	ldr	fp, [sp, #64]
  833168:	e08cc00b 	add	ip, ip, fp
  83316c:	e084400b 	add	r4, r4, fp
  833170:	e085500b 	add	r5, r5, fp
  833174:	0afffdf4 	beq	83294c <_Z15PVRTCDecompressPKviiiPh+0xa48>
  833178:	e08b0000 	add	r0, fp, r0
  83317c:	eafffd18 	b	8325e4 <_Z15PVRTCDecompressPKviiiPh+0x6e0>
  833180:	0053e764 	.word	0x0053e764
  833184:	0054014c 	.word	0x0054014c
  833188:	00540464 	.word	0x00540464
  83318c:	00540190 	.word	0x00540190
  833190:	00540088 	.word	0x00540088
  833194:	005403a0 	.word	0x005403a0
  833198:	005400cc 	.word	0x005400cc
  83319c:	0053ffbc 	.word	0x0053ffbc
  8331a0:	005402d4 	.word	0x005402d4
  8331a4:	00540000 	.word	0x00540000
  8331a8:	0053f938 	.word	0x0053f938
  8331ac:	0053f4a8 	.word	0x0053f4a8
  8331b0:	0053ec4c 	.word	0x0053ec4c
  8331b4:	0053efe4 	.word	0x0053efe4
  8331b8:	0053ecec 	.word	0x0053ecec
  8331bc:	0053ec20 	.word	0x0053ec20
  8331c0:	0053efb8 	.word	0x0053efb8
  8331c4:	0053ecc0 	.word	0x0053ecc0
  8331c8:	0053ebf4 	.word	0x0053ebf4
  8331cc:	0053ef8c 	.word	0x0053ef8c
  8331d0:	0053ec94 	.word	0x0053ec94
  8331d4:	0053ebc8 	.word	0x0053ebc8
  8331d8:	0053ef60 	.word	0x0053ef60
  8331dc:	0053ec68 	.word	0x0053ec68
  8331e0:	0053eb44 	.word	0x0053eb44
  8331e4:	0053eedc 	.word	0x0053eedc
  8331e8:	0053ebe4 	.word	0x0053ebe4
  8331ec:	0053eb18 	.word	0x0053eb18
  8331f0:	0053eeb0 	.word	0x0053eeb0
  8331f4:	0053ebb8 	.word	0x0053ebb8
  8331f8:	0053eaec 	.word	0x0053eaec
  8331fc:	0053ee84 	.word	0x0053ee84
  833200:	0053eb8c 	.word	0x0053eb8c
  833204:	0053eac0 	.word	0x0053eac0
  833208:	0053ee58 	.word	0x0053ee58
  83320c:	0053eb60 	.word	0x0053eb60
  833210:	0053ea64 	.word	0x0053ea64
  833214:	0053ed7c 	.word	0x0053ed7c
  833218:	0053eadc 	.word	0x0053eadc
  83321c:	0053ea40 	.word	0x0053ea40
  833220:	0053ed58 	.word	0x0053ed58
  833224:	0053eaa4 	.word	0x0053eaa4
  833228:	0053ea1c 	.word	0x0053ea1c
  83322c:	0053ed34 	.word	0x0053ed34
  833230:	0053ea70 	.word	0x0053ea70
  833234:	0053e9f8 	.word	0x0053e9f8
  833238:	0053ed10 	.word	0x0053ed10
  83323c:	0053ea70 	.word	0x0053ea70
  833240:	0053e9d4 	.word	0x0053e9d4
  833244:	0053ecec 	.word	0x0053ecec
  833248:	0053ea38 	.word	0x0053ea38
  83324c:	0053e9a4 	.word	0x0053e9a4
  833250:	0053ecbc 	.word	0x0053ecbc
  833254:	0053ea1c 	.word	0x0053ea1c
  833258:	0053e980 	.word	0x0053e980
  83325c:	0053ec98 	.word	0x0053ec98
  833260:	0053e9d4 	.word	0x0053e9d4
  833264:	0053e95c 	.word	0x0053e95c
  833268:	0053ecf4 	.word	0x0053ecf4
  83326c:	0053e9fc 	.word	0x0053e9fc
  833270:	0053e938 	.word	0x0053e938
  833274:	0053ecd0 	.word	0x0053ecd0
  833278:	0053e9d8 	.word	0x0053e9d8
  83327c:	0053e914 	.word	0x0053e914
  833280:	0053ecac 	.word	0x0053ecac
  833284:	0053e9b4 	.word	0x0053e9b4
  833288:	0053e8f0 	.word	0x0053e8f0
  83328c:	0053ec88 	.word	0x0053ec88
  833290:	0053e990 	.word	0x0053e990
  833294:	0053e8c8 	.word	0x0053e8c8
  833298:	0053ec60 	.word	0x0053ec60
  83329c:	0053e968 	.word	0x0053e968
  8332a0:	0053e8a0 	.word	0x0053e8a0
  8332a4:	0053ec38 	.word	0x0053ec38
  8332a8:	0053e940 	.word	0x0053e940
  8332ac:	0053e87c 	.word	0x0053e87c
  8332b0:	0053ec14 	.word	0x0053ec14
  8332b4:	0053e91c 	.word	0x0053e91c
  8332b8:	0053e858 	.word	0x0053e858
  8332bc:	0053ebf0 	.word	0x0053ebf0
  8332c0:	0053e8f8 	.word	0x0053e8f8
  8332c4:	0053e830 	.word	0x0053e830
  8332c8:	0053eb48 	.word	0x0053eb48
  8332cc:	0053e894 	.word	0x0053e894
  8332d0:	0053e80c 	.word	0x0053e80c
  8332d4:	0053eb24 	.word	0x0053eb24
  8332d8:	0053e860 	.word	0x0053e860
  8332dc:	0053e7e8 	.word	0x0053e7e8
  8332e0:	0053eb00 	.word	0x0053eb00
  8332e4:	0053e83c 	.word	0x0053e83c
  8332e8:	0053e7b8 	.word	0x0053e7b8
  8332ec:	0053ead0 	.word	0x0053ead0
  8332f0:	0053e81c 	.word	0x0053e81c
  8332f4:	0053e788 	.word	0x0053e788
  8332f8:	0053eaa0 	.word	0x0053eaa0
  8332fc:	0053e800 	.word	0x0053e800
  833300:	0053ea7c 	.word	0x0053ea7c
  833304:	0053e7a8 	.word	0x0053e7a8
  833308:	0053eb48 	.word	0x0053eb48
  83330c:	0053eafc 	.word	0x0053eafc
  833310:	0053eab4 	.word	0x0053eab4
  833314:	0053ea54 	.word	0x0053ea54
  833318:	e20bb01e 	and	fp, fp, #30	; 0x1e
  83331c:	e7e492d3 	ubfx	r9, r3, #5, #5
  833320:	e7e43553 	ubfx	r3, r3, #10, #5
  833324:	e5819004 	str	r9, [r1, #4]
  833328:	e18bb22b 	orr	fp, fp, fp, lsr #4
  83332c:	e5813000 	str	r3, [r1]
  833330:	e581b008 	str	fp, [r1, #8]
  833334:	e3a0b00f 	mov	fp, #15	; 0xf
  833338:	e581b00c 	str	fp, [r1, #12]
  83333c:	eafffcc8 	b	832664 <_Z15PVRTCDecompressPKviiiPh+0x760>
  833340:	e59d703c 	ldr	r7, [sp, #60]
  833344:	e3570000 	cmp	r7, #0	; 0x0
  833348:	0a000260 	beq	833cd0 <_Z15PVRTCDecompressPKviiiPh+0x1dcc>
  83334c:	e59d9158 	ldr	r9, [sp, #344]
  833350:	e0203009 	eor	r3, r0, r9
  833354:	e2133001 	ands	r3, r3, #1	; 0x1
  833358:	1a000267 	bne	833cfc <_Z15PVRTCDecompressPKviiiPh+0x1df8>
  83335c:	e59da14c 	ldr	sl, [sp, #332]
  833360:	e1a02003 	mov	r2, r3
  833364:	e59db048 	ldr	fp, [sp, #72]
  833368:	e08ac100 	add	ip, sl, r0, lsl #2
  83336c:	e51f01c8 	ldr	r0, [pc, #-456]	; 8331ac <_Z15PVRTCDecompressPKviiiPh+0x12a8>
  833370:	e79b300c 	ldr	r3, [fp, ip]
  833374:	e08f0000 	add	r0, pc, r0
  833378:	e7903103 	ldr	r3, [r0, r3, lsl #2]
  83337c:	eafffeda 	b	832eec <_Z15PVRTCDecompressPKviiiPh+0xfe8>
  833380:	e2129001 	ands	r9, r2, #1	; 0x1
  833384:	e58d904c 	str	r9, [sp, #76]
  833388:	e7873100 	str	r3, [r7, r0, lsl #2]
  83338c:	e280b005 	add	fp, r0, #5	; 0x5
  833390:	e2809006 	add	r9, r0, #6	; 0x6
  833394:	e58db00c 	str	fp, [sp, #12]
  833398:	e58d9014 	str	r9, [sp, #20]
  83339c:	e280a004 	add	sl, r0, #4	; 0x4
  8333a0:	e59db048 	ldr	fp, [sp, #72]
  8333a4:	e1a020a2 	lsr	r2, r2, #1
  8333a8:	e59d901c 	ldr	r9, [sp, #28]
  8333ac:	e58da010 	str	sl, [sp, #16]
  8333b0:	e280a007 	add	sl, r0, #7	; 0x7
  8333b4:	e58da018 	str	sl, [sp, #24]
  8333b8:	e08ba009 	add	sl, fp, r9
  8333bc:	059db04c 	ldreq	fp, [sp, #76]
  8333c0:	13a09003 	movne	r9, #3	; 0x3
  8333c4:	178a9100 	strne	r9, [sl, r0, lsl #2]
  8333c8:	078ab100 	streq	fp, [sl, r0, lsl #2]
  8333cc:	e2129001 	ands	r9, r2, #1	; 0x1
  8333d0:	e1a020a2 	lsr	r2, r2, #1
  8333d4:	e787310c 	str	r3, [r7, ip, lsl #2]
  8333d8:	13a09003 	movne	r9, #3	; 0x3
  8333dc:	e78a910c 	str	r9, [sl, ip, lsl #2]
  8333e0:	e2129001 	ands	r9, r2, #1	; 0x1
  8333e4:	e1a020a2 	lsr	r2, r2, #1
  8333e8:	e7873104 	str	r3, [r7, r4, lsl #2]
  8333ec:	13a09003 	movne	r9, #3	; 0x3
  8333f0:	e78a9104 	str	r9, [sl, r4, lsl #2]
  8333f4:	e2129001 	ands	r9, r2, #1	; 0x1
  8333f8:	e7873105 	str	r3, [r7, r5, lsl #2]
  8333fc:	13a09003 	movne	r9, #3	; 0x3
  833400:	e78a9105 	str	r9, [sl, r5, lsl #2]
  833404:	e1a020a2 	lsr	r2, r2, #1
  833408:	e59d9010 	ldr	r9, [sp, #16]
  83340c:	e7873109 	str	r3, [r7, r9, lsl #2]
  833410:	e2129001 	ands	r9, r2, #1	; 0x1
  833414:	e59db010 	ldr	fp, [sp, #16]
  833418:	13a09003 	movne	r9, #3	; 0x3
  83341c:	e1a020a2 	lsr	r2, r2, #1
  833420:	e78a910b 	str	r9, [sl, fp, lsl #2]
  833424:	e59d900c 	ldr	r9, [sp, #12]
  833428:	e7873109 	str	r3, [r7, r9, lsl #2]
  83342c:	e2129001 	ands	r9, r2, #1	; 0x1
  833430:	e59db00c 	ldr	fp, [sp, #12]
  833434:	13a09003 	movne	r9, #3	; 0x3
  833438:	e1a020a2 	lsr	r2, r2, #1
  83343c:	e78a910b 	str	r9, [sl, fp, lsl #2]
  833440:	e59d9014 	ldr	r9, [sp, #20]
  833444:	e7873109 	str	r3, [r7, r9, lsl #2]
  833448:	e2129001 	ands	r9, r2, #1	; 0x1
  83344c:	e59db014 	ldr	fp, [sp, #20]
  833450:	13a09003 	movne	r9, #3	; 0x3
  833454:	e1a020a2 	lsr	r2, r2, #1
  833458:	e78a910b 	str	r9, [sl, fp, lsl #2]
  83345c:	e59d9018 	ldr	r9, [sp, #24]
  833460:	e7873109 	str	r3, [r7, r9, lsl #2]
  833464:	e2129001 	ands	r9, r2, #1	; 0x1
  833468:	e59db018 	ldr	fp, [sp, #24]
  83346c:	13a09003 	movne	r9, #3	; 0x3
  833470:	e78a910b 	str	r9, [sl, fp, lsl #2]
  833474:	e1a0b0a2 	lsr	fp, r2, #1
  833478:	e7863100 	str	r3, [r6, r0, lsl #2]
  83347c:	e21b2001 	ands	r2, fp, #1	; 0x1
  833480:	e59d9048 	ldr	r9, [sp, #72]
  833484:	e1a0b0ab 	lsr	fp, fp, #1
  833488:	e59da060 	ldr	sl, [sp, #96]
  83348c:	e58d204c 	str	r2, [sp, #76]
  833490:	e089200a 	add	r2, r9, sl
  833494:	059d904c 	ldreq	r9, [sp, #76]
  833498:	13a0a003 	movne	sl, #3	; 0x3
  83349c:	1782a100 	strne	sl, [r2, r0, lsl #2]
  8334a0:	07829100 	streq	r9, [r2, r0, lsl #2]
  8334a4:	e21ba001 	ands	sl, fp, #1	; 0x1
  8334a8:	e1a0b0ab 	lsr	fp, fp, #1
  8334ac:	e786310c 	str	r3, [r6, ip, lsl #2]
  8334b0:	13a0a003 	movne	sl, #3	; 0x3
  8334b4:	e782a10c 	str	sl, [r2, ip, lsl #2]
  8334b8:	e21ba001 	ands	sl, fp, #1	; 0x1
  8334bc:	e1a0b0ab 	lsr	fp, fp, #1
  8334c0:	e7863104 	str	r3, [r6, r4, lsl #2]
  8334c4:	13a0a003 	movne	sl, #3	; 0x3
  8334c8:	e782a104 	str	sl, [r2, r4, lsl #2]
  8334cc:	e21ba001 	ands	sl, fp, #1	; 0x1
  8334d0:	e7863105 	str	r3, [r6, r5, lsl #2]
  8334d4:	13a0a003 	movne	sl, #3	; 0x3
  8334d8:	e782a105 	str	sl, [r2, r5, lsl #2]
  8334dc:	e1a0b0ab 	lsr	fp, fp, #1
  8334e0:	e59da010 	ldr	sl, [sp, #16]
  8334e4:	e786310a 	str	r3, [r6, sl, lsl #2]
  8334e8:	e21ba001 	ands	sl, fp, #1	; 0x1
  8334ec:	e59d9010 	ldr	r9, [sp, #16]
  8334f0:	13a0a003 	movne	sl, #3	; 0x3
  8334f4:	e1a0b0ab 	lsr	fp, fp, #1
  8334f8:	e782a109 	str	sl, [r2, r9, lsl #2]
  8334fc:	e59da00c 	ldr	sl, [sp, #12]
  833500:	e786310a 	str	r3, [r6, sl, lsl #2]
  833504:	e21ba001 	ands	sl, fp, #1	; 0x1
  833508:	e59d900c 	ldr	r9, [sp, #12]
  83350c:	13a0a003 	movne	sl, #3	; 0x3
  833510:	e1a0b0ab 	lsr	fp, fp, #1
  833514:	e782a109 	str	sl, [r2, r9, lsl #2]
  833518:	e59da014 	ldr	sl, [sp, #20]
  83351c:	e786310a 	str	r3, [r6, sl, lsl #2]
  833520:	e21ba001 	ands	sl, fp, #1	; 0x1
  833524:	e59d9014 	ldr	r9, [sp, #20]
  833528:	13a0a003 	movne	sl, #3	; 0x3
  83352c:	e1a0b0ab 	lsr	fp, fp, #1
  833530:	e782a109 	str	sl, [r2, r9, lsl #2]
  833534:	e59da018 	ldr	sl, [sp, #24]
  833538:	e786310a 	str	r3, [r6, sl, lsl #2]
  83353c:	e21ba001 	ands	sl, fp, #1	; 0x1
  833540:	e59d9018 	ldr	r9, [sp, #24]
  833544:	13a0a003 	movne	sl, #3	; 0x3
  833548:	e1a0b0ab 	lsr	fp, fp, #1
  83354c:	e782a109 	str	sl, [r2, r9, lsl #2]
  833550:	e58db04c 	str	fp, [sp, #76]
  833554:	e59da054 	ldr	sl, [sp, #84]
  833558:	e59db034 	ldr	fp, [sp, #52]
  83355c:	e59d904c 	ldr	r9, [sp, #76]
  833560:	e08a200b 	add	r2, sl, fp
  833564:	e2199001 	ands	r9, r9, #1	; 0x1
  833568:	e58d9050 	str	r9, [sp, #80]
  83356c:	e7823100 	str	r3, [r2, r0, lsl #2]
  833570:	059db048 	ldreq	fp, [sp, #72]
  833574:	059d9034 	ldreq	r9, [sp, #52]
  833578:	159d9048 	ldrne	r9, [sp, #72]
  83357c:	008ba009 	addeq	sl, fp, r9
  833580:	059db050 	ldreq	fp, [sp, #80]
  833584:	1089a00b 	addne	sl, r9, fp
  833588:	13a09003 	movne	r9, #3	; 0x3
  83358c:	078ab100 	streq	fp, [sl, r0, lsl #2]
  833590:	178a9100 	strne	r9, [sl, r0, lsl #2]
  833594:	e59d904c 	ldr	r9, [sp, #76]
  833598:	e782310c 	str	r3, [r2, ip, lsl #2]
  83359c:	e1a0b0a9 	lsr	fp, r9, #1
  8335a0:	e21b9001 	ands	r9, fp, #1	; 0x1
  8335a4:	e1a0b0ab 	lsr	fp, fp, #1
  8335a8:	13a09003 	movne	r9, #3	; 0x3
  8335ac:	e78a910c 	str	r9, [sl, ip, lsl #2]
  8335b0:	e21b9001 	ands	r9, fp, #1	; 0x1
  8335b4:	e1a0b0ab 	lsr	fp, fp, #1
  8335b8:	e7823104 	str	r3, [r2, r4, lsl #2]
  8335bc:	13a09003 	movne	r9, #3	; 0x3
  8335c0:	e78a9104 	str	r9, [sl, r4, lsl #2]
  8335c4:	e21b9001 	ands	r9, fp, #1	; 0x1
  8335c8:	e7823105 	str	r3, [r2, r5, lsl #2]
  8335cc:	13a09003 	movne	r9, #3	; 0x3
  8335d0:	e78a9105 	str	r9, [sl, r5, lsl #2]
  8335d4:	e1a0b0ab 	lsr	fp, fp, #1
  8335d8:	e58db050 	str	fp, [sp, #80]
  8335dc:	e59db010 	ldr	fp, [sp, #16]
  8335e0:	e782310b 	str	r3, [r2, fp, lsl #2]
  8335e4:	e59d9050 	ldr	r9, [sp, #80]
  8335e8:	e2199001 	ands	r9, r9, #1	; 0x1
  8335ec:	e58d904c 	str	r9, [sp, #76]
  8335f0:	13a09003 	movne	r9, #3	; 0x3
  8335f4:	059db010 	ldreq	fp, [sp, #16]
  8335f8:	e78a910b 	str	r9, [sl, fp, lsl #2]
  8335fc:	e59db050 	ldr	fp, [sp, #80]
  833600:	e59d900c 	ldr	r9, [sp, #12]
  833604:	e1a0b0ab 	lsr	fp, fp, #1
  833608:	e58db050 	str	fp, [sp, #80]
  83360c:	e21bb001 	ands	fp, fp, #1	; 0x1
  833610:	e7823109 	str	r3, [r2, r9, lsl #2]
  833614:	e58db04c 	str	fp, [sp, #76]
  833618:	13a0b003 	movne	fp, #3	; 0x3
  83361c:	059d900c 	ldreq	r9, [sp, #12]
  833620:	e78ab109 	str	fp, [sl, r9, lsl #2]
  833624:	e59d9050 	ldr	r9, [sp, #80]
  833628:	e59db014 	ldr	fp, [sp, #20]
  83362c:	e1a090a9 	lsr	r9, r9, #1
  833630:	e58d9050 	str	r9, [sp, #80]
  833634:	e2199001 	ands	r9, r9, #1	; 0x1
  833638:	e782310b 	str	r3, [r2, fp, lsl #2]
  83363c:	e58d904c 	str	r9, [sp, #76]
  833640:	13a09003 	movne	r9, #3	; 0x3
  833644:	059db014 	ldreq	fp, [sp, #20]
  833648:	e78a910b 	str	r9, [sl, fp, lsl #2]
  83364c:	e59d9050 	ldr	r9, [sp, #80]
  833650:	e1a0b0a9 	lsr	fp, r9, #1
  833654:	e59d9018 	ldr	r9, [sp, #24]
  833658:	e7823109 	str	r3, [r2, r9, lsl #2]
  83365c:	e21b2001 	ands	r2, fp, #1	; 0x1
  833660:	13a02003 	movne	r2, #3	; 0x3
  833664:	e1a0b0ab 	lsr	fp, fp, #1
  833668:	059d9018 	ldreq	r9, [sp, #24]
  83366c:	e78a2109 	str	r2, [sl, r9, lsl #2]
  833670:	e58db04c 	str	fp, [sp, #76]
  833674:	e59d2024 	ldr	r2, [sp, #36]
  833678:	e59db054 	ldr	fp, [sp, #84]
  83367c:	e59d904c 	ldr	r9, [sp, #76]
  833680:	e08ba002 	add	sl, fp, r2
  833684:	e2199001 	ands	r9, r9, #1	; 0x1
  833688:	e58d9050 	str	r9, [sp, #80]
  83368c:	e78a3100 	str	r3, [sl, r0, lsl #2]
  833690:	059db048 	ldreq	fp, [sp, #72]
  833694:	059d9024 	ldreq	r9, [sp, #36]
  833698:	159d9048 	ldrne	r9, [sp, #72]
  83369c:	159db024 	ldrne	fp, [sp, #36]
  8336a0:	008b2009 	addeq	r2, fp, r9
  8336a4:	059db050 	ldreq	fp, [sp, #80]
  8336a8:	1089200b 	addne	r2, r9, fp
  8336ac:	13a09003 	movne	r9, #3	; 0x3
  8336b0:	0782b100 	streq	fp, [r2, r0, lsl #2]
  8336b4:	17829100 	strne	r9, [r2, r0, lsl #2]
  8336b8:	e59d904c 	ldr	r9, [sp, #76]
  8336bc:	e78a310c 	str	r3, [sl, ip, lsl #2]
  8336c0:	e1a0b0a9 	lsr	fp, r9, #1
  8336c4:	e21b9001 	ands	r9, fp, #1	; 0x1
  8336c8:	e1a0b0ab 	lsr	fp, fp, #1
  8336cc:	13a09003 	movne	r9, #3	; 0x3
  8336d0:	e782910c 	str	r9, [r2, ip, lsl #2]
  8336d4:	e21b9001 	ands	r9, fp, #1	; 0x1
  8336d8:	e1a0b0ab 	lsr	fp, fp, #1
  8336dc:	e78a3104 	str	r3, [sl, r4, lsl #2]
  8336e0:	13a09003 	movne	r9, #3	; 0x3
  8336e4:	e7829104 	str	r9, [r2, r4, lsl #2]
  8336e8:	e21b9001 	ands	r9, fp, #1	; 0x1
  8336ec:	e78a3105 	str	r3, [sl, r5, lsl #2]
  8336f0:	13a09003 	movne	r9, #3	; 0x3
  8336f4:	e7829105 	str	r9, [r2, r5, lsl #2]
  8336f8:	e1a0b0ab 	lsr	fp, fp, #1
  8336fc:	e58db050 	str	fp, [sp, #80]
  833700:	e59db010 	ldr	fp, [sp, #16]
  833704:	e78a310b 	str	r3, [sl, fp, lsl #2]
  833708:	e59d9050 	ldr	r9, [sp, #80]
  83370c:	e2199001 	ands	r9, r9, #1	; 0x1
  833710:	e58d904c 	str	r9, [sp, #76]
  833714:	13a09003 	movne	r9, #3	; 0x3
  833718:	159db010 	ldrne	fp, [sp, #16]
  83371c:	e782910b 	str	r9, [r2, fp, lsl #2]
  833720:	e59db050 	ldr	fp, [sp, #80]
  833724:	e1a0b0ab 	lsr	fp, fp, #1
  833728:	e58db04c 	str	fp, [sp, #76]
  83372c:	e59d900c 	ldr	r9, [sp, #12]
  833730:	e21bb001 	ands	fp, fp, #1	; 0x1
  833734:	e78a3109 	str	r3, [sl, r9, lsl #2]
  833738:	159d900c 	ldrne	r9, [sp, #12]
  83373c:	e58db010 	str	fp, [sp, #16]
  833740:	13a0b003 	movne	fp, #3	; 0x3
  833744:	e782b109 	str	fp, [r2, r9, lsl #2]
  833748:	e59d904c 	ldr	r9, [sp, #76]
  83374c:	e59db014 	ldr	fp, [sp, #20]
  833750:	e1a090a9 	lsr	r9, r9, #1
  833754:	e58d9010 	str	r9, [sp, #16]
  833758:	e2199001 	ands	r9, r9, #1	; 0x1
  83375c:	e78a310b 	str	r3, [sl, fp, lsl #2]
  833760:	e58d900c 	str	r9, [sp, #12]
  833764:	13a09003 	movne	r9, #3	; 0x3
  833768:	159db014 	ldrne	fp, [sp, #20]
  83376c:	e782910b 	str	r9, [r2, fp, lsl #2]
  833770:	e59d9010 	ldr	r9, [sp, #16]
  833774:	e1a0b0a9 	lsr	fp, r9, #1
  833778:	e59d9018 	ldr	r9, [sp, #24]
  83377c:	e21bb001 	ands	fp, fp, #1	; 0x1
  833780:	e78a3109 	str	r3, [sl, r9, lsl #2]
  833784:	13a03003 	movne	r3, #3	; 0x3
  833788:	159da018 	ldrne	sl, [sp, #24]
  83378c:	0782b109 	streq	fp, [r2, r9, lsl #2]
  833790:	1782310a 	strne	r3, [r2, sl, lsl #2]
  833794:	eafffc64 	b	83292c <_Z15PVRTCDecompressPKviiiPh+0xa28>
  833798:	e1a07147 	asr	r7, r7, #2
  83379c:	e1a05145 	asr	r5, r5, #2
  8337a0:	e1a03007 	mov	r3, r7
  8337a4:	e1a00140 	asr	r0, r0, #2
  8337a8:	e35300ff 	cmp	r3, #255	; 0xff
  8337ac:	e1a020c2 	asr	r2, r2, #1
  8337b0:	e58d75f0 	str	r7, [sp, #1520]
  8337b4:	e58d55f4 	str	r5, [sp, #1524]
  8337b8:	e58d05f8 	str	r0, [sp, #1528]
  8337bc:	e58d25fc 	str	r2, [sp, #1532]
  8337c0:	dafffd95 	ble	832e1c <_Z15PVRTCDecompressPKviiiPh+0xf18>
  8337c4:	e51f061c 	ldr	r0, [pc, #-1564]	; 8331b0 <_Z15PVRTCDecompressPKviiiPh+0x12ac>
  8337c8:	e30011a7 	movw	r1, #423	; 0x1a7
  8337cc:	e51f2620 	ldr	r2, [pc, #-1568]	; 8331b4 <_Z15PVRTCDecompressPKviiiPh+0x12b0>
  8337d0:	e51f3620 	ldr	r3, [pc, #-1568]	; 8331b8 <_Z15PVRTCDecompressPKviiiPh+0x12b4>
  8337d4:	e08f0000 	add	r0, pc, r0
  8337d8:	e08f2002 	add	r2, pc, r2
  8337dc:	e08f3003 	add	r3, pc, r3
  8337e0:	ebecf6e6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  8337e4:	e59d35f4 	ldr	r3, [sp, #1524]
  8337e8:	e35300ff 	cmp	r3, #255	; 0xff
  8337ec:	dafffd8d 	ble	832e28 <_Z15PVRTCDecompressPKviiiPh+0xf24>
  8337f0:	e51f063c 	ldr	r0, [pc, #-1596]	; 8331bc <_Z15PVRTCDecompressPKviiiPh+0x12b8>
  8337f4:	e30011a7 	movw	r1, #423	; 0x1a7
  8337f8:	e51f2640 	ldr	r2, [pc, #-1600]	; 8331c0 <_Z15PVRTCDecompressPKviiiPh+0x12bc>
  8337fc:	e51f3640 	ldr	r3, [pc, #-1600]	; 8331c4 <_Z15PVRTCDecompressPKviiiPh+0x12c0>
  833800:	e08f0000 	add	r0, pc, r0
  833804:	e08f2002 	add	r2, pc, r2
  833808:	e08f3003 	add	r3, pc, r3
  83380c:	ebecf6db 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833810:	e59d35f8 	ldr	r3, [sp, #1528]
  833814:	e35300ff 	cmp	r3, #255	; 0xff
  833818:	dafffd85 	ble	832e34 <_Z15PVRTCDecompressPKviiiPh+0xf30>
  83381c:	e51f065c 	ldr	r0, [pc, #-1628]	; 8331c8 <_Z15PVRTCDecompressPKviiiPh+0x12c4>
  833820:	e30011a7 	movw	r1, #423	; 0x1a7
  833824:	e51f2660 	ldr	r2, [pc, #-1632]	; 8331cc <_Z15PVRTCDecompressPKviiiPh+0x12c8>
  833828:	e51f3660 	ldr	r3, [pc, #-1632]	; 8331d0 <_Z15PVRTCDecompressPKviiiPh+0x12cc>
  83382c:	e08f0000 	add	r0, pc, r0
  833830:	e08f2002 	add	r2, pc, r2
  833834:	e08f3003 	add	r3, pc, r3
  833838:	ebecf6d0 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  83383c:	e59d05fc 	ldr	r0, [sp, #1532]
  833840:	e35000ff 	cmp	r0, #255	; 0xff
  833844:	dafffd7d 	ble	832e40 <_Z15PVRTCDecompressPKviiiPh+0xf3c>
  833848:	e51f067c 	ldr	r0, [pc, #-1660]	; 8331d4 <_Z15PVRTCDecompressPKviiiPh+0x12d0>
  83384c:	e30011a7 	movw	r1, #423	; 0x1a7
  833850:	e51f2680 	ldr	r2, [pc, #-1664]	; 8331d8 <_Z15PVRTCDecompressPKviiiPh+0x12d4>
  833854:	e51f3680 	ldr	r3, [pc, #-1664]	; 8331dc <_Z15PVRTCDecompressPKviiiPh+0x12d8>
  833858:	e08f0000 	add	r0, pc, r0
  83385c:	e08f2002 	add	r2, pc, r2
  833860:	e08f3003 	add	r3, pc, r3
  833864:	ebecf6c5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833868:	e59d05fc 	ldr	r0, [sp, #1532]
  83386c:	eafffd73 	b	832e40 <_Z15PVRTCDecompressPKviiiPh+0xf3c>
  833870:	e59d2038 	ldr	r2, [sp, #56]
  833874:	e59d9030 	ldr	r9, [sp, #48]
  833878:	e2022003 	and	r2, r2, #3	; 0x3
  83387c:	e58d2024 	str	r2, [sp, #36]
  833880:	e2099002 	and	r9, r9, #2	; 0x2
  833884:	e59d3024 	ldr	r3, [sp, #36]
  833888:	e58d9034 	str	r9, [sp, #52]
  83388c:	e3a02004 	mov	r2, #4	; 0x4
  833890:	e1833089 	orr	r3, r3, r9, lsl #1
  833894:	e58d3024 	str	r3, [sp, #36]
  833898:	e2433002 	sub	r3, r3, #2	; 0x2
  83389c:	eafffd17 	b	832d00 <_Z15PVRTCDecompressPKviiiPh+0xdfc>
  8338a0:	e1a07147 	asr	r7, r7, #2
  8338a4:	e1a05145 	asr	r5, r5, #2
  8338a8:	e1a03007 	mov	r3, r7
  8338ac:	e1a00140 	asr	r0, r0, #2
  8338b0:	e35300ff 	cmp	r3, #255	; 0xff
  8338b4:	e1a020c2 	asr	r2, r2, #1
  8338b8:	e58d7600 	str	r7, [sp, #1536]
  8338bc:	e58d5604 	str	r5, [sp, #1540]
  8338c0:	e58d0608 	str	r0, [sp, #1544]
  8338c4:	e58d260c 	str	r2, [sp, #1548]
  8338c8:	dafffcb9 	ble	832bb4 <_Z15PVRTCDecompressPKviiiPh+0xcb0>
  8338cc:	e51f06f4 	ldr	r0, [pc, #-1780]	; 8331e0 <_Z15PVRTCDecompressPKviiiPh+0x12dc>
  8338d0:	e30011a7 	movw	r1, #423	; 0x1a7
  8338d4:	e51f26f8 	ldr	r2, [pc, #-1784]	; 8331e4 <_Z15PVRTCDecompressPKviiiPh+0x12e0>
  8338d8:	e51f36f8 	ldr	r3, [pc, #-1784]	; 8331e8 <_Z15PVRTCDecompressPKviiiPh+0x12e4>
  8338dc:	e08f0000 	add	r0, pc, r0
  8338e0:	e08f2002 	add	r2, pc, r2
  8338e4:	e08f3003 	add	r3, pc, r3
  8338e8:	ebecf6a4 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  8338ec:	e59d3604 	ldr	r3, [sp, #1540]
  8338f0:	e35300ff 	cmp	r3, #255	; 0xff
  8338f4:	dafffcb1 	ble	832bc0 <_Z15PVRTCDecompressPKviiiPh+0xcbc>
  8338f8:	e51f0714 	ldr	r0, [pc, #-1812]	; 8331ec <_Z15PVRTCDecompressPKviiiPh+0x12e8>
  8338fc:	e30011a7 	movw	r1, #423	; 0x1a7
  833900:	e51f2718 	ldr	r2, [pc, #-1816]	; 8331f0 <_Z15PVRTCDecompressPKviiiPh+0x12ec>
  833904:	e51f3718 	ldr	r3, [pc, #-1816]	; 8331f4 <_Z15PVRTCDecompressPKviiiPh+0x12f0>
  833908:	e08f0000 	add	r0, pc, r0
  83390c:	e08f2002 	add	r2, pc, r2
  833910:	e08f3003 	add	r3, pc, r3
  833914:	ebecf699 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833918:	e59d3608 	ldr	r3, [sp, #1544]
  83391c:	e35300ff 	cmp	r3, #255	; 0xff
  833920:	dafffca9 	ble	832bcc <_Z15PVRTCDecompressPKviiiPh+0xcc8>
  833924:	e51f0734 	ldr	r0, [pc, #-1844]	; 8331f8 <_Z15PVRTCDecompressPKviiiPh+0x12f4>
  833928:	e30011a7 	movw	r1, #423	; 0x1a7
  83392c:	e51f2738 	ldr	r2, [pc, #-1848]	; 8331fc <_Z15PVRTCDecompressPKviiiPh+0x12f8>
  833930:	e51f3738 	ldr	r3, [pc, #-1848]	; 833200 <_Z15PVRTCDecompressPKviiiPh+0x12fc>
  833934:	e08f0000 	add	r0, pc, r0
  833938:	e08f2002 	add	r2, pc, r2
  83393c:	e08f3003 	add	r3, pc, r3
  833940:	ebecf68e 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833944:	e59d060c 	ldr	r0, [sp, #1548]
  833948:	e35000ff 	cmp	r0, #255	; 0xff
  83394c:	dafffca1 	ble	832bd8 <_Z15PVRTCDecompressPKviiiPh+0xcd4>
  833950:	e51f0754 	ldr	r0, [pc, #-1876]	; 833204 <_Z15PVRTCDecompressPKviiiPh+0x1300>
  833954:	e30011a7 	movw	r1, #423	; 0x1a7
  833958:	e51f2758 	ldr	r2, [pc, #-1880]	; 833208 <_Z15PVRTCDecompressPKviiiPh+0x1304>
  83395c:	e51f3758 	ldr	r3, [pc, #-1880]	; 83320c <_Z15PVRTCDecompressPKviiiPh+0x1308>
  833960:	e08f0000 	add	r0, pc, r0
  833964:	e08f2002 	add	r2, pc, r2
  833968:	e08f3003 	add	r3, pc, r3
  83396c:	ebecf683 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833970:	e59d060c 	ldr	r0, [sp, #1548]
  833974:	eafffc97 	b	832bd8 <_Z15PVRTCDecompressPKviiiPh+0xcd4>
  833978:	e59d9038 	ldr	r9, [sp, #56]
  83397c:	e59d2038 	ldr	r2, [sp, #56]
  833980:	e1e09009 	mvn	r9, r9
  833984:	e58d9030 	str	r9, [sp, #48]
  833988:	e2022003 	and	r2, r2, #3	; 0x3
  83398c:	e58d2024 	str	r2, [sp, #36]
  833990:	e2093002 	and	r3, r9, #2	; 0x2
  833994:	e59d9024 	ldr	r9, [sp, #36]
  833998:	e3a02004 	mov	r2, #4	; 0x4
  83399c:	e1899083 	orr	r9, r9, r3, lsl #1
  8339a0:	e58d9024 	str	r9, [sp, #36]
  8339a4:	e2493002 	sub	r3, r9, #2	; 0x2
  8339a8:	eafffc3a 	b	832a98 <_Z15PVRTCDecompressPKviiiPh+0xb94>
  8339ac:	e51f07a4 	ldr	r0, [pc, #-1956]	; 833210 <_Z15PVRTCDecompressPKviiiPh+0x130c>
  8339b0:	e3001241 	movw	r1, #577	; 0x241
  8339b4:	e51f27a8 	ldr	r2, [pc, #-1960]	; 833214 <_Z15PVRTCDecompressPKviiiPh+0x1310>
  8339b8:	e51f37a8 	ldr	r3, [pc, #-1960]	; 833218 <_Z15PVRTCDecompressPKviiiPh+0x1314>
  8339bc:	e08f0000 	add	r0, pc, r0
  8339c0:	e08f2002 	add	r2, pc, r2
  8339c4:	e08f3003 	add	r3, pc, r3
  8339c8:	ebecf66c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  8339cc:	eafffa80 	b	8323d4 <_Z15PVRTCDecompressPKviiiPh+0x4d0>
  8339d0:	e51f07bc 	ldr	r0, [pc, #-1980]	; 83321c <_Z15PVRTCDecompressPKviiiPh+0x1318>
  8339d4:	e3a01d09 	mov	r1, #576	; 0x240
  8339d8:	e51f27c0 	ldr	r2, [pc, #-1984]	; 833220 <_Z15PVRTCDecompressPKviiiPh+0x131c>
  8339dc:	e51f37c0 	ldr	r3, [pc, #-1984]	; 833224 <_Z15PVRTCDecompressPKviiiPh+0x1320>
  8339e0:	e08f0000 	add	r0, pc, r0
  8339e4:	e08f2002 	add	r2, pc, r2
  8339e8:	e08f3003 	add	r3, pc, r3
  8339ec:	ebecf663 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  8339f0:	eafffa73 	b	8323c4 <_Z15PVRTCDecompressPKviiiPh+0x4c0>
  8339f4:	e51f07d4 	ldr	r0, [pc, #-2004]	; 833228 <_Z15PVRTCDecompressPKviiiPh+0x1324>
  8339f8:	e300123e 	movw	r1, #574	; 0x23e
  8339fc:	e51f27d8 	ldr	r2, [pc, #-2008]	; 83322c <_Z15PVRTCDecompressPKviiiPh+0x1328>
  833a00:	e51f37d8 	ldr	r3, [pc, #-2008]	; 833230 <_Z15PVRTCDecompressPKviiiPh+0x132c>
  833a04:	e08f0000 	add	r0, pc, r0
  833a08:	e08f2002 	add	r2, pc, r2
  833a0c:	e08f3003 	add	r3, pc, r3
  833a10:	ebecf65a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833a14:	eafffa66 	b	8323b4 <_Z15PVRTCDecompressPKviiiPh+0x4b0>
  833a18:	e51f07ec 	ldr	r0, [pc, #-2028]	; 833234 <_Z15PVRTCDecompressPKviiiPh+0x1330>
  833a1c:	e3001241 	movw	r1, #577	; 0x241
  833a20:	e51f27f0 	ldr	r2, [pc, #-2032]	; 833238 <_Z15PVRTCDecompressPKviiiPh+0x1334>
  833a24:	e51f37f0 	ldr	r3, [pc, #-2032]	; 83323c <_Z15PVRTCDecompressPKviiiPh+0x1338>
  833a28:	e08f0000 	add	r0, pc, r0
  833a2c:	e08f2002 	add	r2, pc, r2
  833a30:	e08f3003 	add	r3, pc, r3
  833a34:	ebecf651 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833a38:	eafffa34 	b	832310 <_Z15PVRTCDecompressPKviiiPh+0x40c>
  833a3c:	e51f0804 	ldr	r0, [pc, #-2052]	; 833240 <_Z15PVRTCDecompressPKviiiPh+0x133c>
  833a40:	e3a01d09 	mov	r1, #576	; 0x240
  833a44:	e51f2808 	ldr	r2, [pc, #-2056]	; 833244 <_Z15PVRTCDecompressPKviiiPh+0x1340>
  833a48:	e51f3808 	ldr	r3, [pc, #-2056]	; 833248 <_Z15PVRTCDecompressPKviiiPh+0x1344>
  833a4c:	e08f0000 	add	r0, pc, r0
  833a50:	e08f2002 	add	r2, pc, r2
  833a54:	e08f3003 	add	r3, pc, r3
  833a58:	ebecf648 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833a5c:	e59d0020 	ldr	r0, [sp, #32]
  833a60:	eb0000de 	bl	833de0 <_Z22util_number_is_power_2j>
  833a64:	e3500000 	cmp	r0, #0	; 0x0
  833a68:	1afffa8c 	bne	8324a0 <_Z15PVRTCDecompressPKviiiPh+0x59c>
  833a6c:	e51f0828 	ldr	r0, [pc, #-2088]	; 83324c <_Z15PVRTCDecompressPKviiiPh+0x1348>
  833a70:	e3001241 	movw	r1, #577	; 0x241
  833a74:	e51f282c 	ldr	r2, [pc, #-2092]	; 833250 <_Z15PVRTCDecompressPKviiiPh+0x134c>
  833a78:	e51f382c 	ldr	r3, [pc, #-2092]	; 833254 <_Z15PVRTCDecompressPKviiiPh+0x1350>
  833a7c:	e08f0000 	add	r0, pc, r0
  833a80:	e08f2002 	add	r2, pc, r2
  833a84:	e08f3003 	add	r3, pc, r3
  833a88:	ebecf63c 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833a8c:	eafffa83 	b	8324a0 <_Z15PVRTCDecompressPKviiiPh+0x59c>
  833a90:	e51f0840 	ldr	r0, [pc, #-2112]	; 833258 <_Z15PVRTCDecompressPKviiiPh+0x1354>
  833a94:	e300123e 	movw	r1, #574	; 0x23e
  833a98:	e51f2844 	ldr	r2, [pc, #-2116]	; 83325c <_Z15PVRTCDecompressPKviiiPh+0x1358>
  833a9c:	e51f3844 	ldr	r3, [pc, #-2116]	; 833260 <_Z15PVRTCDecompressPKviiiPh+0x135c>
  833aa0:	e08f0000 	add	r0, pc, r0
  833aa4:	e08f2002 	add	r2, pc, r2
  833aa8:	e08f3003 	add	r3, pc, r3
  833aac:	ebecf633 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833ab0:	eafffa72 	b	832480 <_Z15PVRTCDecompressPKviiiPh+0x57c>
  833ab4:	e51f0858 	ldr	r0, [pc, #-2136]	; 833264 <_Z15PVRTCDecompressPKviiiPh+0x1360>
  833ab8:	e30011bb 	movw	r1, #443	; 0x1bb
  833abc:	e51f285c 	ldr	r2, [pc, #-2140]	; 833268 <_Z15PVRTCDecompressPKviiiPh+0x1364>
  833ac0:	e51f385c 	ldr	r3, [pc, #-2140]	; 83326c <_Z15PVRTCDecompressPKviiiPh+0x1368>
  833ac4:	e08f0000 	add	r0, pc, r0
  833ac8:	e08f2002 	add	r2, pc, r2
  833acc:	e08f3003 	add	r3, pc, r3
  833ad0:	ebecf62a 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833ad4:	eafffc54 	b	832c2c <_Z15PVRTCDecompressPKviiiPh+0xd28>
  833ad8:	e51f0870 	ldr	r0, [pc, #-2160]	; 833270 <_Z15PVRTCDecompressPKviiiPh+0x136c>
  833adc:	e30011bb 	movw	r1, #443	; 0x1bb
  833ae0:	e51f2874 	ldr	r2, [pc, #-2164]	; 833274 <_Z15PVRTCDecompressPKviiiPh+0x1370>
  833ae4:	e51f3874 	ldr	r3, [pc, #-2164]	; 833278 <_Z15PVRTCDecompressPKviiiPh+0x1374>
  833ae8:	e08f0000 	add	r0, pc, r0
  833aec:	e08f2002 	add	r2, pc, r2
  833af0:	e08f3003 	add	r3, pc, r3
  833af4:	ebecf621 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833af8:	eafffc48 	b	832c20 <_Z15PVRTCDecompressPKviiiPh+0xd1c>
  833afc:	e51f0888 	ldr	r0, [pc, #-2184]	; 83327c <_Z15PVRTCDecompressPKviiiPh+0x1378>
  833b00:	e30011bb 	movw	r1, #443	; 0x1bb
  833b04:	e51f288c 	ldr	r2, [pc, #-2188]	; 833280 <_Z15PVRTCDecompressPKviiiPh+0x137c>
  833b08:	e51f388c 	ldr	r3, [pc, #-2188]	; 833284 <_Z15PVRTCDecompressPKviiiPh+0x1380>
  833b0c:	e08f0000 	add	r0, pc, r0
  833b10:	e08f2002 	add	r2, pc, r2
  833b14:	e08f3003 	add	r3, pc, r3
  833b18:	ebecf618 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833b1c:	eafffc3c 	b	832c14 <_Z15PVRTCDecompressPKviiiPh+0xd10>
  833b20:	e51f08a0 	ldr	r0, [pc, #-2208]	; 833288 <_Z15PVRTCDecompressPKviiiPh+0x1384>
  833b24:	e30011bb 	movw	r1, #443	; 0x1bb
  833b28:	e51f28a4 	ldr	r2, [pc, #-2212]	; 83328c <_Z15PVRTCDecompressPKviiiPh+0x1388>
  833b2c:	e51f38a4 	ldr	r3, [pc, #-2212]	; 833290 <_Z15PVRTCDecompressPKviiiPh+0x138c>
  833b30:	e08f0000 	add	r0, pc, r0
  833b34:	e08f2002 	add	r2, pc, r2
  833b38:	e08f3003 	add	r3, pc, r3
  833b3c:	ebecf60f 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833b40:	e59d1604 	ldr	r1, [sp, #1540]
  833b44:	eafffc30 	b	832c0c <_Z15PVRTCDecompressPKviiiPh+0xd08>
  833b48:	e51f08bc 	ldr	r0, [pc, #-2236]	; 833294 <_Z15PVRTCDecompressPKviiiPh+0x1390>
  833b4c:	e30011bb 	movw	r1, #443	; 0x1bb
  833b50:	e51f28c0 	ldr	r2, [pc, #-2240]	; 833298 <_Z15PVRTCDecompressPKviiiPh+0x1394>
  833b54:	e51f38c0 	ldr	r3, [pc, #-2240]	; 83329c <_Z15PVRTCDecompressPKviiiPh+0x1398>
  833b58:	e08f0000 	add	r0, pc, r0
  833b5c:	e08f2002 	add	r2, pc, r2
  833b60:	e08f3003 	add	r3, pc, r3
  833b64:	ebecf605 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833b68:	e59d15fc 	ldr	r1, [sp, #1532]
  833b6c:	eafffcc8 	b	832e94 <_Z15PVRTCDecompressPKviiiPh+0xf90>
  833b70:	e51f08d8 	ldr	r0, [pc, #-2264]	; 8332a0 <_Z15PVRTCDecompressPKviiiPh+0x139c>
  833b74:	e30011bb 	movw	r1, #443	; 0x1bb
  833b78:	e51f28dc 	ldr	r2, [pc, #-2268]	; 8332a4 <_Z15PVRTCDecompressPKviiiPh+0x13a0>
  833b7c:	e51f38dc 	ldr	r3, [pc, #-2268]	; 8332a8 <_Z15PVRTCDecompressPKviiiPh+0x13a4>
  833b80:	e08f0000 	add	r0, pc, r0
  833b84:	e08f2002 	add	r2, pc, r2
  833b88:	e08f3003 	add	r3, pc, r3
  833b8c:	ebecf5fb 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833b90:	eafffcbc 	b	832e88 <_Z15PVRTCDecompressPKviiiPh+0xf84>
  833b94:	e51f08f0 	ldr	r0, [pc, #-2288]	; 8332ac <_Z15PVRTCDecompressPKviiiPh+0x13a8>
  833b98:	e30011bb 	movw	r1, #443	; 0x1bb
  833b9c:	e51f28f4 	ldr	r2, [pc, #-2292]	; 8332b0 <_Z15PVRTCDecompressPKviiiPh+0x13ac>
  833ba0:	e51f38f4 	ldr	r3, [pc, #-2292]	; 8332b4 <_Z15PVRTCDecompressPKviiiPh+0x13b0>
  833ba4:	e08f0000 	add	r0, pc, r0
  833ba8:	e08f2002 	add	r2, pc, r2
  833bac:	e08f3003 	add	r3, pc, r3
  833bb0:	ebecf5f2 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833bb4:	eafffcb0 	b	832e7c <_Z15PVRTCDecompressPKviiiPh+0xf78>
  833bb8:	e51f0908 	ldr	r0, [pc, #-2312]	; 8332b8 <_Z15PVRTCDecompressPKviiiPh+0x13b4>
  833bbc:	e30011bb 	movw	r1, #443	; 0x1bb
  833bc0:	e51f290c 	ldr	r2, [pc, #-2316]	; 8332bc <_Z15PVRTCDecompressPKviiiPh+0x13b8>
  833bc4:	e51f390c 	ldr	r3, [pc, #-2316]	; 8332c0 <_Z15PVRTCDecompressPKviiiPh+0x13bc>
  833bc8:	e08f0000 	add	r0, pc, r0
  833bcc:	e08f2002 	add	r2, pc, r2
  833bd0:	e08f3003 	add	r3, pc, r3
  833bd4:	ebecf5e9 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833bd8:	e59d15f4 	ldr	r1, [sp, #1524]
  833bdc:	eafffca4 	b	832e74 <_Z15PVRTCDecompressPKviiiPh+0xf70>
  833be0:	e51f0924 	ldr	r0, [pc, #-2340]	; 8332c4 <_Z15PVRTCDecompressPKviiiPh+0x13c0>
  833be4:	e3a01d09 	mov	r1, #576	; 0x240
  833be8:	e51f2928 	ldr	r2, [pc, #-2344]	; 8332c8 <_Z15PVRTCDecompressPKviiiPh+0x13c4>
  833bec:	e51f3928 	ldr	r3, [pc, #-2344]	; 8332cc <_Z15PVRTCDecompressPKviiiPh+0x13c8>
  833bf0:	e08f0000 	add	r0, pc, r0
  833bf4:	e08f2002 	add	r2, pc, r2
  833bf8:	e08f3003 	add	r3, pc, r3
  833bfc:	ebecf5df 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833c00:	eafff9be 	b	832300 <_Z15PVRTCDecompressPKviiiPh+0x3fc>
  833c04:	e51f093c 	ldr	r0, [pc, #-2364]	; 8332d0 <_Z15PVRTCDecompressPKviiiPh+0x13cc>
  833c08:	e300123e 	movw	r1, #574	; 0x23e
  833c0c:	e51f2940 	ldr	r2, [pc, #-2368]	; 8332d4 <_Z15PVRTCDecompressPKviiiPh+0x13d0>
  833c10:	e51f3940 	ldr	r3, [pc, #-2368]	; 8332d8 <_Z15PVRTCDecompressPKviiiPh+0x13d4>
  833c14:	e08f0000 	add	r0, pc, r0
  833c18:	e08f2002 	add	r2, pc, r2
  833c1c:	e08f3003 	add	r3, pc, r3
  833c20:	ebecf5d6 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833c24:	eafff9b1 	b	8322f0 <_Z15PVRTCDecompressPKviiiPh+0x3ec>
  833c28:	e51f0954 	ldr	r0, [pc, #-2388]	; 8332dc <_Z15PVRTCDecompressPKviiiPh+0x13d8>
  833c2c:	e300123e 	movw	r1, #574	; 0x23e
  833c30:	e51f2958 	ldr	r2, [pc, #-2392]	; 8332e0 <_Z15PVRTCDecompressPKviiiPh+0x13dc>
  833c34:	e51f3958 	ldr	r3, [pc, #-2392]	; 8332e4 <_Z15PVRTCDecompressPKviiiPh+0x13e0>
  833c38:	e08f0000 	add	r0, pc, r0
  833c3c:	e08f2002 	add	r2, pc, r2
  833c40:	e08f3003 	add	r3, pc, r3
  833c44:	ebecf5cd 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833c48:	e59d0028 	ldr	r0, [sp, #40]
  833c4c:	eb000063 	bl	833de0 <_Z22util_number_is_power_2j>
  833c50:	e3500000 	cmp	r0, #0	; 0x0
  833c54:	1afff97a 	bne	832244 <_Z15PVRTCDecompressPKviiiPh+0x340>
  833c58:	e51f0978 	ldr	r0, [pc, #-2424]	; 8332e8 <_Z15PVRTCDecompressPKviiiPh+0x13e4>
  833c5c:	e3a01d09 	mov	r1, #576	; 0x240
  833c60:	e51f297c 	ldr	r2, [pc, #-2428]	; 8332ec <_Z15PVRTCDecompressPKviiiPh+0x13e8>
  833c64:	e51f397c 	ldr	r3, [pc, #-2428]	; 8332f0 <_Z15PVRTCDecompressPKviiiPh+0x13ec>
  833c68:	e08f0000 	add	r0, pc, r0
  833c6c:	e08f2002 	add	r2, pc, r2
  833c70:	e08f3003 	add	r3, pc, r3
  833c74:	ebecf5c1 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833c78:	e59d0020 	ldr	r0, [sp, #32]
  833c7c:	eb000057 	bl	833de0 <_Z22util_number_is_power_2j>
  833c80:	e3500000 	cmp	r0, #0	; 0x0
  833c84:	1afff972 	bne	832254 <_Z15PVRTCDecompressPKviiiPh+0x350>
  833c88:	e51f099c 	ldr	r0, [pc, #-2460]	; 8332f4 <_Z15PVRTCDecompressPKviiiPh+0x13f0>
  833c8c:	e3001241 	movw	r1, #577	; 0x241
  833c90:	e51f29a0 	ldr	r2, [pc, #-2464]	; 8332f8 <_Z15PVRTCDecompressPKviiiPh+0x13f4>
  833c94:	e51f39a0 	ldr	r3, [pc, #-2464]	; 8332fc <_Z15PVRTCDecompressPKviiiPh+0x13f8>
  833c98:	e08f0000 	add	r0, pc, r0
  833c9c:	e08f2002 	add	r2, pc, r2
  833ca0:	e08f3003 	add	r3, pc, r3
  833ca4:	ebecf5b5 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833ca8:	eafff969 	b	832254 <_Z15PVRTCDecompressPKviiiPh+0x350>
  833cac:	e59d9160 	ldr	r9, [sp, #352]
  833cb0:	e300123d 	movw	r1, #573	; 0x23d
  833cb4:	e51f29bc 	ldr	r2, [pc, #-2492]	; 833300 <_Z15PVRTCDecompressPKviiiPh+0x13fc>
  833cb8:	e51f39bc 	ldr	r3, [pc, #-2492]	; 833304 <_Z15PVRTCDecompressPKviiiPh+0x1400>
  833cbc:	e08f0009 	add	r0, pc, r9
  833cc0:	e08f2002 	add	r2, pc, r2
  833cc4:	e08f3003 	add	r3, pc, r3
  833cc8:	ebecf5ac 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  833ccc:	eafff955 	b	832228 <_Z15PVRTCDecompressPKviiiPh+0x324>
  833cd0:	e59d914c 	ldr	r9, [sp, #332]
  833cd4:	e59da048 	ldr	sl, [sp, #72]
  833cd8:	e0890100 	add	r0, r9, r0, lsl #2
  833cdc:	e51f39dc 	ldr	r3, [pc, #-2524]	; 833308 <_Z15PVRTCDecompressPKviiiPh+0x1404>
  833ce0:	e79a0000 	ldr	r0, [sl, r0]
  833ce4:	e08f3003 	add	r3, pc, r3
  833ce8:	e3500002 	cmp	r0, #2	; 0x2
  833cec:	13a02000 	movne	r2, #0	; 0x0
  833cf0:	03a02001 	moveq	r2, #1	; 0x1
  833cf4:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  833cf8:	eafffc7b 	b	832eec <_Z15PVRTCDecompressPKviiiPh+0xfe8>
  833cfc:	e3520001 	cmp	r2, #1	; 0x1
  833d00:	0a00000f 	beq	833d44 <_Z15PVRTCDecompressPKviiiPh+0x1e40>
  833d04:	e3520002 	cmp	r2, #2	; 0x2
  833d08:	0a000028 	beq	833db0 <_Z15PVRTCDecompressPKviiiPh+0x1eac>
  833d0c:	e59d516c 	ldr	r5, [sp, #364]
  833d10:	e3a02000 	mov	r2, #0	; 0x0
  833d14:	e51f3a10 	ldr	r3, [pc, #-2576]	; 83330c <_Z15PVRTCDecompressPKviiiPh+0x1408>
  833d18:	e59d7168 	ldr	r7, [sp, #360]
  833d1c:	e795c100 	ldr	ip, [r5, r0, lsl #2]
  833d20:	e08f3003 	add	r3, pc, r3
  833d24:	e7970100 	ldr	r0, [r7, r0, lsl #2]
  833d28:	e793c10c 	ldr	ip, [r3, ip, lsl #2]
  833d2c:	e7933100 	ldr	r3, [r3, r0, lsl #2]
  833d30:	e083300c 	add	r3, r3, ip
  833d34:	e2833001 	add	r3, r3, #1	; 0x1
  833d38:	e0833fa3 	add	r3, r3, r3, lsr #31
  833d3c:	e1a030c3 	asr	r3, r3, #1
  833d40:	eafffc69 	b	832eec <_Z15PVRTCDecompressPKviiiPh+0xfe8>
  833d44:	e59d7168 	ldr	r7, [sp, #360]
  833d48:	e59d916c 	ldr	r9, [sp, #364]
  833d4c:	e59d2048 	ldr	r2, [sp, #72]
  833d50:	e59d514c 	ldr	r5, [sp, #332]
  833d54:	e51f3a4c 	ldr	r3, [pc, #-2636]	; 833310 <_Z15PVRTCDecompressPKviiiPh+0x140c>
  833d58:	e082c005 	add	ip, r2, r5
  833d5c:	e7996100 	ldr	r6, [r9, r0, lsl #2]
  833d60:	e7975100 	ldr	r5, [r7, r0, lsl #2]
  833d64:	e2402001 	sub	r2, r0, #1	; 0x1
  833d68:	e08f3003 	add	r3, pc, r3
  833d6c:	e2800001 	add	r0, r0, #1	; 0x1
  833d70:	e79c7102 	ldr	r7, [ip, r2, lsl #2]
  833d74:	e3a02000 	mov	r2, #0	; 0x0
  833d78:	e7935105 	ldr	r5, [r3, r5, lsl #2]
  833d7c:	e79cc100 	ldr	ip, [ip, r0, lsl #2]
  833d80:	e7930106 	ldr	r0, [r3, r6, lsl #2]
  833d84:	e7936107 	ldr	r6, [r3, r7, lsl #2]
  833d88:	e0850000 	add	r0, r5, r0
  833d8c:	e793c10c 	ldr	ip, [r3, ip, lsl #2]
  833d90:	e2803002 	add	r3, r0, #2	; 0x2
  833d94:	e0833006 	add	r3, r3, r6
  833d98:	e083000c 	add	r0, r3, ip
  833d9c:	e1500002 	cmp	r0, r2
  833da0:	e2803003 	add	r3, r0, #3	; 0x3
  833da4:	a1a03000 	movge	r3, r0
  833da8:	e1a03143 	asr	r3, r3, #2
  833dac:	eafffc4e 	b	832eec <_Z15PVRTCDecompressPKviiiPh+0xfe8>
  833db0:	e59da048 	ldr	sl, [sp, #72]
  833db4:	e2802001 	add	r2, r0, #1	; 0x1
  833db8:	e59db14c 	ldr	fp, [sp, #332]
  833dbc:	e2400001 	sub	r0, r0, #1	; 0x1
  833dc0:	e51f3ab4 	ldr	r3, [pc, #-2740]	; 833314 <_Z15PVRTCDecompressPKviiiPh+0x1410>
  833dc4:	e08ac00b 	add	ip, sl, fp
  833dc8:	e08f3003 	add	r3, pc, r3
  833dcc:	e79c5102 	ldr	r5, [ip, r2, lsl #2]
  833dd0:	e3a02000 	mov	r2, #0	; 0x0
  833dd4:	e79c0100 	ldr	r0, [ip, r0, lsl #2]
  833dd8:	e793c105 	ldr	ip, [r3, r5, lsl #2]
  833ddc:	eaffffd2 	b	833d2c <_Z15PVRTCDecompressPKviiiPh+0x1e28>
