/* _ZN8SpawnMgr12CheckDelayedEv
 * SpawnMgr::CheckDelayed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 22453
 * Address: 0x004be7f4  Size: 0x974
 * Instruction mode: ARM
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnMgr
 * Source file candidate: unassigned
 * Section: .text
 * Alias symbol indices: 22453
 * Status: analysis listing
 */

004be7f4 <_ZN8SpawnMgr12CheckDelayedEv>:
  4be7f4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  4be7f8:	e59f492c 	ldr	r4, [pc, #2348]	; 4bf12c <_ZN8SpawnMgr12CheckDelayedEv+0x938>
  4be7fc:	e59f792c 	ldr	r7, [pc, #2348]	; 4bf130 <_ZN8SpawnMgr12CheckDelayedEv+0x93c>
  4be800:	e24dd0f4 	sub	sp, sp, #244	; 0xf4
  4be804:	e08f4004 	add	r4, pc, r4
  4be808:	e59f6924 	ldr	r6, [pc, #2340]	; 4bf134 <_ZN8SpawnMgr12CheckDelayedEv+0x940>
  4be80c:	e1a0a000 	mov	sl, r0
  4be810:	e7940007 	ldr	r0, [r4, r7]
  4be814:	eb10f28a 	bl	8fb244 <_ZN3glf5Mutex4LockEv>
  4be818:	e7943006 	ldr	r3, [r4, r6]
  4be81c:	e5933000 	ldr	r3, [r3]
  4be820:	e3530000 	cmp	r3, #0	; 0x0
  4be824:	0a000002 	beq	4be834 <_ZN8SpawnMgr12CheckDelayedEv+0x40>
  4be828:	e5d33035 	ldrb	r3, [r3, #53]
  4be82c:	e3530000 	cmp	r3, #0	; 0x0
  4be830:	1a000011 	bne	4be87c <_ZN8SpawnMgr12CheckDelayedEv+0x88>
  4be834:	e59f58fc 	ldr	r5, [pc, #2300]	; 4bf138 <_ZN8SpawnMgr12CheckDelayedEv+0x944>
  4be838:	e7948005 	ldr	r8, [r4, r5]
  4be83c:	e5981018 	ldr	r1, [r8, #24]
  4be840:	e5983008 	ldr	r3, [r8, #8]
  4be844:	e1510003 	cmp	r1, r3
  4be848:	0a000003 	beq	4be85c <_ZN8SpawnMgr12CheckDelayedEv+0x68>
  4be84c:	e7942006 	ldr	r2, [r4, r6]
  4be850:	e5922000 	ldr	r2, [r2]
  4be854:	e3520000 	cmp	r2, #0	; 0x0
  4be858:	0a0000b2 	beq	4beb28 <_ZN8SpawnMgr12CheckDelayedEv+0x334>
  4be85c:	e30e8121 	movw	r8, #57633	; 0xe121
  4be860:	e7da3008 	ldrb	r3, [sl, r8]
  4be864:	e3530000 	cmp	r3, #0	; 0x0
  4be868:	1a000045 	bne	4be984 <_ZN8SpawnMgr12CheckDelayedEv+0x190>
  4be86c:	e7940007 	ldr	r0, [r4, r7]
  4be870:	eb10f27b 	bl	8fb264 <_ZN3glf5Mutex6UnlockEv>
  4be874:	e28dd0f4 	add	sp, sp, #244	; 0xf4
  4be878:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
  4be87c:	e59f58b4 	ldr	r5, [pc, #2228]	; 4bf138 <_ZN8SpawnMgr12CheckDelayedEv+0x944>
  4be880:	e7940005 	ldr	r0, [r4, r5]
  4be884:	e2801008 	add	r1, r0, #8	; 0x8
  4be888:	e2800018 	add	r0, r0, #24	; 0x18
  4be88c:	eb015f8e 	bl	5166cc <_ZStmiI12DelayedSpawnRS0_PS0_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS7_SA_>
  4be890:	e3500000 	cmp	r0, #0	; 0x0
  4be894:	0affffe7 	beq	4be838 <_ZN8SpawnMgr12CheckDelayedEv+0x44>
  4be898:	e59f089c 	ldr	r0, [pc, #2204]	; 4bf13c <_ZN8SpawnMgr12CheckDelayedEv+0x948>
  4be89c:	e28d80e8 	add	r8, sp, #232	; 0xe8
  4be8a0:	e59f2898 	ldr	r2, [pc, #2200]	; 4bf140 <_ZN8SpawnMgr12CheckDelayedEv+0x94c>
  4be8a4:	e7943000 	ldr	r3, [r4, r0]
  4be8a8:	e58d0010 	str	r0, [sp, #16]
  4be8ac:	e7940002 	ldr	r0, [r4, r2]
  4be8b0:	e5933000 	ldr	r3, [r3]
  4be8b4:	e58d30ec 	str	r3, [sp, #236]
  4be8b8:	ebfcbe4e 	bl	3ee1f8 <_ZN5World13GetObjectRootEv>
  4be8bc:	e59d20ec 	ldr	r2, [sp, #236]
  4be8c0:	e5921024 	ldr	r1, [r2, #36]
  4be8c4:	e1a09000 	mov	r9, r0
  4be8c8:	e1a00008 	mov	r0, r8
  4be8cc:	e5993000 	ldr	r3, [r9]
  4be8d0:	e593b070 	ldr	fp, [r3, #112]
  4be8d4:	eb017b48 	bl	51d5fc <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2740>
  4be8d8:	e1a00009 	mov	r0, r9
  4be8dc:	e1a01008 	mov	r1, r8
  4be8e0:	e12fff3b 	blx	fp
  4be8e4:	e1a00008 	mov	r0, r8
  4be8e8:	ebfcd8f4 	bl	3f4cc0 <_ZN5boost13intrusive_ptrIN6glitch5scene10ISceneNodeEED1Ev>
  4be8ec:	e59d30ec 	ldr	r3, [sp, #236]
  4be8f0:	e593204c 	ldr	r2, [r3, #76]
  4be8f4:	e5d22020 	ldrb	r2, [r2, #32]
  4be8f8:	e3520000 	cmp	r2, #0	; 0x0
  4be8fc:	1a0001d1 	bne	4bf048 <_ZN8SpawnMgr12CheckDelayedEv+0x854>
  4be900:	e59f383c 	ldr	r3, [pc, #2108]	; 4bf144 <_ZN8SpawnMgr12CheckDelayedEv+0x950>
  4be904:	e59fb83c 	ldr	fp, [pc, #2108]	; 4bf148 <_ZN8SpawnMgr12CheckDelayedEv+0x954>
  4be908:	e7943003 	ldr	r3, [r4, r3]
  4be90c:	e794200b 	ldr	r2, [r4, fp]
  4be910:	e5938004 	ldr	r8, [r3, #4]
  4be914:	e1a09308 	lsl	r9, r8, #6
  4be918:	e1a08188 	lsl	r8, r8, #3
  4be91c:	e0683009 	rsb	r3, r8, r9
  4be920:	e0823003 	add	r3, r2, r3
  4be924:	e59330c4 	ldr	r3, [r3, #196]
  4be928:	e353000a 	cmp	r3, #10	; 0xa
  4be92c:	0a0001ed 	beq	4bf0e8 <_ZN8SpawnMgr12CheckDelayedEv+0x8f4>
  4be930:	e59d1010 	ldr	r1, [sp, #16]
  4be934:	e0680009 	rsb	r0, r8, r9
  4be938:	e794300b 	ldr	r3, [r4, fp]
  4be93c:	e7942001 	ldr	r2, [r4, r1]
  4be940:	e0838000 	add	r8, r3, r0
  4be944:	e3a01000 	mov	r1, #0	; 0x0
  4be948:	e5821000 	str	r1, [r2]
  4be94c:	e59820cc 	ldr	r2, [r8, #204]
  4be950:	e1520001 	cmp	r2, r1
  4be954:	0a00017a 	beq	4bef44 <_ZN8SpawnMgr12CheckDelayedEv+0x750>
  4be958:	e28000a8 	add	r0, r0, #168	; 0xa8
  4be95c:	e28d10ec 	add	r1, sp, #236	; 0xec
  4be960:	e0830000 	add	r0, r3, r0
  4be964:	ebff38be 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4be968:	e59830d4 	ldr	r3, [r8, #212]
  4be96c:	e2833001 	add	r3, r3, #1	; 0x1
  4be970:	e58830d4 	str	r3, [r8, #212]
  4be974:	eb017be1 	bl	51d900 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2a44>
  4be978:	e3a00000 	mov	r0, #0	; 0x0
  4be97c:	eb017bf7 	bl	51d960 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2aa4>
  4be980:	eaffffac 	b	4be838 <_ZN8SpawnMgr12CheckDelayedEv+0x44>
  4be984:	e7940005 	ldr	r0, [r4, r5]
  4be988:	e2801008 	add	r1, r0, #8	; 0x8
  4be98c:	e2800018 	add	r0, r0, #24	; 0x18
  4be990:	eb015f4d 	bl	5166cc <_ZStmiI12DelayedSpawnRS0_PS0_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS7_SA_>
  4be994:	e3500000 	cmp	r0, #0	; 0x0
  4be998:	1affffb3 	bne	4be86c <_ZN8SpawnMgr12CheckDelayedEv+0x78>
  4be99c:	e7943006 	ldr	r3, [r4, r6]
  4be9a0:	e5933000 	ldr	r3, [r3]
  4be9a4:	e3530000 	cmp	r3, #0	; 0x0
  4be9a8:	1affffaf 	bne	4be86c <_ZN8SpawnMgr12CheckDelayedEv+0x78>
  4be9ac:	e59fb798 	ldr	fp, [pc, #1944]	; 4bf14c <_ZN8SpawnMgr12CheckDelayedEv+0x958>
  4be9b0:	e1a01003 	mov	r1, r3
  4be9b4:	e7ca3008 	strb	r3, [sl, r8]
  4be9b8:	e794000b 	ldr	r0, [r4, fp]
  4be9bc:	eb047cc7 	bl	5ddce0 <_ZNK17GameObjectManager8GetFirstEi>
  4be9c0:	e2501000 	subs	r1, r0, #0	; 0x0
  4be9c4:	0a000039 	beq	4beab0 <_ZN8SpawnMgr12CheckDelayedEv+0x2bc>
  4be9c8:	e59f6780 	ldr	r6, [pc, #1920]	; 4bf150 <_ZN8SpawnMgr12CheckDelayedEv+0x95c>
  4be9cc:	e591304c 	ldr	r3, [r1, #76]
  4be9d0:	e5915014 	ldr	r5, [r1, #20]
  4be9d4:	e5d32020 	ldrb	r2, [r3, #32]
  4be9d8:	e3520000 	cmp	r2, #0	; 0x0
  4be9dc:	0a000169 	beq	4bef88 <_ZN8SpawnMgr12CheckDelayedEv+0x794>
  4be9e0:	e7943006 	ldr	r3, [r4, r6]
  4be9e4:	e8931008 	ldm	r3, {r3, ip}
  4be9e8:	e063000c 	rsb	r0, r3, ip
  4be9ec:	e1a02240 	asr	r2, r0, #4
  4be9f0:	e1a00140 	asr	r0, r0, #2
  4be9f4:	e3520000 	cmp	r2, #0	; 0x0
  4be9f8:	da000021 	ble	4bea84 <_ZN8SpawnMgr12CheckDelayedEv+0x290>
  4be9fc:	e5930000 	ldr	r0, [r3]
  4bea00:	e1510000 	cmp	r1, r0
  4bea04:	0a000025 	beq	4beaa0 <_ZN8SpawnMgr12CheckDelayedEv+0x2ac>
  4bea08:	e593e004 	ldr	lr, [r3, #4]
  4bea0c:	e2830004 	add	r0, r3, #4	; 0x4
  4bea10:	e151000e 	cmp	r1, lr
  4bea14:	0a000171 	beq	4befe0 <_ZN8SpawnMgr12CheckDelayedEv+0x7ec>
  4bea18:	e590e004 	ldr	lr, [r0, #4]
  4bea1c:	e2800004 	add	r0, r0, #4	; 0x4
  4bea20:	e151000e 	cmp	r1, lr
  4bea24:	0a00016d 	beq	4befe0 <_ZN8SpawnMgr12CheckDelayedEv+0x7ec>
  4bea28:	e590e004 	ldr	lr, [r0, #4]
  4bea2c:	e2800004 	add	r0, r0, #4	; 0x4
  4bea30:	e151000e 	cmp	r1, lr
  4bea34:	1a00000d 	bne	4bea70 <_ZN8SpawnMgr12CheckDelayedEv+0x27c>
  4bea38:	ea000168 	b	4befe0 <_ZN8SpawnMgr12CheckDelayedEv+0x7ec>
  4bea3c:	e5930010 	ldr	r0, [r3, #16]
  4bea40:	e1510000 	cmp	r1, r0
  4bea44:	0a00016b 	beq	4beff8 <_ZN8SpawnMgr12CheckDelayedEv+0x804>
  4bea48:	e5930014 	ldr	r0, [r3, #20]
  4bea4c:	e1510000 	cmp	r1, r0
  4bea50:	0a00016a 	beq	4bf000 <_ZN8SpawnMgr12CheckDelayedEv+0x80c>
  4bea54:	e5930018 	ldr	r0, [r3, #24]
  4bea58:	e1510000 	cmp	r1, r0
  4bea5c:	0a00016a 	beq	4bf00c <_ZN8SpawnMgr12CheckDelayedEv+0x818>
  4bea60:	e2833010 	add	r3, r3, #16	; 0x10
  4bea64:	e593000c 	ldr	r0, [r3, #12]
  4bea68:	e1510000 	cmp	r1, r0
  4bea6c:	0a00015a 	beq	4befdc <_ZN8SpawnMgr12CheckDelayedEv+0x7e8>
  4bea70:	e2522001 	subs	r2, r2, #1	; 0x1
  4bea74:	1afffff0 	bne	4bea3c <_ZN8SpawnMgr12CheckDelayedEv+0x248>
  4bea78:	e2833010 	add	r3, r3, #16	; 0x10
  4bea7c:	e063000c 	rsb	r0, r3, ip
  4bea80:	e1a00140 	asr	r0, r0, #2
  4bea84:	e3500002 	cmp	r0, #2	; 0x2
  4bea88:	0a000136 	beq	4bef68 <_ZN8SpawnMgr12CheckDelayedEv+0x774>
  4bea8c:	e3500003 	cmp	r0, #3	; 0x3
  4bea90:	0a000130 	beq	4bef58 <_ZN8SpawnMgr12CheckDelayedEv+0x764>
  4bea94:	e3500001 	cmp	r0, #1	; 0x1
  4bea98:	0a000136 	beq	4bef78 <_ZN8SpawnMgr12CheckDelayedEv+0x784>
  4bea9c:	e1a0300c 	mov	r3, ip
  4beaa0:	e15c0003 	cmp	ip, r3
  4beaa4:	0a000150 	beq	4befec <_ZN8SpawnMgr12CheckDelayedEv+0x7f8>
  4beaa8:	e2551000 	subs	r1, r5, #0	; 0x0
  4beaac:	1affffc6 	bne	4be9cc <_ZN8SpawnMgr12CheckDelayedEv+0x1d8>
  4beab0:	ebfb4909 	bl	390edc <_ZN12StateMachine11getInstanceEv>
  4beab4:	e5902010 	ldr	r2, [r0, #16]
  4beab8:	e5903014 	ldr	r3, [r0, #20]
  4beabc:	e0622003 	rsb	r2, r2, r3
  4beac0:	e1b02122 	lsrs	r2, r2, #2
  4beac4:	0a000013 	beq	4beb18 <_ZN8SpawnMgr12CheckDelayedEv+0x324>
  4beac8:	e5135004 	ldr	r5, [r3, #-4]
  4beacc:	e3550000 	cmp	r5, #0	; 0x0
  4bead0:	0a000010 	beq	4beb18 <_ZN8SpawnMgr12CheckDelayedEv+0x324>
  4bead4:	e5953000 	ldr	r3, [r5]
  4bead8:	e1a00005 	mov	r0, r5
  4beadc:	e1a0e00f 	mov	lr, pc
  4beae0:	e593f008 	ldr	pc, [r3, #8]
  4beae4:	e3500000 	cmp	r0, #0	; 0x0
  4beae8:	0a00000a 	beq	4beb18 <_ZN8SpawnMgr12CheckDelayedEv+0x324>
  4beaec:	e59f2660 	ldr	r2, [pc, #1632]	; 4bf154 <_ZN8SpawnMgr12CheckDelayedEv+0x960>
  4beaf0:	e7943002 	ldr	r3, [r4, r2]
  4beaf4:	e1500003 	cmp	r0, r3
  4beaf8:	1a000003 	bne	4beb0c <_ZN8SpawnMgr12CheckDelayedEv+0x318>
  4beafc:	ea000006 	b	4beb1c <_ZN8SpawnMgr12CheckDelayedEv+0x328>
  4beb00:	e7943002 	ldr	r3, [r4, r2]
  4beb04:	e1500003 	cmp	r0, r3
  4beb08:	0a000003 	beq	4beb1c <_ZN8SpawnMgr12CheckDelayedEv+0x328>
  4beb0c:	e5900004 	ldr	r0, [r0, #4]
  4beb10:	e3500000 	cmp	r0, #0	; 0x0
  4beb14:	1afffff9 	bne	4beb00 <_ZN8SpawnMgr12CheckDelayedEv+0x30c>
  4beb18:	e3a05000 	mov	r5, #0	; 0x0
  4beb1c:	e3a03001 	mov	r3, #1	; 0x1
  4beb20:	e5c53080 	strb	r3, [r5, #128]
  4beb24:	eaffff50 	b	4be86c <_ZN8SpawnMgr12CheckDelayedEv+0x78>
  4beb28:	e30e2121 	movw	r2, #57633	; 0xe121
  4beb2c:	e7da2002 	ldrb	r2, [sl, r2]
  4beb30:	e3520000 	cmp	r2, #0	; 0x0
  4beb34:	0a000137 	beq	4bf018 <_ZN8SpawnMgr12CheckDelayedEv+0x824>
  4beb38:	e7942005 	ldr	r2, [r4, r5]
  4beb3c:	e28d80f0 	add	r8, sp, #240	; 0xf0
  4beb40:	e59fb604 	ldr	fp, [pc, #1540]	; 4bf14c <_ZN8SpawnMgr12CheckDelayedEv+0x958>
  4beb44:	e5283024 	str	r3, [r8, #-36]!
  4beb48:	e282000c 	add	r0, r2, #12	; 0xc
  4beb4c:	e8901005 	ldm	r0, {r0, r2, ip}
  4beb50:	e794900b 	ldr	r9, [r4, fp]
  4beb54:	e58dc0d8 	str	ip, [sp, #216]
  4beb58:	e1a0c002 	mov	ip, r2
  4beb5c:	e58d00d0 	str	r0, [sp, #208]
  4beb60:	e58d20d4 	str	r2, [sp, #212]
  4beb64:	e5990010 	ldr	r0, [r9, #16]
  4beb68:	e1510003 	cmp	r1, r3
  4beb6c:	0a00008f 	beq	4bedb0 <_ZN8SpawnMgr12CheckDelayedEv+0x5bc>
  4beb70:	e5932004 	ldr	r2, [r3, #4]
  4beb74:	e1a0e302 	lsl	lr, r2, #6
  4beb78:	e04e2182 	sub	r2, lr, r2, lsl #3
  4beb7c:	e0802002 	add	r2, r0, r2
  4beb80:	e592e028 	ldr	lr, [r2, #40]
  4beb84:	e5922024 	ldr	r2, [r2, #36]
  4beb88:	e152000e 	cmp	r2, lr
  4beb8c:	0a000079 	beq	4bed78 <_ZN8SpawnMgr12CheckDelayedEv+0x584>
  4beb90:	e5922000 	ldr	r2, [r2]
  4beb94:	e3520000 	cmp	r2, #0	; 0x0
  4beb98:	ba000076 	blt	4bed78 <_ZN8SpawnMgr12CheckDelayedEv+0x584>
  4beb9c:	e8930007 	ldm	r3, {r0, r1, r2}
  4beba0:	e28d90dc 	add	r9, sp, #220	; 0xdc
  4beba4:	e283800c 	add	r8, r3, #12	; 0xc
  4beba8:	e59de0d8 	ldr	lr, [sp, #216]
  4bebac:	e58d30bc 	str	r3, [sp, #188]
  4bebb0:	e15c0008 	cmp	ip, r8
  4bebb4:	e58d9010 	str	r9, [sp, #16]
  4bebb8:	e8890007 	stm	r9, {r0, r1, r2}
  4bebbc:	e59d00d0 	ldr	r0, [sp, #208]
  4bebc0:	e58dc0c4 	str	ip, [sp, #196]
  4bebc4:	e58de0c8 	str	lr, [sp, #200]
  4bebc8:	e58d00b0 	str	r0, [sp, #176]
  4bebcc:	e58d00c0 	str	r0, [sp, #192]
  4bebd0:	e58dc0b4 	str	ip, [sp, #180]
  4bebd4:	e58de0b8 	str	lr, [sp, #184]
  4bebd8:	e58d80ac 	str	r8, [sp, #172]
  4bebdc:	0a000113 	beq	4bf030 <_ZN8SpawnMgr12CheckDelayedEv+0x83c>
  4bebe0:	e7948005 	ldr	r8, [r4, r5]
  4bebe4:	e28d103c 	add	r1, sp, #60	; 0x3c
  4bebe8:	e28d00bc 	add	r0, sp, #188	; 0xbc
  4bebec:	e2882008 	add	r2, r8, #8	; 0x8
  4bebf0:	e892500c 	ldm	r2, {r2, r3, ip, lr}
  4bebf4:	e58d203c 	str	r2, [sp, #60]
  4bebf8:	e58d3040 	str	r3, [sp, #64]
  4bebfc:	e58dc044 	str	ip, [sp, #68]
  4bec00:	e58de048 	str	lr, [sp, #72]
  4bec04:	eb015eb0 	bl	5166cc <_ZStmiI12DelayedSpawnRS0_PS0_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS7_SA_>
  4bec08:	e2881008 	add	r1, r8, #8	; 0x8
  4bec0c:	e1a09000 	mov	r9, r0
  4bec10:	e2880018 	add	r0, r8, #24	; 0x18
  4bec14:	eb015eac 	bl	5166cc <_ZStmiI12DelayedSpawnRS0_PS0_ENSt15_Deque_iteratorIT_T0_T1_E15difference_typeERKS7_SA_>
  4bec18:	e15900a0 	cmp	r9, r0, lsr #1
  4bec1c:	2a00009f 	bcs	4beea0 <_ZN8SpawnMgr12CheckDelayedEv+0x6ac>
  4bec20:	e598c008 	ldr	ip, [r8, #8]
  4bec24:	e59de0bc 	ldr	lr, [sp, #188]
  4bec28:	e15c000e 	cmp	ip, lr
  4bec2c:	0a00001a 	beq	4bec9c <_ZN8SpawnMgr12CheckDelayedEv+0x4a8>
  4bec30:	e58dc04c 	str	ip, [sp, #76]
  4bec34:	e28d0018 	add	r0, sp, #24	; 0x18
  4bec38:	e59dc0c0 	ldr	ip, [sp, #192]
  4bec3c:	e28d306c 	add	r3, sp, #108	; 0x6c
  4bec40:	e5981014 	ldr	r1, [r8, #20]
  4bec44:	e598200c 	ldr	r2, [r8, #12]
  4bec48:	e58dc060 	str	ip, [sp, #96]
  4bec4c:	e59dc0c4 	ldr	ip, [sp, #196]
  4bec50:	e5988010 	ldr	r8, [r8, #16]
  4bec54:	e58d1058 	str	r1, [sp, #88]
  4bec58:	e28d104c 	add	r1, sp, #76	; 0x4c
  4bec5c:	e58dc064 	str	ip, [sp, #100]
  4bec60:	e59dc0c8 	ldr	ip, [sp, #200]
  4bec64:	e58d2050 	str	r2, [sp, #80]
  4bec68:	e28d205c 	add	r2, sp, #92	; 0x5c
  4bec6c:	e58d8054 	str	r8, [sp, #84]
  4bec70:	e58dc068 	str	ip, [sp, #104]
  4bec74:	e59dc0ac 	ldr	ip, [sp, #172]
  4bec78:	e58de05c 	str	lr, [sp, #92]
  4bec7c:	e58dc06c 	str	ip, [sp, #108]
  4bec80:	e59dc0b0 	ldr	ip, [sp, #176]
  4bec84:	e58dc070 	str	ip, [sp, #112]
  4bec88:	e59dc0b4 	ldr	ip, [sp, #180]
  4bec8c:	e58dc074 	str	ip, [sp, #116]
  4bec90:	e59dc0b8 	ldr	ip, [sp, #184]
  4bec94:	e58dc078 	str	ip, [sp, #120]
  4bec98:	eb015ea8 	bl	516740 <_ZSt13copy_backwardISt15_Deque_iteratorI12DelayedSpawnRS1_PS1_ES4_ET0_T_S6_S5_>
  4bec9c:	eb017b17 	bl	51d900 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2a44>
  4beca0:	e7948005 	ldr	r8, [r4, r5]
  4beca4:	e1a01009 	mov	r1, r9
  4beca8:	e28d002c 	add	r0, sp, #44	; 0x2c
  4becac:	e288200c 	add	r2, r8, #12	; 0xc
  4becb0:	e892400c 	ldm	r2, {r2, r3, lr}
  4becb4:	e598c008 	ldr	ip, [r8, #8]
  4becb8:	e58d2030 	str	r2, [sp, #48]
  4becbc:	e58d3034 	str	r3, [sp, #52]
  4becc0:	e58dc02c 	str	ip, [sp, #44]
  4becc4:	e58de038 	str	lr, [sp, #56]
  4becc8:	eb01677c 	bl	518ac0 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_EpLEi>
  4beccc:	e5983008 	ldr	r3, [r8, #8]
  4becd0:	e598200c 	ldr	r2, [r8, #12]
  4becd4:	e1530002 	cmp	r3, r2
  4becd8:	0a0000e0 	beq	4bf060 <_ZN8SpawnMgr12CheckDelayedEv+0x86c>
  4becdc:	e253300c 	subs	r3, r3, #12	; 0xc
  4bece0:	01a02003 	moveq	r2, r3
  4bece4:	159de010 	ldrne	lr, [sp, #16]
  4bece8:	189e0007 	ldmne	lr, {r0, r1, r2}
  4becec:	18830007 	stmne	r3, {r0, r1, r2}
  4becf0:	e794300b 	ldr	r3, [r4, fp]
  4becf4:	15982008 	ldrne	r2, [r8, #8]
  4becf8:	e7941005 	ldr	r1, [r4, r5]
  4becfc:	e5930010 	ldr	r0, [r3, #16]
  4bed00:	1242200c 	subne	r2, r2, #12	; 0xc
  4bed04:	e5812008 	str	r2, [r1, #8]
  4bed08:	e5923004 	ldr	r3, [r2, #4]
  4bed0c:	e1a01303 	lsl	r1, r3, #6
  4bed10:	e0413183 	sub	r3, r1, r3, lsl #3
  4bed14:	e0803003 	add	r3, r0, r3
  4bed18:	e5d31020 	ldrb	r1, [r3, #32]
  4bed1c:	e3510000 	cmp	r1, #0	; 0x0
  4bed20:	1a00002b 	bne	4bedd4 <_ZN8SpawnMgr12CheckDelayedEv+0x5e0>
  4bed24:	e59fc418 	ldr	ip, [pc, #1048]	; 4bf144 <_ZN8SpawnMgr12CheckDelayedEv+0x950>
  4bed28:	e3a03001 	mov	r3, #1	; 0x1
  4bed2c:	e8920007 	ldm	r2, {r0, r1, r2}
  4bed30:	e794c00c 	ldr	ip, [r4, ip]
  4bed34:	e88c0007 	stm	ip, {r0, r1, r2}
  4bed38:	e59f1418 	ldr	r1, [pc, #1048]	; 4bf158 <_ZN8SpawnMgr12CheckDelayedEv+0x964>
  4bed3c:	e30022e6 	movw	r2, #742	; 0x2e6
  4bed40:	e08f1001 	add	r1, pc, r1
  4bed44:	e3a00038 	mov	r0, #56	; 0x38
  4bed48:	ebfb3557 	bl	38c2ac <_Z11CustomAllocjPKcii>
  4bed4c:	e1a08000 	mov	r8, r0
  4bed50:	eb017b16 	bl	51d9b0 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2af4>
  4bed54:	e1a00008 	mov	r0, r8
  4bed58:	eb017b00 	bl	51d960 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2aa4>
  4bed5c:	e7943006 	ldr	r3, [r4, r6]
  4bed60:	e5933000 	ldr	r3, [r3]
  4bed64:	e1a00003 	mov	r0, r3
  4bed68:	e5933000 	ldr	r3, [r3]
  4bed6c:	e1a0e00f 	mov	lr, pc
  4bed70:	e593f008 	ldr	pc, [r3, #8]
  4bed74:	eafffeb8 	b	4be85c <_ZN8SpawnMgr12CheckDelayedEv+0x68>
  4bed78:	e283300c 	add	r3, r3, #12	; 0xc
  4bed7c:	e58d30cc 	str	r3, [sp, #204]
  4bed80:	e153000c 	cmp	r3, ip
  4bed84:	1affff77 	bne	4beb68 <_ZN8SpawnMgr12CheckDelayedEv+0x374>
  4bed88:	e59d10d8 	ldr	r1, [sp, #216]
  4bed8c:	e1a00008 	mov	r0, r8
  4bed90:	e2811004 	add	r1, r1, #4	; 0x4
  4bed94:	eb016776 	bl	518b74 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_E11_M_set_nodeEPS2_>
  4bed98:	e7942005 	ldr	r2, [r4, r5]
  4bed9c:	e59d30d0 	ldr	r3, [sp, #208]
  4beda0:	e59dc0d4 	ldr	ip, [sp, #212]
  4beda4:	e5921018 	ldr	r1, [r2, #24]
  4beda8:	e58d30cc 	str	r3, [sp, #204]
  4bedac:	eaffff6c 	b	4beb64 <_ZN8SpawnMgr12CheckDelayedEv+0x370>
  4bedb0:	e7943005 	ldr	r3, [r4, r5]
  4bedb4:	e5932008 	ldr	r2, [r3, #8]
  4bedb8:	e5923004 	ldr	r3, [r2, #4]
  4bedbc:	e1a01303 	lsl	r1, r3, #6
  4bedc0:	e0413183 	sub	r3, r1, r3, lsl #3
  4bedc4:	e0803003 	add	r3, r0, r3
  4bedc8:	e5d31020 	ldrb	r1, [r3, #32]
  4bedcc:	e3510000 	cmp	r1, #0	; 0x0
  4bedd0:	0affffd3 	beq	4bed24 <_ZN8SpawnMgr12CheckDelayedEv+0x530>
  4bedd4:	e5931028 	ldr	r1, [r3, #40]
  4bedd8:	e5933024 	ldr	r3, [r3, #36]
  4beddc:	e1530001 	cmp	r3, r1
  4bede0:	0a000002 	beq	4bedf0 <_ZN8SpawnMgr12CheckDelayedEv+0x5fc>
  4bede4:	e5933000 	ldr	r3, [r3]
  4bede8:	e3530000 	cmp	r3, #0	; 0x0
  4bedec:	aaffffcc 	bge	4bed24 <_ZN8SpawnMgr12CheckDelayedEv+0x530>
  4bedf0:	e794100b 	ldr	r1, [r4, fp]
  4bedf4:	e3063db7 	movw	r3, #28087	; 0x6db7
  4bedf8:	e34b36db 	movt	r3, #46811	; 0xb6db
  4bedfc:	e591e014 	ldr	lr, [r1, #20]
  4bee00:	e060e00e 	rsb	lr, r0, lr
  4bee04:	e1a0e1ce 	asr	lr, lr, #3
  4bee08:	e00e0e93 	mul	lr, r3, lr
  4bee0c:	e35e0000 	cmp	lr, #0	; 0x0
  4bee10:	d3a08000 	movle	r8, #0	; 0x0
  4bee14:	da000010 	ble	4bee5c <_ZN8SpawnMgr12CheckDelayedEv+0x668>
  4bee18:	e3a01000 	mov	r1, #0	; 0x0
  4bee1c:	e1a0300a 	mov	r3, sl
  4bee20:	e1a08001 	mov	r8, r1
  4bee24:	e593c0a0 	ldr	ip, [r3, #160]
  4bee28:	e2811001 	add	r1, r1, #1	; 0x1
  4bee2c:	e1a0930c 	lsl	r9, ip, #6
  4bee30:	e049c18c 	sub	ip, r9, ip, lsl #3
  4bee34:	e080c00c 	add	ip, r0, ip
  4bee38:	e5dcc020 	ldrb	ip, [ip, #32]
  4bee3c:	e35c0000 	cmp	ip, #0	; 0x0
  4bee40:	0a000002 	beq	4bee50 <_ZN8SpawnMgr12CheckDelayedEv+0x65c>
  4bee44:	e593c0d4 	ldr	ip, [r3, #212]
  4bee48:	e35c0000 	cmp	ip, #0	; 0x0
  4bee4c:	c2888001 	addgt	r8, r8, #1	; 0x1
  4bee50:	e151000e 	cmp	r1, lr
  4bee54:	e2833038 	add	r3, r3, #56	; 0x38
  4bee58:	1afffff1 	bne	4bee24 <_ZN8SpawnMgr12CheckDelayedEv+0x630>
  4bee5c:	e59f32f8 	ldr	r3, [pc, #760]	; 4bf15c <_ZN8SpawnMgr12CheckDelayedEv+0x968>
  4bee60:	e7943003 	ldr	r3, [r4, r3]
  4bee64:	e5933000 	ldr	r3, [r3]
  4bee68:	e593309c 	ldr	r3, [r3, #156]
  4bee6c:	e1530008 	cmp	r3, r8
  4bee70:	aa000001 	bge	4bee7c <_ZN8SpawnMgr12CheckDelayedEv+0x688>
  4bee74:	eb017aa1 	bl	51d900 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x2a44>
  4bee78:	eafffe77 	b	4be85c <_ZN8SpawnMgr12CheckDelayedEv+0x68>
  4bee7c:	e59fc2c0 	ldr	ip, [pc, #704]	; 4bf144 <_ZN8SpawnMgr12CheckDelayedEv+0x950>
  4bee80:	e3a03001 	mov	r3, #1	; 0x1
  4bee84:	e8920007 	ldm	r2, {r0, r1, r2}
  4bee88:	e794c00c 	ldr	ip, [r4, ip]
  4bee8c:	e88c0007 	stm	ip, {r0, r1, r2}
  4bee90:	e59f12c8 	ldr	r1, [pc, #712]	; 4bf160 <_ZN8SpawnMgr12CheckDelayedEv+0x96c>
  4bee94:	e30022df 	movw	r2, #735	; 0x2df
  4bee98:	e08f1001 	add	r1, pc, r1
  4bee9c:	eaffffa8 	b	4bed44 <_ZN8SpawnMgr12CheckDelayedEv+0x550>
  4beea0:	e5983018 	ldr	r3, [r8, #24]
  4beea4:	e59dc0ac 	ldr	ip, [sp, #172]
  4beea8:	e153000c 	cmp	r3, ip
  4beeac:	e58d3004 	str	r3, [sp, #4]
  4beeb0:	0a00001b 	beq	4bef24 <_ZN8SpawnMgr12CheckDelayedEv+0x730>
  4beeb4:	e58dc07c 	str	ip, [sp, #124]
  4beeb8:	e28d0018 	add	r0, sp, #24	; 0x18
  4beebc:	e59dc0b0 	ldr	ip, [sp, #176]
  4beec0:	e28d107c 	add	r1, sp, #124	; 0x7c
  4beec4:	e598e024 	ldr	lr, [r8, #36]
  4beec8:	e28d208c 	add	r2, sp, #140	; 0x8c
  4beecc:	e28d309c 	add	r3, sp, #156	; 0x9c
  4beed0:	e58dc080 	str	ip, [sp, #128]
  4beed4:	e59dc0b4 	ldr	ip, [sp, #180]
  4beed8:	e58de098 	str	lr, [sp, #152]
  4beedc:	e598e01c 	ldr	lr, [r8, #28]
  4beee0:	e58dc084 	str	ip, [sp, #132]
  4beee4:	e59dc0b8 	ldr	ip, [sp, #184]
  4beee8:	e5988020 	ldr	r8, [r8, #32]
  4beeec:	e58de090 	str	lr, [sp, #144]
  4beef0:	e58dc088 	str	ip, [sp, #136]
  4beef4:	e59dc004 	ldr	ip, [sp, #4]
  4beef8:	e58d8094 	str	r8, [sp, #148]
  4beefc:	e58dc08c 	str	ip, [sp, #140]
  4bef00:	e59dc0bc 	ldr	ip, [sp, #188]
  4bef04:	e58dc09c 	str	ip, [sp, #156]
  4bef08:	e59dc0c0 	ldr	ip, [sp, #192]
  4bef0c:	e58dc0a0 	str	ip, [sp, #160]
  4bef10:	e59dc0c4 	ldr	ip, [sp, #196]
  4bef14:	e58dc0a4 	str	ip, [sp, #164]
  4bef18:	e59dc0c8 	ldr	ip, [sp, #200]
  4bef1c:	e58dc0a8 	str	ip, [sp, #168]
  4bef20:	eb015e62 	bl	5168b0 <_ZSt4copyISt15_Deque_iteratorI12DelayedSpawnRS1_PS1_ES4_ET0_T_S6_S5_>
  4bef24:	e7948005 	ldr	r8, [r4, r5]
  4bef28:	e5983018 	ldr	r3, [r8, #24]
  4bef2c:	e598201c 	ldr	r2, [r8, #28]
  4bef30:	e1530002 	cmp	r3, r2
  4bef34:	0a00006f 	beq	4bf0f8 <_ZN8SpawnMgr12CheckDelayedEv+0x904>
  4bef38:	e243300c 	sub	r3, r3, #12	; 0xc
  4bef3c:	e5883018 	str	r3, [r8, #24]
  4bef40:	eaffff56 	b	4beca0 <_ZN8SpawnMgr12CheckDelayedEv+0x4ac>
  4bef44:	e59f3204 	ldr	r3, [pc, #516]	; 4bf150 <_ZN8SpawnMgr12CheckDelayedEv+0x95c>
  4bef48:	e28d10ec 	add	r1, sp, #236	; 0xec
  4bef4c:	e7940003 	ldr	r0, [r4, r3]
  4bef50:	ebff3743 	bl	48cc64 <_ZNSt6vectorIP11LevelObject13GameAllocatorIS1_EE9push_backERKS1_>
  4bef54:	eafffe86 	b	4be974 <_ZN8SpawnMgr12CheckDelayedEv+0x180>
  4bef58:	e5932000 	ldr	r2, [r3]
  4bef5c:	e1510002 	cmp	r1, r2
  4bef60:	0afffece 	beq	4beaa0 <_ZN8SpawnMgr12CheckDelayedEv+0x2ac>
  4bef64:	e2833004 	add	r3, r3, #4	; 0x4
  4bef68:	e5932000 	ldr	r2, [r3]
  4bef6c:	e1510002 	cmp	r1, r2
  4bef70:	0afffeca 	beq	4beaa0 <_ZN8SpawnMgr12CheckDelayedEv+0x2ac>
  4bef74:	e2833004 	add	r3, r3, #4	; 0x4
  4bef78:	e5932000 	ldr	r2, [r3]
  4bef7c:	e1510002 	cmp	r1, r2
  4bef80:	1afffec5 	bne	4bea9c <_ZN8SpawnMgr12CheckDelayedEv+0x2a8>
  4bef84:	eafffec5 	b	4beaa0 <_ZN8SpawnMgr12CheckDelayedEv+0x2ac>
  4bef88:	e1c381d8 	ldrd	r8, [r3, #24]
  4bef8c:	e1a02008 	mov	r2, r8
  4bef90:	e1a03009 	mov	r3, r9
  4bef94:	e1cd81f0 	strd	r8, [sp, #16]
  4bef98:	e3a09000 	mov	r9, #0	; 0x0
  4bef9c:	e3a08002 	mov	r8, #2	; 0x2
  4befa0:	e0033009 	and	r3, r3, r9
  4befa4:	e0022008 	and	r2, r2, r8
  4befa8:	e1929003 	orrs	r9, r2, r3
  4befac:	1afffe8b 	bne	4be9e0 <_ZN8SpawnMgr12CheckDelayedEv+0x1ec>
  4befb0:	e1cd21d0 	ldrd	r2, [sp, #16]
  4befb4:	e3a09000 	mov	r9, #0	; 0x0
  4befb8:	e3a08602 	mov	r8, #2097152	; 0x200000
  4befbc:	e0022008 	and	r2, r2, r8
  4befc0:	e0033009 	and	r3, r3, r9
  4befc4:	e1929003 	orrs	r9, r2, r3
  4befc8:	1afffeb6 	bne	4beaa8 <_ZN8SpawnMgr12CheckDelayedEv+0x2b4>
  4befcc:	e5913050 	ldr	r3, [r1, #80]
  4befd0:	e35300f7 	cmp	r3, #247	; 0xf7
  4befd4:	1afffe81 	bne	4be9e0 <_ZN8SpawnMgr12CheckDelayedEv+0x1ec>
  4befd8:	eafffeb2 	b	4beaa8 <_ZN8SpawnMgr12CheckDelayedEv+0x2b4>
  4befdc:	e283000c 	add	r0, r3, #12	; 0xc
  4befe0:	e1a03000 	mov	r3, r0
  4befe4:	e15c0003 	cmp	ip, r3
  4befe8:	1afffeae 	bne	4beaa8 <_ZN8SpawnMgr12CheckDelayedEv+0x2b4>
  4befec:	e794000b 	ldr	r0, [r4, fp]
  4beff0:	eb0481ff 	bl	5df7f4 <_ZN17GameObjectManager7despawnEP11LevelObject>
  4beff4:	eafffeab 	b	4beaa8 <_ZN8SpawnMgr12CheckDelayedEv+0x2b4>
  4beff8:	e2833010 	add	r3, r3, #16	; 0x10
  4beffc:	eafffea7 	b	4beaa0 <_ZN8SpawnMgr12CheckDelayedEv+0x2ac>
  4bf000:	e2830014 	add	r0, r3, #20	; 0x14
  4bf004:	e1a03000 	mov	r3, r0
  4bf008:	eafffff5 	b	4befe4 <_ZN8SpawnMgr12CheckDelayedEv+0x7f0>
  4bf00c:	e2830018 	add	r0, r3, #24	; 0x18
  4bf010:	e1a03000 	mov	r3, r0
  4bf014:	eafffff2 	b	4befe4 <_ZN8SpawnMgr12CheckDelayedEv+0x7f0>
  4bf018:	ebfba39d 	bl	3a7e94 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  4bf01c:	e3500000 	cmp	r0, #0	; 0x0
  4bf020:	0afffe0d 	beq	4be85c <_ZN8SpawnMgr12CheckDelayedEv+0x68>
  4bf024:	e5981018 	ldr	r1, [r8, #24]
  4bf028:	e5983008 	ldr	r3, [r8, #8]
  4bf02c:	eafffec1 	b	4beb38 <_ZN8SpawnMgr12CheckDelayedEv+0x344>
  4bf030:	e28e1004 	add	r1, lr, #4	; 0x4
  4bf034:	e28d00ac 	add	r0, sp, #172	; 0xac
  4bf038:	eb0166cd 	bl	518b74 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_E11_M_set_nodeEPS2_>
  4bf03c:	e59d30b0 	ldr	r3, [sp, #176]
  4bf040:	e58d30ac 	str	r3, [sp, #172]
  4bf044:	eafffee5 	b	4bebe0 <_ZN8SpawnMgr12CheckDelayedEv+0x3ec>
  4bf048:	e1a00003 	mov	r0, r3
  4bf04c:	e3a01001 	mov	r1, #1	; 0x1
  4bf050:	e5933000 	ldr	r3, [r3]
  4bf054:	e1a0e00f 	mov	lr, pc
  4bf058:	e593f1a0 	ldr	pc, [r3, #416]
  4bf05c:	eafffe27 	b	4be900 <_ZN8SpawnMgr12CheckDelayedEv+0x10c>
  4bf060:	e5983000 	ldr	r3, [r8]
  4bf064:	e5982014 	ldr	r2, [r8, #20]
  4bf068:	e0633002 	rsb	r3, r3, r2
  4bf06c:	e1b03123 	lsrs	r3, r3, #2
  4bf070:	1a000002 	bne	4bf080 <_ZN8SpawnMgr12CheckDelayedEv+0x88c>
  4bf074:	e3a00001 	mov	r0, #1	; 0x1
  4bf078:	e1a01000 	mov	r1, r0
  4bf07c:	eb017d40 	bl	51e584 <_ZNSt6vectorIP8Teleport13GameAllocatorIS1_EED1Ev+0x36c8>
  4bf080:	e7948005 	ldr	r8, [r4, r5]
  4bf084:	e3a0000c 	mov	r0, #12	; 0xc
  4bf088:	e5989014 	ldr	r9, [r8, #20]
  4bf08c:	ebfb29ad 	bl	389748 <_ZSt16__deque_buf_sizej>
  4bf090:	e3a0300c 	mov	r3, #12	; 0xc
  4bf094:	e0000093 	mul	r0, r3, r0
  4bf098:	ebfb34b2 	bl	38c368 <_Z11CustomAllocj>
  4bf09c:	e5090004 	str	r0, [r9, #-4]
  4bf0a0:	e2880008 	add	r0, r8, #8	; 0x8
  4bf0a4:	e5981014 	ldr	r1, [r8, #20]
  4bf0a8:	e2411004 	sub	r1, r1, #4	; 0x4
  4bf0ac:	eb0166b0 	bl	518b74 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_E11_M_set_nodeEPS2_>
  4bf0b0:	e5983010 	ldr	r3, [r8, #16]
  4bf0b4:	e243300c 	sub	r3, r3, #12	; 0xc
  4bf0b8:	e5883008 	str	r3, [r8, #8]
  4bf0bc:	e3530000 	cmp	r3, #0	; 0x0
  4bf0c0:	01a02003 	moveq	r2, r3
  4bf0c4:	159d9010 	ldrne	r9, [sp, #16]
  4bf0c8:	0794100b 	ldreq	r1, [r4, fp]
  4bf0cc:	1794c00b 	ldrne	ip, [r4, fp]
  4bf0d0:	18990007 	ldmne	r9, {r0, r1, r2}
  4bf0d4:	05910010 	ldreq	r0, [r1, #16]
  4bf0d8:	18830007 	stmne	r3, {r0, r1, r2}
  4bf0dc:	15982008 	ldrne	r2, [r8, #8]
  4bf0e0:	159c0010 	ldrne	r0, [ip, #16]
  4bf0e4:	eaffff07 	b	4bed08 <_ZN8SpawnMgr12CheckDelayedEv+0x514>
  4bf0e8:	e59f0074 	ldr	r0, [pc, #116]	; 4bf164 <_ZN8SpawnMgr12CheckDelayedEv+0x970>
  4bf0ec:	e08f0000 	add	r0, pc, r0
  4bf0f0:	eb111784 	bl	904f08 <_ZN3glf7Console7PrintlnEPKcz>
  4bf0f4:	eafffe0d 	b	4be930 <_ZN8SpawnMgr12CheckDelayedEv+0x13c>
  4bf0f8:	e3a0000c 	mov	r0, #12	; 0xc
  4bf0fc:	e58d300c 	str	r3, [sp, #12]
  4bf100:	ebfb2990 	bl	389748 <_ZSt16__deque_buf_sizej>
  4bf104:	e59d300c 	ldr	r3, [sp, #12]
  4bf108:	e3a01000 	mov	r1, #0	; 0x0
  4bf10c:	e1a00003 	mov	r0, r3
  4bf110:	ebfb349a 	bl	38c380 <_Z10CustomFreePvi>
  4bf114:	e5981024 	ldr	r1, [r8, #36]
  4bf118:	e2880018 	add	r0, r8, #24	; 0x18
  4bf11c:	e2411004 	sub	r1, r1, #4	; 0x4
  4bf120:	eb016693 	bl	518b74 <_ZNSt15_Deque_iteratorI12DelayedSpawnRS0_PS0_E11_M_set_nodeEPS2_>
  4bf124:	e5983020 	ldr	r3, [r8, #32]
  4bf128:	eaffff82 	b	4bef38 <_ZN8SpawnMgr12CheckDelayedEv+0x744>
  4bf12c:	009c6ca0 	.word	0x009c6ca0
  4bf130:	000045a0 	.word	0x000045a0
  4bf134:	00002e2c 	.word	0x00002e2c
  4bf138:	0000480c 	.word	0x0000480c
  4bf13c:	00001110 	.word	0x00001110
  4bf140:	000025b4 	.word	0x000025b4
  4bf144:	00003dbc 	.word	0x00003dbc
  4bf148:	000029f4 	.word	0x000029f4
  4bf14c:	00003600 	.word	0x00003600
  4bf150:	000011f4 	.word	0x000011f4
  4bf154:	00003974 	.word	0x00003974
  4bf158:	0087c40c 	.word	0x0087c40c
  4bf15c:	000019f8 	.word	0x000019f8
  4bf160:	0087c2b4 	.word	0x0087c2b4
  4bf164:	008b53f8 	.word	0x008b53f8
