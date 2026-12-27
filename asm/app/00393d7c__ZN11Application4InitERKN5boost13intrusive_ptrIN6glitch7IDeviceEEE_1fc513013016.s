/* _ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE
 * Application::Init(boost::intrusive_ptr<glitch::IDevice> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34754
 * Address: 0x00393d7c  Size: 0x1554
 * Instruction mode: ARM
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application; source candidate from embedded path
 * Source file candidate: Application.cpp
 * Section: .text
 * Alias symbol indices: 34754
 * Status: analysis listing
 */

00393d7c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE>:
  393d7c:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  393d80:	e59f5fec 	ldr	r5, [pc, #4076]	; 394d74 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xff8>
  393d84:	e59f2fec 	ldr	r2, [pc, #4076]	; 394d78 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xffc>
  393d88:	e24dde89 	sub	sp, sp, #2192	; 0x890
  393d8c:	e08f5005 	add	r5, pc, r5
  393d90:	e24dd004 	sub	sp, sp, #4	; 0x4
  393d94:	e1a04000 	mov	r4, r0
  393d98:	e7953002 	ldr	r3, [r5, r2]
  393d9c:	e58d1024 	str	r1, [sp, #36]
  393da0:	e58d2038 	str	r2, [sp, #56]
  393da4:	e5933000 	ldr	r3, [r3]
  393da8:	e58d388c 	str	r3, [sp, #2188]
  393dac:	eb06cff5 	bl	547d88 <_Z24AndroidIsPowerAConnectedv>
  393db0:	e1a01000 	mov	r1, r0
  393db4:	e1a00004 	mov	r0, r4
  393db8:	ebfff6d8 	bl	391920 <_ZN11Application18setPowerAConnectedEi>
  393dbc:	e59d3024 	ldr	r3, [sp, #36]
  393dc0:	e5936000 	ldr	r6, [r3]
  393dc4:	e3560000 	cmp	r6, #0	; 0x0
  393dc8:	0a000002 	beq	393dd8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5c>
  393dcc:	e2860004 	add	r0, r6, #4	; 0x4
  393dd0:	e3a01001 	mov	r1, #1	; 0x1
  393dd4:	ebffcb99 	bl	386c40 <__aeabi_uwrite8+0x610>
  393dd8:	e3077abc 	movw	r7, #31420	; 0x7abc
  393ddc:	e3407001 	movt	r7, #1	; 0x1
  393de0:	e7940007 	ldr	r0, [r4, r7]
  393de4:	e7846007 	str	r6, [r4, r7]
  393de8:	e3500000 	cmp	r0, #0	; 0x0
  393dec:	01a00006 	moveq	r0, r6
  393df0:	0a000001 	beq	393dfc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x80>
  393df4:	ebffd5f8 	bl	3895dc <_ZN6glitch21intrusive_ptr_releaseEPKNS_17IReferenceCountedE>
  393df8:	e7940007 	ldr	r0, [r4, r7]
  393dfc:	e3500000 	cmp	r0, #0	; 0x0
  393e00:	0a0004f8 	beq	3951e8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x146c>
  393e04:	e28d6e15 	add	r6, sp, #336	; 0x150
  393e08:	eb12252d 	bl	81d2c4 <_ZN6glitch7IDevice3runEv>
  393e0c:	e2466008 	sub	r6, r6, #8	; 0x8
  393e10:	e59d1024 	ldr	r1, [sp, #36]
  393e14:	e1a00004 	mov	r0, r4
  393e18:	e3a07000 	mov	r7, #0	; 0x0
  393e1c:	ebfffcfe 	bl	39321c <_ZN11Application12SetupFoldersERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE>
  393e20:	e1a00006 	mov	r0, r6
  393e24:	e5cd7188 	strb	r7, [sp, #392]
  393e28:	eb0183d8 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  393e2c:	e59f1f48 	ldr	r1, [pc, #3912]	; 394d7c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1000>
  393e30:	e1a00004 	mov	r0, r4
  393e34:	e08f1001 	add	r1, pc, r1
  393e38:	ebfffa2f 	bl	3926fc <_ZN11Application11LoadProfileEPKc>
  393e3c:	e1500007 	cmp	r0, r7
  393e40:	0a00002c 	beq	393ef8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x17c>
  393e44:	e3071abc 	movw	r1, #31420	; 0x7abc
  393e48:	e59f3f30 	ldr	r3, [pc, #3888]	; 394d80 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1004>
  393e4c:	e3401001 	movt	r1, #1	; 0x1
  393e50:	e5cd7188 	strb	r7, [sp, #392]
  393e54:	e1a02007 	mov	r2, r7
  393e58:	e7953003 	ldr	r3, [r5, r3]
  393e5c:	edd37a0c 	flds	s15, [r3, #48]
  393e60:	edcd7a5e 	fsts	s15, [sp, #376]
  393e64:	edd37a00 	flds	s15, [r3]
  393e68:	edcd7a52 	fsts	s15, [sp, #328]
  393e6c:	edd37a01 	flds	s15, [r3, #4]
  393e70:	edcd7a53 	fsts	s15, [sp, #332]
  393e74:	edd37a02 	flds	s15, [r3, #8]
  393e78:	edcd7a54 	fsts	s15, [sp, #336]
  393e7c:	edd37a03 	flds	s15, [r3, #12]
  393e80:	edcd7a55 	fsts	s15, [sp, #340]
  393e84:	edd37a05 	flds	s15, [r3, #20]
  393e88:	edcd7a57 	fsts	s15, [sp, #348]
  393e8c:	edd37a06 	flds	s15, [r3, #24]
  393e90:	edcd7a58 	fsts	s15, [sp, #352]
  393e94:	edd37a07 	flds	s15, [r3, #28]
  393e98:	edcd7a59 	fsts	s15, [sp, #356]
  393e9c:	edd37a04 	flds	s15, [r3, #16]
  393ea0:	edcd7a56 	fsts	s15, [sp, #344]
  393ea4:	edd37a09 	flds	s15, [r3, #36]
  393ea8:	edcd7a5b 	fsts	s15, [sp, #364]
  393eac:	edd37a0a 	flds	s15, [r3, #40]
  393eb0:	edcd7a5c 	fsts	s15, [sp, #368]
  393eb4:	edd37a0b 	flds	s15, [r3, #44]
  393eb8:	edcd7a5d 	fsts	s15, [sp, #372]
  393ebc:	edd37a08 	flds	s15, [r3, #32]
  393ec0:	edcd7a5a 	fsts	s15, [sp, #360]
  393ec4:	edd37a0d 	flds	s15, [r3, #52]
  393ec8:	edcd7a5f 	fsts	s15, [sp, #380]
  393ecc:	edd37a0e 	flds	s15, [r3, #56]
  393ed0:	edcd7a60 	fsts	s15, [sp, #384]
  393ed4:	edd37a0f 	flds	s15, [r3, #60]
  393ed8:	edcd7a61 	fsts	s15, [sp, #388]
  393edc:	e7941001 	ldr	r1, [r4, r1]
  393ee0:	e1a03006 	mov	r3, r6
  393ee4:	e5910008 	ldr	r0, [r1, #8]
  393ee8:	e3a01f49 	mov	r1, #292	; 0x124
  393eec:	e19010b1 	ldrh	r1, [r0, r1]
  393ef0:	e59000d0 	ldr	r0, [r0, #208]
  393ef4:	eb0a9147 	bl	638418 <_ZN6glitch5video6detail19IMaterialParametersINS0_31CGlobalMaterialParameterManagerENS1_30globalmaterialparametermanager10SEmptyBaseEE12setParameterEtjRKNS_4core8CMatrix4IfEE>
  393ef8:	ebfff5b2 	bl	3915c8 <_Z14GetVideoDriverv>
  393efc:	e3a01002 	mov	r1, #2	; 0x2
  393f00:	e28d7e41 	add	r7, sp, #1040	; 0x410
  393f04:	e28dae86 	add	sl, sp, #2144	; 0x860
  393f08:	e28aa00c 	add	sl, sl, #12	; 0xc
  393f0c:	e1a06000 	mov	r6, r0
  393f10:	eb0f9023 	bl	777fa4 <_ZN6glitch5video12IVideoDriver14disableFeatureENS0_22E_VIDEO_DRIVER_FEATUREE>
  393f14:	e3a01001 	mov	r1, #1	; 0x1
  393f18:	e28dce42 	add	ip, sp, #1056	; 0x420
  393f1c:	e5963000 	ldr	r3, [r6]
  393f20:	e1a00006 	mov	r0, r6
  393f24:	e1a02001 	mov	r2, r1
  393f28:	e58dc014 	str	ip, [sp, #20]
  393f2c:	e1a0e00f 	mov	lr, pc
  393f30:	e593f084 	ldr	pc, [r3, #132]
  393f34:	e59d2014 	ldr	r2, [sp, #20]
  393f38:	e1a00004 	mov	r0, r4
  393f3c:	e28d6e19 	add	r6, sp, #400	; 0x190
  393f40:	e242100c 	sub	r1, r2, #12	; 0xc
  393f44:	e1a02007 	mov	r2, r7
  393f48:	eb0013c6 	bl	398e68 <_ZNK11Application19GetScreenDimensionsERiS0_>
  393f4c:	e28d3e45 	add	r3, sp, #1104	; 0x450
  393f50:	e243c004 	sub	ip, r3, #4	; 0x4
  393f54:	e58d3040 	str	r3, [sp, #64]
  393f58:	e59f3e24 	ldr	r3, [pc, #3620]	; 394d84 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1008>
  393f5c:	e1a0000c 	mov	r0, ip
  393f60:	e59de414 	ldr	lr, [sp, #1044]
  393f64:	e3a02001 	mov	r2, #1	; 0x1
  393f68:	e58dc028 	str	ip, [sp, #40]
  393f6c:	e2468004 	sub	r8, r6, #4	; 0x4
  393f70:	e59dc410 	ldr	ip, [sp, #1040]
  393f74:	e7953003 	ldr	r3, [r5, r3]
  393f78:	e59f1e08 	ldr	r1, [pc, #3592]	; 394d88 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x100c>
  393f7c:	e15e000c 	cmp	lr, ip
  393f80:	d583e000 	strle	lr, [r3]
  393f84:	c583c000 	strgt	ip, [r3]
  393f88:	e08f1001 	add	r1, pc, r1
  393f8c:	eb0688a9 	bl	536238 <_ZN9ResStreamC1EPKci>
  393f90:	e28d0e3d 	add	r0, sp, #976	; 0x3d0
  393f94:	e59d1028 	ldr	r1, [sp, #40]
  393f98:	e3a02000 	mov	r2, #0	; 0x0
  393f9c:	e240000c 	sub	r0, r0, #12	; 0xc
  393fa0:	eb0684b1 	bl	53526c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  393fa4:	e1a0000a 	mov	r0, sl
  393fa8:	eb06cbbb 	bl	546e9c <_Z17androidGetVersionPc>
  393fac:	e59f1dd8 	ldr	r1, [pc, #3544]	; 394d8c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1010>
  393fb0:	e2472004 	sub	r2, r7, #4	; 0x4
  393fb4:	e1a00004 	mov	r0, r4
  393fb8:	e08f1001 	add	r1, pc, r1
  393fbc:	e3a03000 	mov	r3, #0	; 0x0
  393fc0:	e58d340c 	str	r3, [sp, #1036]
  393fc4:	eb002f5b 	bl	39fd38 <_ZN11Application7loadXMLEPKcRi>
  393fc8:	e1a09000 	mov	r9, r0
  393fcc:	e3a00f4a 	mov	r0, #296	; 0x128
  393fd0:	ebffe1a1 	bl	38c65c <_Znwj>
  393fd4:	e59dc40c 	ldr	ip, [sp, #1036]
  393fd8:	e3a03001 	mov	r3, #1	; 0x1
  393fdc:	e1a0100a 	mov	r1, sl
  393fe0:	e30629ee 	movw	r2, #27118	; 0x69ee
  393fe4:	e88d1200 	stm	sp, {r9, ip}
  393fe8:	eb227596 	bl	c31648 <_ZN4glot15TrackingManagerC1EPKciNS_20trackingServerConfigEPcj>
  393fec:	e1a00008 	mov	r0, r8
  393ff0:	e247a008 	sub	sl, r7, #8	; 0x8
  393ff4:	eb06cf90 	bl	547e3c <_Z18RetrieveDeviceInfov>
  393ff8:	e247900c 	sub	r9, r7, #12	; 0xc
  393ffc:	eb227307 	bl	c30c20 <_ZN4glot15TrackingManager11GetInstanceEv>
  394000:	e1a01008 	mov	r1, r8
  394004:	e1a07000 	mov	r7, r0
  394008:	e1a0000a 	mov	r0, sl
  39400c:	eb236d6a 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  394010:	e286100c 	add	r1, r6, #12	; 0xc
  394014:	e1a00009 	mov	r0, r9
  394018:	e28d2b01 	add	r2, sp, #1024	; 0x400
  39401c:	e58d2010 	str	r2, [sp, #16]
  394020:	eb236d65 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  394024:	e2861008 	add	r1, r6, #8	; 0x8
  394028:	e59d0010 	ldr	r0, [sp, #16]
  39402c:	e28d3e3f 	add	r3, sp, #1008	; 0x3f0
  394030:	e58d301c 	str	r3, [sp, #28]
  394034:	eb236d60 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  394038:	e59f3d50 	ldr	r3, [pc, #3408]	; 394d90 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1014>
  39403c:	e59dc01c 	ldr	ip, [sp, #28]
  394040:	e1a0100a 	mov	r1, sl
  394044:	e59d2010 	ldr	r2, [sp, #16]
  394048:	e7953003 	ldr	r3, [r5, r3]
  39404c:	e24cc004 	sub	ip, ip, #4	; 0x4
  394050:	e1a0000c 	mov	r0, ip
  394054:	e58dc02c 	str	ip, [sp, #44]
  394058:	e28dc050 	add	ip, sp, #80	; 0x50
  39405c:	e242200c 	sub	r2, r2, #12	; 0xc
  394060:	e5933000 	ldr	r3, [r3]
  394064:	e58dc020 	str	ip, [sp, #32]
  394068:	e58d2030 	str	r2, [sp, #48]
  39406c:	e24c2008 	sub	r2, ip, #8	; 0x8
  394070:	e58d3044 	str	r3, [sp, #68]
  394074:	e58d203c 	str	r2, [sp, #60]
  394078:	eb236d4f 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  39407c:	e1a01009 	mov	r1, r9
  394080:	e59d001c 	ldr	r0, [sp, #28]
  394084:	eb236d4c 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  394088:	e59d1010 	ldr	r1, [sp, #16]
  39408c:	e59d0030 	ldr	r0, [sp, #48]
  394090:	eb236d49 	bl	c6f5bc <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37480>
  394094:	e59d003c 	ldr	r0, [sp, #60]
  394098:	e30b3d33 	movw	r3, #48435	; 0xbd33
  39409c:	e58d33e8 	str	r3, [sp, #1000]
  3940a0:	eb0218dd 	bl	41a41c <_ZSt22__uninitialized_move_aIPN6glitch5scene15SLodSegmentInfoES3_NS0_4core10SAllocatorIS2_LNS0_6memory13E_MEMORY_HINTE0EEEET0_T_SA_S9_RT1_+0x1c04>
  3940a4:	e597305c 	ldr	r3, [r7, #92]
  3940a8:	e287c058 	add	ip, r7, #88	; 0x58
  3940ac:	e3530000 	cmp	r3, #0	; 0x0
  3940b0:	e1a0000c 	mov	r0, ip
  3940b4:	0a000007 	beq	3940d8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x35c>
  3940b8:	e59d13e8 	ldr	r1, [sp, #1000]
  3940bc:	e5932010 	ldr	r2, [r3, #16]
  3940c0:	e1520001 	cmp	r2, r1
  3940c4:	a1a00003 	movge	r0, r3
  3940c8:	b593300c 	ldrlt	r3, [r3, #12]
  3940cc:	a5933008 	ldrge	r3, [r3, #8]
  3940d0:	e3530000 	cmp	r3, #0	; 0x0
  3940d4:	1afffff8 	bne	3940bc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x340>
  3940d8:	e15c0000 	cmp	ip, r0
  3940dc:	0a000003 	beq	3940f0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x374>
  3940e0:	e5903010 	ldr	r3, [r0, #16]
  3940e4:	e59d23e8 	ldr	r2, [sp, #1000]
  3940e8:	e1520003 	cmp	r2, r3
  3940ec:	aa000000 	bge	3940f4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x378>
  3940f0:	e1a0000c 	mov	r0, ip
  3940f4:	e15c0000 	cmp	ip, r0
  3940f8:	0a000435 	beq	3951d4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1458>
  3940fc:	e59d301c 	ldr	r3, [sp, #28]
  394100:	e2870054 	add	r0, r7, #84	; 0x54
  394104:	e28dbd0e 	add	fp, sp, #896	; 0x380
  394108:	e28d9e37 	add	r9, sp, #880	; 0x370
  39410c:	e2431008 	sub	r1, r3, #8	; 0x8
  394110:	e28dae36 	add	sl, sp, #864	; 0x360
  394114:	eb01c493 	bl	405368 <_ZNSt3mapIiPN4slim7XmlNodeESt4lessIiESaISt4pairIKiS2_EEEixERS6_>
  394118:	e28dce3b 	add	ip, sp, #944	; 0x3b0
  39411c:	e28d2e35 	add	r2, sp, #848	; 0x350
  394120:	e58dc00c 	str	ip, [sp, #12]
  394124:	e58d2018 	str	r2, [sp, #24]
  394128:	e3a01007 	mov	r1, #7	; 0x7
  39412c:	e28d6e3a 	add	r6, sp, #928	; 0x3a0
  394130:	e5900000 	ldr	r0, [r0]
  394134:	e58d0034 	str	r0, [sp, #52]
  394138:	e1a0000c 	mov	r0, ip
  39413c:	eb1c26bf 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  394140:	e59f1c4c 	ldr	r1, [pc, #3148]	; 394d94 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1018>
  394144:	e59d000c 	ldr	r0, [sp, #12]
  394148:	e08f1001 	add	r1, pc, r1
  39414c:	e59d8034 	ldr	r8, [sp, #52]
  394150:	eb1c2f57 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394154:	e59d13e8 	ldr	r1, [sp, #1000]
  394158:	e1a03000 	mov	r3, r0
  39415c:	e1a0000b 	mov	r0, fp
  394160:	e58d3008 	str	r3, [sp, #8]
  394164:	eb1c26e9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394168:	e59d3008 	ldr	r3, [sp, #8]
  39416c:	e1a0100b 	mov	r1, fp
  394170:	e1a00003 	mov	r0, r3
  394174:	eb1c2ae3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394178:	e1a0000b 	mov	r0, fp
  39417c:	eb1c2a30 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394180:	e59f1c10 	ldr	r1, [pc, #3088]	; 394d98 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x101c>
  394184:	e59d000c 	ldr	r0, [sp, #12]
  394188:	e08f1001 	add	r1, pc, r1
  39418c:	eb1c2f48 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394190:	e59f1c04 	ldr	r1, [pc, #3076]	; 394d9c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1020>
  394194:	e08f1001 	add	r1, pc, r1
  394198:	e1a0b000 	mov	fp, r0
  39419c:	e1a00009 	mov	r0, r9
  3941a0:	eb1c272e 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3941a4:	e1a01009 	mov	r1, r9
  3941a8:	e1a0000b 	mov	r0, fp
  3941ac:	eb1c2ad5 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3941b0:	e1a00009 	mov	r0, r9
  3941b4:	eb1c2a22 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3941b8:	e59f1be0 	ldr	r1, [pc, #3040]	; 394da0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1024>
  3941bc:	e59d000c 	ldr	r0, [sp, #12]
  3941c0:	e08f1001 	add	r1, pc, r1
  3941c4:	eb1c2f3a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3941c8:	e59f1bd4 	ldr	r1, [pc, #3028]	; 394da4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1028>
  3941cc:	e08f1001 	add	r1, pc, r1
  3941d0:	e1a09000 	mov	r9, r0
  3941d4:	e1a0000a 	mov	r0, sl
  3941d8:	eb1c2720 	bl	a9de60 <_ZN4Json5ValueC1EPKc>
  3941dc:	e1a0100a 	mov	r1, sl
  3941e0:	e1a00009 	mov	r0, r9
  3941e4:	eb1c2ac7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3941e8:	e1a0000a 	mov	r0, sl
  3941ec:	eb1c2a14 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3941f0:	e3a01007 	mov	r1, #7	; 0x7
  3941f4:	e1a00006 	mov	r0, r6
  3941f8:	eb1c2690 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  3941fc:	e59f1ba4 	ldr	r1, [pc, #2980]	; 394da8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x102c>
  394200:	e1a00006 	mov	r0, r6
  394204:	e08f1001 	add	r1, pc, r1
  394208:	eb1c2f29 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39420c:	e2871098 	add	r1, r7, #152	; 0x98
  394210:	e1a0a000 	mov	sl, r0
  394214:	e59d0018 	ldr	r0, [sp, #24]
  394218:	eb1c27ea 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  39421c:	e1a0000a 	mov	r0, sl
  394220:	e59d1018 	ldr	r1, [sp, #24]
  394224:	eb1c2ab7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394228:	e59d0018 	ldr	r0, [sp, #24]
  39422c:	eb1c2a04 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394230:	e5b8a01c 	ldr	sl, [r8, #28]!
  394234:	e15a0008 	cmp	sl, r8
  394238:	0a000025 	beq	3942d4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x558>
  39423c:	e59a3008 	ldr	r3, [sl, #8]
  394240:	e3530000 	cmp	r3, #0	; 0x0
  394244:	0a00000c 	beq	39427c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x500>
  394248:	e5931004 	ldr	r1, [r3, #4]
  39424c:	e1a00006 	mov	r0, r6
  394250:	eb1c2f17 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394254:	e28d9d0d 	add	r9, sp, #832	; 0x340
  394258:	e59d102c 	ldr	r1, [sp, #44]
  39425c:	e1a0b000 	mov	fp, r0
  394260:	e1a00009 	mov	r0, r9
  394264:	eb1c27d7 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  394268:	e1a0000b 	mov	r0, fp
  39426c:	e1a01009 	mov	r1, r9
  394270:	eb1c2aa4 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394274:	e1a00009 	mov	r0, r9
  394278:	eb1c29f1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39427c:	e15a0008 	cmp	sl, r8
  394280:	0a000013 	beq	3942d4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x558>
  394284:	e59aa000 	ldr	sl, [sl]
  394288:	e158000a 	cmp	r8, sl
  39428c:	01a0a008 	moveq	sl, r8
  394290:	0a00000f 	beq	3942d4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x558>
  394294:	e59a3008 	ldr	r3, [sl, #8]
  394298:	e3530000 	cmp	r3, #0	; 0x0
  39429c:	0a00000c 	beq	3942d4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x558>
  3942a0:	e5931004 	ldr	r1, [r3, #4]
  3942a4:	e1a00006 	mov	r0, r6
  3942a8:	eb1c2f01 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3942ac:	e28d9e33 	add	r9, sp, #816	; 0x330
  3942b0:	e59d101c 	ldr	r1, [sp, #28]
  3942b4:	e1a0b000 	mov	fp, r0
  3942b8:	e1a00009 	mov	r0, r9
  3942bc:	eb1c27c1 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  3942c0:	e1a0000b 	mov	r0, fp
  3942c4:	e1a01009 	mov	r1, r9
  3942c8:	eb1c2a8e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3942cc:	e1a00009 	mov	r0, r9
  3942d0:	eb1c29db 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3942d4:	e158000a 	cmp	r8, sl
  3942d8:	0a0003bb 	beq	3951cc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1450>
  3942dc:	e59aa000 	ldr	sl, [sl]
  3942e0:	e158000a 	cmp	r8, sl
  3942e4:	0a0003b8 	beq	3951cc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1450>
  3942e8:	e59a3008 	ldr	r3, [sl, #8]
  3942ec:	e3530000 	cmp	r3, #0	; 0x0
  3942f0:	0a00000c 	beq	394328 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5ac>
  3942f4:	e5931004 	ldr	r1, [r3, #4]
  3942f8:	e1a00006 	mov	r0, r6
  3942fc:	eb1c2eec 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394300:	e28d9e32 	add	r9, sp, #800	; 0x320
  394304:	e30d1cf3 	movw	r1, #56563	; 0xdcf3
  394308:	e1a0b000 	mov	fp, r0
  39430c:	e1a00009 	mov	r0, r9
  394310:	eb1c267e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394314:	e1a0000b 	mov	r0, fp
  394318:	e1a01009 	mov	r1, r9
  39431c:	eb1c2a79 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394320:	e1a00009 	mov	r0, r9
  394324:	eb1c29c6 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394328:	e158000a 	cmp	r8, sl
  39432c:	0a0003a4 	beq	3951c4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1448>
  394330:	e59aa000 	ldr	sl, [sl]
  394334:	e158000a 	cmp	r8, sl
  394338:	0a0003a1 	beq	3951c4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1448>
  39433c:	e59a3008 	ldr	r3, [sl, #8]
  394340:	e3530000 	cmp	r3, #0	; 0x0
  394344:	0a00000c 	beq	39437c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x600>
  394348:	e5931004 	ldr	r1, [r3, #4]
  39434c:	e1a00006 	mov	r0, r6
  394350:	eb1c2ed7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394354:	e28d9e31 	add	r9, sp, #784	; 0x310
  394358:	e59d1030 	ldr	r1, [sp, #48]
  39435c:	e1a0b000 	mov	fp, r0
  394360:	e1a00009 	mov	r0, r9
  394364:	eb1c2797 	bl	a9e1c8 <_ZN4Json5ValueC1ERKSs>
  394368:	e1a0000b 	mov	r0, fp
  39436c:	e1a01009 	mov	r1, r9
  394370:	eb1c2a64 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394374:	e1a00009 	mov	r0, r9
  394378:	eb1c29b1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39437c:	e158000a 	cmp	r8, sl
  394380:	0a00038d 	beq	3951bc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1440>
  394384:	e59aa000 	ldr	sl, [sl]
  394388:	e158000a 	cmp	r8, sl
  39438c:	0a00038a 	beq	3951bc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1440>
  394390:	e59a3008 	ldr	r3, [sl, #8]
  394394:	e3530000 	cmp	r3, #0	; 0x0
  394398:	0a00000c 	beq	3943d0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x654>
  39439c:	e5931004 	ldr	r1, [r3, #4]
  3943a0:	e1a00006 	mov	r0, r6
  3943a4:	eb1c2ec2 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3943a8:	e28d9c03 	add	r9, sp, #768	; 0x300
  3943ac:	e59d1044 	ldr	r1, [sp, #68]
  3943b0:	e1a0b000 	mov	fp, r0
  3943b4:	e1a00009 	mov	r0, r9
  3943b8:	eb1c2660 	bl	a9dd40 <_ZN4Json5ValueC1Ej>
  3943bc:	e1a0000b 	mov	r0, fp
  3943c0:	e1a01009 	mov	r1, r9
  3943c4:	eb1c2a4f 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3943c8:	e1a00009 	mov	r0, r9
  3943cc:	eb1c299c 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3943d0:	e158000a 	cmp	r8, sl
  3943d4:	0a000376 	beq	3951b4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1438>
  3943d8:	e59aa000 	ldr	sl, [sl]
  3943dc:	e158000a 	cmp	r8, sl
  3943e0:	0a000373 	beq	3951b4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1438>
  3943e4:	e59a3008 	ldr	r3, [sl, #8]
  3943e8:	e3530000 	cmp	r3, #0	; 0x0
  3943ec:	0a00000c 	beq	394424 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6a8>
  3943f0:	e5931004 	ldr	r1, [r3, #4]
  3943f4:	e1a00006 	mov	r0, r6
  3943f8:	eb1c2ead 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3943fc:	e28d9e2f 	add	r9, sp, #752	; 0x2f0
  394400:	e3a01000 	mov	r1, #0	; 0x0
  394404:	e1a0b000 	mov	fp, r0
  394408:	e1a00009 	mov	r0, r9
  39440c:	eb1c263f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394410:	e1a0000b 	mov	r0, fp
  394414:	e1a01009 	mov	r1, r9
  394418:	eb1c2a3a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39441c:	e1a00009 	mov	r0, r9
  394420:	eb1c2987 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394424:	e158000a 	cmp	r8, sl
  394428:	0a00035f 	beq	3951ac <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1430>
  39442c:	e59aa000 	ldr	sl, [sl]
  394430:	e158000a 	cmp	r8, sl
  394434:	0a00035c 	beq	3951ac <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1430>
  394438:	e59a3008 	ldr	r3, [sl, #8]
  39443c:	e3530000 	cmp	r3, #0	; 0x0
  394440:	0a00000c 	beq	394478 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6fc>
  394444:	e5931004 	ldr	r1, [r3, #4]
  394448:	e1a00006 	mov	r0, r6
  39444c:	eb1c2e98 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394450:	e28d9e2e 	add	r9, sp, #736	; 0x2e0
  394454:	e3a01000 	mov	r1, #0	; 0x0
  394458:	e1a0b000 	mov	fp, r0
  39445c:	e1a00009 	mov	r0, r9
  394460:	eb1c262a 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394464:	e1a0000b 	mov	r0, fp
  394468:	e1a01009 	mov	r1, r9
  39446c:	eb1c2a25 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394470:	e1a00009 	mov	r0, r9
  394474:	eb1c2972 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394478:	e158000a 	cmp	r8, sl
  39447c:	0a000348 	beq	3951a4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1428>
  394480:	e59aa000 	ldr	sl, [sl]
  394484:	e158000a 	cmp	r8, sl
  394488:	0a000345 	beq	3951a4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1428>
  39448c:	e59a3008 	ldr	r3, [sl, #8]
  394490:	e3530000 	cmp	r3, #0	; 0x0
  394494:	0a00000c 	beq	3944cc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x750>
  394498:	e5931004 	ldr	r1, [r3, #4]
  39449c:	e1a00006 	mov	r0, r6
  3944a0:	eb1c2e83 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3944a4:	e28d9e2d 	add	r9, sp, #720	; 0x2d0
  3944a8:	e3a01000 	mov	r1, #0	; 0x0
  3944ac:	e1a0b000 	mov	fp, r0
  3944b0:	e1a00009 	mov	r0, r9
  3944b4:	eb1c2615 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3944b8:	e1a0000b 	mov	r0, fp
  3944bc:	e1a01009 	mov	r1, r9
  3944c0:	eb1c2a10 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3944c4:	e1a00009 	mov	r0, r9
  3944c8:	eb1c295d 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3944cc:	e158000a 	cmp	r8, sl
  3944d0:	0a000331 	beq	39519c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1420>
  3944d4:	e59aa000 	ldr	sl, [sl]
  3944d8:	e158000a 	cmp	r8, sl
  3944dc:	0a00032e 	beq	39519c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1420>
  3944e0:	e59a3008 	ldr	r3, [sl, #8]
  3944e4:	e3530000 	cmp	r3, #0	; 0x0
  3944e8:	0a00000c 	beq	394520 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7a4>
  3944ec:	e5931004 	ldr	r1, [r3, #4]
  3944f0:	e1a00006 	mov	r0, r6
  3944f4:	eb1c2e6e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3944f8:	e28d9d0b 	add	r9, sp, #704	; 0x2c0
  3944fc:	e3a01000 	mov	r1, #0	; 0x0
  394500:	e1a0b000 	mov	fp, r0
  394504:	e1a00009 	mov	r0, r9
  394508:	eb1c2600 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39450c:	e1a0000b 	mov	r0, fp
  394510:	e1a01009 	mov	r1, r9
  394514:	eb1c29fb 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394518:	e1a00009 	mov	r0, r9
  39451c:	eb1c2948 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394520:	e158000a 	cmp	r8, sl
  394524:	0a00031a 	beq	395194 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1418>
  394528:	e59aa000 	ldr	sl, [sl]
  39452c:	e158000a 	cmp	r8, sl
  394530:	0a000317 	beq	395194 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1418>
  394534:	e59a3008 	ldr	r3, [sl, #8]
  394538:	e3530000 	cmp	r3, #0	; 0x0
  39453c:	0a00000c 	beq	394574 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7f8>
  394540:	e5931004 	ldr	r1, [r3, #4]
  394544:	e1a00006 	mov	r0, r6
  394548:	eb1c2e59 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39454c:	e28d9e2b 	add	r9, sp, #688	; 0x2b0
  394550:	e3a01000 	mov	r1, #0	; 0x0
  394554:	e1a0b000 	mov	fp, r0
  394558:	e1a00009 	mov	r0, r9
  39455c:	eb1c25eb 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394560:	e1a0000b 	mov	r0, fp
  394564:	e1a01009 	mov	r1, r9
  394568:	eb1c29e6 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39456c:	e1a00009 	mov	r0, r9
  394570:	eb1c2933 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394574:	e158000a 	cmp	r8, sl
  394578:	0a000303 	beq	39518c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1410>
  39457c:	e59aa000 	ldr	sl, [sl]
  394580:	e158000a 	cmp	r8, sl
  394584:	0a000300 	beq	39518c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1410>
  394588:	e59a3008 	ldr	r3, [sl, #8]
  39458c:	e3530000 	cmp	r3, #0	; 0x0
  394590:	0a00000c 	beq	3945c8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x84c>
  394594:	e5931004 	ldr	r1, [r3, #4]
  394598:	e1a00006 	mov	r0, r6
  39459c:	eb1c2e44 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3945a0:	e28d9e2a 	add	r9, sp, #672	; 0x2a0
  3945a4:	e3a01000 	mov	r1, #0	; 0x0
  3945a8:	e1a0b000 	mov	fp, r0
  3945ac:	e1a00009 	mov	r0, r9
  3945b0:	eb1c25d6 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3945b4:	e1a0000b 	mov	r0, fp
  3945b8:	e1a01009 	mov	r1, r9
  3945bc:	eb1c29d1 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3945c0:	e1a00009 	mov	r0, r9
  3945c4:	eb1c291e 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3945c8:	e158000a 	cmp	r8, sl
  3945cc:	0a0002ec 	beq	395184 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1408>
  3945d0:	e59aa000 	ldr	sl, [sl]
  3945d4:	e158000a 	cmp	r8, sl
  3945d8:	0a0002e9 	beq	395184 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1408>
  3945dc:	e59a3008 	ldr	r3, [sl, #8]
  3945e0:	e3530000 	cmp	r3, #0	; 0x0
  3945e4:	0a00000c 	beq	39461c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x8a0>
  3945e8:	e5931004 	ldr	r1, [r3, #4]
  3945ec:	e1a00006 	mov	r0, r6
  3945f0:	eb1c2e2f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3945f4:	e28d9e29 	add	r9, sp, #656	; 0x290
  3945f8:	e3a01000 	mov	r1, #0	; 0x0
  3945fc:	e1a0b000 	mov	fp, r0
  394600:	e1a00009 	mov	r0, r9
  394604:	eb1c25c1 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394608:	e1a0000b 	mov	r0, fp
  39460c:	e1a01009 	mov	r1, r9
  394610:	eb1c29bc 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394614:	e1a00009 	mov	r0, r9
  394618:	eb1c2909 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39461c:	e158000a 	cmp	r8, sl
  394620:	0a0002d5 	beq	39517c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1400>
  394624:	e59aa000 	ldr	sl, [sl]
  394628:	e158000a 	cmp	r8, sl
  39462c:	0a0002d2 	beq	39517c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1400>
  394630:	e59a3008 	ldr	r3, [sl, #8]
  394634:	e3530000 	cmp	r3, #0	; 0x0
  394638:	0a00000c 	beq	394670 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x8f4>
  39463c:	e5931004 	ldr	r1, [r3, #4]
  394640:	e1a00006 	mov	r0, r6
  394644:	eb1c2e1a 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394648:	e28d9d0a 	add	r9, sp, #640	; 0x280
  39464c:	e3a01000 	mov	r1, #0	; 0x0
  394650:	e1a0b000 	mov	fp, r0
  394654:	e1a00009 	mov	r0, r9
  394658:	eb1c25ac 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  39465c:	e1a0000b 	mov	r0, fp
  394660:	e1a01009 	mov	r1, r9
  394664:	eb1c29a7 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394668:	e1a00009 	mov	r0, r9
  39466c:	eb1c28f4 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394670:	e158000a 	cmp	r8, sl
  394674:	0a0002be 	beq	395174 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13f8>
  394678:	e59aa000 	ldr	sl, [sl]
  39467c:	e158000a 	cmp	r8, sl
  394680:	0a0002bb 	beq	395174 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13f8>
  394684:	e59a3008 	ldr	r3, [sl, #8]
  394688:	e3530000 	cmp	r3, #0	; 0x0
  39468c:	0a00000c 	beq	3946c4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x948>
  394690:	e5931004 	ldr	r1, [r3, #4]
  394694:	e1a00006 	mov	r0, r6
  394698:	eb1c2e05 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  39469c:	e28d9e27 	add	r9, sp, #624	; 0x270
  3946a0:	e3a01000 	mov	r1, #0	; 0x0
  3946a4:	e1a0b000 	mov	fp, r0
  3946a8:	e1a00009 	mov	r0, r9
  3946ac:	eb1c2597 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3946b0:	e1a0000b 	mov	r0, fp
  3946b4:	e1a01009 	mov	r1, r9
  3946b8:	eb1c2992 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3946bc:	e1a00009 	mov	r0, r9
  3946c0:	eb1c28df 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3946c4:	e158000a 	cmp	r8, sl
  3946c8:	0a0002a7 	beq	39516c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13f0>
  3946cc:	e59aa000 	ldr	sl, [sl]
  3946d0:	e158000a 	cmp	r8, sl
  3946d4:	0a0002a4 	beq	39516c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13f0>
  3946d8:	e59a3008 	ldr	r3, [sl, #8]
  3946dc:	e3530000 	cmp	r3, #0	; 0x0
  3946e0:	0a00000c 	beq	394718 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x99c>
  3946e4:	e5931004 	ldr	r1, [r3, #4]
  3946e8:	e1a00006 	mov	r0, r6
  3946ec:	eb1c2df0 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3946f0:	e28d9e26 	add	r9, sp, #608	; 0x260
  3946f4:	e3a01000 	mov	r1, #0	; 0x0
  3946f8:	e1a0b000 	mov	fp, r0
  3946fc:	e1a00009 	mov	r0, r9
  394700:	eb1c2582 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394704:	e1a0000b 	mov	r0, fp
  394708:	e1a01009 	mov	r1, r9
  39470c:	eb1c297d 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394710:	e1a00009 	mov	r0, r9
  394714:	eb1c28ca 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394718:	e158000a 	cmp	r8, sl
  39471c:	0a000290 	beq	395164 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13e8>
  394720:	e59aa000 	ldr	sl, [sl]
  394724:	e158000a 	cmp	r8, sl
  394728:	0a00028d 	beq	395164 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13e8>
  39472c:	e59a3008 	ldr	r3, [sl, #8]
  394730:	e3530000 	cmp	r3, #0	; 0x0
  394734:	0a00000c 	beq	39476c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x9f0>
  394738:	e5931004 	ldr	r1, [r3, #4]
  39473c:	e1a00006 	mov	r0, r6
  394740:	eb1c2ddb 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394744:	e28d9e25 	add	r9, sp, #592	; 0x250
  394748:	e3a01000 	mov	r1, #0	; 0x0
  39474c:	e1a0b000 	mov	fp, r0
  394750:	e1a00009 	mov	r0, r9
  394754:	eb1c256d 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394758:	e1a0000b 	mov	r0, fp
  39475c:	e1a01009 	mov	r1, r9
  394760:	eb1c2968 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394764:	e1a00009 	mov	r0, r9
  394768:	eb1c28b5 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  39476c:	e158000a 	cmp	r8, sl
  394770:	0a000279 	beq	39515c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13e0>
  394774:	e59aa000 	ldr	sl, [sl]
  394778:	e158000a 	cmp	r8, sl
  39477c:	0a000276 	beq	39515c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13e0>
  394780:	e59a3008 	ldr	r3, [sl, #8]
  394784:	e3530000 	cmp	r3, #0	; 0x0
  394788:	0a00000c 	beq	3947c0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa44>
  39478c:	e5931004 	ldr	r1, [r3, #4]
  394790:	e1a00006 	mov	r0, r6
  394794:	eb1c2dc6 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394798:	e28d9d09 	add	r9, sp, #576	; 0x240
  39479c:	e3a01000 	mov	r1, #0	; 0x0
  3947a0:	e1a0b000 	mov	fp, r0
  3947a4:	e1a00009 	mov	r0, r9
  3947a8:	eb1c2558 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3947ac:	e1a0000b 	mov	r0, fp
  3947b0:	e1a01009 	mov	r1, r9
  3947b4:	eb1c2953 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3947b8:	e1a00009 	mov	r0, r9
  3947bc:	eb1c28a0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3947c0:	e158000a 	cmp	r8, sl
  3947c4:	0a000262 	beq	395154 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13d8>
  3947c8:	e59aa000 	ldr	sl, [sl]
  3947cc:	e158000a 	cmp	r8, sl
  3947d0:	0a00025f 	beq	395154 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13d8>
  3947d4:	e59a3008 	ldr	r3, [sl, #8]
  3947d8:	e3530000 	cmp	r3, #0	; 0x0
  3947dc:	0a00000c 	beq	394814 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa98>
  3947e0:	e5931004 	ldr	r1, [r3, #4]
  3947e4:	e1a00006 	mov	r0, r6
  3947e8:	eb1c2db1 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3947ec:	e28d9e23 	add	r9, sp, #560	; 0x230
  3947f0:	e3a01000 	mov	r1, #0	; 0x0
  3947f4:	e1a0b000 	mov	fp, r0
  3947f8:	e1a00009 	mov	r0, r9
  3947fc:	eb1c2543 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394800:	e1a0000b 	mov	r0, fp
  394804:	e1a01009 	mov	r1, r9
  394808:	eb1c293e 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  39480c:	e1a00009 	mov	r0, r9
  394810:	eb1c288b 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394814:	e158000a 	cmp	r8, sl
  394818:	0a00024b 	beq	39514c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13d0>
  39481c:	e59aa000 	ldr	sl, [sl]
  394820:	e158000a 	cmp	r8, sl
  394824:	0a000248 	beq	39514c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x13d0>
  394828:	e59a3008 	ldr	r3, [sl, #8]
  39482c:	e3530000 	cmp	r3, #0	; 0x0
  394830:	0a00000c 	beq	394868 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xaec>
  394834:	e5931004 	ldr	r1, [r3, #4]
  394838:	e1a00006 	mov	r0, r6
  39483c:	eb1c2d9c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394840:	e28d9e22 	add	r9, sp, #544	; 0x220
  394844:	e3a01000 	mov	r1, #0	; 0x0
  394848:	e1a0b000 	mov	fp, r0
  39484c:	e1a00009 	mov	r0, r9
  394850:	eb1c252e 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394854:	e1a0000b 	mov	r0, fp
  394858:	e1a01009 	mov	r1, r9
  39485c:	eb1c2929 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394860:	e1a00009 	mov	r0, r9
  394864:	eb1c2876 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394868:	e158000a 	cmp	r8, sl
  39486c:	0a000012 	beq	3948bc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb40>
  394870:	e59a3000 	ldr	r3, [sl]
  394874:	e1580003 	cmp	r8, r3
  394878:	0a00000f 	beq	3948bc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb40>
  39487c:	e5933008 	ldr	r3, [r3, #8]
  394880:	e3530000 	cmp	r3, #0	; 0x0
  394884:	0a00000c 	beq	3948bc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xb40>
  394888:	e5931004 	ldr	r1, [r3, #4]
  39488c:	e1a00006 	mov	r0, r6
  394890:	eb1c2d87 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394894:	e28d8e21 	add	r8, sp, #528	; 0x210
  394898:	e3a01000 	mov	r1, #0	; 0x0
  39489c:	e1a0a000 	mov	sl, r0
  3948a0:	e1a00008 	mov	r0, r8
  3948a4:	eb1c2519 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3948a8:	e1a0000a 	mov	r0, sl
  3948ac:	e1a01008 	mov	r1, r8
  3948b0:	eb1c2914 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3948b4:	e1a00008 	mov	r0, r8
  3948b8:	eb1c2861 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3948bc:	e59f14e8 	ldr	r1, [pc, #1256]	; 394dac <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1030>
  3948c0:	e3a08000 	mov	r8, #0	; 0x0
  3948c4:	e59d000c 	ldr	r0, [sp, #12]
  3948c8:	e08f1001 	add	r1, pc, r1
  3948cc:	e59f9540 	ldr	r9, [pc, #1344]	; 394e14 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1098>
  3948d0:	eb1c2d77 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3948d4:	e1a01006 	mov	r1, r6
  3948d8:	eb1c290a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3948dc:	e59d100c 	ldr	r1, [sp, #12]
  3948e0:	e59d0020 	ldr	r0, [sp, #32]
  3948e4:	eb1c485e 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  3948e8:	e3a0000c 	mov	r0, #12	; 0xc
  3948ec:	ebffdf5a 	bl	38c65c <_Znwj>
  3948f0:	e7952009 	ldr	r2, [r5, r9]
  3948f4:	e59f14b4 	ldr	r1, [pc, #1204]	; 394db0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1034>
  3948f8:	e282200c 	add	r2, r2, #12	; 0xc
  3948fc:	e08f1001 	add	r1, pc, r1
  394900:	e1a03000 	mov	r3, r0
  394904:	e59d0034 	ldr	r0, [sp, #52]
  394908:	e5838000 	str	r8, [r3]
  39490c:	e5832008 	str	r2, [r3, #8]
  394910:	e5838004 	str	r8, [r3, #4]
  394914:	e58d33e4 	str	r3, [sp, #996]
  394918:	eb1b6884 	bl	a6eb30 <_ZNK4slim7XmlNode13findAttributeEPKc>
  39491c:	e59f1490 	ldr	r1, [pc, #1168]	; 394db4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1038>
  394920:	e08f1001 	add	r1, pc, r1
  394924:	e590a004 	ldr	sl, [r0, #4]
  394928:	e1a0000a 	mov	r0, sl
  39492c:	ebff7041 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  394930:	e1500008 	cmp	r0, r8
  394934:	0a0001d0 	beq	39507c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1300>
  394938:	e59f1478 	ldr	r1, [pc, #1144]	; 394db8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x103c>
  39493c:	e1a0000a 	mov	r0, sl
  394940:	e08f1001 	add	r1, pc, r1
  394944:	ebff703b 	bl	370a38 <_ZN3glf11GlobalsBaseD1Ev-0xb10>
  394948:	e1500008 	cmp	r0, r8
  39494c:	0a0001ca 	beq	39507c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1300>
  394950:	e59d33e4 	ldr	r3, [sp, #996]
  394954:	e5838004 	str	r8, [r3, #4]
  394958:	e59d33e4 	ldr	r3, [sp, #996]
  39495c:	e59d23e8 	ldr	r2, [sp, #1000]
  394960:	e5832000 	str	r2, [r3]
  394964:	e59d33e4 	ldr	r3, [sp, #996]
  394968:	e5933004 	ldr	r3, [r3, #4]
  39496c:	e3530002 	cmp	r3, #2	; 0x2
  394970:	128d8e3e 	addne	r8, sp, #992	; 0x3e0
  394974:	0a0001cb 	beq	3950a8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x132c>
  394978:	e5d73120 	ldrb	r3, [r7, #288]
  39497c:	e3530000 	cmp	r3, #0	; 0x0
  394980:	0a000073 	beq	394b54 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xdd8>
  394984:	e28dae39 	add	sl, sp, #912	; 0x390
  394988:	e3a01000 	mov	r1, #0	; 0x0
  39498c:	e1a0000a 	mov	r0, sl
  394990:	e28dbe1f 	add	fp, sp, #496	; 0x1f0
  394994:	eb1c24a9 	bl	a9dc40 <_ZN4Json5ValueC1ENS_9ValueTypeE>
  394998:	e59f141c 	ldr	r1, [pc, #1052]	; 394dbc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1040>
  39499c:	e1a0000a 	mov	r0, sl
  3949a0:	e28d3e1e 	add	r3, sp, #480	; 0x1e0
  3949a4:	e08f1001 	add	r1, pc, r1
  3949a8:	e28dce1d 	add	ip, sp, #464	; 0x1d0
  3949ac:	e58d3018 	str	r3, [sp, #24]
  3949b0:	e58dc02c 	str	ip, [sp, #44]
  3949b4:	eb1c2d3e 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3949b8:	e28d3d07 	add	r3, sp, #448	; 0x1c0
  3949bc:	e58d3030 	str	r3, [sp, #48]
  3949c0:	e28d3e1a 	add	r3, sp, #416	; 0x1a0
  3949c4:	e58d3044 	str	r3, [sp, #68]
  3949c8:	e59d33e4 	ldr	r3, [sp, #996]
  3949cc:	e28dce1b 	add	ip, sp, #432	; 0x1b0
  3949d0:	e58dc034 	str	ip, [sp, #52]
  3949d4:	e5931004 	ldr	r1, [r3, #4]
  3949d8:	e1a02000 	mov	r2, r0
  3949dc:	e1a0000b 	mov	r0, fp
  3949e0:	e58d2008 	str	r2, [sp, #8]
  3949e4:	eb1c24c9 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3949e8:	e59d2008 	ldr	r2, [sp, #8]
  3949ec:	e1a0100b 	mov	r1, fp
  3949f0:	e1a00002 	mov	r0, r2
  3949f4:	eb1c28c3 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3949f8:	e1a0000b 	mov	r0, fp
  3949fc:	eb1c2810 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394a00:	e59f13b8 	ldr	r1, [pc, #952]	; 394dc0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1044>
  394a04:	e1a0000a 	mov	r0, sl
  394a08:	e08f1001 	add	r1, pc, r1
  394a0c:	eb1c2d28 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394a10:	e59d100c 	ldr	r1, [sp, #12]
  394a14:	eb1c28bb 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394a18:	e59f13a4 	ldr	r1, [pc, #932]	; 394dc4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1048>
  394a1c:	e1a0000a 	mov	r0, sl
  394a20:	e08f1001 	add	r1, pc, r1
  394a24:	eb1c2d22 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394a28:	e59f3398 	ldr	r3, [pc, #920]	; 394dc8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x104c>
  394a2c:	e7953003 	ldr	r3, [r5, r3]
  394a30:	e5931000 	ldr	r1, [r3]
  394a34:	e1a0b000 	mov	fp, r0
  394a38:	e59d0018 	ldr	r0, [sp, #24]
  394a3c:	eb1c24b3 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394a40:	e59d1018 	ldr	r1, [sp, #24]
  394a44:	e1a0000b 	mov	r0, fp
  394a48:	eb1c28ae 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394a4c:	e59d0018 	ldr	r0, [sp, #24]
  394a50:	eb1c27fb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394a54:	e59f1370 	ldr	r1, [pc, #880]	; 394dcc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1050>
  394a58:	e1a0000a 	mov	r0, sl
  394a5c:	e08f1001 	add	r1, pc, r1
  394a60:	eb1c2d13 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394a64:	e597108c 	ldr	r1, [r7, #140]
  394a68:	e1a0b000 	mov	fp, r0
  394a6c:	e59d002c 	ldr	r0, [sp, #44]
  394a70:	eb1c24a6 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394a74:	e59d102c 	ldr	r1, [sp, #44]
  394a78:	e1a0000b 	mov	r0, fp
  394a7c:	eb1c28a1 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394a80:	e59d002c 	ldr	r0, [sp, #44]
  394a84:	eb1c27ee 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394a88:	e59f1340 	ldr	r1, [pc, #832]	; 394dd0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1054>
  394a8c:	e1a0000a 	mov	r0, sl
  394a90:	e08f1001 	add	r1, pc, r1
  394a94:	eb1c2d06 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394a98:	e1a0b000 	mov	fp, r0
  394a9c:	e2870008 	add	r0, r7, #8	; 0x8
  394aa0:	eb01c29b 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  394aa4:	e1a01000 	mov	r1, r0
  394aa8:	e59d0030 	ldr	r0, [sp, #48]
  394aac:	eb1c2497 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394ab0:	e59d1030 	ldr	r1, [sp, #48]
  394ab4:	e1a0000b 	mov	r0, fp
  394ab8:	eb1c2892 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394abc:	e59d0030 	ldr	r0, [sp, #48]
  394ac0:	eb1c27df 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394ac4:	e59f1308 	ldr	r1, [pc, #776]	; 394dd4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1058>
  394ac8:	e1a0000a 	mov	r0, sl
  394acc:	e08f1001 	add	r1, pc, r1
  394ad0:	eb1c2cf7 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394ad4:	e1a0b000 	mov	fp, r0
  394ad8:	e2870014 	add	r0, r7, #20	; 0x14
  394adc:	eb01c28c 	bl	405514 <_ZNKSt6vectorIPN4glot7MessageESaIS2_EE4sizeEv>
  394ae0:	e1a01000 	mov	r1, r0
  394ae4:	e59d0034 	ldr	r0, [sp, #52]
  394ae8:	eb1c2488 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394aec:	e59d1034 	ldr	r1, [sp, #52]
  394af0:	e1a0000b 	mov	r0, fp
  394af4:	eb1c2883 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394af8:	e59d0034 	ldr	r0, [sp, #52]
  394afc:	eb1c27d0 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394b00:	e59f12d0 	ldr	r1, [pc, #720]	; 394dd8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x105c>
  394b04:	e1a0000a 	mov	r0, sl
  394b08:	e08f1001 	add	r1, pc, r1
  394b0c:	eb1c2ce8 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  394b10:	e1a0b000 	mov	fp, r0
  394b14:	e2870020 	add	r0, r7, #32	; 0x20
  394b18:	eb01c282 	bl	405528 <_ZNKSt5queueIPN4glot14CollectedEventESt5dequeIS2_SaIS2_EEE4sizeEv>
  394b1c:	e1a01000 	mov	r1, r0
  394b20:	e59d0044 	ldr	r0, [sp, #68]
  394b24:	eb1c2479 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  394b28:	e59d1044 	ldr	r1, [sp, #68]
  394b2c:	e1a0000b 	mov	r0, fp
  394b30:	eb1c2874 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  394b34:	e59d0044 	ldr	r0, [sp, #68]
  394b38:	eb1c27c1 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394b3c:	e1a00007 	mov	r0, r7
  394b40:	e1a0100a 	mov	r1, sl
  394b44:	e3a02001 	mov	r2, #1	; 0x1
  394b48:	eb22704b 	bl	c30c7c <_ZN4glot15TrackingManager7GlotLogERN4Json5ValueEi>
  394b4c:	e1a0000a 	mov	r0, sl
  394b50:	eb1c27bb 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394b54:	e59dc020 	ldr	ip, [sp, #32]
  394b58:	e2480004 	sub	r0, r8, #4	; 0x4
  394b5c:	e59db3e4 	ldr	fp, [sp, #996]
  394b60:	e287a048 	add	sl, r7, #72	; 0x48
  394b64:	e28c1004 	add	r1, ip, #4	; 0x4
  394b68:	eb23596a 	bl	c6b118 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x32fdc>
  394b6c:	e59d13dc 	ldr	r1, [sp, #988]
  394b70:	e28bb008 	add	fp, fp, #8	; 0x8
  394b74:	e1a00001 	mov	r0, r1
  394b78:	e58d1008 	str	r1, [sp, #8]
  394b7c:	ebff6e78 	bl	370564 <_ZN3glf11GlobalsBaseD1Ev-0xfe4>
  394b80:	e59d1008 	ldr	r1, [sp, #8]
  394b84:	e1a02000 	mov	r2, r0
  394b88:	e1a0000b 	mov	r0, fp
  394b8c:	eb236c7d 	bl	c6fd88 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x37c4c>
  394b90:	e59d2040 	ldr	r2, [sp, #64]
  394b94:	e59d03dc 	ldr	r0, [sp, #988]
  394b98:	e242100c 	sub	r1, r2, #12	; 0xc
  394b9c:	e240000c 	sub	r0, r0, #12	; 0xc
  394ba0:	eb2364f4 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  394ba4:	e1a0000a 	mov	r0, sl
  394ba8:	eb158777 	bl	8f698c <_ZN4glwt5Mutex4LockEv>
  394bac:	e5972040 	ldr	r2, [r7, #64]
  394bb0:	e5973038 	ldr	r3, [r7, #56]
  394bb4:	e2422004 	sub	r2, r2, #4	; 0x4
  394bb8:	e1530002 	cmp	r3, r2
  394bbc:	0a0001a2 	beq	39524c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x14d0>
  394bc0:	e3530000 	cmp	r3, #0	; 0x0
  394bc4:	159d23e4 	ldrne	r2, [sp, #996]
  394bc8:	15832000 	strne	r2, [r3]
  394bcc:	15973038 	ldrne	r3, [r7, #56]
  394bd0:	e2833004 	add	r3, r3, #4	; 0x4
  394bd4:	e5873038 	str	r3, [r7, #56]
  394bd8:	e1a0000a 	mov	r0, sl
  394bdc:	eb15876e 	bl	8f699c <_ZN4glwt5Mutex6UnlockEv>
  394be0:	e1a00006 	mov	r0, r6
  394be4:	eb1c2796 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394be8:	e59d000c 	ldr	r0, [sp, #12]
  394bec:	eb1c2794 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  394bf0:	e59d003c 	ldr	r0, [sp, #60]
  394bf4:	eb235319 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  394bf8:	e59d03f4 	ldr	r0, [sp, #1012]
  394bfc:	e28d7d11 	add	r7, sp, #1088	; 0x440
  394c00:	e1a01007 	mov	r1, r7
  394c04:	e240000c 	sub	r0, r0, #12	; 0xc
  394c08:	eb2364da 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  394c0c:	e59d03f0 	ldr	r0, [sp, #1008]
  394c10:	e2471004 	sub	r1, r7, #4	; 0x4
  394c14:	e240000c 	sub	r0, r0, #12	; 0xc
  394c18:	eb2364d6 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  394c1c:	e59da3ec 	ldr	sl, [sp, #1004]
  394c20:	e7956009 	ldr	r6, [r5, r9]
  394c24:	e24aa00c 	sub	sl, sl, #12	; 0xc
  394c28:	e15a0006 	cmp	sl, r6
  394c2c:	1a00018c 	bne	395264 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x14e8>
  394c30:	e59da400 	ldr	sl, [sp, #1024]
  394c34:	e24aa00c 	sub	sl, sl, #12	; 0xc
  394c38:	e156000a 	cmp	r6, sl
  394c3c:	1a000191 	bne	395288 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x150c>
  394c40:	e59d0404 	ldr	r0, [sp, #1028]
  394c44:	e28d7e43 	add	r7, sp, #1072	; 0x430
  394c48:	e1a01007 	mov	r1, r7
  394c4c:	e240000c 	sub	r0, r0, #12	; 0xc
  394c50:	eb2364c8 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  394c54:	e59da408 	ldr	sl, [sp, #1032]
  394c58:	e24aa00c 	sub	sl, sl, #12	; 0xc
  394c5c:	e156000a 	cmp	r6, sl
  394c60:	1a000191 	bne	3952ac <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1530>
  394c64:	e248800c 	sub	r8, r8, #12	; 0xc
  394c68:	e59f616c 	ldr	r6, [pc, #364]	; 394ddc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1060>
  394c6c:	e1a00008 	mov	r0, r8
  394c70:	eb030a22 	bl	457500 <_ZN8SaveGameC1Ev>
  394c74:	e08f6006 	add	r6, pc, r6
  394c78:	eb031dd3 	bl	45c3cc <_ZN8SaveGame18GetDefaultFilenameEv>
  394c7c:	e59dc010 	ldr	ip, [sp, #16]
  394c80:	e24c3008 	sub	r3, ip, #8	; 0x8
  394c84:	e24c2004 	sub	r2, ip, #4	; 0x4
  394c88:	e1a01000 	mov	r1, r0
  394c8c:	e1a00008 	mov	r0, r8
  394c90:	eb0312be 	bl	459790 <_ZN8SaveGame17LoadValueFromFileEPKcRiS2_>
  394c94:	e3073abc 	movw	r3, #31420	; 0x7abc
  394c98:	e3403001 	movt	r3, #1	; 0x1
  394c9c:	e7943003 	ldr	r3, [r4, r3]
  394ca0:	e593301c 	ldr	r3, [r3, #28]
  394ca4:	e1a00003 	mov	r0, r3
  394ca8:	e5933000 	ldr	r3, [r3]
  394cac:	e1a0e00f 	mov	lr, pc
  394cb0:	e593f00c 	ldr	pc, [r3, #12]
  394cb4:	e59f3124 	ldr	r3, [pc, #292]	; 394de0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1064>
  394cb8:	e59d23fc 	ldr	r2, [sp, #1020]
  394cbc:	e1a01006 	mov	r1, r6
  394cc0:	e7953003 	ldr	r3, [r5, r3]
  394cc4:	e3520000 	cmp	r2, #0	; 0x0
  394cc8:	e3002697 	movw	r2, #1687	; 0x697
  394ccc:	e5830000 	str	r0, [r3]
  394cd0:	030631a8 	movweq	r3, #25000	; 0x61a8
  394cd4:	058d33fc 	streq	r3, [sp, #1020]
  394cd8:	e3a00030 	mov	r0, #48	; 0x30
  394cdc:	e59d33f8 	ldr	r3, [sp, #1016]
  394ce0:	e3730001 	cmn	r3, #1	; 0x1
  394ce4:	03a03000 	moveq	r3, #0	; 0x0
  394ce8:	058d33f8 	streq	r3, [sp, #1016]
  394cec:	e3a03001 	mov	r3, #1	; 0x1
  394cf0:	ebffdd6d 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394cf4:	e1a0a000 	mov	sl, r0
  394cf8:	eb02a430 	bl	43ddc0 <_ZN15CControlManagerC1Ev>
  394cfc:	e3073af4 	movw	r3, #31476	; 0x7af4
  394d00:	e3403001 	movt	r3, #1	; 0x1
  394d04:	e784a003 	str	sl, [r4, r3]
  394d08:	ebfff073 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  394d0c:	e307cae4 	movw	ip, #31460	; 0x7ae4
  394d10:	e340c001 	movt	ip, #1	; 0x1
  394d14:	e1a01006 	mov	r1, r6
  394d18:	e3002699 	movw	r2, #1689	; 0x699
  394d1c:	e3a03001 	mov	r3, #1	; 0x1
  394d20:	e784000c 	str	r0, [r4, ip]
  394d24:	e3a00020 	mov	r0, #32	; 0x20
  394d28:	ebffdd5f 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394d2c:	e1a0a000 	mov	sl, r0
  394d30:	eb0634ab 	bl	521fe4 <_ZN13StringManagerC1Ev>
  394d34:	e3070ae8 	movw	r0, #31464	; 0x7ae8
  394d38:	e1a01006 	mov	r1, r6
  394d3c:	e3400001 	movt	r0, #1	; 0x1
  394d40:	e300269a 	movw	r2, #1690	; 0x69a
  394d44:	e3a03001 	mov	r3, #1	; 0x1
  394d48:	e784a000 	str	sl, [r4, r0]
  394d4c:	e3a00080 	mov	r0, #128	; 0x80
  394d50:	ebffdd55 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394d54:	e1a0a000 	mov	sl, r0
  394d58:	eb0148eb 	bl	3e710c <_ZN15ShopItemManagerC1Ev>
  394d5c:	e3070aec 	movw	r0, #31468	; 0x7aec
  394d60:	e1a01006 	mov	r1, r6
  394d64:	e3400001 	movt	r0, #1	; 0x1
  394d68:	e300269b 	movw	r2, #1691	; 0x69b
  394d6c:	e3a03001 	mov	r3, #1	; 0x1
  394d70:	ea00002e 	b	394e30 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x10b4>
  394d74:	00af1718 	.word	0x00af1718
  394d78:	00004038 	.word	0x00004038
  394d7c:	009964d0 	.word	0x009964d0
  394d80:	00003394 	.word	0x00003394
  394d84:	000035d8 	.word	0x000035d8
  394d88:	00996384 	.word	0x00996384
  394d8c:	00996360 	.word	0x00996360
  394d90:	00001304 	.word	0x00001304
  394d94:	00a1eeb0 	.word	0x00a1eeb0
  394d98:	009d0cec 	.word	0x009d0cec
  394d9c:	00996198 	.word	0x00996198
  394da0:	0099617c 	.word	0x0099617c
  394da4:	00996178 	.word	0x00996178
  394da8:	009fc53c 	.word	0x009fc53c
  394dac:	00a096f0 	.word	0x00a096f0
  394db0:	00995a5c 	.word	0x00995a5c
  394db4:	009fc284 	.word	0x009fc284
  394db8:	00995a24 	.word	0x00995a24
  394dbc:	009959d0 	.word	0x009959d0
  394dc0:	00a1a228 	.word	0x00a1a228
  394dc4:	00995960 	.word	0x00995960
  394dc8:	000012c8 	.word	0x000012c8
  394dcc:	00995930 	.word	0x00995930
  394dd0:	0099590c 	.word	0x0099590c
  394dd4:	009958e8 	.word	0x009958e8
  394dd8:	009958c8 	.word	0x009958c8
  394ddc:	00995770 	.word	0x00995770
  394de0:	00001210 	.word	0x00001210
  394de4:	000030d4 	.word	0x000030d4
  394de8:	00002ea0 	.word	0x00002ea0
  394dec:	00995540 	.word	0x00995540
  394df0:	00001584 	.word	0x00001584
  394df4:	009954c0 	.word	0x009954c0
  394df8:	0000458c 	.word	0x0000458c
  394dfc:	000047e0 	.word	0x000047e0
  394e00:	00995494 	.word	0x00995494
  394e04:	00003058 	.word	0x00003058
  394e08:	009952b4 	.word	0x009952b4
  394e0c:	00a08ecc 	.word	0x00a08ecc
  394e10:	009df3d8 	.word	0x009df3d8
  394e14:	00004b4c 	.word	0x00004b4c
  394e18:	00994b9c 	.word	0x00994b9c
  394e1c:	009a11ac 	.word	0x009a11ac
  394e20:	00994bd0 	.word	0x00994bd0
  394e24:	00995218 	.word	0x00995218
  394e28:	0099520c 	.word	0x0099520c
  394e2c:	00000000 	.word	0x00000000
  394e30:	e784a000 	str	sl, [r4, r0]
  394e34:	e3a00014 	mov	r0, #20	; 0x14
  394e38:	ebffdd1b 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394e3c:	e1a06000 	mov	r6, r0
  394e40:	eb015554 	bl	3ea398 <_ZN11ShopManagerC1Ev>
  394e44:	e3072af0 	movw	r2, #31472	; 0x7af0
  394e48:	e3073abc 	movw	r3, #31420	; 0x7abc
  394e4c:	e3402001 	movt	r2, #1	; 0x1
  394e50:	e3403001 	movt	r3, #1	; 0x1
  394e54:	e7846002 	str	r6, [r4, r2]
  394e58:	e7943003 	ldr	r3, [r4, r3]
  394e5c:	e593301c 	ldr	r3, [r3, #28]
  394e60:	e1a00003 	mov	r0, r3
  394e64:	e5933000 	ldr	r3, [r3]
  394e68:	e1a0e00f 	mov	lr, pc
  394e6c:	e593f00c 	ldr	pc, [r3, #12]
  394e70:	e51f3094 	ldr	r3, [pc, #-148]	; 394de4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1068>
  394e74:	e7953003 	ldr	r3, [r5, r3]
  394e78:	e5930000 	ldr	r0, [r3]
  394e7c:	e3500000 	cmp	r0, #0	; 0x0
  394e80:	0a000003 	beq	394e94 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1118>
  394e84:	eb063539 	bl	522370 <_ZN13StringManager8Str2LangEPKc>
  394e88:	e51f30a8 	ldr	r3, [pc, #-168]	; 394de8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x106c>
  394e8c:	e7953003 	ldr	r3, [r5, r3]
  394e90:	e5830000 	str	r0, [r3]
  394e94:	e51f60b0 	ldr	r6, [pc, #-176]	; 394dec <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1070>
  394e98:	e30026a2 	movw	r2, #1698	; 0x6a2
  394e9c:	e3a03001 	mov	r3, #1	; 0x1
  394ea0:	e3a0001c 	mov	r0, #28	; 0x1c
  394ea4:	e08f6006 	add	r6, pc, r6
  394ea8:	e3a0a000 	mov	sl, #0	; 0x0
  394eac:	e1a01006 	mov	r1, r6
  394eb0:	ebffdcfd 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394eb4:	e1a09000 	mov	r9, r0
  394eb8:	eb06bc06 	bl	543ed8 <_ZN14InGameAppStoreC1Ev>
  394ebc:	e3070afc 	movw	r0, #31484	; 0x7afc
  394ec0:	e30026a4 	movw	r2, #1700	; 0x6a4
  394ec4:	e3400001 	movt	r0, #1	; 0x1
  394ec8:	e1a01006 	mov	r1, r6
  394ecc:	e3a03001 	mov	r3, #1	; 0x1
  394ed0:	e28d6e11 	add	r6, sp, #272	; 0x110
  394ed4:	e7849000 	str	r9, [r4, r0]
  394ed8:	e3a00020 	mov	r0, #32	; 0x20
  394edc:	ebffdcf2 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394ee0:	e246600c 	sub	r6, r6, #12	; 0xc
  394ee4:	eb06aca9 	bl	540190 <_ZN3vox25CustomFileSystemInterfaceC1Ev>
  394ee8:	eb15edfa 	bl	9106d8 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  394eec:	e5903000 	ldr	r3, [r0]
  394ef0:	e1a0e00f 	mov	lr, pc
  394ef4:	e593f008 	ldr	pc, [r3, #8]
  394ef8:	eb0183c5 	bl	3f5e14 <_ZN3glf9SingletonI16GameDataFilesMgrE11GetInstanceEv>
  394efc:	ebffd4ec 	bl	38a2b4 <_ZN16GameDataFilesMgr4initEv>
  394f00:	e3073a98 	movw	r3, #31384	; 0x7a98
  394f04:	e3403001 	movt	r3, #1	; 0x1
  394f08:	e59d1024 	ldr	r1, [sp, #36]
  394f0c:	e7c40003 	strb	r0, [r4, r3]
  394f10:	e1a00004 	mov	r0, r4
  394f14:	eb0000fe 	bl	395314 <_ZN11Application12PostPostInitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE>
  394f18:	e3a00002 	mov	r0, #2	; 0x2
  394f1c:	eb1219fe 	bl	81b71c <_ZN6glitch2os7Printer11setLogLevelENS_11E_LOG_LEVELE>
  394f20:	e1a00006 	mov	r0, r6
  394f24:	e5cda144 	strb	sl, [sp, #324]
  394f28:	eb017f98 	bl	3f4d90 <_ZN6glitch4core8CMatrix4IfE12makeIdentityEv>
  394f2c:	eefd7a08 	fconsts	s15, #216
  394f30:	e51f3148 	ldr	r3, [pc, #-328]	; 394df0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1074>
  394f34:	e3a02041 	mov	r2, #65	; 0x41
  394f38:	e1a01006 	mov	r1, r6
  394f3c:	ed1f7a46 	flds	s14, [pc, #-280]
  394f40:	e5cda144 	strb	sl, [sp, #324]
  394f44:	e7950003 	ldr	r0, [r5, r3]
  394f48:	ed8d7a4f 	fsts	s14, [sp, #316]
  394f4c:	edcd7a4e 	fsts	s15, [sp, #312]
  394f50:	edcd7a4d 	fsts	s15, [sp, #308]
  394f54:	ebff7016 	bl	370fb4 <_ZN3glf11GlobalsBaseD1Ev-0x594>
  394f58:	e3a01903 	mov	r1, #49152	; 0xc000
  394f5c:	e3a00001 	mov	r0, #1	; 0x1
  394f60:	eb1223f2 	bl	81df30 <_ZN6glitch4task15CCpuTaskHandler4initEii>
  394f64:	eb06c804 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  394f68:	e51f117c 	ldr	r1, [pc, #-380]	; 394df4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1078>
  394f6c:	e08f1001 	add	r1, pc, r1
  394f70:	ebff70e1 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  394f74:	e150000a 	cmp	r0, sl
  394f78:	0a0000a6 	beq	395218 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x149c>
  394f7c:	e51f318c 	ldr	r3, [pc, #-396]	; 394df8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x107c>
  394f80:	e3a02014 	mov	r2, #20	; 0x14
  394f84:	e7953003 	ldr	r3, [r5, r3]
  394f88:	e5832000 	str	r2, [r3]
  394f8c:	e51f3198 	ldr	r3, [pc, #-408]	; 394dfc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1080>
  394f90:	e7953003 	ldr	r3, [r5, r3]
  394f94:	e5930000 	ldr	r0, [r3]
  394f98:	ebff80f5 	bl	375374 <_ZNK3glf3App14GetOrientationEv>
  394f9c:	e1a01000 	mov	r1, r0
  394fa0:	e1a00004 	mov	r0, r4
  394fa4:	eb0023e7 	bl	39df48 <_ZN11Application18SetGameOrientationEi>
  394fa8:	e307cae4 	movw	ip, #31460	; 0x7ae4
  394fac:	e51f11b4 	ldr	r1, [pc, #-436]	; 394e00 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1084>
  394fb0:	e340c001 	movt	ip, #1	; 0x1
  394fb4:	e3a03001 	mov	r3, #1	; 0x1
  394fb8:	e3a02059 	mov	r2, #89	; 0x59
  394fbc:	e08f1001 	add	r1, pc, r1
  394fc0:	e3a00018 	mov	r0, #24	; 0x18
  394fc4:	e794400c 	ldr	r4, [r4, ip]
  394fc8:	ebffdcb7 	bl	38c2ac <_Z11CustomAllocjPKcii>
  394fcc:	e1a06000 	mov	r6, r0
  394fd0:	eb00bbe1 	bl	3c3f5c <_ZN21GSSpaceCheckAtStartupC1Ev>
  394fd4:	e1a01006 	mov	r1, r6
  394fd8:	e1a00004 	mov	r0, r4
  394fdc:	eb004467 	bl	3a6180 <_ZN12StateMachine12_switchStateEP9StateBase>
  394fe0:	e1a00008 	mov	r0, r8
  394fe4:	eb030960 	bl	45756c <_ZN8SaveGameD1Ev>
  394fe8:	e59d019c 	ldr	r0, [sp, #412]
  394fec:	e2471008 	sub	r1, r7, #8	; 0x8
  394ff0:	e240000c 	sub	r0, r0, #12	; 0xc
  394ff4:	eb2363df 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  394ff8:	e59d0198 	ldr	r0, [sp, #408]
  394ffc:	e247100c 	sub	r1, r7, #12	; 0xc
  395000:	e240000c 	sub	r0, r0, #12	; 0xc
  395004:	eb2363db 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  395008:	e59d0194 	ldr	r0, [sp, #404]
  39500c:	e59d1014 	ldr	r1, [sp, #20]
  395010:	e240000c 	sub	r0, r0, #12	; 0xc
  395014:	eb2363d7 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  395018:	e59d2014 	ldr	r2, [sp, #20]
  39501c:	e59d0190 	ldr	r0, [sp, #400]
  395020:	e2421004 	sub	r1, r2, #4	; 0x4
  395024:	e240000c 	sub	r0, r0, #12	; 0xc
  395028:	eb2363d2 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  39502c:	e59d3014 	ldr	r3, [sp, #20]
  395030:	e59d018c 	ldr	r0, [sp, #396]
  395034:	e2431008 	sub	r1, r3, #8	; 0x8
  395038:	e240000c 	sub	r0, r0, #12	; 0xc
  39503c:	eb2363cd 	bl	c6df78 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e3c>
  395040:	e51f3244 	ldr	r3, [pc, #-580]	; 394e04 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1088>
  395044:	e59d0028 	ldr	r0, [sp, #40]
  395048:	e7953003 	ldr	r3, [r5, r3]
  39504c:	e2833008 	add	r3, r3, #8	; 0x8
  395050:	e58d33c4 	str	r3, [sp, #964]
  395054:	eb0684aa 	bl	536304 <_ZN9ResStreamD1Ev>
  395058:	e59dc038 	ldr	ip, [sp, #56]
  39505c:	e59d288c 	ldr	r2, [sp, #2188]
  395060:	e795300c 	ldr	r3, [r5, ip]
  395064:	e5933000 	ldr	r3, [r3]
  395068:	e1520003 	cmp	r2, r3
  39506c:	1a00007b 	bne	395260 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x14e4>
  395070:	e28dd094 	add	sp, sp, #148	; 0x94
  395074:	e28ddb02 	add	sp, sp, #2048	; 0x800
  395078:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  39507c:	e59d33e4 	ldr	r3, [sp, #996]
  395080:	e3a02002 	mov	r2, #2	; 0x2
  395084:	e5832004 	str	r2, [r3, #4]
  395088:	e59d33e4 	ldr	r3, [sp, #996]
  39508c:	e59d23e8 	ldr	r2, [sp, #1000]
  395090:	e5832000 	str	r2, [r3]
  395094:	e59d33e4 	ldr	r3, [sp, #996]
  395098:	e5933004 	ldr	r3, [r3, #4]
  39509c:	e3530002 	cmp	r3, #2	; 0x2
  3950a0:	128d8e3e 	addne	r8, sp, #992	; 0x3e0
  3950a4:	1afffe33 	bne	394978 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xbfc>
  3950a8:	e51f12a8 	ldr	r1, [pc, #-680]	; 394e08 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x108c>
  3950ac:	e1a00006 	mov	r0, r6
  3950b0:	e28dac02 	add	sl, sp, #512	; 0x200
  3950b4:	e28d8e3e 	add	r8, sp, #992	; 0x3e0
  3950b8:	e08f1001 	add	r1, pc, r1
  3950bc:	eb1c2b7c 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3950c0:	e3a01000 	mov	r1, #0	; 0x0
  3950c4:	e1a0b000 	mov	fp, r0
  3950c8:	e1a0000a 	mov	r0, sl
  3950cc:	eb1c230f 	bl	a9dd10 <_ZN4Json5ValueC1Ei>
  3950d0:	e1a0100a 	mov	r1, sl
  3950d4:	e1a0000b 	mov	r0, fp
  3950d8:	eb1c270a 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3950dc:	e1a0000a 	mov	r0, sl
  3950e0:	eb1c2657 	bl	a9ea44 <_ZN4Json5ValueD1Ev>
  3950e4:	e51f12e0 	ldr	r1, [pc, #-736]	; 394e0c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1090>
  3950e8:	e59d000c 	ldr	r0, [sp, #12]
  3950ec:	e08f1001 	add	r1, pc, r1
  3950f0:	eb1c2b6f 	bl	a9feb4 <_ZN4Json5ValueixEPKc>
  3950f4:	e1a01006 	mov	r1, r6
  3950f8:	eb1c2702 	bl	a9ed08 <_ZN4Json5ValueaSERKS0_>
  3950fc:	e59d3040 	ldr	r3, [sp, #64]
  395100:	e51f12f8 	ldr	r1, [pc, #-760]	; 394e10 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1094>
  395104:	e1a00008 	mov	r0, r8
  395108:	e2432008 	sub	r2, r3, #8	; 0x8
  39510c:	e08f1001 	add	r1, pc, r1
  395110:	eb236601 	bl	c6e91c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x367e0>
  395114:	e59dc020 	ldr	ip, [sp, #32]
  395118:	e1a01008 	mov	r1, r8
  39511c:	e28c0004 	add	r0, ip, #4	; 0x4
  395120:	eb2347fd 	bl	c6711c <_ZN4glot18TrackingConnection8sendDataEbPKc+0x2efe0>
  395124:	e1a00008 	mov	r0, r8
  395128:	eb2366d1 	bl	c6ec74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x36b38>
  39512c:	e59d2020 	ldr	r2, [sp, #32]
  395130:	e3a01000 	mov	r1, #0	; 0x0
  395134:	e282002c 	add	r0, r2, #44	; 0x2c
  395138:	eb22cd95 	bl	c48794 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x10658>
  39513c:	e59d0020 	ldr	r0, [sp, #32]
  395140:	e59d100c 	ldr	r1, [sp, #12]
  395144:	eb1c4646 	bl	aa6a64 <_ZN4JsonlsERSoRKNS_5ValueE>
  395148:	eafffe0a 	b	394978 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xbfc>
  39514c:	e1a0a008 	mov	sl, r8
  395150:	eafffdc4 	b	394868 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xaec>
  395154:	e1a0a008 	mov	sl, r8
  395158:	eafffdad 	b	394814 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa98>
  39515c:	e1a0a008 	mov	sl, r8
  395160:	eafffd96 	b	3947c0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xa44>
  395164:	e1a0a008 	mov	sl, r8
  395168:	eafffd7f 	b	39476c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x9f0>
  39516c:	e1a0a008 	mov	sl, r8
  395170:	eafffd68 	b	394718 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x99c>
  395174:	e1a0a008 	mov	sl, r8
  395178:	eafffd51 	b	3946c4 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x948>
  39517c:	e1a0a008 	mov	sl, r8
  395180:	eafffd3a 	b	394670 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x8f4>
  395184:	e1a0a008 	mov	sl, r8
  395188:	eafffd23 	b	39461c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x8a0>
  39518c:	e1a0a008 	mov	sl, r8
  395190:	eafffd0c 	b	3945c8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x84c>
  395194:	e1a0a008 	mov	sl, r8
  395198:	eafffcf5 	b	394574 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7f8>
  39519c:	e1a0a008 	mov	sl, r8
  3951a0:	eafffcde 	b	394520 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x7a4>
  3951a4:	e1a0a008 	mov	sl, r8
  3951a8:	eafffcc7 	b	3944cc <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x750>
  3951ac:	e1a0a008 	mov	sl, r8
  3951b0:	eafffcb0 	b	394478 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6fc>
  3951b4:	e1a0a008 	mov	sl, r8
  3951b8:	eafffc99 	b	394424 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x6a8>
  3951bc:	e1a0a008 	mov	sl, r8
  3951c0:	eafffc82 	b	3943d0 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x654>
  3951c4:	e1a0a008 	mov	sl, r8
  3951c8:	eafffc6b 	b	39437c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x600>
  3951cc:	e1a0a008 	mov	sl, r8
  3951d0:	eafffc54 	b	394328 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x5ac>
  3951d4:	e59d003c 	ldr	r0, [sp, #60]
  3951d8:	e28d8e3e 	add	r8, sp, #992	; 0x3e0
  3951dc:	e51f93d0 	ldr	r9, [pc, #-976]	; 394e14 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1098>
  3951e0:	eb23519e 	bl	c69860 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x31724>
  3951e4:	eafffe83 	b	394bf8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xe7c>
  3951e8:	e51f03d8 	ldr	r0, [pc, #-984]	; 394e18 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x109c>
  3951ec:	e3a010a6 	mov	r1, #166	; 0xa6
  3951f0:	e51f23dc 	ldr	r2, [pc, #-988]	; 394e1c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x10a0>
  3951f4:	e51f33dc 	ldr	r3, [pc, #-988]	; 394e20 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x10a4>
  3951f8:	e08f0000 	add	r0, pc, r0
  3951fc:	e08f2002 	add	r2, pc, r2
  395200:	e08f3003 	add	r3, pc, r3
  395204:	ebff705d 	bl	371380 <_ZN3glf11GlobalsBaseD1Ev-0x1c8>
  395208:	e3073abc 	movw	r3, #31420	; 0x7abc
  39520c:	e3403001 	movt	r3, #1	; 0x1
  395210:	e7940003 	ldr	r0, [r4, r3]
  395214:	eafffafa 	b	393e04 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x88>
  395218:	eb06c757 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  39521c:	e51f1400 	ldr	r1, [pc, #-1024]	; 394e24 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x10a8>
  395220:	e08f1001 	add	r1, pc, r1
  395224:	ebff7034 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  395228:	e150000a 	cmp	r0, sl
  39522c:	1affff52 	bne	394f7c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1200>
  395230:	eb06c751 	bl	546f7c <_Z21AndroidGetDeviceModelv>
  395234:	e51f1414 	ldr	r1, [pc, #-1044]	; 394e28 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x10ac>
  395238:	e08f1001 	add	r1, pc, r1
  39523c:	ebff702e 	bl	3712fc <_ZN3glf11GlobalsBaseD1Ev-0x24c>
  395240:	e150000a 	cmp	r0, sl
  395244:	1affff4c 	bne	394f7c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1200>
  395248:	eaffff4f 	b	394f8c <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0x1210>
  39524c:	e59d301c 	ldr	r3, [sp, #28]
  395250:	e2870020 	add	r0, r7, #32	; 0x20
  395254:	e243100c 	sub	r1, r3, #12	; 0xc
  395258:	eb01eb2b 	bl	40ff0c <_ZNSt5dequeIPN4glot14CollectedEventESaIS2_EE16_M_push_back_auxERKS2_>
  39525c:	eafffe5d 	b	394bd8 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xe5c>
  395260:	ebff6df1 	bl	370a2c <_ZN3glf11GlobalsBaseD1Ev-0xb1c>
  395264:	e28a0008 	add	r0, sl, #8	; 0x8
  395268:	e3e01000 	mvn	r1, #0	; 0x0
  39526c:	eb23bb1b 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  395270:	e3500000 	cmp	r0, #0	; 0x0
  395274:	cafffe6d 	bgt	394c30 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xeb4>
  395278:	e1a0000a 	mov	r0, sl
  39527c:	e2471008 	sub	r1, r7, #8	; 0x8
  395280:	eb23633b 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  395284:	eafffe69 	b	394c30 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xeb4>
  395288:	e28a0008 	add	r0, sl, #8	; 0x8
  39528c:	e3e01000 	mvn	r1, #0	; 0x0
  395290:	eb23bb12 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  395294:	e3500000 	cmp	r0, #0	; 0x0
  395298:	cafffe68 	bgt	394c40 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xec4>
  39529c:	e1a0000a 	mov	r0, sl
  3952a0:	e247100c 	sub	r1, r7, #12	; 0xc
  3952a4:	eb236332 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3952a8:	eafffe64 	b	394c40 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xec4>
  3952ac:	e28a0008 	add	r0, sl, #8	; 0x8
  3952b0:	e3e01000 	mvn	r1, #0	; 0x0
  3952b4:	eb23bb09 	bl	c83ee0 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x4bda4>
  3952b8:	e3500000 	cmp	r0, #0	; 0x0
  3952bc:	cafffe68 	bgt	394c64 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xee8>
  3952c0:	e1a0000a 	mov	r0, sl
  3952c4:	e2471004 	sub	r1, r7, #4	; 0x4
  3952c8:	eb236329 	bl	c6df74 <_ZN4glot18TrackingConnection8sendDataEbPKc+0x35e38>
  3952cc:	eafffe64 	b	394c64 <_ZN11Application4InitERKN5boost13intrusive_ptrIN6glitch7IDeviceEEE+0xee8>
