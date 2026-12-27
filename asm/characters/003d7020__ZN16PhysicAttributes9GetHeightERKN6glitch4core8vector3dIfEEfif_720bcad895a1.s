/* _ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif
 * PhysicAttributes::GetHeight(glitch::core::vector3d<float> const&, float, int, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 19265
 * Address: 0x003d7020  Size: 0x33c
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 19265
 * Status: analysis listing
 */

003d7020 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif>:
  3d7020:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3d7024:	ed2d8b02 	vstmdb	sp!, {d8}
  3d7028:	e3a06f9a 	mov	r6, #616	; 0x268
  3d702c:	e1a04000 	mov	r4, r0
  3d7030:	e1a07002 	mov	r7, r2
  3d7034:	e0060396 	mul	r6, r6, r3
  3d7038:	e5942094 	ldr	r2, [r4, #148]
  3d703c:	e59f3310 	ldr	r3, [pc, #784]	; 3d7354 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x334>
  3d7040:	e24dd01c 	sub	sp, sp, #28	; 0x1c
  3d7044:	e3a00000 	mov	r0, #0	; 0x0
  3d7048:	eddd8a12 	flds	s17, [sp, #72]
  3d704c:	e79f3003 	ldr	r3, [pc, r3]
  3d7050:	e0822006 	add	r2, r2, r6
  3d7054:	e28dc018 	add	ip, sp, #24	; 0x18
  3d7058:	e3a0e000 	mov	lr, #0	; 0x0
  3d705c:	e5c20034 	strb	r0, [r2, #52]
  3d7060:	e1a05001 	mov	r5, r1
  3d7064:	e1d320b0 	ldrh	r2, [r3]
  3d7068:	e2822001 	add	r2, r2, #1	; 0x1
  3d706c:	e6ff2072 	uxth	r2, r2
  3d7070:	e1c320b0 	strh	r2, [r3]
  3d7074:	e3520b01 	cmp	r2, #1024	; 0x400
  3d7078:	a1c300b0 	strhge	r0, [r3]
  3d707c:	e5942094 	ldr	r2, [r4, #148]
  3d7080:	e1a03007 	mov	r3, r7
  3d7084:	e1a00004 	mov	r0, r4
  3d7088:	e52ce004 	str	lr, [ip, #-4]!
  3d708c:	e0822006 	add	r2, r2, r6
  3d7090:	e58dc000 	str	ip, [sp]
  3d7094:	eb0005c7 	bl	3d87b8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfofRi>
  3d7098:	e5943004 	ldr	r3, [r4, #4]
  3d709c:	e3530000 	cmp	r3, #0	; 0x0
  3d70a0:	ee080a10 	fmsr	s16, r0
  3d70a4:	0a000049 	beq	3d71d0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1b0>
  3d70a8:	e59380a4 	ldr	r8, [r3, #164]
  3d70ac:	e3580000 	cmp	r8, #0	; 0x0
  3d70b0:	0a000046 	beq	3d71d0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1b0>
  3d70b4:	eef58a40 	fcmpzs	s17
  3d70b8:	eef1fa10 	fmstat
  3d70bc:	1a00000c 	bne	3d70f4 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0xd4>
  3d70c0:	e3580000 	cmp	r8, #0	; 0x0
  3d70c4:	0a00003f 	beq	3d71c8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1a8>
  3d70c8:	e5983000 	ldr	r3, [r8]
  3d70cc:	e3530000 	cmp	r3, #0	; 0x0
  3d70d0:	0a00003c 	beq	3d71c8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1a8>
  3d70d4:	e593204c 	ldr	r2, [r3, #76]
  3d70d8:	e5d22020 	ldrb	r2, [r2, #32]
  3d70dc:	e3520000 	cmp	r2, #0	; 0x0
  3d70e0:	0a000038 	beq	3d71c8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1a8>
  3d70e4:	e5d335c9 	ldrb	r3, [r3, #1481]
  3d70e8:	e3530000 	cmp	r3, #0	; 0x0
  3d70ec:	0a000035 	beq	3d71c8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1a8>
  3d70f0:	eddf8a93 	flds	s17, [pc, #588]
  3d70f4:	eddf7a93 	flds	s15, [pc, #588]
  3d70f8:	eeb48a67 	fcmps	s16, s15
  3d70fc:	eef1fa10 	fmstat
  3d7100:	0a000023 	beq	3d7194 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x174>
  3d7104:	e5943094 	ldr	r3, [r4, #148]
  3d7108:	e0833006 	add	r3, r3, r6
  3d710c:	edd37a13 	flds	s15, [r3, #76]
  3d7110:	ee788aa7 	fadds	s17, s17, s15
  3d7114:	eeb48ae8 	fcmpes	s16, s17
  3d7118:	eef1fa10 	fmstat
  3d711c:	4a000032 	bmi	3d71ec <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1cc>
  3d7120:	e3580000 	cmp	r8, #0	; 0x0
  3d7124:	0a00001c 	beq	3d719c <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x17c>
  3d7128:	e5982000 	ldr	r2, [r8]
  3d712c:	e3520000 	cmp	r2, #0	; 0x0
  3d7130:	0a000019 	beq	3d719c <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x17c>
  3d7134:	e5920050 	ldr	r0, [r2, #80]
  3d7138:	eb080e25 	bl	5da9d4 <_ZN17GameObjectManager10isAirplaneEi>
  3d713c:	e3500000 	cmp	r0, #0	; 0x0
  3d7140:	1a000027 	bne	3d71e4 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1c4>
  3d7144:	e5983000 	ldr	r3, [r8]
  3d7148:	e59f1208 	ldr	r1, [pc, #520]	; 3d7358 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x338>
  3d714c:	e5932050 	ldr	r2, [r3, #80]
  3d7150:	e79f1001 	ldr	r1, [pc, r1]
  3d7154:	e5911010 	ldr	r1, [r1, #16]
  3d7158:	e1a00302 	lsl	r0, r2, #6
  3d715c:	e0402182 	sub	r2, r0, r2, lsl #3
  3d7160:	e0812002 	add	r2, r1, r2
  3d7164:	e5922010 	ldr	r2, [r2, #16]
  3d7168:	e3520007 	cmp	r2, #7	; 0x7
  3d716c:	0a00001c 	beq	3d71e4 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1c4>
  3d7170:	e593204c 	ldr	r2, [r3, #76]
  3d7174:	e3a0a002 	mov	sl, #2	; 0x2
  3d7178:	e3a0b000 	mov	fp, #0	; 0x0
  3d717c:	e1c201d8 	ldrd	r0, [r2, #24]
  3d7180:	e1cd00f8 	strd	r0, [sp, #8]
  3d7184:	e000000a 	and	r0, r0, sl
  3d7188:	e001100b 	and	r1, r1, fp
  3d718c:	e1902001 	orrs	r2, r0, r1
  3d7190:	1a000010 	bne	3d71d8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x1b8>
  3d7194:	e5943094 	ldr	r3, [r4, #148]
  3d7198:	e0833006 	add	r3, r3, r6
  3d719c:	edd57a00 	flds	s15, [r5]
  3d71a0:	edc37a11 	fsts	s15, [r3, #68]
  3d71a4:	edd57a01 	flds	s15, [r5, #4]
  3d71a8:	edc37a12 	fsts	s15, [r3, #72]
  3d71ac:	edd57a02 	flds	s15, [r5, #8]
  3d71b0:	edc37a13 	fsts	s15, [r3, #76]
  3d71b4:	ed958a02 	flds	s16, [r5, #8]
  3d71b8:	ee180a10 	fmrs	r0, s16
  3d71bc:	e28dd01c 	add	sp, sp, #28	; 0x1c
  3d71c0:	ecbd8b02 	vldmia	sp!, {d8}
  3d71c4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3d71c8:	eddf8a5f 	flds	s17, [pc, #380]
  3d71cc:	eaffffc8 	b	3d70f4 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0xd4>
  3d71d0:	e3a08000 	mov	r8, #0	; 0x0
  3d71d4:	eaffffb6 	b	3d70b4 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x94>
  3d71d8:	e5d33669 	ldrb	r3, [r3, #1641]
  3d71dc:	e3530000 	cmp	r3, #0	; 0x0
  3d71e0:	0affffeb 	beq	3d7194 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x174>
  3d71e4:	e5943094 	ldr	r3, [r4, #148]
  3d71e8:	e0833006 	add	r3, r3, r6
  3d71ec:	edd57a00 	flds	s15, [r5]
  3d71f0:	edc37a0e 	fsts	s15, [r3, #56]
  3d71f4:	edd57a01 	flds	s15, [r5, #4]
  3d71f8:	edc37a0f 	fsts	s15, [r3, #60]
  3d71fc:	edd57a02 	flds	s15, [r5, #8]
  3d7200:	edc37a10 	fsts	s15, [r3, #64]
  3d7204:	eef27a04 	fconsts	s15, #36
  3d7208:	ed957a02 	flds	s14, [r5, #8]
  3d720c:	ee777a67 	fsubs	s15, s14, s15
  3d7210:	eeb48ae7 	fcmpes	s16, s15
  3d7214:	eef1fa10 	fmstat
  3d7218:	da000046 	ble	3d7338 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x318>
  3d721c:	ee077a90 	fmsr	s15, r7
  3d7220:	eef36a04 	fconsts	s13, #52
  3d7224:	e5943094 	ldr	r3, [r4, #148]
  3d7228:	e0833006 	add	r3, r3, r6
  3d722c:	ee377a87 	fadds	s14, s15, s14
  3d7230:	edd37a95 	flds	s15, [r3, #596]
  3d7234:	ee377a26 	fadds	s14, s14, s13
  3d7238:	eeb47ae7 	fcmpes	s14, s15
  3d723c:	eef1fa10 	fmstat
  3d7240:	c3a02001 	movgt	r2, #1	; 0x1
  3d7244:	c5c4202c 	strbgt	r2, [r4, #44]
  3d7248:	e3580000 	cmp	r8, #0	; 0x0
  3d724c:	eddf7a3f 	flds	s15, [pc, #252]
  3d7250:	edc37a99 	fsts	s15, [r3, #612]
  3d7254:	0a000021 	beq	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d7258:	e5981000 	ldr	r1, [r8]
  3d725c:	e3510000 	cmp	r1, #0	; 0x0
  3d7260:	0a00001e 	beq	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d7264:	e591304c 	ldr	r3, [r1, #76]
  3d7268:	e3a08002 	mov	r8, #2	; 0x2
  3d726c:	e3a09000 	mov	r9, #0	; 0x0
  3d7270:	e1c3a1d8 	ldrd	sl, [r3, #24]
  3d7274:	e00a2008 	and	r2, sl, r8
  3d7278:	e00b3009 	and	r3, fp, r9
  3d727c:	e1920003 	orrs	r0, r2, r3
  3d7280:	0a000016 	beq	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d7284:	e591376c 	ldr	r3, [r1, #1900]
  3d7288:	e3530000 	cmp	r3, #0	; 0x0
  3d728c:	0a000013 	beq	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d7290:	e5913884 	ldr	r3, [r1, #2180]
  3d7294:	e3530000 	cmp	r3, #0	; 0x0
  3d7298:	0a000007 	beq	3d72bc <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x29c>
  3d729c:	e30038b8 	movw	r3, #2232	; 0x8b8
  3d72a0:	e3a08c01 	mov	r8, #256	; 0x100
  3d72a4:	e3a09000 	mov	r9, #0	; 0x0
  3d72a8:	e181a0d3 	ldrd	sl, [r1, r3]
  3d72ac:	e00a2008 	and	r2, sl, r8
  3d72b0:	e00b3009 	and	r3, fp, r9
  3d72b4:	e3520c01 	cmp	r2, #256	; 0x100
  3d72b8:	0a00001b 	beq	3d732c <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x30c>
  3d72bc:	e5d13aaf 	ldrb	r3, [r1, #2735]
  3d72c0:	e3530000 	cmp	r3, #0	; 0x0
  3d72c4:	0a000005 	beq	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d72c8:	e5d13624 	ldrb	r3, [r1, #1572]
  3d72cc:	e3530000 	cmp	r3, #0	; 0x0
  3d72d0:	1a000002 	bne	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d72d4:	e5940094 	ldr	r0, [r4, #148]
  3d72d8:	e0800006 	add	r0, r0, r6
  3d72dc:	ebffe280 	bl	3cfce4 <_ZN10PhysicInfo17FindHeightWithCarEP9Character>
  3d72e0:	e5943094 	ldr	r3, [r4, #148]
  3d72e4:	e0833006 	add	r3, r3, r6
  3d72e8:	edd37a99 	flds	s15, [r3, #612]
  3d72ec:	eeb48ae7 	fcmpes	s16, s15
  3d72f0:	eef1fa10 	fmstat
  3d72f4:	deb08a67 	fcpysle	s16, s15
  3d72f8:	ed838a10 	fsts	s16, [r3, #64]
  3d72fc:	e5943094 	ldr	r3, [r4, #148]
  3d7300:	edd57a00 	flds	s15, [r5]
  3d7304:	e0833006 	add	r3, r3, r6
  3d7308:	edc37a11 	fsts	s15, [r3, #68]
  3d730c:	edd57a01 	flds	s15, [r5, #4]
  3d7310:	edc37a12 	fsts	s15, [r3, #72]
  3d7314:	edd57a02 	flds	s15, [r5, #8]
  3d7318:	edc37a13 	fsts	s15, [r3, #76]
  3d731c:	e5943094 	ldr	r3, [r4, #148]
  3d7320:	e0836006 	add	r6, r3, r6
  3d7324:	ed868a13 	fsts	s16, [r6, #76]
  3d7328:	eaffffa2 	b	3d71b8 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x198>
  3d732c:	e3530000 	cmp	r3, #0	; 0x0
  3d7330:	1affffe1 	bne	3d72bc <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x29c>
  3d7334:	eaffffe9 	b	3d72e0 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x2c0>
  3d7338:	e5943094 	ldr	r3, [r4, #148]
  3d733c:	e0833006 	add	r3, r3, r6
  3d7340:	eaffffc0 	b	3d7248 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfif+0x228>
  3d7344:	461c4000 	.word	0x461c4000
  3d7348:	497423f0 	.word	0x497423f0
  3d734c:	447a0000 	.word	0x447a0000
  3d7350:	c97423f0 	.word	0xc97423f0
  3d7354:	00ab1c44 	.word	0x00ab1c44
  3d7358:	00ab1954 	.word	0x00ab1954
