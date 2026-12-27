/* _ZN9CarSoundsC2Ev
 * CarSounds::CarSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 18610
 * Address: 0x00536efc  Size: 0x4c4
 * Instruction mode: ARM
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CarSounds
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 18610
 * Status: analysis listing
 */

00536efc <_ZN9CarSoundsC2Ev>:
  536efc:	eef77a00 	fconsts	s15, #112
  536f00:	e1a02000 	mov	r2, r0
  536f04:	e92d0ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp}
  536f08:	ed9f7afc 	flds	s14, [pc, #1008]
  536f0c:	e59f63f8 	ldr	r6, [pc, #1016]	; 53730c <_ZN9CarSoundsC2Ev+0x410>
  536f10:	ed827a0d 	fsts	s14, [r2, #52]
  536f14:	e59f73f4 	ldr	r7, [pc, #1012]	; 537310 <_ZN9CarSoundsC2Ev+0x414>
  536f18:	e3a04000 	mov	r4, #0	; 0x0
  536f1c:	e08f6006 	add	r6, pc, r6
  536f20:	e24dd030 	sub	sp, sp, #48	; 0x30
  536f24:	e1a03004 	mov	r3, r4
  536f28:	e28000a8 	add	r0, r0, #168	; 0xa8
  536f2c:	e7961007 	ldr	r1, [r6, r7]
  536f30:	e282cf8e 	add	ip, r2, #568	; 0x238
  536f34:	e3e08000 	mvn	r8, #0	; 0x0
  536f38:	e3e09000 	mvn	r9, #0	; 0x0
  536f3c:	e2811008 	add	r1, r1, #8	; 0x8
  536f40:	ed827a07 	fsts	s14, [r2, #28]
  536f44:	ed9f7aee 	flds	s14, [pc, #952]
  536f48:	e5824018 	str	r4, [r2, #24]
  536f4c:	ed827a0b 	fsts	s14, [r2, #44]
  536f50:	ed827a0a 	fsts	s14, [r2, #40]
  536f54:	edc27a09 	fsts	s15, [r2, #36]
  536f58:	ed9f7aea 	flds	s14, [pc, #936]
  536f5c:	edc27a08 	fsts	s15, [r2, #32]
  536f60:	ed827a0c 	fsts	s14, [r2, #48]
  536f64:	e1c080f8 	strd	r8, [r0, #8]
  536f68:	e5803010 	str	r3, [r0, #16]
  536f6c:	e5803014 	str	r3, [r0, #20]
  536f70:	e5803018 	str	r3, [r0, #24]
  536f74:	e580301c 	str	r3, [r0, #28]
  536f78:	e5803020 	str	r3, [r0, #32]
  536f7c:	e4801028 	str	r1, [r0], #40
  536f80:	e150000c 	cmp	r0, ip
  536f84:	1afffff6 	bne	536f64 <_ZN9CarSoundsC2Ev+0x68>
  536f88:	e59f4384 	ldr	r4, [pc, #900]	; 537314 <_ZN9CarSoundsC2Ev+0x418>
  536f8c:	e1a01009 	mov	r1, r9
  536f90:	e282aff2 	add	sl, r2, #968	; 0x3c8
  536f94:	e1a0c008 	mov	ip, r8
  536f98:	e7965004 	ldr	r5, [r6, r4]
  536f9c:	e2855008 	add	r5, r5, #8	; 0x8
  536fa0:	e580c008 	str	ip, [r0, #8]
  536fa4:	e580100c 	str	r1, [r0, #12]
  536fa8:	e5803010 	str	r3, [r0, #16]
  536fac:	e5803014 	str	r3, [r0, #20]
  536fb0:	e5803018 	str	r3, [r0, #24]
  536fb4:	e580301c 	str	r3, [r0, #28]
  536fb8:	e5803020 	str	r3, [r0, #32]
  536fbc:	e4805028 	str	r5, [r0], #40
  536fc0:	e150000a 	cmp	r0, sl
  536fc4:	1afffff5 	bne	536fa0 <_ZN9CarSoundsC2Ev+0xa4>
  536fc8:	e7968007 	ldr	r8, [r6, r7]
  536fcc:	e2820ffa 	add	r0, r2, #1000	; 0x3e8
  536fd0:	e2805e19 	add	r5, r0, #400	; 0x190
  536fd4:	e2888008 	add	r8, r8, #8	; 0x8
  536fd8:	e580c008 	str	ip, [r0, #8]
  536fdc:	e580100c 	str	r1, [r0, #12]
  536fe0:	e5803010 	str	r3, [r0, #16]
  536fe4:	e5803014 	str	r3, [r0, #20]
  536fe8:	e5803018 	str	r3, [r0, #24]
  536fec:	e580301c 	str	r3, [r0, #28]
  536ff0:	e5803020 	str	r3, [r0, #32]
  536ff4:	e4808028 	str	r8, [r0], #40
  536ff8:	e1500005 	cmp	r0, r5
  536ffc:	1afffff5 	bne	536fd8 <_ZN9CarSoundsC2Ev+0xdc>
  537000:	e7964004 	ldr	r4, [r6, r4]
  537004:	e2820e57 	add	r0, r2, #1392	; 0x570
  537008:	e2805f66 	add	r5, r0, #408	; 0x198
  53700c:	e2800008 	add	r0, r0, #8	; 0x8
  537010:	e2844008 	add	r4, r4, #8	; 0x8
  537014:	e580c008 	str	ip, [r0, #8]
  537018:	e580100c 	str	r1, [r0, #12]
  53701c:	e5803010 	str	r3, [r0, #16]
  537020:	e5803014 	str	r3, [r0, #20]
  537024:	e5803018 	str	r3, [r0, #24]
  537028:	e580301c 	str	r3, [r0, #28]
  53702c:	e5803020 	str	r3, [r0, #32]
  537030:	e4804028 	str	r4, [r0], #40
  537034:	e1500005 	cmp	r0, r5
  537038:	1afffff5 	bne	537014 <_ZN9CarSoundsC2Ev+0x118>
  53703c:	e3a00e73 	mov	r0, #1840	; 0x730
  537040:	e3008758 	movw	r8, #1880	; 0x758
  537044:	e0825000 	add	r5, r2, r0
  537048:	e58d5000 	str	r5, [sp]
  53704c:	e7966007 	ldr	r6, [r6, r7]
  537050:	e0825008 	add	r5, r2, r8
  537054:	e59d7000 	ldr	r7, [sp]
  537058:	e3a0ae7a 	mov	sl, #1952	; 0x7a0
  53705c:	e58d5004 	str	r5, [sp, #4]
  537060:	e082500a 	add	r5, r2, sl
  537064:	e2877004 	add	r7, r7, #4	; 0x4
  537068:	e58d7000 	str	r7, [sp]
  53706c:	e59d7004 	ldr	r7, [sp, #4]
  537070:	e30097c8 	movw	r9, #1992	; 0x7c8
  537074:	e58d5008 	str	r5, [sp, #8]
  537078:	e0825009 	add	r5, r2, r9
  53707c:	e2877004 	add	r7, r7, #4	; 0x4
  537080:	e58d7004 	str	r7, [sp, #4]
  537084:	e59d7008 	ldr	r7, [sp, #8]
  537088:	e3a0bb02 	mov	fp, #2048	; 0x800
  53708c:	e58d500c 	str	r5, [sp, #12]
  537090:	e082500b 	add	r5, r2, fp
  537094:	e2877004 	add	r7, r7, #4	; 0x4
  537098:	e58d7008 	str	r7, [sp, #8]
  53709c:	e59d700c 	ldr	r7, [sp, #12]
  5370a0:	e2866008 	add	r6, r6, #8	; 0x8
  5370a4:	e58d5010 	str	r5, [sp, #16]
  5370a8:	e2825e82 	add	r5, r2, #2080	; 0x820
  5370ac:	e2877004 	add	r7, r7, #4	; 0x4
  5370b0:	e58d700c 	str	r7, [sp, #12]
  5370b4:	e59d7010 	ldr	r7, [sp, #16]
  5370b8:	e2855008 	add	r5, r5, #8	; 0x8
  5370bc:	e58d5014 	str	r5, [sp, #20]
  5370c0:	e2825e86 	add	r5, r2, #2144	; 0x860
  5370c4:	e2877004 	add	r7, r7, #4	; 0x4
  5370c8:	e58d7010 	str	r7, [sp, #16]
  5370cc:	e59d7014 	ldr	r7, [sp, #20]
  5370d0:	e2855008 	add	r5, r5, #8	; 0x8
  5370d4:	e58d5018 	str	r5, [sp, #24]
  5370d8:	e2825e89 	add	r5, r2, #2192	; 0x890
  5370dc:	e2877004 	add	r7, r7, #4	; 0x4
  5370e0:	e58d7014 	str	r7, [sp, #20]
  5370e4:	e59d7018 	ldr	r7, [sp, #24]
  5370e8:	eddf7a86 	flds	s15, [pc, #536]
  5370ec:	e58d501c 	str	r5, [sp, #28]
  5370f0:	e2825e8d 	add	r5, r2, #2256	; 0x8d0
  5370f4:	e2877004 	add	r7, r7, #4	; 0x4
  5370f8:	e58d7018 	str	r7, [sp, #24]
  5370fc:	e59d701c 	ldr	r7, [sp, #28]
  537100:	e58d5020 	str	r5, [sp, #32]
  537104:	e2825e8f 	add	r5, r2, #2288	; 0x8f0
  537108:	e2877004 	add	r7, r7, #4	; 0x4
  53710c:	e58d701c 	str	r7, [sp, #28]
  537110:	e59d7020 	ldr	r7, [sp, #32]
  537114:	e2855008 	add	r5, r5, #8	; 0x8
  537118:	e58d5024 	str	r5, [sp, #36]
  53711c:	e2825e93 	add	r5, r2, #2352	; 0x930
  537120:	e2877004 	add	r7, r7, #4	; 0x4
  537124:	e58d7020 	str	r7, [sp, #32]
  537128:	e59d7024 	ldr	r7, [sp, #36]
  53712c:	e58d5028 	str	r5, [sp, #40]
  537130:	e2825e9a 	add	r5, r2, #2464	; 0x9a0
  537134:	e2877004 	add	r7, r7, #4	; 0x4
  537138:	e58d7024 	str	r7, [sp, #36]
  53713c:	e59d7028 	ldr	r7, [sp, #40]
  537140:	e2855008 	add	r5, r5, #8	; 0x8
  537144:	e58d502c 	str	r5, [sp, #44]
  537148:	e2825e97 	add	r5, r2, #2416	; 0x970
  53714c:	e2877004 	add	r7, r7, #4	; 0x4
  537150:	e58d7028 	str	r7, [sp, #40]
  537154:	e59d702c 	ldr	r7, [sp, #44]
  537158:	e2855008 	add	r5, r5, #8	; 0x8
  53715c:	e2877004 	add	r7, r7, #4	; 0x4
  537160:	e58d702c 	str	r7, [sp, #44]
  537164:	e782c000 	str	ip, [r2, r0]
  537168:	e2827e95 	add	r7, r2, #2384	; 0x950
  53716c:	e59d0000 	ldr	r0, [sp]
  537170:	e5801000 	str	r1, [r0]
  537174:	e1a00002 	mov	r0, r2
  537178:	e5823738 	str	r3, [r2, #1848]
  53717c:	e582373c 	str	r3, [r2, #1852]
  537180:	e5823740 	str	r3, [r2, #1856]
  537184:	e5823744 	str	r3, [r2, #1860]
  537188:	e5823748 	str	r3, [r2, #1864]
  53718c:	e5826728 	str	r6, [r2, #1832]
  537190:	e782c008 	str	ip, [r2, r8]
  537194:	e59d8004 	ldr	r8, [sp, #4]
  537198:	e5881000 	str	r1, [r8]
  53719c:	e5823760 	str	r3, [r2, #1888]
  5371a0:	e5823764 	str	r3, [r2, #1892]
  5371a4:	e5823768 	str	r3, [r2, #1896]
  5371a8:	e582376c 	str	r3, [r2, #1900]
  5371ac:	e5823770 	str	r3, [r2, #1904]
  5371b0:	e5824750 	str	r4, [r2, #1872]
  5371b4:	e782c00a 	str	ip, [r2, sl]
  5371b8:	e59d8008 	ldr	r8, [sp, #8]
  5371bc:	e5881000 	str	r1, [r8]
  5371c0:	e58237a8 	str	r3, [r2, #1960]
  5371c4:	e58237ac 	str	r3, [r2, #1964]
  5371c8:	e58237b0 	str	r3, [r2, #1968]
  5371cc:	e58237b4 	str	r3, [r2, #1972]
  5371d0:	e58237b8 	str	r3, [r2, #1976]
  5371d4:	e5826798 	str	r6, [r2, #1944]
  5371d8:	e782c009 	str	ip, [r2, r9]
  5371dc:	e59d800c 	ldr	r8, [sp, #12]
  5371e0:	e5881000 	str	r1, [r8]
  5371e4:	e58237d0 	str	r3, [r2, #2000]
  5371e8:	e58237d4 	str	r3, [r2, #2004]
  5371ec:	e58237d8 	str	r3, [r2, #2008]
  5371f0:	e58237dc 	str	r3, [r2, #2012]
  5371f4:	e58237e0 	str	r3, [r2, #2016]
  5371f8:	e58247c0 	str	r4, [r2, #1984]
  5371fc:	e782c00b 	str	ip, [r2, fp]
  537200:	e59d8010 	ldr	r8, [sp, #16]
  537204:	e5881000 	str	r1, [r8]
  537208:	e582c828 	str	ip, [r2, #2088]
  53720c:	e5823808 	str	r3, [r2, #2056]
  537210:	e582380c 	str	r3, [r2, #2060]
  537214:	e5823810 	str	r3, [r2, #2064]
  537218:	e5823814 	str	r3, [r2, #2068]
  53721c:	e5823818 	str	r3, [r2, #2072]
  537220:	e58267f8 	str	r6, [r2, #2040]
  537224:	e59d8014 	ldr	r8, [sp, #20]
  537228:	e5881000 	str	r1, [r8]
  53722c:	e582c868 	str	ip, [r2, #2152]
  537230:	e5823830 	str	r3, [r2, #2096]
  537234:	e5823834 	str	r3, [r2, #2100]
  537238:	e5823838 	str	r3, [r2, #2104]
  53723c:	e582383c 	str	r3, [r2, #2108]
  537240:	e5823840 	str	r3, [r2, #2112]
  537244:	e5824820 	str	r4, [r2, #2080]
  537248:	e59d8018 	ldr	r8, [sp, #24]
  53724c:	e5881000 	str	r1, [r8]
  537250:	e582c890 	str	ip, [r2, #2192]
  537254:	e5823870 	str	r3, [r2, #2160]
  537258:	e5823874 	str	r3, [r2, #2164]
  53725c:	e5823878 	str	r3, [r2, #2168]
  537260:	e582387c 	str	r3, [r2, #2172]
  537264:	e5823880 	str	r3, [r2, #2176]
  537268:	e5826860 	str	r6, [r2, #2144]
  53726c:	e59d801c 	ldr	r8, [sp, #28]
  537270:	e5881000 	str	r1, [r8]
  537274:	e582c8d0 	str	ip, [r2, #2256]
  537278:	e5823898 	str	r3, [r2, #2200]
  53727c:	e582389c 	str	r3, [r2, #2204]
  537280:	e58238a0 	str	r3, [r2, #2208]
  537284:	e58238a4 	str	r3, [r2, #2212]
  537288:	e58238a8 	str	r3, [r2, #2216]
  53728c:	e5824888 	str	r4, [r2, #2184]
  537290:	e59d8020 	ldr	r8, [sp, #32]
  537294:	e5881000 	str	r1, [r8]
  537298:	e582c8f8 	str	ip, [r2, #2296]
  53729c:	e58238d8 	str	r3, [r2, #2264]
  5372a0:	e58238dc 	str	r3, [r2, #2268]
  5372a4:	e58238e0 	str	r3, [r2, #2272]
  5372a8:	e58238e4 	str	r3, [r2, #2276]
  5372ac:	e58238e8 	str	r3, [r2, #2280]
  5372b0:	e58268c8 	str	r6, [r2, #2248]
  5372b4:	e59d8024 	ldr	r8, [sp, #36]
  5372b8:	e5881000 	str	r1, [r8]
  5372bc:	e582c930 	str	ip, [r2, #2352]
  5372c0:	e5823900 	str	r3, [r2, #2304]
  5372c4:	e5823904 	str	r3, [r2, #2308]
  5372c8:	e5823908 	str	r3, [r2, #2312]
  5372cc:	e582390c 	str	r3, [r2, #2316]
  5372d0:	e5823910 	str	r3, [r2, #2320]
  5372d4:	e58248f0 	str	r4, [r2, #2288]
  5372d8:	e59d8028 	ldr	r8, [sp, #40]
  5372dc:	e5881000 	str	r1, [r8]
  5372e0:	e5823938 	str	r3, [r2, #2360]
  5372e4:	e582393c 	str	r3, [r2, #2364]
  5372e8:	e5823940 	str	r3, [r2, #2368]
  5372ec:	e5823944 	str	r3, [r2, #2372]
  5372f0:	e5823948 	str	r3, [r2, #2376]
  5372f4:	e5826928 	str	r6, [r2, #2344]
  5372f8:	e587c008 	str	ip, [r7, #8]
  5372fc:	ea000005 	b	537318 <_ZN9CarSoundsC2Ev+0x41c>
  537300:	7f7fffff 	.word	0x7f7fffff
  537304:	43b40000 	.word	0x43b40000
  537308:	00000000 	.word	0x00000000
  53730c:	0094e588 	.word	0x0094e588
  537310:	00001950 	.word	0x00001950
  537314:	00002e28 	.word	0x00002e28
  537318:	e587100c 	str	r1, [r7, #12]
  53731c:	e5873010 	str	r3, [r7, #16]
  537320:	e5823964 	str	r3, [r2, #2404]
  537324:	e5823968 	str	r3, [r2, #2408]
  537328:	e582396c 	str	r3, [r2, #2412]
  53732c:	e5873020 	str	r3, [r7, #32]
  537330:	e5826950 	str	r6, [r2, #2384]
  537334:	e585100c 	str	r1, [r5, #12]
  537338:	e585c008 	str	ip, [r5, #8]
  53733c:	e5853010 	str	r3, [r5, #16]
  537340:	e5853014 	str	r3, [r5, #20]
  537344:	e5853018 	str	r3, [r5, #24]
  537348:	e5853020 	str	r3, [r5, #32]
  53734c:	e585301c 	str	r3, [r5, #28]
  537350:	e5826978 	str	r6, [r2, #2424]
  537354:	e582c9a8 	str	ip, [r2, #2472]
  537358:	e59dc02c 	ldr	ip, [sp, #44]
  53735c:	e58c1000 	str	r1, [ip]
  537360:	edc27a04 	fsts	s15, [r2, #16]
  537364:	e58249a0 	str	r4, [r2, #2464]
  537368:	e3e01000 	mvn	r1, #0	; 0x0
  53736c:	e5823074 	str	r3, [r2, #116]
  537370:	e5821078 	str	r1, [r2, #120]
  537374:	e58239b0 	str	r3, [r2, #2480]
  537378:	e58239b4 	str	r3, [r2, #2484]
  53737c:	e58239b8 	str	r3, [r2, #2488]
  537380:	e58239bc 	str	r3, [r2, #2492]
  537384:	e58239c0 	str	r3, [r2, #2496]
  537388:	e5c23008 	strb	r3, [r2, #8]
  53738c:	e5c23014 	strb	r3, [r2, #20]
  537390:	e5823000 	str	r3, [r2]
  537394:	e58233cc 	str	r3, [r2, #972]
  537398:	e58233d0 	str	r3, [r2, #976]
  53739c:	e58233d4 	str	r3, [r2, #980]
  5373a0:	e582370c 	str	r3, [r2, #1804]
  5373a4:	e5823710 	str	r3, [r2, #1808]
  5373a8:	e5823714 	str	r3, [r2, #1812]
  5373ac:	e5c23850 	strb	r3, [r2, #2128]
  5373b0:	e58239cc 	str	r3, [r2, #2508]
  5373b4:	e28dd030 	add	sp, sp, #48	; 0x30
  5373b8:	e8bd0ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp}
  5373bc:	e12fff1e 	bx	lr
