/* _ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb
 * PhysicAttributes::GetPathPos(int, glitch::core::vector3d<float>, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 791
 * Address: 0x003de838  Size: 0x528
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes; source candidate from embedded path
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Alias symbol indices: 791
 * Status: analysis listing
 */

003de838 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb>:
  3de838:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  3de83c:	e5913058 	ldr	r3, [r1, #88]
  3de840:	e24dd0e4 	sub	sp, sp, #228	; 0xe4
  3de844:	e59f550c 	ldr	r5, [pc, #1292]	; 3ded58 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x520>
  3de848:	e2433001 	sub	r3, r3, #1	; 0x1
  3de84c:	e1a04001 	mov	r4, r1
  3de850:	e1530002 	cmp	r3, r2
  3de854:	e08f5005 	add	r5, pc, r5
  3de858:	e1a06000 	mov	r6, r0
  3de85c:	e5dd8108 	ldrb	r8, [sp, #264]
  3de860:	da00000f 	ble	3de8a4 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x6c>
  3de864:	e5913030 	ldr	r3, [r1, #48]
  3de868:	e282e001 	add	lr, r2, #1	; 0x1
  3de86c:	e591103c 	ldr	r1, [r1, #60]
  3de870:	e793c102 	ldr	ip, [r3, r2, lsl #2]
  3de874:	e58dc0dc 	str	ip, [sp, #220]
  3de878:	e793310e 	ldr	r3, [r3, lr, lsl #2]
  3de87c:	e58d30d8 	str	r3, [sp, #216]
  3de880:	e7d17002 	ldrb	r7, [r1, r2]
  3de884:	e3570002 	cmp	r7, #2	; 0x2
  3de888:	9a00000c 	bls	3de8c0 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x88>
  3de88c:	e28d10e0 	add	r1, sp, #224	; 0xe0
  3de890:	e521c00c 	str	ip, [r1, #-12]!
  3de894:	ebffe33b 	bl	3d7588 <_ZN16PhysicAttributes12GetTriCenterE11TriangleUID>
  3de898:	e1a00006 	mov	r0, r6
  3de89c:	e28dd0e4 	add	sp, sp, #228	; 0xe4
  3de8a0:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  3de8a4:	edd17a12 	flds	s15, [r1, #72]
  3de8a8:	edc07a00 	fsts	s15, [r0]
  3de8ac:	edd17a13 	flds	s15, [r1, #76]
  3de8b0:	edc07a01 	fsts	s15, [r0, #4]
  3de8b4:	edd17a14 	flds	s15, [r1, #80]
  3de8b8:	edc07a02 	fsts	s15, [r0, #8]
  3de8bc:	eafffff5 	b	3de898 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x60>
  3de8c0:	e28d90dc 	add	r9, sp, #220	; 0xdc
  3de8c4:	e28db0c8 	add	fp, sp, #200	; 0xc8
  3de8c8:	e1a0000b 	mov	r0, fp
  3de8cc:	e1a01009 	mov	r1, r9
  3de8d0:	e1a02007 	mov	r2, r7
  3de8d4:	e305a556 	movw	sl, #21846	; 0x5556
  3de8d8:	ebff058d 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3de8dc:	e345a555 	movt	sl, #21845	; 0x5555
  3de8e0:	e2873001 	add	r3, r7, #1	; 0x1
  3de8e4:	e28d00bc 	add	r0, sp, #188	; 0xbc
  3de8e8:	e1a01009 	mov	r1, r9
  3de8ec:	e58d0014 	str	r0, [sp, #20]
  3de8f0:	e0c2c39a 	smull	ip, r2, sl, r3
  3de8f4:	e0822082 	add	r2, r2, r2, lsl #1
  3de8f8:	e0622003 	rsb	r2, r2, r3
  3de8fc:	ebff0584 	bl	39ff14 <_ZNK11TriangleUID20getHeightmapPositionEi>
  3de900:	e3580000 	cmp	r8, #0	; 0x0
  3de904:	0a000068 	beq	3deaac <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x274>
  3de908:	e59f044c 	ldr	r0, [pc, #1100]	; 3ded5c <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x524>
  3de90c:	e1dd1dbe 	ldrh	r1, [sp, #222]
  3de910:	e5dd20de 	ldrb	r2, [sp, #222]
  3de914:	e7953000 	ldr	r3, [r5, r0]
  3de918:	e1a011a1 	lsr	r1, r1, #3
  3de91c:	e2022007 	and	r2, r2, #7	; 0x7
  3de920:	e58d0004 	str	r0, [sp, #4]
  3de924:	e593c00c 	ldr	ip, [r3, #12]
  3de928:	e0811181 	add	r1, r1, r1, lsl #3
  3de92c:	e1a00282 	lsl	r0, r2, #5
  3de930:	e08c1101 	add	r1, ip, r1, lsl #2
  3de934:	e0400102 	sub	r0, r0, r2, lsl #2
  3de938:	e591c008 	ldr	ip, [r1, #8]
  3de93c:	e08c0000 	add	r0, ip, r0
  3de940:	e5d00018 	ldrb	r0, [r0, #24]
  3de944:	e3500000 	cmp	r0, #0	; 0x0
  3de948:	1a00009f 	bne	3debcc <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x394>
  3de94c:	e5d13001 	ldrb	r3, [r1, #1]
  3de950:	e1520003 	cmp	r2, r3
  3de954:	03a0c002 	moveq	ip, #2	; 0x2
  3de958:	0a000000 	beq	3de960 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x128>
  3de95c:	e3a0c001 	mov	ip, #1	; 0x1
  3de960:	e5943004 	ldr	r3, [r4, #4]
  3de964:	e3530000 	cmp	r3, #0	; 0x0
  3de968:	0a00006d 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3de96c:	e59330a4 	ldr	r3, [r3, #164]
  3de970:	e3530000 	cmp	r3, #0	; 0x0
  3de974:	0a00006a 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3de978:	e5933000 	ldr	r3, [r3]
  3de97c:	e3530000 	cmp	r3, #0	; 0x0
  3de980:	0a000067 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3de984:	e593204c 	ldr	r2, [r3, #76]
  3de988:	e1c281d8 	ldrd	r8, [r2, #24]
  3de98c:	e1a00008 	mov	r0, r8
  3de990:	e1a01009 	mov	r1, r9
  3de994:	e3a08002 	mov	r8, #2	; 0x2
  3de998:	e3a09000 	mov	r9, #0	; 0x0
  3de99c:	e0000008 	and	r0, r0, r8
  3de9a0:	e0011009 	and	r1, r1, r9
  3de9a4:	e1909001 	orrs	r9, r0, r1
  3de9a8:	0a00005d 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3de9ac:	e30028b8 	movw	r2, #2232	; 0x8b8
  3de9b0:	e3a08c01 	mov	r8, #256	; 0x100
  3de9b4:	e0832002 	add	r2, r3, r2
  3de9b8:	e3a09000 	mov	r9, #0	; 0x0
  3de9bc:	e1c220d0 	ldrd	r2, [r2]
  3de9c0:	e0020008 	and	r0, r2, r8
  3de9c4:	e0031009 	and	r1, r3, r9
  3de9c8:	e3500c01 	cmp	r0, #256	; 0x100
  3de9cc:	0a00004a 	beq	3deafc <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2c4>
  3de9d0:	e59d9004 	ldr	r9, [sp, #4]
  3de9d4:	e1dd1dbe 	ldrh	r1, [sp, #222]
  3de9d8:	e5dd30de 	ldrb	r3, [sp, #222]
  3de9dc:	e7952009 	ldr	r2, [r5, r9]
  3de9e0:	e1a011a1 	lsr	r1, r1, #3
  3de9e4:	e2033007 	and	r3, r3, #7	; 0x7
  3de9e8:	e0811181 	add	r1, r1, r1, lsl #3
  3de9ec:	e592000c 	ldr	r0, [r2, #12]
  3de9f0:	e0802101 	add	r2, r0, r1, lsl #2
  3de9f4:	e5d21001 	ldrb	r1, [r2, #1]
  3de9f8:	e1530001 	cmp	r3, r1
  3de9fc:	0a000048 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3dea00:	e5d21002 	ldrb	r1, [r2, #2]
  3dea04:	e1530001 	cmp	r3, r1
  3dea08:	0a000045 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3dea0c:	e5d22003 	ldrb	r2, [r2, #3]
  3dea10:	e1530002 	cmp	r3, r2
  3dea14:	0a000042 	beq	3deb24 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x2ec>
  3dea18:	e28d5074 	add	r5, sp, #116	; 0x74
  3dea1c:	e28d4068 	add	r4, sp, #104	; 0x68
  3dea20:	e59d1014 	ldr	r1, [sp, #20]
  3dea24:	e1a00005 	mov	r0, r5
  3dea28:	e1a0200b 	mov	r2, fp
  3dea2c:	e58dc00c 	str	ip, [sp, #12]
  3dea30:	eb00578e 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3dea34:	e1a01005 	mov	r1, r5
  3dea38:	e1a00004 	mov	r0, r4
  3dea3c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  3dea40:	eb00577d 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3dea44:	e59dc00c 	ldr	ip, [sp, #12]
  3dea48:	ee07ca10 	fmsr	s14, ip
  3dea4c:	eef87ac7 	fsitos	s15, s14
  3dea50:	ed9f7abe 	flds	s14, [pc, #760]
  3dea54:	e28d505c 	add	r5, sp, #92	; 0x5c
  3dea58:	e1a01004 	mov	r1, r4
  3dea5c:	e1a00005 	mov	r0, r5
  3dea60:	e28d4050 	add	r4, sp, #80	; 0x50
  3dea64:	ee777aa7 	fadds	s15, s15, s15
  3dea68:	ee676a87 	fmuls	s13, s15, s14
  3dea6c:	ee162a90 	fmrs	r2, s13
  3dea70:	eb005f0c 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3dea74:	e1a0100b 	mov	r1, fp
  3dea78:	e1a02005 	mov	r2, r5
  3dea7c:	e1a00004 	mov	r0, r4
  3dea80:	eb005744 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3dea84:	eddf7ab2 	flds	s15, [pc, #712]
  3dea88:	edcd7a12 	fsts	s15, [sp, #72]
  3dea8c:	edcd7a11 	fsts	s15, [sp, #68]
  3dea90:	eef07a08 	fconsts	s15, #8
  3dea94:	e1a01004 	mov	r1, r4
  3dea98:	e1a00006 	mov	r0, r6
  3dea9c:	e28d2044 	add	r2, sp, #68	; 0x44
  3deaa0:	edcd7a13 	fsts	s15, [sp, #76]
  3deaa4:	eb00573b 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3deaa8:	eaffff7a 	b	3de898 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x60>
  3deaac:	e28d5038 	add	r5, sp, #56	; 0x38
  3deab0:	e1a0100b 	mov	r1, fp
  3deab4:	e59d2014 	ldr	r2, [sp, #20]
  3deab8:	e1a00005 	mov	r0, r5
  3deabc:	e28d402c 	add	r4, sp, #44	; 0x2c
  3deac0:	eb005734 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3deac4:	e1a01005 	mov	r1, r5
  3deac8:	e1a00004 	mov	r0, r4
  3deacc:	e3a02101 	mov	r2, #1073741824	; 0x40000000
  3dead0:	eb005ef4 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3dead4:	eddf7a9e 	flds	s15, [pc, #632]
  3dead8:	edcd7a09 	fsts	s15, [sp, #36]
  3deadc:	edcd7a08 	fsts	s15, [sp, #32]
  3deae0:	eef07a08 	fconsts	s15, #8
  3deae4:	e1a01004 	mov	r1, r4
  3deae8:	e1a00006 	mov	r0, r6
  3deaec:	e28d2020 	add	r2, sp, #32	; 0x20
  3deaf0:	edcd7a0a 	fsts	s15, [sp, #40]
  3deaf4:	eb005727 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3deaf8:	eaffff66 	b	3de898 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x60>
  3deafc:	e3510000 	cmp	r1, #0	; 0x0
  3deb00:	1affffb2 	bne	3de9d0 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x198>
  3deb04:	e3a08502 	mov	r8, #8388608	; 0x800000
  3deb08:	e3a09000 	mov	r9, #0	; 0x0
  3deb0c:	e0020008 	and	r0, r2, r8
  3deb10:	e0031009 	and	r1, r3, r9
  3deb14:	e3500502 	cmp	r0, #8388608	; 0x800000
  3deb18:	1affffac 	bne	3de9d0 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x198>
  3deb1c:	e3510000 	cmp	r1, #0	; 0x0
  3deb20:	1affffaa 	bne	3de9d0 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x198>
  3deb24:	e28d50b0 	add	r5, sp, #176	; 0xb0
  3deb28:	e59d1014 	ldr	r1, [sp, #20]
  3deb2c:	e1a00005 	mov	r0, r5
  3deb30:	e1a0200b 	mov	r2, fp
  3deb34:	e58dc00c 	str	ip, [sp, #12]
  3deb38:	eb00574c 	bl	3f4870 <_ZNK6glitch4core8vector3dIfEmiERKS2_>
  3deb3c:	e5943094 	ldr	r3, [r4, #148]
  3deb40:	eeb77a00 	fconsts	s14, #112
  3deb44:	e28d70a4 	add	r7, sp, #164	; 0xa4
  3deb48:	e1a01005 	mov	r1, r5
  3deb4c:	e1a00007 	mov	r0, r7
  3deb50:	e28d5098 	add	r5, sp, #152	; 0x98
  3deb54:	e1d335b8 	ldrh	r3, [r3, #88]
  3deb58:	ee073a90 	fmsr	s15, r3
  3deb5c:	e28d408c 	add	r4, sp, #140	; 0x8c
  3deb60:	eef87ae7 	fsitos	s15, s15
  3deb64:	ee777aa7 	fadds	s15, s15, s15
  3deb68:	ee377ac7 	fsubs	s14, s15, s14
  3deb6c:	ee172a10 	fmrs	r2, s14
  3deb70:	eb005731 	bl	3f483c <_ZNK6glitch4core8vector3dIfEmlEf>
  3deb74:	e59dc00c 	ldr	ip, [sp, #12]
  3deb78:	ee06ca90 	fmsr	s13, ip
  3deb7c:	eef87ae6 	fsitos	s15, s13
  3deb80:	e1a01007 	mov	r1, r7
  3deb84:	e1a00005 	mov	r0, r5
  3deb88:	ee777aa7 	fadds	s15, s15, s15
  3deb8c:	ee172a90 	fmrs	r2, s15
  3deb90:	eb005ec4 	bl	3f66a8 <_ZNK6glitch4core8vector3dIfEdvEf>
  3deb94:	e1a0100b 	mov	r1, fp
  3deb98:	e1a02005 	mov	r2, r5
  3deb9c:	e1a00004 	mov	r0, r4
  3deba0:	eb0056fc 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3deba4:	eddf7a6a 	flds	s15, [pc, #424]
  3deba8:	edcd7a21 	fsts	s15, [sp, #132]
  3debac:	edcd7a20 	fsts	s15, [sp, #128]
  3debb0:	eef07a08 	fconsts	s15, #8
  3debb4:	e1a01004 	mov	r1, r4
  3debb8:	e1a00006 	mov	r0, r6
  3debbc:	e28d2080 	add	r2, sp, #128	; 0x80
  3debc0:	edcd7a22 	fsts	s15, [sp, #136]
  3debc4:	eb0056f3 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  3debc8:	eaffff32 	b	3de898 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x60>
  3debcc:	e1a00009 	mov	r0, r9
  3debd0:	e58d3010 	str	r3, [sp, #16]
  3debd4:	ebff04a4 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3debd8:	e5d0c000 	ldrb	ip, [r0]
  3debdc:	e1a00009 	mov	r0, r9
  3debe0:	e1a0c32c 	lsr	ip, ip, #6
  3debe4:	e58dc00c 	str	ip, [sp, #12]
  3debe8:	ebff0485 	bl	39fe04 <_ZNK11TriangleUID14isIntersectionEv>
  3debec:	e59dc00c 	ldr	ip, [sp, #12]
  3debf0:	e3500000 	cmp	r0, #0	; 0x0
  3debf4:	1a000002 	bne	3dec04 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x3cc>
  3debf8:	e35c0000 	cmp	ip, #0	; 0x0
  3debfc:	0affff56 	beq	3de95c <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x124>
  3dec00:	eaffff56 	b	3de960 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x128>
  3dec04:	e1a00009 	mov	r0, r9
  3dec08:	ebff0497 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3dec0c:	e59d3010 	ldr	r3, [sp, #16]
  3dec10:	e59dc00c 	ldr	ip, [sp, #12]
  3dec14:	e5d02000 	ldrb	r2, [r0]
  3dec18:	e7e12252 	ubfx	r2, r2, #4, #2
  3dec1c:	e2422001 	sub	r2, r2, #1	; 0x1
  3dec20:	e1570002 	cmp	r7, r2
  3dec24:	0a00003a 	beq	3ded14 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x4dc>
  3dec28:	e1a00009 	mov	r0, r9
  3dec2c:	e58d3010 	str	r3, [sp, #16]
  3dec30:	e58dc00c 	str	ip, [sp, #12]
  3dec34:	ebff048c 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3dec38:	e59d3010 	ldr	r3, [sp, #16]
  3dec3c:	e59dc00c 	ldr	ip, [sp, #12]
  3dec40:	e5d02000 	ldrb	r2, [r0]
  3dec44:	e7e12252 	ubfx	r2, r2, #4, #2
  3dec48:	e0ca129a 	smull	r1, sl, sl, r2
  3dec4c:	e1a0108a 	lsl	r1, sl, #1
  3dec50:	e081a00a 	add	sl, r1, sl
  3dec54:	e06a2002 	rsb	r2, sl, r2
  3dec58:	e1570002 	cmp	r7, r2
  3dec5c:	0a000036 	beq	3ded3c <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x504>
  3dec60:	e1dd1dba 	ldrh	r1, [sp, #218]
  3dec64:	e5dd20da 	ldrb	r2, [sp, #218]
  3dec68:	e593300c 	ldr	r3, [r3, #12]
  3dec6c:	e1a011a1 	lsr	r1, r1, #3
  3dec70:	e2022007 	and	r2, r2, #7	; 0x7
  3dec74:	e0811181 	add	r1, r1, r1, lsl #3
  3dec78:	e1a00282 	lsl	r0, r2, #5
  3dec7c:	e0831101 	add	r1, r3, r1, lsl #2
  3dec80:	e0402102 	sub	r2, r0, r2, lsl #2
  3dec84:	e5911008 	ldr	r1, [r1, #8]
  3dec88:	e0812002 	add	r2, r1, r2
  3dec8c:	e5d22018 	ldrb	r2, [r2, #24]
  3dec90:	e3520000 	cmp	r2, #0	; 0x0
  3dec94:	0affffd7 	beq	3debf8 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x3c0>
  3dec98:	e1dd1dbe 	ldrh	r1, [sp, #222]
  3dec9c:	e5dd00de 	ldrb	r0, [sp, #222]
  3deca0:	e1ddcdbc 	ldrh	ip, [sp, #220]
  3deca4:	e1a011a1 	lsr	r1, r1, #3
  3deca8:	e2000007 	and	r0, r0, #7	; 0x7
  3decac:	e0811181 	add	r1, r1, r1, lsl #3
  3decb0:	e1a0e280 	lsl	lr, r0, #5
  3decb4:	e1a0c0ac 	lsr	ip, ip, #1
  3decb8:	e0832101 	add	r2, r3, r1, lsl #2
  3decbc:	e04e0100 	sub	r0, lr, r0, lsl #2
  3decc0:	e7d33101 	ldrb	r3, [r3, r1, lsl #2]
  3decc4:	e5922008 	ldr	r2, [r2, #8]
  3decc8:	e7922000 	ldr	r2, [r2, r0]
  3deccc:	e082228c 	add	r2, r2, ip, lsl #5
  3decd0:	e5d21002 	ldrb	r1, [r2, #2]
  3decd4:	e2011007 	and	r1, r1, #7	; 0x7
  3decd8:	e1510003 	cmp	r1, r3
  3decdc:	0a000011 	beq	3ded28 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x4f0>
  3dece0:	e5d21006 	ldrb	r1, [r2, #6]
  3dece4:	e2011007 	and	r1, r1, #7	; 0x7
  3dece8:	e1530001 	cmp	r3, r1
  3decec:	0a00000d 	beq	3ded28 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x4f0>
  3decf0:	e5d2200a 	ldrb	r2, [r2, #10]
  3decf4:	e2022007 	and	r2, r2, #7	; 0x7
  3decf8:	e1530002 	cmp	r3, r2
  3decfc:	0a000009 	beq	3ded28 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x4f0>
  3ded00:	e28d00d8 	add	r0, sp, #216	; 0xd8
  3ded04:	ebff0458 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3ded08:	e5d0c000 	ldrb	ip, [r0]
  3ded0c:	e1a0c32c 	lsr	ip, ip, #6
  3ded10:	eaffffb8 	b	3debf8 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x3c0>
  3ded14:	e1a00009 	mov	r0, r9
  3ded18:	ebff0453 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3ded1c:	e5d0c000 	ldrb	ip, [r0]
  3ded20:	e7e1c15c 	ubfx	ip, ip, #2, #2
  3ded24:	eaffffb3 	b	3debf8 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x3c0>
  3ded28:	e28d00d8 	add	r0, sp, #216	; 0xd8
  3ded2c:	ebff044e 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3ded30:	e5d0c000 	ldrb	ip, [r0]
  3ded34:	e7e1c15c 	ubfx	ip, ip, #2, #2
  3ded38:	eaffffae 	b	3debf8 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x3c0>
  3ded3c:	e1a00009 	mov	r0, r9
  3ded40:	ebff0449 	bl	39fe6c <_ZNK11TriangleUID11getWrongWayEv>
  3ded44:	e5d0c000 	ldrb	ip, [r0]
  3ded48:	e1a0c32c 	lsr	ip, ip, #6
  3ded4c:	eaffffa9 	b	3debf8 <_ZN16PhysicAttributes10GetPathPosEiN6glitch4core8vector3dIfEEb+0x3c0>
  3ded50:	41055552 	.word	0x41055552
  3ded54:	00000000 	.word	0x00000000
  3ded58:	00aa6c50 	.word	0x00aa6c50
  3ded5c:	00004680 	.word	0x00004680
