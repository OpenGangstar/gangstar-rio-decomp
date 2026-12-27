/* _ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2
 * Vehicle::_handleBurnoutTrigger(bool, b2Vec2 const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 6513
 * Address: 0x006211d0  Size: 0x114
 * Instruction mode: ARM
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle; source candidate from embedded path
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Alias symbol indices: 6513
 * Status: analysis listing
 */

006211d0 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2>:
  6211d0:	e92d4070 	push	{r4, r5, r6, lr}
  6211d4:	e5d03351 	ldrb	r3, [r0, #849]
  6211d8:	e59f40f8 	ldr	r4, [pc, #248]	; 6212d8 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x108>
  6211dc:	e24dd048 	sub	sp, sp, #72	; 0x48
  6211e0:	e3530000 	cmp	r3, #0	; 0x0
  6211e4:	e1a05000 	mov	r5, r0
  6211e8:	e08f4004 	add	r4, pc, r4
  6211ec:	0a00000e 	beq	62122c <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x5c>
  6211f0:	e5d03350 	ldrb	r3, [r0, #848]
  6211f4:	e3530000 	cmp	r3, #0	; 0x0
  6211f8:	0a000001 	beq	621204 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x34>
  6211fc:	e3510000 	cmp	r1, #0	; 0x0
  621200:	1a00000b 	bne	621234 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x64>
  621204:	e5951344 	ldr	r1, [r5, #836]
  621208:	e3a06000 	mov	r6, #0	; 0x0
  62120c:	e5c56350 	strb	r6, [r5, #848]
  621210:	e1510006 	cmp	r1, r6
  621214:	0a000004 	beq	62122c <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x5c>
  621218:	e59f30bc 	ldr	r3, [pc, #188]	; 6212dc <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x10c>
  62121c:	e7943003 	ldr	r3, [r4, r3]
  621220:	e5930000 	ldr	r0, [r3]
  621224:	eb0d2b8b 	bl	96c058 <_ZN7b2World12DestroyJointEP7b2Joint>
  621228:	e5856344 	str	r6, [r5, #836]
  62122c:	e28dd048 	add	sp, sp, #72	; 0x48
  621230:	e8bd8070 	pop	{r4, r5, r6, pc}
  621234:	e5900184 	ldr	r0, [r0, #388]
  621238:	e58d2004 	str	r2, [sp, #4]
  62123c:	eb00377f 	bl	62f040 <_ZN10VehicleTabD0Ev+0xc70>
  621240:	e595c344 	ldr	ip, [r5, #836]
  621244:	e59d2004 	ldr	r2, [sp, #4]
  621248:	e35c0000 	cmp	ip, #0	; 0x0
  62124c:	1afffff6 	bne	62122c <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x5c>
  621250:	e1a03002 	mov	r3, r2
  621254:	e59f2084 	ldr	r2, [pc, #132]	; 6212e0 <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x110>
  621258:	e28d6008 	add	r6, sp, #8	; 0x8
  62125c:	e5951184 	ldr	r1, [r5, #388]
  621260:	e1a00006 	mov	r0, r6
  621264:	eddf7a1a 	flds	s15, [pc, #104]
  621268:	e7942002 	ldr	r2, [r4, r2]
  62126c:	e3a0e001 	mov	lr, #1	; 0x1
  621270:	edcd7a10 	fsts	s15, [sp, #64]
  621274:	e58de008 	str	lr, [sp, #8]
  621278:	e5cdc03c 	strb	ip, [sp, #60]
  62127c:	edcd7a07 	fsts	s15, [sp, #28]
  621280:	e5922000 	ldr	r2, [r2]
  621284:	edcd7a08 	fsts	s15, [sp, #32]
  621288:	e58dc00c 	str	ip, [sp, #12]
  62128c:	edcd7a09 	fsts	s15, [sp, #36]
  621290:	e58dc010 	str	ip, [sp, #16]
  621294:	edcd7a0a 	fsts	s15, [sp, #40]
  621298:	e58dc014 	str	ip, [sp, #20]
  62129c:	edcd7a0b 	fsts	s15, [sp, #44]
  6212a0:	e5cdc018 	strb	ip, [sp, #24]
  6212a4:	edcd7a0d 	fsts	s15, [sp, #52]
  6212a8:	edcd7a0e 	fsts	s15, [sp, #56]
  6212ac:	edcd7a11 	fsts	s15, [sp, #68]
  6212b0:	e5cdc030 	strb	ip, [sp, #48]
  6212b4:	eb0d4775 	bl	973090 <_ZN18b2RevoluteJointDef10InitializeEP6b2BodyS1_RK6b2Vec2>
  6212b8:	e59f301c 	ldr	r3, [pc, #28]	; 6212dc <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x10c>
  6212bc:	e1a01006 	mov	r1, r6
  6212c0:	e7943003 	ldr	r3, [r4, r3]
  6212c4:	e5930000 	ldr	r0, [r3]
  6212c8:	eb0d2b16 	bl	96bf28 <_ZN7b2World11CreateJointEPK10b2JointDef>
  6212cc:	e5850344 	str	r0, [r5, #836]
  6212d0:	eaffffd5 	b	62122c <_ZN7Vehicle21_handleBurnoutTriggerEbRK6b2Vec2+0x5c>
  6212d4:	00000000 	.word	0x00000000
  6212d8:	008642bc 	.word	0x008642bc
  6212dc:	0000192c 	.word	0x0000192c
  6212e0:	0000266c 	.word	0x0000266c
