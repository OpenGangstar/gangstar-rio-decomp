/* _ZN6MyMath24ComputeColorOffsetMatrixENS_6Vect3DES0_S0_S0_f
 * MyMath::ComputeColorOffsetMatrix(MyMath::Vect3D, MyMath::Vect3D, MyMath::Vect3D, MyMath::Vect3D, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22931
 * Address: 0x0038deb4  Size: 0x1110
 * Instruction mode: ARM
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMath
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22931
 * Status: analysis listing
 */

0038deb4 <_ZN6MyMath24ComputeColorOffsetMatrixENS_6Vect3DES0_S0_S0_f>:
  38deb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
  38deb8:	ed2d8b10 	vstmdb	sp!, {d8-d15}
  38debc:	e24dde4f 	sub	sp, sp, #1264	; 0x4f0
  38dec0:	ed9f8afd 	flds	s16, [pc, #1012]
  38dec4:	e24dd008 	sub	sp, sp, #8	; 0x8
  38dec8:	e1a06000 	mov	r6, r0
  38decc:	e28d7078 	add	r7, sp, #120	; 0x78
  38ded0:	e28d0fce 	add	r0, sp, #824	; 0x338
  38ded4:	e247c00c 	sub	ip, r7, #12	; 0xc
  38ded8:	eef0ea48 	fcpys	s29, s16
  38dedc:	e28d5fee 	add	r5, sp, #952	; 0x3b8
  38dee0:	e28d40b8 	add	r4, sp, #184	; 0xb8
  38dee4:	e88c000e 	stm	ip, {r1, r2, r3}
  38dee8:	e3001fdb 	movw	r1, #4059	; 0xfdb
  38deec:	e3431f49 	movt	r1, #16201	; 0x3f49
  38def0:	eef08a48 	fcpys	s17, s16
  38def4:	ebfffcd7 	bl	38d258 <_ZN6MyMath10GetXRotMatEf>
  38def8:	e3081ffa 	movw	r1, #36858	; 0x8ffa
  38defc:	e28d0fbe 	add	r0, sp, #760	; 0x2f8
  38df00:	e34b1f1d 	movt	r1, #48925	; 0xbf1d
  38df04:	ed9d9add 	flds	s18, [sp, #884]
  38df08:	eddd7ace 	flds	s15, [sp, #824]
  38df0c:	ed8d9afd 	fsts	s18, [sp, #1012]
  38df10:	edcd7aee 	fsts	s15, [sp, #952]
  38df14:	eddd7acf 	flds	s15, [sp, #828]
  38df18:	edcd7aef 	fsts	s15, [sp, #956]
  38df1c:	eddd7ad0 	flds	s15, [sp, #832]
  38df20:	edcd7af0 	fsts	s15, [sp, #960]
  38df24:	eddd7ad1 	flds	s15, [sp, #836]
  38df28:	edcd7af1 	fsts	s15, [sp, #964]
  38df2c:	eddd7ad2 	flds	s15, [sp, #840]
  38df30:	edcd7af2 	fsts	s15, [sp, #968]
  38df34:	eddd7ad3 	flds	s15, [sp, #844]
  38df38:	edcd7af3 	fsts	s15, [sp, #972]
  38df3c:	eddd7ad4 	flds	s15, [sp, #848]
  38df40:	edcd7af4 	fsts	s15, [sp, #976]
  38df44:	eddd7ad5 	flds	s15, [sp, #852]
  38df48:	edcd7af5 	fsts	s15, [sp, #980]
  38df4c:	eddd7ad6 	flds	s15, [sp, #856]
  38df50:	edcd7af6 	fsts	s15, [sp, #984]
  38df54:	eddd7ad7 	flds	s15, [sp, #860]
  38df58:	edcd7af7 	fsts	s15, [sp, #988]
  38df5c:	eddd7ad8 	flds	s15, [sp, #864]
  38df60:	edcd7af8 	fsts	s15, [sp, #992]
  38df64:	eddd7ad9 	flds	s15, [sp, #868]
  38df68:	edcd7af9 	fsts	s15, [sp, #996]
  38df6c:	eddd7ada 	flds	s15, [sp, #872]
  38df70:	edcd7afa 	fsts	s15, [sp, #1000]
  38df74:	eddd7adb 	flds	s15, [sp, #876]
  38df78:	edcd7afb 	fsts	s15, [sp, #1004]
  38df7c:	eddd7adc 	flds	s15, [sp, #880]
  38df80:	edcd7afc 	fsts	s15, [sp, #1008]
  38df84:	ebfffd56 	bl	38d4e4 <_ZN6MyMath10GetYRotMatEf>
  38df88:	eeb07a48 	fcpys	s14, s16
  38df8c:	ed9d5abe 	flds	s10, [sp, #760]
  38df90:	eddd2aee 	flds	s5, [sp, #952]
  38df94:	ed9ddac2 	flds	s26, [sp, #776]
  38df98:	eddd1aef 	flds	s3, [sp, #956]
  38df9c:	ed9d0aca 	flds	s0, [sp, #808]
  38dfa0:	ed9d1acc 	flds	s2, [sp, #816]
  38dfa4:	ee027a85 	fmacs	s14, s5, s10
  38dfa8:	ed9dbac6 	flds	s22, [sp, #792]
  38dfac:	eddd5abf 	flds	s11, [sp, #764]
  38dfb0:	ed9deac0 	flds	s28, [sp, #768]
  38dfb4:	ed9d6ac1 	flds	s12, [sp, #772]
  38dfb8:	edddcac3 	flds	s25, [sp, #780]
  38dfbc:	ed9dcac4 	flds	s24, [sp, #784]
  38dfc0:	eddddac5 	flds	s27, [sp, #788]
  38dfc4:	edddaac7 	flds	s21, [sp, #796]
  38dfc8:	ed9daac8 	flds	s20, [sp, #800]
  38dfcc:	edddbac9 	flds	s23, [sp, #804]
  38dfd0:	eddd0acb 	flds	s1, [sp, #812]
  38dfd4:	eddd9acd 	flds	s19, [sp, #820]
  38dfd8:	ed8d0aea 	fsts	s0, [sp, #936]
  38dfdc:	ed8d1aec 	fsts	s2, [sp, #944]
  38dfe0:	ed8d5ade 	fsts	s10, [sp, #888]
  38dfe4:	edcd5adf 	fsts	s11, [sp, #892]
  38dfe8:	ed8deae0 	fsts	s28, [sp, #896]
  38dfec:	ed8d6ae1 	fsts	s12, [sp, #900]
  38dff0:	ed8ddae2 	fsts	s26, [sp, #904]
  38dff4:	edcdcae3 	fsts	s25, [sp, #908]
  38dff8:	ed8dcae4 	fsts	s24, [sp, #912]
  38dffc:	edcddae5 	fsts	s27, [sp, #916]
  38e000:	ed8dbae6 	fsts	s22, [sp, #920]
  38e004:	edcdaae7 	fsts	s21, [sp, #924]
  38e008:	ed8daae8 	fsts	s20, [sp, #928]
  38e00c:	edcdbae9 	fsts	s23, [sp, #932]
  38e010:	edcd0aeb 	fsts	s1, [sp, #940]
  38e014:	edcd9aed 	fsts	s19, [sp, #948]
  38e018:	ed9d2af0 	flds	s4, [sp, #960]
  38e01c:	edddfaf6 	flds	s31, [sp, #984]
  38e020:	ed9d3af1 	flds	s6, [sp, #964]
  38e024:	eddd7afa 	flds	s15, [sp, #1000]
  38e028:	ed9d4af2 	flds	s8, [sp, #968]
  38e02c:	ed9dfafb 	flds	s30, [sp, #1004]
  38e030:	e28d0f9e 	add	r0, sp, #632	; 0x278
  38e034:	ee017a8d 	fmacs	s14, s3, s26
  38e038:	ee027a0b 	fmacs	s14, s4, s22
  38e03c:	eeb02a48 	fcpys	s4, s16
  38e040:	ee037a00 	fmacs	s14, s6, s0
  38e044:	ee0f2a86 	fmacs	s4, s31, s12
  38e048:	ed8d7aae 	fsts	s14, [sp, #696]
  38e04c:	ee173a10 	fmrs	r3, s14
  38e050:	e58d34b8 	str	r3, [sp, #1208]
  38e054:	eeb03a48 	fcpys	s6, s16
  38e058:	eef03a48 	fcpys	s7, s16
  38e05c:	ee073a8e 	fmacs	s6, s15, s28
  38e060:	ee423a8e 	fmacs	s7, s5, s28
  38e064:	ee44ea0e 	fmacs	s29, s8, s28
  38e068:	eef01a48 	fcpys	s3, s16
  38e06c:	eef04a48 	fcpys	s9, s16
  38e070:	ee421a86 	fmacs	s3, s5, s12
  38e074:	ee478a86 	fmacs	s17, s15, s12
  38e078:	ee444a06 	fmacs	s9, s8, s12
  38e07c:	eef06a48 	fcpys	s13, s16
  38e080:	eeb06a42 	fcpys	s12, s4
  38e084:	eeb07a48 	fcpys	s14, s16
  38e088:	eeb02a48 	fcpys	s4, s16
  38e08c:	ee476a85 	fmacs	s13, s15, s10
  38e090:	ee077aa5 	fmacs	s14, s15, s11
  38e094:	ee022aa5 	fmacs	s4, s5, s11
  38e098:	eef07a43 	fcpys	s15, s6
  38e09c:	eef02a63 	fcpys	s5, s7
  38e0a0:	eeb03a48 	fcpys	s6, s16
  38e0a4:	eef03a48 	fcpys	s7, s16
  38e0a8:	ee043a05 	fmacs	s6, s8, s10
  38e0ac:	ee443a25 	fmacs	s7, s8, s11
  38e0b0:	eeb04a6e 	fcpys	s8, s29
  38e0b4:	eef0ea48 	fcpys	s29, s16
  38e0b8:	ee4fea85 	fmacs	s29, s31, s10
  38e0bc:	eeb05a6e 	fcpys	s10, s29
  38e0c0:	eef0ea48 	fcpys	s29, s16
  38e0c4:	ee4feaa5 	fmacs	s29, s31, s11
  38e0c8:	eef05a6e 	fcpys	s11, s29
  38e0cc:	eef0ea48 	fcpys	s29, s16
  38e0d0:	ee4fea8e 	fmacs	s29, s31, s28
  38e0d4:	edddfaef 	flds	s31, [sp, #956]
  38e0d8:	ee4f1aad 	fmacs	s3, s31, s27
  38e0dc:	edddfaf7 	flds	s31, [sp, #988]
  38e0e0:	ee4f8a2d 	fmacs	s17, s30, s27
  38e0e4:	ee0f6aad 	fmacs	s12, s31, s27
  38e0e8:	ee4f6a0d 	fmacs	s13, s30, s26
  38e0ec:	ee0f7a2c 	fmacs	s14, s30, s25
  38e0f0:	ee4f7a0c 	fmacs	s15, s30, s24
  38e0f4:	ed9dfaf0 	flds	s30, [sp, #960]
  38e0f8:	ee0f5a8d 	fmacs	s10, s31, s26
  38e0fc:	ee4f5aac 	fmacs	s11, s31, s25
  38e100:	ee4f1a2b 	fmacs	s3, s30, s23
  38e104:	eeb0ea6e 	fcpys	s28, s29
  38e108:	edddeaf3 	flds	s29, [sp, #972]
  38e10c:	ee4e4aad 	fmacs	s9, s29, s27
  38e110:	eddddaef 	flds	s27, [sp, #956]
  38e114:	ee0e3a8d 	fmacs	s6, s29, s26
  38e118:	ed9ddaf5 	flds	s26, [sp, #980]
  38e11c:	ee0d2aac 	fmacs	s4, s27, s25
  38e120:	ee4d2a8c 	fmacs	s5, s27, s24
  38e124:	ee4e3aac 	fmacs	s7, s29, s25
  38e128:	edddcaf1 	flds	s25, [sp, #964]
  38e12c:	ee0e4a8c 	fmacs	s8, s29, s24
  38e130:	edddeafc 	flds	s29, [sp, #1008]
  38e134:	ee491aac 	fmacs	s3, s19, s25
  38e138:	ee0fea8c 	fmacs	s28, s31, s24
  38e13c:	edddfaf4 	flds	s31, [sp, #976]
  38e140:	ed9dcaf8 	flds	s24, [sp, #992]
  38e144:	ee113a90 	fmrs	r3, s3
  38e148:	edcd1ab1 	fsts	s3, [sp, #708]
  38e14c:	eddd1af9 	flds	s3, [sp, #996]
  38e150:	e58d34c4 	str	r3, [sp, #1220]
  38e154:	ee4e8aab 	fmacs	s17, s29, s23
  38e158:	ee4f4aab 	fmacs	s9, s31, s23
  38e15c:	ee0c6a2b 	fmacs	s12, s24, s23
  38e160:	ee4e6a8b 	fmacs	s13, s29, s22
  38e164:	ee0e7aaa 	fmacs	s14, s29, s21
  38e168:	ee4e7a8a 	fmacs	s15, s29, s20
  38e16c:	ee0f2a2a 	fmacs	s4, s30, s21
  38e170:	ee4f2a0a 	fmacs	s5, s30, s20
  38e174:	ee0f3a8b 	fmacs	s6, s31, s22
  38e178:	ee4f3aaa 	fmacs	s7, s31, s21
  38e17c:	ee0f4a8a 	fmacs	s8, s31, s20
  38e180:	ee0c5a0b 	fmacs	s10, s24, s22
  38e184:	ee4c5a2a 	fmacs	s11, s24, s21
  38e188:	ee498a89 	fmacs	s17, s19, s18
  38e18c:	ee494a8d 	fmacs	s9, s19, s26
  38e190:	edcd8abd 	fsts	s17, [sp, #756]
  38e194:	ee096aa1 	fmacs	s12, s19, s3
  38e198:	edcd4ab5 	fsts	s9, [sp, #724]
  38e19c:	ee496a00 	fmacs	s13, s18, s0
  38e1a0:	ed8d6ab9 	fsts	s12, [sp, #740]
  38e1a4:	ee097a20 	fmacs	s14, s18, s1
  38e1a8:	edcd6aba 	fsts	s13, [sp, #744]
  38e1ac:	ee497a01 	fmacs	s15, s18, s2
  38e1b0:	ed8d7abb 	fsts	s14, [sp, #748]
  38e1b4:	ee0c2aa0 	fmacs	s4, s25, s1
  38e1b8:	edcd7abc 	fsts	s15, [sp, #752]
  38e1bc:	ee4c2a81 	fmacs	s5, s25, s2
  38e1c0:	ee123a10 	fmrs	r3, s4
  38e1c4:	ed8d2aaf 	fsts	s4, [sp, #700]
  38e1c8:	e58d34bc 	str	r3, [sp, #1212]
  38e1cc:	ee0d3a00 	fmacs	s6, s26, s0
  38e1d0:	ee128a90 	fmrs	r8, s5
  38e1d4:	edcd2ab0 	fsts	s5, [sp, #704]
  38e1d8:	e58d84c0 	str	r8, [sp, #1216]
  38e1dc:	ee4d3a20 	fmacs	s7, s26, s1
  38e1e0:	ee13ea10 	fmrs	lr, s6
  38e1e4:	ed8d3ab2 	fsts	s6, [sp, #712]
  38e1e8:	e58de4c8 	str	lr, [sp, #1224]
  38e1ec:	ee14ea90 	fmrs	lr, s9
  38e1f0:	ee0d4a01 	fmacs	s8, s26, s2
  38e1f4:	ee133a90 	fmrs	r3, s7
  38e1f8:	e58d34cc 	str	r3, [sp, #1228]
  38e1fc:	edcd3ab3 	fsts	s7, [sp, #716]
  38e200:	e58de4d4 	str	lr, [sp, #1236]
  38e204:	ee015a80 	fmacs	s10, s3, s0
  38e208:	ee148a10 	fmrs	r8, s8
  38e20c:	e58d84d0 	str	r8, [sp, #1232]
  38e210:	ed8d4ab4 	fsts	s8, [sp, #720]
  38e214:	ee415aa0 	fmacs	s11, s3, s1
  38e218:	ed8d5ab6 	fsts	s10, [sp, #728]
  38e21c:	ee153a10 	fmrs	r3, s10
  38e220:	ed9d5a1b 	flds	s10, [sp, #108]
  38e224:	e58d34d8 	str	r3, [sp, #1240]
  38e228:	ee163a10 	fmrs	r3, s12
  38e22c:	e58d34e4 	str	r3, [sp, #1252]
  38e230:	ee173a90 	fmrs	r3, s15
  38e234:	eddf7a21 	flds	s15, [pc, #132]
  38e238:	e58d34f0 	str	r3, [sp, #1264]
  38e23c:	edcd5ab7 	fsts	s11, [sp, #732]
  38e240:	ee158a90 	fmrs	r8, s11
  38e244:	eddf5a1e 	flds	s11, [pc, #120]
  38e248:	ee655a25 	fmuls	s11, s10, s11
  38e24c:	e58d84dc 	str	r8, [sp, #1244]
  38e250:	ee168a90 	fmrs	r8, s13
  38e254:	e58d84e8 	str	r8, [sp, #1256]
  38e258:	ee188a90 	fmrs	r8, s17
  38e25c:	e58d84f4 	str	r8, [sp, #1268]
  38e260:	e28d8e4b 	add	r8, sp, #1200	; 0x4b0
  38e264:	e288800c 	add	r8, r8, #12	; 0xc
  38e268:	ee0cea0a 	fmacs	s28, s24, s20
  38e26c:	eec50aa7 	fdivs	s1, s11, s15
  38e270:	ee01ea81 	fmacs	s28, s3, s2
  38e274:	ee101a90 	fmrs	r1, s1
  38e278:	ed8deab8 	fsts	s28, [sp, #736]
  38e27c:	ee1eea10 	fmrs	lr, s28
  38e280:	e58de4e0 	str	lr, [sp, #1248]
  38e284:	ee17ea10 	fmrs	lr, s14
  38e288:	e58de4ec 	str	lr, [sp, #1260]
  38e28c:	ebfffb4e 	bl	38cfcc <_ZN6MyMath10GetZRotMatEf>
  38e290:	e28d3e4b 	add	r3, sp, #1200	; 0x4b0
  38e294:	eeb04a48 	fcpys	s8, s16
  38e298:	e2833008 	add	r3, r3, #8	; 0x8
  38e29c:	ed93ca00 	flds	s24, [r3]
  38e2a0:	e28d3d13 	add	r3, sp, #1216	; 0x4c0
  38e2a4:	ed9d7a9e 	flds	s14, [sp, #632]
  38e2a8:	e2833008 	add	r3, r3, #8	; 0x8
  38e2ac:	ed931a00 	flds	s2, [r3]
  38e2b0:	e28d3e4e 	add	r3, sp, #1248	; 0x4e0
  38e2b4:	ee0c4a07 	fmacs	s8, s24, s14
  38e2b8:	ea000002 	b	38e2c8 <_ZN6MyMath24ComputeColorOffsetMatrixENS_6Vect3DES0_S0_S0_f+0x414>
  38e2bc:	00000000 	.word	0x00000000
  38e2c0:	43340000 	.word	0x43340000
  38e2c4:	40490fdb 	.word	0x40490fdb
  38e2c8:	e2833008 	add	r3, r3, #8	; 0x8
  38e2cc:	edd30a00 	flds	s1, [r3]
  38e2d0:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  38e2d4:	ed9dda9f 	flds	s26, [sp, #636]
  38e2d8:	eddddaa2 	flds	s27, [sp, #648]
  38e2dc:	edddaaa0 	flds	s21, [sp, #640]
  38e2e0:	ed9dbaa3 	flds	s22, [sp, #652]
  38e2e4:	edddbaa6 	flds	s23, [sp, #664]
  38e2e8:	eddd1aa1 	flds	s3, [sp, #644]
  38e2ec:	eddd9aa4 	flds	s19, [sp, #656]
  38e2f0:	ed9daaa7 	flds	s20, [sp, #668]
  38e2f4:	edddfaaa 	flds	s31, [sp, #680]
  38e2f8:	eddd2aa5 	flds	s5, [sp, #660]
  38e2fc:	eddd3aa8 	flds	s7, [sp, #672]
  38e300:	eddd4aa9 	flds	s9, [sp, #676]
  38e304:	ed9d3aab 	flds	s6, [sp, #684]
  38e308:	ed9d5aac 	flds	s10, [sp, #688]
  38e30c:	eddd5aad 	flds	s11, [sp, #692]
  38e310:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  38e314:	edd8ca00 	flds	s25, [r8]
  38e318:	e28d8e4d 	add	r8, sp, #1232	; 0x4d0
  38e31c:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  38e320:	e2888008 	add	r8, r8, #8	; 0x8
  38e324:	ed989a00 	flds	s18, [r8]
  38e328:	e28d8d13 	add	r8, sp, #1216	; 0x4c0
  38e32c:	ed980a00 	flds	s0, [r8]
  38e330:	e28dcfde 	add	ip, sp, #888	; 0x378
  38e334:	e28d8e56 	add	r8, sp, #1376	; 0x560
  38e338:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  38e33c:	e8b5000f 	ldm	r5!, {r0, r1, r2, r3}
  38e340:	eeb02a48 	fcpys	s4, s16
  38e344:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  38e348:	ee092a07 	fmacs	s4, s18, s14
  38e34c:	e895000f 	ldm	r5, {r0, r1, r2, r3}
  38e350:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38e354:	e1a04007 	mov	r4, r7
  38e358:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  38e35c:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  38e360:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  38e364:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  38e368:	eeb06a48 	fcpys	s12, s16
  38e36c:	e8bc000f 	ldm	ip!, {r0, r1, r2, r3}
  38e370:	ee016a07 	fmacs	s12, s2, s14
  38e374:	e8a4000f 	stmia	r4!, {r0, r1, r2, r3}
  38e378:	e89c000f 	ldm	ip, {r0, r1, r2, r3}
  38e37c:	e884000f 	stm	r4, {r0, r1, r2, r3}
  38e380:	e59d34ec 	ldr	r3, [sp, #1260]
  38e384:	ee0e3a10 	fmsr	s28, r3
  38e388:	e59d34cc 	ldr	r3, [sp, #1228]
  38e38c:	e1a00006 	mov	r0, r6
  38e390:	ee0c4aad 	fmacs	s8, s25, s27
  38e394:	eef06a48 	fcpys	s13, s16
  38e398:	ee406a87 	fmacs	s13, s1, s14
  38e39c:	eeb07a42 	fcpys	s14, s4
  38e3a0:	ee023a10 	fmsr	s4, r3
  38e3a4:	e59d34dc 	ldr	r3, [sp, #1244]
  38e3a8:	ee026a2d 	fmacs	s12, s4, s27
  38e3ac:	ee023a10 	fmsr	s4, r3
  38e3b0:	e59d34c4 	ldr	r3, [sp, #1220]
  38e3b4:	ee027a2d 	fmacs	s14, s4, s27
  38e3b8:	eeb02a48 	fcpys	s4, s16
  38e3bc:	ee004a2b 	fmacs	s8, s0, s23
  38e3c0:	ee092a0d 	fmacs	s4, s18, s26
  38e3c4:	eeb0fa48 	fcpys	s30, s16
  38e3c8:	ee0cfa0d 	fmacs	s30, s24, s26
  38e3cc:	ee4e6a2d 	fmacs	s13, s28, s27
  38e3d0:	eeb0ea48 	fcpys	s28, s16
  38e3d4:	eef0da48 	fcpys	s27, s16
  38e3d8:	ee00ea8d 	fmacs	s28, s1, s26
  38e3dc:	ee41da0d 	fmacs	s27, s2, s26
  38e3e0:	eeb0da42 	fcpys	s26, s4
  38e3e4:	ee023a10 	fmsr	s4, r3
  38e3e8:	e59d34f0 	ldr	r3, [sp, #1264]
  38e3ec:	ee024a2f 	fmacs	s8, s4, s31
  38e3f0:	eeb02a48 	fcpys	s4, s16
  38e3f4:	ee0cfa8b 	fmacs	s30, s25, s22
  38e3f8:	ee0c2a21 	fmacs	s4, s24, s3
  38e3fc:	eef0ea48 	fcpys	s29, s16
  38e400:	ee00fa0a 	fmacs	s30, s0, s20
  38e404:	ee4cea2a 	fmacs	s29, s24, s21
  38e408:	eeb0ca42 	fcpys	s24, s4
  38e40c:	ee023a10 	fmsr	s4, r3
  38e410:	e59d34ec 	ldr	r3, [sp, #1260]
  38e414:	ee426a2b 	fmacs	s13, s4, s23
  38e418:	ee023a10 	fmsr	s4, r3
  38e41c:	e59d34d0 	ldr	r3, [sp, #1232]
  38e420:	ee02ea0b 	fmacs	s28, s4, s22
  38e424:	ee023a10 	fmsr	s4, r3
  38e428:	e59d34cc 	ldr	r3, [sp, #1228]
  38e42c:	ee026a2b 	fmacs	s12, s4, s23
  38e430:	ee023a10 	fmsr	s4, r3
  38e434:	e59d34e0 	ldr	r3, [sp, #1248]
  38e438:	ee42da0b 	fmacs	s27, s4, s22
  38e43c:	ee023a10 	fmsr	s4, r3
  38e440:	e59d34dc 	ldr	r3, [sp, #1244]
  38e444:	ee027a2b 	fmacs	s14, s4, s23
  38e448:	ee023a10 	fmsr	s4, r3
  38e44c:	e59d34c4 	ldr	r3, [sp, #1220]
  38e450:	ee02da0b 	fmacs	s26, s4, s22
  38e454:	eef0ba48 	fcpys	s23, s16
  38e458:	eeb02a48 	fcpys	s4, s16
  38e45c:	ee40baaa 	fmacs	s23, s1, s21
  38e460:	ee092a2a 	fmacs	s4, s18, s21
  38e464:	ee4ceaa9 	fmacs	s29, s25, s19
  38e468:	ee0ccaa2 	fmacs	s24, s25, s5
  38e46c:	ee0c3a90 	fmsr	s25, r3
  38e470:	e59d34f0 	ldr	r3, [sp, #1264]
  38e474:	ee0cfa83 	fmacs	s30, s25, s6
  38e478:	eeb0ba48 	fcpys	s22, s16
  38e47c:	eef0ca48 	fcpys	s25, s16
  38e480:	ee01ba2a 	fmacs	s22, s2, s21
  38e484:	eef0aa42 	fcpys	s21, s4
  38e488:	ed9d2a1e 	flds	s4, [sp, #120]
  38e48c:	ee44ca02 	fmacs	s25, s8, s4
  38e490:	ee023a10 	fmsr	s4, r3
  38e494:	e59d34ec 	ldr	r3, [sp, #1260]
  38e498:	ee02ea0a 	fmacs	s28, s4, s20
  38e49c:	ee023a10 	fmsr	s4, r3
  38e4a0:	e59d34d4 	ldr	r3, [sp, #1236]
  38e4a4:	ee42ba29 	fmacs	s23, s4, s19
  38e4a8:	eeb02a48 	fcpys	s4, s16
  38e4ac:	ee002aa1 	fmacs	s4, s1, s3
  38e4b0:	eef00a42 	fcpys	s1, s4
  38e4b4:	ee023a10 	fmsr	s4, r3
  38e4b8:	e59d34e4 	ldr	r3, [sp, #1252]
  38e4bc:	ee026a2f 	fmacs	s12, s4, s31
  38e4c0:	ee023a10 	fmsr	s4, r3
  38e4c4:	e59d34d0 	ldr	r3, [sp, #1232]
  38e4c8:	ee027a2f 	fmacs	s14, s4, s31
  38e4cc:	ee023a10 	fmsr	s4, r3
  38e4d0:	e59d34cc 	ldr	r3, [sp, #1228]
  38e4d4:	ee42da0a 	fmacs	s27, s4, s20
  38e4d8:	ee023a10 	fmsr	s4, r3
  38e4dc:	e59d34e0 	ldr	r3, [sp, #1248]
  38e4e0:	ee02ba29 	fmacs	s22, s4, s19
  38e4e4:	eeb02a48 	fcpys	s4, s16
  38e4e8:	ee012a21 	fmacs	s4, s2, s3
  38e4ec:	ee486aaf 	fmacs	s13, s17, s31
  38e4f0:	ee0f3a90 	fmsr	s31, r3
  38e4f4:	e59d34dc 	ldr	r3, [sp, #1244]
  38e4f8:	eeb01a42 	fcpys	s2, s4
  38e4fc:	ee023a10 	fmsr	s4, r3
  38e500:	e59d34c4 	ldr	r3, [sp, #1220]
  38e504:	ee42aa29 	fmacs	s21, s4, s19
  38e508:	eeb02a48 	fcpys	s4, s16
  38e50c:	ee40ea23 	fmacs	s29, s0, s7
  38e510:	ee092a21 	fmacs	s4, s18, s3
  38e514:	ee093a10 	fmsr	s18, r3
  38e518:	e59d34ec 	ldr	r3, [sp, #1260]
  38e51c:	ee0fda8a 	fmacs	s26, s31, s20
  38e520:	ee0f3a90 	fmsr	s31, r3
  38e524:	e59d34cc 	ldr	r3, [sp, #1228]
  38e528:	ee49ea05 	fmacs	s29, s18, s10
  38e52c:	ed9d9a22 	flds	s18, [sp, #136]
  38e530:	ee00ca24 	fmacs	s24, s0, s9
  38e534:	eef01a42 	fcpys	s3, s4
  38e538:	ed9d2a1f 	flds	s4, [sp, #124]
  38e53c:	eeb0aa48 	fcpys	s20, s16
  38e540:	ee4fca02 	fmacs	s25, s30, s4
  38e544:	ee023a10 	fmsr	s4, r3
  38e548:	e59d34dc 	ldr	r3, [sp, #1244]
  38e54c:	ee04aa09 	fmacs	s20, s8, s18
  38e550:	eef09a48 	fcpys	s19, s16
  38e554:	eeb09a48 	fcpys	s18, s16
  38e558:	eeb00a48 	fcpys	s0, s16
  38e55c:	ee08ea83 	fmacs	s28, s17, s6
  38e560:	ee021a22 	fmacs	s2, s4, s5
  38e564:	ee023a10 	fmsr	s4, r3
  38e568:	e59d34f0 	ldr	r3, [sp, #1264]
  38e56c:	ee421a22 	fmacs	s3, s4, s5
  38e570:	ee023a10 	fmsr	s4, r3
  38e574:	e59d34d4 	ldr	r3, [sp, #1236]
  38e578:	ee42ba23 	fmacs	s23, s4, s7
  38e57c:	ee023a10 	fmsr	s4, r3
  38e580:	e59d34e4 	ldr	r3, [sp, #1252]
  38e584:	ee42da03 	fmacs	s27, s4, s6
  38e588:	ee023a10 	fmsr	s4, r3
  38e58c:	e59d34d0 	ldr	r3, [sp, #1232]
  38e590:	ee02da03 	fmacs	s26, s4, s6
  38e594:	ee023a10 	fmsr	s4, r3
  38e598:	e59d34e0 	ldr	r3, [sp, #1248]
  38e59c:	ed9d3a26 	flds	s6, [sp, #152]
  38e5a0:	ee02ba23 	fmacs	s22, s4, s7
  38e5a4:	ee023a10 	fmsr	s4, r3
  38e5a8:	e59d34c4 	ldr	r3, [sp, #1220]
  38e5ac:	ee42aa23 	fmacs	s21, s4, s7
  38e5b0:	ed9d2a1e 	flds	s4, [sp, #120]
  38e5b4:	ee469a82 	fmacs	s19, s13, s4
  38e5b8:	ee069a02 	fmacs	s18, s12, s4
  38e5bc:	ee070a02 	fmacs	s0, s14, s4
  38e5c0:	ed9d2a20 	flds	s4, [sp, #128]
  38e5c4:	ee4f0aa2 	fmacs	s1, s31, s5
  38e5c8:	ee023a90 	fmsr	s5, r3
  38e5cc:	e59d34f0 	ldr	r3, [sp, #1264]
  38e5d0:	ee033a90 	fmsr	s7, r3
  38e5d4:	e59d34d0 	ldr	r3, [sp, #1232]
  38e5d8:	edddfa24 	flds	s31, [sp, #144]
  38e5dc:	ee05caa2 	fmacs	s24, s11, s5
  38e5e0:	eddd2a23 	flds	s5, [sp, #140]
  38e5e4:	ee4eca82 	fmacs	s25, s29, s4
  38e5e8:	ee0faa22 	fmacs	s20, s30, s5
  38e5ec:	ee023a90 	fmsr	s5, r3
  38e5f0:	e59d34e0 	ldr	r3, [sp, #1248]
  38e5f4:	eeb02a48 	fcpys	s4, s16
  38e5f8:	ee021aa4 	fmacs	s2, s5, s9
  38e5fc:	ee023a90 	fmsr	s5, r3
  38e600:	e59d34d4 	ldr	r3, [sp, #1236]
  38e604:	ee042a03 	fmacs	s4, s8, s6
  38e608:	ee033a10 	fmsr	s6, r3
  38e60c:	e59d34e4 	ldr	r3, [sp, #1252]
  38e610:	ee421aa4 	fmacs	s3, s5, s9
  38e614:	eddd2a1f 	flds	s5, [sp, #124]
  38e618:	ee4e9a22 	fmacs	s19, s28, s5
  38e61c:	ee023a90 	fmsr	s5, r3
  38e620:	e59d34d4 	ldr	r3, [sp, #1236]
  38e624:	ee42aa85 	fmacs	s21, s5, s10
  38e628:	eddd2a1f 	flds	s5, [sp, #124]
  38e62c:	ee0d9aa2 	fmacs	s18, s27, s5
  38e630:	ee0d0a22 	fmacs	s0, s26, s5
  38e634:	eef02a48 	fcpys	s5, s16
  38e638:	ee03ba05 	fmacs	s22, s6, s10
  38e63c:	ed9d3a22 	flds	s6, [sp, #136]
  38e640:	ee462a83 	fmacs	s5, s13, s6
  38e644:	eeb03a48 	fcpys	s6, s16
  38e648:	ee48ba85 	fmacs	s23, s17, s10
  38e64c:	ed9d5a21 	flds	s10, [sp, #132]
  38e650:	ee430aa4 	fmacs	s1, s7, s9
  38e654:	eddd3a22 	flds	s7, [sp, #136]
  38e658:	eddd4a22 	flds	s9, [sp, #136]
  38e65c:	ee4cca05 	fmacs	s25, s24, s10
  38e660:	ee063a23 	fmacs	s6, s12, s7
  38e664:	eeb05a48 	fcpys	s10, s16
  38e668:	eef03a48 	fcpys	s7, s16
  38e66c:	ee0eaaaf 	fmacs	s20, s29, s31
  38e670:	edddfa2a 	flds	s31, [sp, #168]
  38e674:	ee473a24 	fmacs	s7, s14, s9
  38e678:	eddd4a27 	flds	s9, [sp, #156]
  38e67c:	ee045a2f 	fmacs	s10, s8, s31
  38e680:	edddfa2b 	flds	s31, [sp, #172]
  38e684:	ee0f2a24 	fmacs	s4, s30, s9
  38e688:	ee043a90 	fmsr	s9, r3
  38e68c:	e59d34e4 	ldr	r3, [sp, #1252]
  38e690:	ee051aa4 	fmacs	s2, s11, s9
  38e694:	ee043a90 	fmsr	s9, r3
  38e698:	e28d3e56 	add	r3, sp, #1376	; 0x560
  38e69c:	e2833008 	add	r3, r3, #8	; 0x8
  38e6a0:	ee451aa4 	fmacs	s3, s11, s9
  38e6a4:	eddd4a20 	flds	s9, [sp, #128]
  38e6a8:	eeb04a45 	fcpys	s8, s10
  38e6ac:	ed9d5a23 	flds	s10, [sp, #140]
  38e6b0:	ee4b9aa4 	fmacs	s19, s23, s9
  38e6b4:	ee4e2a05 	fmacs	s5, s28, s10
  38e6b8:	ee0b9a24 	fmacs	s18, s22, s9
  38e6bc:	ee0d3a85 	fmacs	s6, s27, s10
  38e6c0:	ee0a0aa4 	fmacs	s0, s21, s9
  38e6c4:	ee4d3a05 	fmacs	s7, s26, s10
  38e6c8:	eef04a48 	fcpys	s9, s16
  38e6cc:	eeb05a48 	fcpys	s10, s16
  38e6d0:	ee450aa8 	fmacs	s1, s11, s17
  38e6d4:	eddd5a26 	flds	s11, [sp, #152]
  38e6d8:	eddd8a26 	flds	s17, [sp, #152]
  38e6dc:	ee464aa5 	fmacs	s9, s13, s11
  38e6e0:	ee065a25 	fmacs	s10, s12, s11
  38e6e4:	ee0f4a2f 	fmacs	s8, s30, s31
  38e6e8:	ed9dfa28 	flds	s30, [sp, #160]
  38e6ec:	eef05a48 	fcpys	s11, s16
  38e6f0:	eef0fa48 	fcpys	s31, s16
  38e6f4:	ee475a28 	fmacs	s11, s14, s17
  38e6f8:	eddd8a25 	flds	s17, [sp, #148]
  38e6fc:	ee0caa28 	fmacs	s20, s24, s17
  38e700:	eddd8a2e 	flds	s17, [sp, #184]
  38e704:	ee4cfaa8 	fmacs	s31, s25, s17
  38e708:	ee0e2a8f 	fmacs	s4, s29, s30
  38e70c:	edcdfa0a 	fsts	s31, [sp, #40]
  38e710:	ed9dfa21 	flds	s30, [sp, #132]
  38e714:	edddfa24 	flds	s31, [sp, #144]
  38e718:	eddd8a27 	flds	s17, [sp, #156]
  38e71c:	ee409a8f 	fmacs	s19, s1, s30
  38e720:	eeb0fa48 	fcpys	s30, s16
  38e724:	ee4b2aaf 	fmacs	s5, s23, s31
  38e728:	edddfa2a 	flds	s31, [sp, #168]
  38e72c:	ee06faaf 	fmacs	s30, s13, s31
  38e730:	edddfa27 	flds	s31, [sp, #156]
  38e734:	ee4e4a28 	fmacs	s9, s28, s17
  38e738:	eddd8a21 	flds	s17, [sp, #132]
  38e73c:	ee019a28 	fmacs	s18, s2, s17
  38e740:	ee010aa8 	fmacs	s0, s3, s17
  38e744:	eef08a48 	fcpys	s17, s16
  38e748:	eef06a4f 	fcpys	s13, s30
  38e74c:	ed9dfa24 	flds	s30, [sp, #144]
  38e750:	ee0b3a0f 	fmacs	s6, s22, s30
  38e754:	ed9dfa2a 	flds	s30, [sp, #168]
  38e758:	ee468a0f 	fmacs	s17, s12, s30
  38e75c:	ee0d5aaf 	fmacs	s10, s27, s31
  38e760:	edddfa24 	flds	s31, [sp, #144]
  38e764:	ee4a3aaf 	fmacs	s7, s21, s31
  38e768:	eef0fa48 	fcpys	s31, s16
  38e76c:	eeb06a68 	fcpys	s12, s17
  38e770:	eddd8a27 	flds	s17, [sp, #156]
  38e774:	ee47fa0f 	fmacs	s31, s14, s30
  38e778:	ed9dfa32 	flds	s30, [sp, #200]
  38e77c:	ee4d5a28 	fmacs	s11, s26, s17
  38e780:	eef08a48 	fcpys	s17, s16
  38e784:	ee4c8a8f 	fmacs	s17, s25, s30
  38e788:	ed9dfa2c 	flds	s30, [sp, #176]
  38e78c:	eeb07a6f 	fcpys	s14, s31
  38e790:	edcd8a0b 	fsts	s17, [sp, #44]
  38e794:	eddd8a36 	flds	s17, [sp, #216]
  38e798:	eef0fa48 	fcpys	s31, s16
  38e79c:	ee0e4a8f 	fmacs	s8, s29, s30
  38e7a0:	edddea2f 	flds	s29, [sp, #188]
  38e7a4:	ed9dfa2b 	flds	s30, [sp, #172]
  38e7a8:	ee4cfaa8 	fmacs	s31, s25, s17
  38e7ac:	eddd8a0a 	flds	s17, [sp, #40]
  38e7b0:	ee4a8a2e 	fmacs	s17, s20, s29
  38e7b4:	edcdfa06 	fsts	s31, [sp, #24]
  38e7b8:	edddfa29 	flds	s31, [sp, #164]
  38e7bc:	ee4e6a0f 	fmacs	s13, s28, s30
  38e7c0:	edcd8a0a 	fsts	s17, [sp, #40]
  38e7c4:	eddd8a28 	flds	s17, [sp, #160]
  38e7c8:	ee0d6a8f 	fmacs	s12, s27, s30
  38e7cc:	ee0d7a0f 	fmacs	s14, s26, s30
  38e7d0:	ed9dda2e 	flds	s26, [sp, #184]
  38e7d4:	eeb0fa48 	fcpys	s30, s16
  38e7d8:	ee0c2a2f 	fmacs	s4, s24, s31
  38e7dc:	edddfa25 	flds	s31, [sp, #148]
  38e7e0:	ee4b4aa8 	fmacs	s9, s23, s17
  38e7e4:	ee402aaf 	fmacs	s5, s1, s31
  38e7e8:	ee013a2f 	fmacs	s6, s2, s31
  38e7ec:	ee413aaf 	fmacs	s7, s3, s31
  38e7f0:	edddfa3a 	flds	s31, [sp, #232]
  38e7f4:	ee0b5a28 	fmacs	s10, s22, s17
  38e7f8:	ee0cfaaf 	fmacs	s30, s25, s31
  38e7fc:	edddca33 	flds	s25, [sp, #204]
  38e800:	ee4a5aa8 	fmacs	s11, s21, s17
  38e804:	eddd8a0b 	flds	s17, [sp, #44]
  38e808:	ed8dfa09 	fsts	s30, [sp, #36]
  38e80c:	ed9dfa32 	flds	s30, [sp, #200]
  38e810:	ee4a8a2c 	fmacs	s17, s20, s25
  38e814:	eef0da48 	fcpys	s27, s16
  38e818:	edcd8a0b 	fsts	s17, [sp, #44]
  38e81c:	eddd8a06 	flds	s17, [sp, #24]
  38e820:	eef0ea48 	fcpys	s29, s16
  38e824:	eeb0ea48 	fcpys	s28, s16
  38e828:	ee49da8d 	fmacs	s27, s19, s26
  38e82c:	ee49ea0d 	fmacs	s29, s18, s26
  38e830:	ee00ea0d 	fmacs	s28, s0, s26
  38e834:	eef0ca48 	fcpys	s25, s16
  38e838:	eeb0da48 	fcpys	s26, s16
  38e83c:	eef0fa48 	fcpys	s31, s16
  38e840:	ee09da8f 	fmacs	s26, s19, s30
  38e844:	ee40fa0f 	fmacs	s31, s0, s30
  38e848:	ee49ca0f 	fmacs	s25, s18, s30
  38e84c:	ed9dfa37 	flds	s30, [sp, #220]
  38e850:	edcdfa07 	fsts	s31, [sp, #28]
  38e854:	edddfa2d 	flds	s31, [sp, #180]
  38e858:	ee4a8a0f 	fmacs	s17, s20, s30
  38e85c:	ee0f4a8c 	fmacs	s8, s31, s24
  38e860:	edcd8a06 	fsts	s17, [sp, #24]
  38e864:	ed9dca30 	flds	s24, [sp, #192]
  38e868:	eddd8a0a 	flds	s17, [sp, #40]
  38e86c:	ee428a0c 	fmacs	s17, s4, s24
  38e870:	eef0fa48 	fcpys	s31, s16
  38e874:	edcd8a0a 	fsts	s17, [sp, #40]
  38e878:	ed9dfa36 	flds	s30, [sp, #216]
  38e87c:	ee40fa0f 	fmacs	s31, s0, s30
  38e880:	eeb0ca48 	fcpys	s24, s16
  38e884:	edcdfa08 	fsts	s31, [sp, #32]
  38e888:	edddfa29 	flds	s31, [sp, #164]
  38e88c:	eef08a48 	fcpys	s17, s16
  38e890:	ee09ca8f 	fmacs	s24, s19, s30
  38e894:	ee498a0f 	fmacs	s17, s18, s30
  38e898:	ed9dfa2c 	flds	s30, [sp, #176]
  38e89c:	ee4b6a8f 	fmacs	s13, s23, s30
  38e8a0:	edddba3b 	flds	s23, [sp, #236]
  38e8a4:	ee0b6a0f 	fmacs	s12, s22, s30
  38e8a8:	ed9dba09 	flds	s22, [sp, #36]
  38e8ac:	ee0aba2b 	fmacs	s22, s20, s23
  38e8b0:	edddba33 	flds	s23, [sp, #204]
  38e8b4:	ee404aaf 	fmacs	s9, s1, s31
  38e8b8:	ed8dba09 	fsts	s22, [sp, #36]
  38e8bc:	ee015a2f 	fmacs	s10, s2, s31
  38e8c0:	ee415aaf 	fmacs	s11, s3, s31
  38e8c4:	edddfa34 	flds	s31, [sp, #208]
  38e8c8:	ee0a7a8f 	fmacs	s14, s21, s30
  38e8cc:	ed9dfa0b 	flds	s30, [sp, #44]
  38e8d0:	edddaa2f 	flds	s21, [sp, #188]
  38e8d4:	ee02fa2f 	fmacs	s30, s4, s31
  38e8d8:	edddfa06 	flds	s31, [sp, #24]
  38e8dc:	eef07a48 	fcpys	s15, s16
  38e8e0:	ed8dfa0b 	fsts	s30, [sp, #44]
  38e8e4:	ed9dfa07 	flds	s30, [sp, #28]
  38e8e8:	eeb0ba67 	fcpys	s22, s15
  38e8ec:	ee03faab 	fmacs	s30, s7, s23
  38e8f0:	ee42daaa 	fmacs	s27, s5, s21
  38e8f4:	ed8dfa07 	fsts	s30, [sp, #28]
  38e8f8:	ed9dfa2d 	flds	s30, [sp, #180]
  38e8fc:	ee43ea2a 	fmacs	s29, s6, s21
  38e900:	ee03eaaa 	fmacs	s28, s7, s21
  38e904:	edddaa3a 	flds	s21, [sp, #232]
  38e908:	ee00ba2a 	fmacs	s22, s0, s21
  38e90c:	eeb0aa48 	fcpys	s20, s16
  38e910:	ee09aaaa 	fmacs	s20, s19, s21
  38e914:	ee4f6a20 	fmacs	s13, s30, s1
  38e918:	eddd0a09 	flds	s1, [sp, #36]
  38e91c:	ee0f6a01 	fmacs	s12, s30, s2
  38e920:	ed9d1a3c 	flds	s2, [sp, #240]
  38e924:	ee0f7a21 	fmacs	s14, s30, s3
  38e928:	eddd1a0b 	flds	s3, [sp, #44]
  38e92c:	ee420a01 	fmacs	s1, s4, s2
  38e930:	ee098a2a 	fmacs	s16, s18, s21
  38e934:	ed9d9a38 	flds	s18, [sp, #224]
  38e938:	edddaa0a 	flds	s21, [sp, #40]
  38e93c:	edcd0a09 	fsts	s1, [sp, #36]
  38e940:	ee42fa09 	fmacs	s31, s4, s18
  38e944:	ed9d2a35 	flds	s4, [sp, #212]
  38e948:	ed9d9a3b 	flds	s18, [sp, #236]
  38e94c:	ee441a02 	fmacs	s3, s8, s4
  38e950:	edcdfa06 	fsts	s31, [sp, #24]
  38e954:	edddfa30 	flds	s31, [sp, #192]
  38e958:	eeb00a4b 	fcpys	s0, s22
  38e95c:	ed9dba31 	flds	s22, [sp, #196]
  38e960:	edcd1a0b 	fsts	s3, [sp, #44]
  38e964:	ee44aa0b 	fmacs	s21, s8, s22
  38e968:	eef09a4a 	fcpys	s19, s20
  38e96c:	edcdaa0a 	fsts	s21, [sp, #40]
  38e970:	ed9daa37 	flds	s20, [sp, #220]
  38e974:	ee02daab 	fmacs	s26, s5, s23
  38e978:	ee43ca2b 	fmacs	s25, s6, s23
  38e97c:	edddba08 	flds	s23, [sp, #32]
  38e980:	ee02ca8a 	fmacs	s24, s5, s20
  38e984:	ee438a0a 	fmacs	s17, s6, s20
  38e988:	ee43ba8a 	fmacs	s23, s7, s20
  38e98c:	ed9daa34 	flds	s20, [sp, #208]
  38e990:	ee429a89 	fmacs	s19, s5, s18
  38e994:	edd32a00 	flds	s5, [r3]
  38e998:	e59d3574 	ldr	r3, [sp, #1396]
  38e99c:	ee003a90 	fmsr	s1, r3
  38e9a0:	e28d3e55 	add	r3, sp, #1360	; 0x550
  38e9a4:	ee722aa0 	fadds	s5, s5, s1
  38e9a8:	eddd0a07 	flds	s1, [sp, #28]
  38e9ac:	ee450a8a 	fmacs	s1, s11, s20
  38e9b0:	ee05eaaf 	fmacs	s28, s11, s31
  38e9b4:	edcd0a07 	fsts	s1, [sp, #28]
  38e9b8:	ed9d1a06 	flds	s2, [sp, #24]
  38e9bc:	eddd1a39 	flds	s3, [sp, #228]
  38e9c0:	ed9d2a38 	flds	s4, [sp, #224]
  38e9c4:	eddd0a1c 	flds	s1, [sp, #112]
  38e9c8:	ee041a21 	fmacs	s2, s8, s3
  38e9cc:	eddd1a07 	flds	s3, [sp, #28]
  38e9d0:	ee038a09 	fmacs	s16, s6, s18
  38e9d4:	ed8d1a06 	fsts	s2, [sp, #24]
  38e9d8:	ed9d1a0a 	flds	s2, [sp, #40]
  38e9dc:	ee030a89 	fmacs	s0, s7, s18
  38e9e0:	eddd3a09 	flds	s7, [sp, #36]
  38e9e4:	ed9d9a3d 	flds	s18, [sp, #244]
  38e9e8:	ee493a04 	fmacs	s7, s18, s8
  38e9ec:	ee07ea0b 	fmacs	s28, s14, s22
  38e9f0:	edcd3a09 	fsts	s7, [sp, #36]
  38e9f4:	ee44daaf 	fmacs	s27, s9, s31
  38e9f8:	ee45ea2f 	fmacs	s29, s10, s31
  38e9fc:	ee04da8a 	fmacs	s26, s9, s20
  38ea00:	eeb03a67 	fcpys	s6, s15
  38ea04:	ee04ca82 	fmacs	s24, s9, s4
  38ea08:	ee458a02 	fmacs	s17, s10, s4
  38ea0c:	ee45ba82 	fmacs	s23, s11, s4
  38ea10:	ed9d2a35 	flds	s4, [sp, #212]
  38ea14:	ee471a02 	fmacs	s3, s14, s4
  38ea18:	ee0a3aa2 	fmacs	s6, s21, s5
  38ea1c:	edddaa3c 	flds	s21, [sp, #240]
  38ea20:	eef03a67 	fcpys	s7, s15
  38ea24:	ee050aaa 	fmacs	s0, s11, s21
  38ea28:	edd35a00 	flds	s11, [r3]
  38ea2c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  38ea30:	edcd1a07 	fsts	s3, [sp, #28]
  38ea34:	eddd1a09 	flds	s3, [sp, #36]
  38ea38:	ee705aa5 	fadds	s11, s1, s11
  38ea3c:	eddd0a39 	flds	s1, [sp, #228]
  38ea40:	ee413a27 	fmacs	s7, s2, s15
  38ea44:	ee45ca0a 	fmacs	s25, s10, s20
  38ea48:	ed9daa0b 	flds	s20, [sp, #44]
  38ea4c:	eeb01a67 	fcpys	s2, s15
  38ea50:	ee46da8b 	fmacs	s27, s13, s22
  38ea54:	ee46ea0b 	fmacs	s29, s12, s22
  38ea58:	ee06da82 	fmacs	s26, s13, s4
  38ea5c:	ee058a2a 	fmacs	s16, s10, s21
  38ea60:	ee053a10 	fmsr	s10, r3
  38ea64:	e28d3e56 	add	r3, sp, #1376	; 0x560
  38ea68:	e283300c 	add	r3, r3, #12	; 0xc
  38ea6c:	ee0e1a22 	fmacs	s2, s28, s5
  38ea70:	ee449aaa 	fmacs	s19, s9, s21
  38ea74:	eddd4a06 	flds	s9, [sp, #24]
  38ea78:	ee249aa7 	fmuls	s18, s9, s15
  38ea7c:	ee754a65 	fsubs	s9, s10, s11
  38ea80:	ed935a00 	flds	s10, [r3]
  38ea84:	e59d3574 	ldr	r3, [sp, #1396]
  38ea88:	ee2a4a27 	fmuls	s8, s20, s15
  38ea8c:	ee468a20 	fmacs	s17, s12, s1
  38ea90:	ee003a90 	fmsr	s1, r3
  38ea94:	e30030d2 	movw	r3, #210	; 0xd2
  38ea98:	e3433e9e 	movt	r3, #16030	; 0x3e9e
  38ea9c:	ee0a3a10 	fmsr	s20, r3
  38eaa0:	e28d3e55 	add	r3, sp, #1360	; 0x550
  38eaa4:	e2833008 	add	r3, r3, #8	; 0x8
  38eaa8:	ee355a20 	fadds	s10, s10, s1
  38eaac:	eddd0a39 	flds	s1, [sp, #228]
  38eab0:	ee445a8a 	fmacs	s11, s9, s20
  38eab4:	ee47ba20 	fmacs	s23, s14, s1
  38eab8:	edcd5a05 	fsts	s11, [sp, #20]
  38eabc:	eddd5a07 	flds	s11, [sp, #28]
  38eac0:	ee46ca02 	fmacs	s25, s12, s4
  38eac4:	edcdba08 	fsts	s23, [sp, #32]
  38eac8:	ee73fa04 	fadds	s31, s6, s8
  38eacc:	eeb02a67 	fcpys	s4, s15
  38ead0:	eeb03a67 	fcpys	s6, s15
  38ead4:	ee0d2aa2 	fmacs	s4, s27, s5
  38ead8:	ee0e3aa2 	fmacs	s6, s29, s5
  38eadc:	eef02a41 	fcpys	s5, s2
  38eae0:	ed9d1a3d 	flds	s2, [sp, #244]
  38eae4:	ee018a06 	fmacs	s16, s2, s12
  38eae8:	ee2d6a27 	fmuls	s12, s26, s15
  38eaec:	ee419a26 	fmacs	s19, s2, s13
  38eaf0:	ed8d6a13 	fsts	s12, [sp, #76]
  38eaf4:	ee010a07 	fmacs	s0, s2, s14
  38eaf8:	ed937a00 	flds	s14, [r3]
  38eafc:	ed9d1a1c 	flds	s2, [sp, #112]
  38eb00:	e28d3e55 	add	r3, sp, #1360	; 0x550
  38eb04:	e2833004 	add	r3, r3, #4	; 0x4
  38eb08:	ee317a07 	fadds	s14, s2, s14
  38eb0c:	eeb0fa63 	fcpys	s30, s7
  38eb10:	ed8d7a17 	fsts	s14, [sp, #92]
  38eb14:	ee06caa0 	fmacs	s24, s13, s1
  38eb18:	edd36a00 	flds	s13, [r3]
  38eb1c:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  38eb20:	ee073a10 	fmsr	s14, r3
  38eb24:	ee610aa7 	fmuls	s1, s3, s15
  38eb28:	eddd1a0b 	flds	s3, [sp, #44]
  38eb2c:	ee25baa7 	fmuls	s22, s11, s15
  38eb30:	ee01fa85 	fmacs	s30, s3, s10
  38eb34:	ee716a26 	fadds	s13, s2, s13
  38eb38:	eef01a67 	fcpys	s3, s15
  38eb3c:	eeb01a67 	fcpys	s2, s15
  38eb40:	eef05a67 	fcpys	s11, s15
  38eb44:	ee0e1aa7 	fmacs	s2, s29, s15
  38eb48:	ee4e1a27 	fmacs	s3, s28, s15
  38eb4c:	ed8d1a10 	fsts	s2, [sp, #64]
  38eb50:	ee013a10 	fmsr	s2, r3
  38eb54:	e30031a3 	movw	r3, #419	; 0x1a3
  38eb58:	e3433f1c 	movt	r3, #16156	; 0x3f1c
  38eb5c:	ee4d5aa7 	fmacs	s11, s27, s15
  38eb60:	edcd1a0f 	fsts	s3, [sp, #60]
  38eb64:	edcd5a12 	fsts	s11, [sp, #72]
  38eb68:	eddd1a17 	flds	s3, [sp, #92]
  38eb6c:	ee311a61 	fsubs	s2, s2, s3
  38eb70:	ed9d6a08 	flds	s12, [sp, #32]
  38eb74:	eef01a67 	fcpys	s3, s15
  38eb78:	ed8d1a14 	fsts	s2, [sp, #80]
  38eb7c:	ed9d1a13 	flds	s2, [sp, #76]
  38eb80:	ee725a01 	fadds	s11, s4, s2
  38eb84:	ee023a10 	fmsr	s4, r3
  38eb88:	e28d3e57 	add	r3, sp, #1392	; 0x570
  38eb8c:	ee441a82 	fmacs	s3, s9, s4
  38eb90:	ed9d2a14 	flds	s4, [sp, #80]
  38eb94:	ee7ffa89 	fadds	s31, s31, s18
  38eb98:	edcd1a0c 	fsts	s3, [sp, #48]
  38eb9c:	eddd1a05 	flds	s3, [sp, #20]
  38eba0:	ee7ffaa0 	fadds	s31, s31, s1
  38eba4:	eeb01a67 	fcpys	s2, s15
  38eba8:	ee0f1aa1 	fmacs	s2, s31, s3
  38ebac:	ee377a66 	fsubs	s14, s14, s13
  38ebb0:	ed8d1a01 	fsts	s2, [sp, #4]
  38ebb4:	eef01a67 	fcpys	s3, s15
  38ebb8:	ed8d7a15 	fsts	s14, [sp, #84]
  38ebbc:	ed937a00 	flds	s14, [r3]
  38ebc0:	e59d3574 	ldr	r3, [sp, #1396]
  38ebc4:	ee013a10 	fmsr	s2, r3
  38ebc8:	e30030d2 	movw	r3, #210	; 0xd2
  38ebcc:	e3433e9e 	movt	r3, #16030	; 0x3e9e
  38ebd0:	ee334a84 	fadds	s8, s7, s8
  38ebd4:	ee033a90 	fmsr	s7, r3
  38ebd8:	e30e3f9e 	movw	r3, #61342	; 0xef9e
  38ebdc:	e3433da7 	movt	r3, #15783	; 0x3da7
  38ebe0:	ee421a23 	fmacs	s3, s4, s7
  38ebe4:	ed9d2a10 	flds	s4, [sp, #64]
  38ebe8:	ed8d4a11 	fsts	s8, [sp, #68]
  38ebec:	ee0c2a85 	fmacs	s4, s25, s10
  38ebf0:	edcd1a0a 	fsts	s3, [sp, #40]
  38ebf4:	eddd1a15 	flds	s3, [sp, #84]
  38ebf8:	ee26ea27 	fmuls	s28, s12, s15
  38ebfc:	ed8d2a18 	fsts	s4, [sp, #96]
  38ec00:	ee722a8b 	fadds	s5, s5, s22
  38ec04:	eeb06a67 	fcpys	s12, s15
  38ec08:	ee20aa27 	fmuls	s20, s0, s15
  38ec0c:	ee016aa3 	fmacs	s12, s3, s7
  38ec10:	eddd1a12 	flds	s3, [sp, #72]
  38ec14:	ee4d1a05 	fmacs	s3, s26, s10
  38ec18:	ee322a8e 	fadds	s4, s5, s28
  38ec1c:	edcd1a1a 	fsts	s3, [sp, #104]
  38ec20:	eddd1a01 	flds	s3, [sp, #4]
  38ec24:	eddd2a0f 	flds	s5, [sp, #60]
  38ec28:	ee3ffa09 	fadds	s30, s30, s18
  38ec2c:	ee6cbaa7 	fmuls	s23, s25, s15
  38ec30:	ee3ffa20 	fadds	s30, s30, s1
  38ec34:	ee322a0a 	fadds	s4, s4, s20
  38ec38:	ed8dfa0e 	fsts	s30, [sp, #56]
  38ec3c:	ee68eaa7 	fmuls	s29, s17, s15
  38ec40:	ed8d2a03 	fsts	s4, [sp, #12]
  38ec44:	ed9d2a0c 	flds	s4, [sp, #48]
  38ec48:	ee333a2b 	fadds	s6, s6, s23
  38ec4c:	ee4f1a02 	fmacs	s3, s30, s4
  38ec50:	ed9d2a14 	flds	s4, [sp, #80]
  38ec54:	ee33da2e 	fadds	s26, s6, s29
  38ec58:	ed9d3a07 	flds	s6, [sp, #28]
  38ec5c:	edcd1a01 	fsts	s3, [sp, #4]
  38ec60:	ee432a05 	fmacs	s5, s6, s10
  38ec64:	ed9d5a06 	flds	s10, [sp, #24]
  38ec68:	ee6cda27 	fmuls	s27, s24, s15
  38ec6c:	edcd2a16 	fsts	s5, [sp, #88]
  38ec70:	eddd2a15 	flds	s5, [sp, #84]
  38ec74:	ee377a01 	fadds	s14, s14, s2
  38ec78:	ee753aad 	fadds	s7, s11, s27
  38ec7c:	ed8d7a0d 	fsts	s14, [sp, #52]
  38ec80:	eef05a67 	fcpys	s11, s15
  38ec84:	eef01a67 	fcpys	s3, s15
  38ec88:	ee054a07 	fmacs	s8, s10, s14
  38ec8c:	ee073a10 	fmsr	s14, r3
  38ec90:	e30031a3 	movw	r3, #419	; 0x1a3
  38ec94:	e3433f1c 	movt	r3, #16156	; 0x3f1c
  38ec98:	ee033a10 	fmsr	s6, r3
  38ec9c:	e30e3f9e 	movw	r3, #61342	; 0xef9e
  38eca0:	e3433da7 	movt	r3, #15783	; 0x3da7
  38eca4:	ee445a87 	fmacs	s11, s9, s14
  38eca8:	ed8d4a19 	fsts	s8, [sp, #100]
  38ecac:	ee421a03 	fmacs	s3, s4, s6
  38ecb0:	edcd5a0b 	fsts	s11, [sp, #44]
  38ecb4:	ee426a83 	fmacs	s13, s5, s6
  38ecb8:	ee68aa27 	fmuls	s21, s16, s15
  38ecbc:	edcd6a06 	fsts	s13, [sp, #24]
  38ecc0:	edcd1a07 	fsts	s3, [sp, #28]
  38ecc4:	eddd1a03 	flds	s3, [sp, #12]
  38ecc8:	eddd5a0a 	flds	s11, [sp, #40]
  38eccc:	ed9d2a05 	flds	s4, [sp, #20]
  38ecd0:	ee291aa7 	fmuls	s2, s19, s15
  38ecd4:	ee3dda2a 	fadds	s26, s26, s21
  38ecd8:	ee733a81 	fadds	s7, s7, s2
  38ecdc:	eef02a67 	fcpys	s5, s15
  38ece0:	eef04a67 	fcpys	s9, s15
  38ece4:	ee412aa7 	fmacs	s5, s3, s15
  38ece8:	eeb05a67 	fcpys	s10, s15
  38ecec:	eef01a67 	fcpys	s3, s15
  38ecf0:	ee434aa7 	fmacs	s9, s7, s15
  38ecf4:	ee4d1a25 	fmacs	s3, s26, s11
  38ecf8:	ee0f5aa5 	fmacs	s10, s31, s11
  38ecfc:	edcd1a04 	fsts	s3, [sp, #16]
  38ed00:	eeb0fa67 	fcpys	s30, s15
  38ed04:	eeb04a67 	fcpys	s8, s15
  38ed08:	ee0ffaa7 	fmacs	s30, s31, s15
  38ed0c:	ee0f4a86 	fmacs	s8, s31, s12
  38ed10:	eef0ca67 	fcpys	s25, s15
  38ed14:	eef03a64 	fcpys	s7, s9
  38ed18:	eef0fa45 	fcpys	s31, s10
  38ed1c:	eef04a67 	fcpys	s9, s15
  38ed20:	eeb05a67 	fcpys	s10, s15
  38ed24:	eef01a67 	fcpys	s3, s15
  38ed28:	ee4dca27 	fmacs	s25, s26, s15
  38ed2c:	ee4d4a02 	fmacs	s9, s26, s4
  38ed30:	ee0d5a06 	fmacs	s10, s26, s12
  38ed34:	ed9dda03 	flds	s26, [sp, #12]
  38ed38:	ee4d1a06 	fmacs	s3, s26, s12
  38ed3c:	eef05a67 	fcpys	s11, s15
  38ed40:	ee4d5a02 	fmacs	s11, s26, s4
  38ed44:	eeb02a67 	fcpys	s4, s15
  38ed48:	eeb06a61 	fcpys	s12, s3
  38ed4c:	eddd1a0a 	flds	s3, [sp, #40]
  38ed50:	ee0d2a21 	fmacs	s4, s26, s3
  38ed54:	eddd1a13 	flds	s3, [sp, #76]
  38ed58:	ed9dda12 	flds	s26, [sp, #72]
  38ed5c:	ed8d2a05 	fsts	s4, [sp, #20]
  38ed60:	ed9d2a10 	flds	s4, [sp, #64]
  38ed64:	ee72ba2b 	fadds	s23, s4, s23
  38ed68:	ed9d2a18 	flds	s4, [sp, #96]
  38ed6c:	ee3dda21 	fadds	s26, s26, s3
  38ed70:	edcdba10 	fsts	s23, [sp, #64]
  38ed74:	edddba0f 	flds	s23, [sp, #60]
  38ed78:	eddd1a1a 	flds	s3, [sp, #104]
  38ed7c:	ee3bba8b 	fadds	s22, s23, s22
  38ed80:	ed8dda0f 	fsts	s26, [sp, #60]
  38ed84:	ed9dda16 	flds	s26, [sp, #88]
  38ed88:	ed8dba0a 	fsts	s22, [sp, #40]
  38ed8c:	ee7dba0e 	fadds	s23, s26, s28
  38ed90:	ee32ba2e 	fadds	s22, s4, s29
  38ed94:	ed9d2a11 	flds	s4, [sp, #68]
  38ed98:	ee31daad 	fadds	s26, s3, s27
  38ed9c:	eddd1a0f 	flds	s3, [sp, #60]
  38eda0:	ee329a09 	fadds	s18, s4, s18
  38eda4:	ed9d2a0d 	flds	s4, [sp, #52]
  38eda8:	ee4c1a02 	fmacs	s3, s24, s4
  38edac:	ed8d9a12 	fsts	s18, [sp, #72]
  38edb0:	ed9d9a19 	flds	s18, [sp, #100]
  38edb4:	ed9dca10 	flds	s24, [sp, #64]
  38edb8:	ee790a20 	fadds	s1, s18, s1
  38edbc:	edcd1a13 	fsts	s3, [sp, #76]
  38edc0:	eddd1a08 	flds	s3, [sp, #32]
  38edc4:	ee3b9a8a 	fadds	s18, s23, s20
  38edc8:	ee7dba01 	fadds	s23, s26, s2
  38edcc:	ed9dda0a 	flds	s26, [sp, #40]
  38edd0:	ee01da82 	fmacs	s26, s3, s4
  38edd4:	eddd1a0b 	flds	s3, [sp, #44]
  38edd8:	ee08ca82 	fmacs	s24, s17, s4
  38eddc:	ed8dda08 	fsts	s26, [sp, #32]
  38ede0:	ed9dda01 	flds	s26, [sp, #4]
  38ede4:	ed9d2a12 	flds	s4, [sp, #72]
  38ede8:	eddd8a09 	flds	s17, [sp, #36]
  38edec:	ee00daa1 	fmacs	s26, s1, s3
  38edf0:	ed8dca11 	fsts	s24, [sp, #68]
  38edf4:	eddd1a0e 	flds	s3, [sp, #56]
  38edf8:	ee3bba2a 	fadds	s22, s22, s21
  38edfc:	ed8dda01 	fsts	s26, [sp, #4]
  38ee00:	ee0d3a10 	fmsr	s26, r3
  38ee04:	ee4b3aa7 	fmacs	s7, s23, s15
  38ee08:	eef0ba67 	fcpys	s23, s15
  38ee0c:	ee32ca28 	fadds	s24, s4, s17
  38ee10:	ed9d2a14 	flds	s4, [sp, #80]
  38ee14:	eddd8a17 	flds	s17, [sp, #92]
  38ee18:	ee01faa7 	fmacs	s30, s3, s15
  38ee1c:	eddd1a0e 	flds	s3, [sp, #56]
  38ee20:	ee428a0d 	fmacs	s17, s4, s26
  38ee24:	ed9d2a15 	flds	s4, [sp, #84]
  38ee28:	ee0d3a10 	fmsr	s26, r3
  38ee2c:	e28d3e55 	add	r3, sp, #1360	; 0x550
  38ee30:	e283300c 	add	r3, r3, #12	; 0xc
  38ee34:	ee42ba0d 	fmacs	s23, s4, s26
  38ee38:	ed9dda07 	flds	s26, [sp, #28]
  38ee3c:	ed9d2a06 	flds	s4, [sp, #24]
  38ee40:	ee014a82 	fmacs	s8, s3, s4
  38ee44:	ee0b5a02 	fmacs	s10, s22, s4
  38ee48:	ed9d2a04 	flds	s4, [sp, #16]
  38ee4c:	ee0b2a0d 	fmacs	s4, s22, s26
  38ee50:	ee41fa8d 	fmacs	s31, s3, s26
  38ee54:	eddd1a0c 	flds	s3, [sp, #48]
  38ee58:	ed8d2a04 	fsts	s4, [sp, #16]
  38ee5c:	ed9d2a10 	flds	s4, [sp, #64]
  38ee60:	ee4b4a21 	fmacs	s9, s22, s3
  38ee64:	ee495a21 	fmacs	s11, s18, s3
  38ee68:	eddd1a05 	flds	s3, [sp, #20]
  38ee6c:	ee491a0d 	fmacs	s3, s18, s26
  38ee70:	ee4bca27 	fmacs	s25, s22, s15
  38ee74:	ed9dba06 	flds	s22, [sp, #24]
  38ee78:	edcd1a05 	fsts	s3, [sp, #20]
  38ee7c:	eddd1a0f 	flds	s3, [sp, #60]
  38ee80:	ee492a27 	fmacs	s5, s18, s15
  38ee84:	ee096a0b 	fmacs	s12, s18, s22
  38ee88:	ed9dba0a 	flds	s22, [sp, #40]
  38ee8c:	ee2c9a27 	fmuls	s18, s24, s15
  38ee90:	ee31daad 	fadds	s26, s3, s27
  38ee94:	edddda13 	flds	s27, [sp, #76]
  38ee98:	ee72ea2e 	fadds	s29, s4, s29
  38ee9c:	ed9d2a11 	flds	s4, [sp, #68]
  38eea0:	ee72aa2a 	fadds	s21, s4, s21
  38eea4:	ed9d2a01 	flds	s4, [sp, #4]
  38eea8:	ee721a09 	fadds	s3, s4, s18
  38eeac:	ee3bea0e 	fadds	s28, s22, s28
  38eeb0:	ed9dba08 	flds	s22, [sp, #32]
  38eeb4:	edc61a00 	fsts	s3, [r6]
  38eeb8:	edd81a00 	flds	s3, [r8]
  38eebc:	ed9d2a0b 	flds	s4, [sp, #44]
  38eec0:	ee40faa8 	fmacs	s31, s1, s17
  38eec4:	ee3baa0a 	fadds	s20, s22, s20
  38eec8:	ed93ba00 	flds	s22, [r3]
  38eecc:	e28d3e56 	add	r3, sp, #1376	; 0x560
  38eed0:	e2833004 	add	r3, r3, #4	; 0x4
  38eed4:	ee3d1a81 	fadds	s2, s27, s2
  38eed8:	edd3da00 	flds	s27, [r3]
  38eedc:	e3a035fe 	mov	r3, #1065353216	; 0x3f800000
  38eee0:	ee3e0a00 	fadds	s0, s28, s0
  38eee4:	ed9dea05 	flds	s28, [sp, #20]
  38eee8:	ee3e8a88 	fadds	s16, s29, s16
  38eeec:	ee0e3a90 	fmsr	s29, r3
  38eef0:	ee7d9a29 	fadds	s19, s26, s19
  38eef4:	ed9dda04 	flds	s26, [sp, #16]
  38eef8:	ee0adaa8 	fmacs	s26, s21, s17
  38eefc:	ee00faa7 	fmacs	s30, s1, s15
  38ef00:	ed8dda04 	fsts	s26, [sp, #16]
  38ef04:	ee413a27 	fmacs	s7, s2, s15
  38ef08:	ee4acaa7 	fmacs	s25, s21, s15
  38ef0c:	ee4a2a27 	fmacs	s5, s20, s15
  38ef10:	ee004aab 	fmacs	s8, s1, s23
  38ef14:	ee4a4a82 	fmacs	s9, s21, s4
  38ef18:	ee4a5a02 	fmacs	s11, s20, s4
  38ef1c:	ee0aea28 	fmacs	s28, s20, s17
  38ef20:	ee0a5aab 	fmacs	s10, s21, s23
  38ef24:	ee0a6a2b 	fmacs	s12, s20, s23
  38ef28:	ee688a27 	fmuls	s17, s16, s15
  38ef2c:	ee600a27 	fmuls	s1, s0, s15
  38ef30:	eddd7a1d 	flds	s15, [sp, #116]
  38ef34:	ee7ffa89 	fadds	s31, s31, s18
  38ef38:	ee777aee 	fsubs	s15, s15, s29
  38ef3c:	edc6fa02 	fsts	s31, [r6, #8]
  38ef40:	ed9d2a04 	flds	s4, [sp, #16]
  38ef44:	ee77daad 	fadds	s27, s15, s27
  38ef48:	ee32da28 	fadds	s26, s4, s17
  38ef4c:	edc6da0e 	fsts	s27, [r6, #56]
  38ef50:	ee37ba8b 	fadds	s22, s15, s22
  38ef54:	ed86da06 	fsts	s26, [r6, #24]
  38ef58:	ee3fca0c 	fadds	s24, s30, s24
  38ef5c:	ee3c8a88 	fadds	s16, s25, s16
  38ef60:	ed86ca03 	fsts	s24, [r6, #12]
  38ef64:	ee3e2a20 	fadds	s4, s28, s1
  38ef68:	ed868a07 	fsts	s16, [r6, #28]
  38ef6c:	ee722a80 	fadds	s5, s5, s0
  38ef70:	ed862a0a 	fsts	s4, [r6, #40]
  38ef74:	ee733aa9 	fadds	s7, s7, s19
  38ef78:	edc62a0b 	fsts	s5, [r6, #44]
  38ef7c:	ee344a09 	fadds	s8, s8, s18
  38ef80:	edc63a0f 	fsts	s7, [r6, #60]
  38ef84:	ee744aa8 	fadds	s9, s9, s17
  38ef88:	ed864a01 	fsts	s8, [r6, #4]
  38ef8c:	ee355a28 	fadds	s10, s10, s17
  38ef90:	edc64a04 	fsts	s9, [r6, #16]
  38ef94:	ee755aa0 	fadds	s11, s11, s1
  38ef98:	ed865a05 	fsts	s10, [r6, #20]
  38ef9c:	ee366a20 	fadds	s12, s12, s1
  38efa0:	edc65a08 	fsts	s11, [r6, #32]
  38efa4:	ee777aa1 	fadds	s15, s15, s3
  38efa8:	ed866a09 	fsts	s12, [r6, #36]
  38efac:	ed86ba0c 	fsts	s22, [r6, #48]
  38efb0:	edc67a0d 	fsts	s15, [r6, #52]
  38efb4:	e28dd0f8 	add	sp, sp, #248	; 0xf8
  38efb8:	e28ddb01 	add	sp, sp, #1024	; 0x400
  38efbc:	ecbd8b10 	vldmia	sp!, {d8-d15}
  38efc0:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
