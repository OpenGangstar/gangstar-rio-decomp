/* _ZN8AirplaneC2Eb
 * Airplane::Airplane(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14246
 * Address: 0x004cfa04  Size: 0x188
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Airplane; source candidate from embedded path
 * Source file candidate: Airplane.cpp
 * Section: .text
 * Alias symbol indices: 14246
 * Status: analysis listing
 */

004cfa04 <_ZN8AirplaneC2Eb>:
  4cfa04:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  4cfa08:	e59f516c 	ldr	r5, [pc, #364]	; 4cfb7c <_ZN8AirplaneC2Eb+0x178>
  4cfa0c:	e1a04000 	mov	r4, r0
  4cfa10:	eb0528ed 	bl	619dcc <_ZN7VehicleC2Eb>
  4cfa14:	e59f0164 	ldr	r0, [pc, #356]	; 4cfb80 <_ZN8AirplaneC2Eb+0x17c>
  4cfa18:	e08f5005 	add	r5, pc, r5
  4cfa1c:	e59f2160 	ldr	r2, [pc, #352]	; 4cfb84 <_ZN8AirplaneC2Eb+0x180>
  4cfa20:	e300c848 	movw	ip, #2120	; 0x848
  4cfa24:	e3e06000 	mvn	r6, #0	; 0x0
  4cfa28:	e3e07000 	mvn	r7, #0	; 0x0
  4cfa2c:	e7950000 	ldr	r0, [r5, r0]
  4cfa30:	eddf7a50 	flds	s15, [pc, #320]
  4cfa34:	e7952002 	ldr	r2, [r5, r2]
  4cfa38:	e2803f79 	add	r3, r0, #484	; 0x1e4
  4cfa3c:	e5843004 	str	r3, [r4, #4]
  4cfa40:	e2822008 	add	r2, r2, #8	; 0x8
  4cfa44:	e5842840 	str	r2, [r4, #2112]
  4cfa48:	e5842868 	str	r2, [r4, #2152]
  4cfa4c:	e2800008 	add	r0, r0, #8	; 0x8
  4cfa50:	e18460fc 	strd	r6, [r4, ip]
  4cfa54:	e3a0ce87 	mov	ip, #2160	; 0x870
  4cfa58:	e59f1128 	ldr	r1, [pc, #296]	; 4cfb88 <_ZN8AirplaneC2Eb+0x184>
  4cfa5c:	e3a03000 	mov	r3, #0	; 0x0
  4cfa60:	e18460fc 	strd	r6, [r4, ip]
  4cfa64:	ee17ca90 	fmrs	ip, s15
  4cfa68:	e5840000 	str	r0, [r4]
  4cfa6c:	e3000898 	movw	r0, #2200	; 0x898
  4cfa70:	e584c83c 	str	ip, [r4, #2108]
  4cfa74:	e18460f0 	strd	r6, [r4, r0]
  4cfa78:	e3a00d23 	mov	r0, #2240	; 0x8c0
  4cfa7c:	e18460f0 	strd	r6, [r4, r0]
  4cfa80:	e1a00004 	mov	r0, r4
  4cfa84:	e584c81c 	str	ip, [r4, #2076]
  4cfa88:	e584c820 	str	ip, [r4, #2080]
  4cfa8c:	e584c824 	str	ip, [r4, #2084]
  4cfa90:	e584c828 	str	ip, [r4, #2088]
  4cfa94:	e300c938 	movw	ip, #2360	; 0x938
  4cfa98:	e5843838 	str	r3, [r4, #2104]
  4cfa9c:	e5843850 	str	r3, [r4, #2128]
  4cfaa0:	e5843854 	str	r3, [r4, #2132]
  4cfaa4:	e5843858 	str	r3, [r4, #2136]
  4cfaa8:	e584385c 	str	r3, [r4, #2140]
  4cfaac:	e5843860 	str	r3, [r4, #2144]
  4cfab0:	e5843878 	str	r3, [r4, #2168]
  4cfab4:	e584387c 	str	r3, [r4, #2172]
  4cfab8:	e5843880 	str	r3, [r4, #2176]
  4cfabc:	e5843884 	str	r3, [r4, #2180]
  4cfac0:	e5843888 	str	r3, [r4, #2184]
  4cfac4:	e58438a0 	str	r3, [r4, #2208]
  4cfac8:	e58438a4 	str	r3, [r4, #2212]
  4cfacc:	e58438a8 	str	r3, [r4, #2216]
  4cfad0:	e58438ac 	str	r3, [r4, #2220]
  4cfad4:	e58438b0 	str	r3, [r4, #2224]
  4cfad8:	e5842890 	str	r2, [r4, #2192]
  4cfadc:	e58438c8 	str	r3, [r4, #2248]
  4cfae0:	e58438cc 	str	r3, [r4, #2252]
  4cfae4:	e18460fc 	strd	r6, [r4, ip]
  4cfae8:	e300c8e8 	movw	ip, #2280	; 0x8e8
  4cfaec:	e7951001 	ldr	r1, [r5, r1]
  4cfaf0:	e18460fc 	strd	r6, [r4, ip]
  4cfaf4:	e3a0ce91 	mov	ip, #2320	; 0x910
  4cfaf8:	e281100c 	add	r1, r1, #12	; 0xc
  4cfafc:	e18460fc 	strd	r6, [r4, ip]
  4cfb00:	e3a0c001 	mov	ip, #1	; 0x1
  4cfb04:	e5842930 	str	r2, [r4, #2352]
  4cfb08:	e5c4c958 	strb	ip, [r4, #2392]
  4cfb0c:	e5c43962 	strb	r3, [r4, #2402]
  4cfb10:	e5841968 	str	r1, [r4, #2408]
  4cfb14:	e58438d0 	str	r3, [r4, #2256]
  4cfb18:	e58438d4 	str	r3, [r4, #2260]
  4cfb1c:	e58438d8 	str	r3, [r4, #2264]
  4cfb20:	e58428b8 	str	r2, [r4, #2232]
  4cfb24:	e58438f0 	str	r3, [r4, #2288]
  4cfb28:	e58438f4 	str	r3, [r4, #2292]
  4cfb2c:	e58438f8 	str	r3, [r4, #2296]
  4cfb30:	e58438fc 	str	r3, [r4, #2300]
  4cfb34:	e5843900 	str	r3, [r4, #2304]
  4cfb38:	e58428e0 	str	r2, [r4, #2272]
  4cfb3c:	e5843918 	str	r3, [r4, #2328]
  4cfb40:	e584391c 	str	r3, [r4, #2332]
  4cfb44:	e5843920 	str	r3, [r4, #2336]
  4cfb48:	e5843924 	str	r3, [r4, #2340]
  4cfb4c:	e5843928 	str	r3, [r4, #2344]
  4cfb50:	e5842908 	str	r2, [r4, #2312]
  4cfb54:	e5843940 	str	r3, [r4, #2368]
  4cfb58:	e5843944 	str	r3, [r4, #2372]
  4cfb5c:	e5843948 	str	r3, [r4, #2376]
  4cfb60:	e584394c 	str	r3, [r4, #2380]
  4cfb64:	e5843950 	str	r3, [r4, #2384]
  4cfb68:	e584395c 	str	r3, [r4, #2396]
  4cfb6c:	e5c43960 	strb	r3, [r4, #2400]
  4cfb70:	e5841964 	str	r1, [r4, #2404]
  4cfb74:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
  4cfb78:	00000000 	.word	0x00000000
  4cfb7c:	009b5a8c 	.word	0x009b5a8c
  4cfb80:	00003c18 	.word	0x00003c18
  4cfb84:	00002e28 	.word	0x00002e28
  4cfb88:	000041b8 	.word	0x000041b8
