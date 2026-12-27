/* _ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 14811
 * Address: 0x00563e70  Size: 0x14b0
 * Instruction mode: ARM
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source candidate from embedded path
 * Source file candidate: Character.cpp
 * Section: .text
 * Alias symbol indices: 14811
 * Status: analysis listing
 */

00563e70 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE>:
  563e70:	e24dd010 	sub	sp, sp, #16	; 0x10
  563e74:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  563e78:	ed2d8b02 	vstmdb	sp!, {d8}
  563e7c:	e24dd0a4 	sub	sp, sp, #164	; 0xa4
  563e80:	e28dc0d4 	add	ip, sp, #212	; 0xd4
  563e84:	e59f579c 	ldr	r5, [pc, #1948]	; 564628 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7b8>
  563e88:	e59d60ec 	ldr	r6, [sp, #236]
  563e8c:	e1a04000 	mov	r4, r0
  563e90:	e88c000e 	stm	ip, {r1, r2, r3}
  563e94:	e2460001 	sub	r0, r6, #1	; 0x1
  563e98:	e59d70e0 	ldr	r7, [sp, #224]
  563e9c:	e08f5005 	add	r5, pc, r5
  563ea0:	e35000d8 	cmp	r0, #216	; 0xd8
  563ea4:	908ff100 	addls	pc, pc, r0, lsl #2
  563ea8:	ea0000dd 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563eac:	ea000164 	b	564444 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x5d4>
  563eb0:	ea0000db 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563eb4:	ea0000da 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563eb8:	ea0000d9 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ebc:	ea0000d8 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ec0:	ea0000d7 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ec4:	ea0000d6 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ec8:	ea0000d5 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ecc:	ea0000d4 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ed0:	ea0000d3 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ed4:	ea0000d2 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ed8:	ea0000d1 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563edc:	ea0000d0 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ee0:	ea0000cf 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ee4:	ea0000ce 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ee8:	ea0000cd 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563eec:	ea0000cc 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ef0:	ea0000cb 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ef4:	ea00013c 	b	5643ec <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x57c>
  563ef8:	ea0000c9 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563efc:	ea0000c8 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f00:	ea0000c7 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f04:	ea0000c6 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f08:	ea0000c5 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f0c:	ea0000c4 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f10:	ea0000c3 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f14:	ea0000c2 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f18:	ea0000c1 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f1c:	ea0000c0 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f20:	ea0000bf 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f24:	ea0000be 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f28:	ea0000bd 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f2c:	ea0000bc 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f30:	ea0000bb 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f34:	ea0000ba 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f38:	ea0000b9 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f3c:	ea0000b8 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f40:	ea0000b7 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f44:	ea0000b6 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f48:	ea0000b5 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f4c:	ea0000b4 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f50:	ea0000b3 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f54:	ea000119 	b	5643c0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x550>
  563f58:	ea0000b1 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f5c:	ea0000b0 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f60:	ea0000af 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f64:	ea0000ae 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f68:	ea0000ad 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f6c:	ea0000ac 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f70:	ea0000ab 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f74:	ea0000aa 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f78:	ea0000a9 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f7c:	ea0000a8 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f80:	ea0000a7 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f84:	ea0000a6 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f88:	ea0000a5 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f8c:	ea0000a4 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f90:	ea0000a3 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f94:	ea0000a2 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f98:	ea0000a1 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563f9c:	ea0000a0 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fa0:	ea000102 	b	5643b0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x540>
  563fa4:	ea0000f5 	b	564380 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x510>
  563fa8:	ea000289 	b	5649d4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xb64>
  563fac:	ea00027b 	b	5649a0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xb30>
  563fb0:	ea000287 	b	5649d4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xb64>
  563fb4:	ea000258 	b	56491c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xaac>
  563fb8:	ea000099 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fbc:	ea000098 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fc0:	ea000338 	b	564ca8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe38>
  563fc4:	ea00030e 	b	564c04 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xd94>
  563fc8:	ea000095 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fcc:	ea000094 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fd0:	ea000093 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fd4:	ea000092 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fd8:	ea000091 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fdc:	ea000090 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fe0:	ea00008f 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fe4:	ea00008e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fe8:	ea00008d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563fec:	ea00008c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ff0:	ea00008b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ff4:	ea00008a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ff8:	ea000089 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  563ffc:	ea000088 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564000:	ea000087 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564004:	ea000086 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564008:	ea000085 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56400c:	ea000084 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564010:	ea000083 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564014:	ea000082 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564018:	ea000081 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56401c:	ea000080 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564020:	ea00007f 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564024:	ea00007e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564028:	ea00007d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56402c:	ea00007c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564030:	ea00007b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564034:	ea00007a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564038:	ea0002eb 	b	564bec <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xd7c>
  56403c:	ea000290 	b	564a84 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xc14>
  564040:	ea000357 	b	564da4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xf34>
  564044:	ea000337 	b	564d28 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xeb8>
  564048:	ea00008c 	b	564280 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x410>
  56404c:	ea0002e6 	b	564bec <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xd7c>
  564050:	ea000073 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564054:	ea000072 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564058:	ea000071 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56405c:	ea00007e 	b	56425c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3ec>
  564060:	ea000086 	b	564280 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x410>
  564064:	ea000085 	b	564280 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x410>
  564068:	ea00020e 	b	5648a8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xa38>
  56406c:	ea00006c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564070:	ea00006b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564074:	ea00006a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564078:	ea000069 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56407c:	ea000068 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564080:	ea000067 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564084:	ea000066 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564088:	ea000065 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56408c:	ea000064 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564090:	ea000063 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564094:	ea000062 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564098:	ea000061 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56409c:	ea000060 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640a0:	ea00005f 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640a4:	ea00005e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640a8:	ea00005d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640ac:	ea00005c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640b0:	ea00005b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640b4:	ea00005a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640b8:	ea000059 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640bc:	ea000058 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640c0:	ea000057 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640c4:	ea000056 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640c8:	ea000055 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640cc:	ea000054 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640d0:	ea000053 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640d4:	ea000052 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640d8:	ea000051 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640dc:	ea000050 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640e0:	ea0000d7 	b	564444 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x5d4>
  5640e4:	ea00004e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640e8:	ea0001b4 	b	5647c0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x950>
  5640ec:	ea00004c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640f0:	ea00004b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640f4:	ea00004a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5640f8:	ea0001a1 	b	564784 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x914>
  5640fc:	ea000048 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564100:	ea00017a 	b	5646f0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x880>
  564104:	ea000046 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564108:	ea000045 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56410c:	ea000044 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564110:	ea000043 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564114:	ea000042 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564118:	ea000041 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56411c:	ea000040 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564120:	ea0001a3 	b	5647b4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x944>
  564124:	ea00003e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564128:	ea00003d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56412c:	ea00003c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564130:	ea00003b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564134:	ea00015b 	b	5646a8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x838>
  564138:	ea000039 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56413c:	ea000038 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564140:	ea000037 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564144:	ea000036 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564148:	ea000035 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56414c:	ea00013a 	b	56463c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7cc>
  564150:	ea000033 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564154:	ea000032 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564158:	ea000031 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56415c:	ea000030 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564160:	ea00002f 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564164:	ea00002e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564168:	ea00002d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56416c:	ea00002c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564170:	ea00002b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564174:	ea00002a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564178:	ea000029 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56417c:	ea0000b4 	b	564454 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x5e4>
  564180:	ea000027 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564184:	ea000026 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564188:	ea000225 	b	564a24 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xbb4>
  56418c:	ea000024 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564190:	ea000023 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564194:	ea00021f 	b	564a18 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xba8>
  564198:	ea000021 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56419c:	ea000020 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641a0:	ea00001f 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641a4:	ea000222 	b	564a34 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xbc4>
  5641a8:	ea00001d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641ac:	ea00001c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641b0:	ea00021f 	b	564a34 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xbc4>
  5641b4:	ea00001a 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641b8:	ea000019 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641bc:	ea000018 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641c0:	ea000017 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641c4:	ea000016 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641c8:	ea000015 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641cc:	ea000014 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641d0:	ea000013 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641d4:	ea000012 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641d8:	ea000011 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641dc:	ea000010 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641e0:	ea00000f 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641e4:	ea00000e 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641e8:	ea00000d 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641ec:	ea00000c 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641f0:	ea00000b 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641f4:	ea0001b9 	b	5648e0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xa70>
  5641f8:	ea000009 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5641fc:	ea000008 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564200:	ea000007 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564204:	ea0001c1 	b	564910 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xaa0>
  564208:	ea000005 	b	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56420c:	ea000168 	b	5647b4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x944>
  564210:	e1a00008 	mov	r0, r8
  564214:	e3a01055 	mov	r1, #85	; 0x55
  564218:	ebfdaa8d 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  56421c:	e1500007 	cmp	r0, r7
  564220:	0a0001a6 	beq	5648c0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xa50>
  564224:	e3a07000 	mov	r7, #0	; 0x0
  564228:	e1a01006 	mov	r1, r6
  56422c:	e1a00004 	mov	r0, r4
  564230:	eb00092e 	bl	5666f0 <_ZNK9Character20isMonitoredAnimationEi>
  564234:	e3500000 	cmp	r0, #0	; 0x0
  564238:	0a000001 	beq	564244 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3d4>
  56423c:	e1a00004 	mov	r0, r4
  564240:	eb000923 	bl	5666d4 <_ZN9Character23resetAnimationToMonitorEv>
  564244:	e1a00007 	mov	r0, r7
  564248:	e28dd0a4 	add	sp, sp, #164	; 0xa4
  56424c:	ecbd8b02 	vldmia	sp!, {d8}
  564250:	e8bd4ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
  564254:	e28dd010 	add	sp, sp, #16	; 0x10
  564258:	e12fff1e 	bx	lr
  56425c:	e3e03000 	mvn	r3, #0	; 0x0
  564260:	e5941894 	ldr	r1, [r4, #2196]
  564264:	e1a00004 	mov	r0, r4
  564268:	e58d3000 	str	r3, [sp]
  56426c:	e3a02008 	mov	r2, #8	; 0x8
  564270:	e594c000 	ldr	ip, [r4]
  564274:	e3a03000 	mov	r3, #0	; 0x0
  564278:	e1a0e00f 	mov	lr, pc
  56427c:	e59cf0d0 	ldr	pc, [ip, #208]
  564280:	e3a07000 	mov	r7, #0	; 0x0
  564284:	e3a08001 	mov	r8, #1	; 0x1
  564288:	eddf7ae4 	flds	s15, [pc, #912]
  56428c:	ed9f7ae4 	flds	s14, [pc, #912]
  564290:	ee173a90 	fmrs	r3, s15
  564294:	ee172a10 	fmrs	r2, s14
  564298:	e584364c 	str	r3, [r4, #1612]
  56429c:	e1a00004 	mov	r0, r4
  5642a0:	e1a01007 	mov	r1, r7
  5642a4:	e5842658 	str	r2, [r4, #1624]
  5642a8:	e5843660 	str	r3, [r4, #1632]
  5642ac:	e5843664 	str	r3, [r4, #1636]
  5642b0:	e5843640 	str	r3, [r4, #1600]
  5642b4:	e5843648 	str	r3, [r4, #1608]
  5642b8:	e5843644 	str	r3, [r4, #1604]
  5642bc:	e5847778 	str	r7, [r4, #1912]
  5642c0:	e5c4765c 	strb	r7, [r4, #1628]
  5642c4:	e5c4766a 	strb	r7, [r4, #1642]
  5642c8:	e5c48520 	strb	r8, [r4, #1312]
  5642cc:	e5c48521 	strb	r8, [r4, #1313]
  5642d0:	e5848650 	str	r8, [r4, #1616]
  5642d4:	e5c48654 	strb	r8, [r4, #1620]
  5642d8:	e5847638 	str	r7, [r4, #1592]
  5642dc:	e5c47623 	strb	r7, [r4, #1571]
  5642e0:	eb0071ad 	bl	58099c <_ZN9Character11setClimbingEb>
  5642e4:	e584852c 	str	r8, [r4, #1324]
  5642e8:	e5943000 	ldr	r3, [r4]
  5642ec:	e1a00004 	mov	r0, r4
  5642f0:	e1a0e00f 	mov	lr, pc
  5642f4:	e593f094 	ldr	pc, [r3, #148]
  5642f8:	e1500007 	cmp	r0, r7
  5642fc:	da00000f 	ble	564340 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x4d0>
  564300:	e59fc330 	ldr	ip, [pc, #816]	; 564638 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c8>
  564304:	e3a0104f 	mov	r1, #79	; 0x4f
  564308:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  56430c:	e3a0307d 	mov	r3, #125	; 0x7d
  564310:	e1a00004 	mov	r0, r4
  564314:	e58d7004 	str	r7, [sp, #4]
  564318:	e795800c 	ldr	r8, [r5, ip]
  56431c:	e58d8000 	str	r8, [sp]
  564320:	eb004bd6 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564324:	e1a00004 	mov	r0, r4
  564328:	e3a01059 	mov	r1, #89	; 0x59
  56432c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564330:	e3a0307d 	mov	r3, #125	; 0x7d
  564334:	e58d8000 	str	r8, [sp]
  564338:	e58d7004 	str	r7, [sp, #4]
  56433c:	eb004bcf 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564340:	e1a00004 	mov	r0, r4
  564344:	eb001a6e 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  564348:	e3500000 	cmp	r0, #0	; 0x0
  56434c:	0affffb4 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564350:	ebf95499 	bl	3b95bc <_ZN9GS3DStuff8isInGameEv>
  564354:	e3500000 	cmp	r0, #0	; 0x0
  564358:	0affffb1 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  56435c:	e59f22c8 	ldr	r2, [pc, #712]	; 56462c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7bc>
  564360:	e3073af4 	movw	r3, #31476	; 0x7af4
  564364:	e3403001 	movt	r3, #1	; 0x1
  564368:	e3a07000 	mov	r7, #0	; 0x0
  56436c:	e7952002 	ldr	r2, [r5, r2]
  564370:	e5922000 	ldr	r2, [r2]
  564374:	e7920003 	ldr	r0, [r2, r3]
  564378:	ebfb68f8 	bl	43e760 <_ZN15CControlManager6unlockEv>
  56437c:	eaffffa9 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564380:	e30038b8 	movw	r3, #2232	; 0x8b8
  564384:	e3a02a01 	mov	r2, #4096	; 0x1000
  564388:	e18480d3 	ldrd	r8, [r4, r3]
  56438c:	e3a03000 	mov	r3, #0	; 0x0
  564390:	e0080002 	and	r0, r8, r2
  564394:	e0091003 	and	r1, r9, r3
  564398:	e3500a01 	cmp	r0, #4096	; 0x1000
  56439c:	1a000003 	bne	5643b0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x540>
  5643a0:	e3510000 	cmp	r1, #0	; 0x0
  5643a4:	1a000001 	bne	5643b0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x540>
  5643a8:	e1a00004 	mov	r0, r4
  5643ac:	eb002db8 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  5643b0:	e1a00004 	mov	r0, r4
  5643b4:	e3a07000 	mov	r7, #0	; 0x0
  5643b8:	eb002cc8 	bl	56f6e0 <_ZN9Character13finalizeDeathEv>
  5643bc:	eaffff99 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5643c0:	e284506c 	add	r5, r4, #108	; 0x6c
  5643c4:	e3a01035 	mov	r1, #53	; 0x35
  5643c8:	e1a00005 	mov	r0, r5
  5643cc:	ebfdaa20 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5643d0:	e1500007 	cmp	r0, r7
  5643d4:	1a0002b0 	bne	564e9c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x102c>
  5643d8:	e3a07000 	mov	r7, #0	; 0x0
  5643dc:	e3a03001 	mov	r3, #1	; 0x1
  5643e0:	e5847638 	str	r7, [r4, #1592]
  5643e4:	e5c43ab0 	strb	r3, [r4, #2736]
  5643e8:	eaffff8e 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5643ec:	e30d170a 	movw	r1, #55050	; 0xd70a
  5643f0:	e1a00004 	mov	r0, r4
  5643f4:	e3431c23 	movt	r1, #15395	; 0x3c23
  5643f8:	eb002a70 	bl	56edc0 <_ZN9Character7setMassEf>
  5643fc:	e59fc234 	ldr	ip, [pc, #564]	; 564638 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c8>
  564400:	e3a0307d 	mov	r3, #125	; 0x7d
  564404:	e1a00004 	mov	r0, r4
  564408:	e3a0104f 	mov	r1, #79	; 0x4f
  56440c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564410:	e795c00c 	ldr	ip, [r5, ip]
  564414:	e3a05000 	mov	r5, #0	; 0x0
  564418:	e58d5004 	str	r5, [sp, #4]
  56441c:	e58dc000 	str	ip, [sp]
  564420:	eb004b96 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564424:	e5943670 	ldr	r3, [r4, #1648]
  564428:	e3130010 	tst	r3, #16	; 0x10
  56442c:	e1a07000 	mov	r7, r0
  564430:	0affff7c 	beq	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564434:	e5c45625 	strb	r5, [r4, #1573]
  564438:	e1a00004 	mov	r0, r4
  56443c:	eb002a63 	bl	56edd0 <_ZN9Character9resetMassEv>
  564440:	eaffff78 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564444:	e3a03001 	mov	r3, #1	; 0x1
  564448:	e3a07000 	mov	r7, #0	; 0x0
  56444c:	e5c43ab8 	strb	r3, [r4, #2744]
  564450:	eaffff74 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564454:	e1a00004 	mov	r0, r4
  564458:	e3a0a101 	mov	sl, #1073741824	; 0x40000000
  56445c:	eb002dac 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  564460:	e30038b8 	movw	r3, #2232	; 0x8b8
  564464:	e3a0b000 	mov	fp, #0	; 0x0
  564468:	e18400d3 	ldrd	r0, [r4, r3]
  56446c:	e000800a 	and	r8, r0, sl
  564470:	e001900b 	and	r9, r1, fp
  564474:	e3580101 	cmp	r8, #1073741824	; 0x40000000
  564478:	0a0002cf 	beq	564fbc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x114c>
  56447c:	e5d4777c 	ldrb	r7, [r4, #1916]
  564480:	e3570000 	cmp	r7, #0	; 0x0
  564484:	0a0002a4 	beq	564f1c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x10ac>
  564488:	e3a07000 	mov	r7, #0	; 0x0
  56448c:	e3a03001 	mov	r3, #1	; 0x1
  564490:	e5c4777c 	strb	r7, [r4, #1916]
  564494:	e5c4377e 	strb	r3, [r4, #1918]
  564498:	e5940024 	ldr	r0, [r4, #36]
  56449c:	e28d8008 	add	r8, sp, #8	; 0x8
  5644a0:	eb04ce08 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  5644a4:	e28d505c 	add	r5, sp, #92	; 0x5c
  5644a8:	e1a01000 	mov	r1, r0
  5644ac:	e1a00008 	mov	r0, r8
  5644b0:	eb00d2ac 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  5644b4:	e1a01008 	mov	r1, r8
  5644b8:	e1a00005 	mov	r0, r5
  5644bc:	ebfcfa57 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  5644c0:	e3001fdb 	movw	r1, #4059	; 0xfdb
  5644c4:	e28d006c 	add	r0, sp, #108	; 0x6c
  5644c8:	e3431fc9 	movt	r1, #16329	; 0x3fc9
  5644cc:	eb00d267 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  5644d0:	ed9d5a17 	flds	s10, [sp, #92]
  5644d4:	ed9d2a1a 	flds	s4, [sp, #104]
  5644d8:	ed9d4a1b 	flds	s8, [sp, #108]
  5644dc:	eddd5a1c 	flds	s11, [sp, #112]
  5644e0:	ed9d3a1d 	flds	s6, [sp, #116]
  5644e4:	ee256a04 	fmuls	s12, s10, s8
  5644e8:	eddd4a19 	flds	s9, [sp, #100]
  5644ec:	eddd3a18 	flds	s7, [sp, #96]
  5644f0:	eddd2a1e 	flds	s5, [sp, #120]
  5644f4:	e5943024 	ldr	r3, [r4, #36]
  5644f8:	e1a01005 	mov	r1, r5
  5644fc:	e1a00003 	mov	r0, r3
  564500:	ee646a02 	fmuls	s13, s8, s4
  564504:	ee227a25 	fmuls	s14, s4, s11
  564508:	ee627a03 	fmuls	s15, s4, s6
  56450c:	ee126a82 	fmscs	s12, s5, s4
  564510:	ee426a85 	fmacs	s13, s5, s10
  564514:	ee027aa3 	fmacs	s14, s5, s7
  564518:	ee427aa4 	fmacs	s15, s5, s9
  56451c:	ee056ae3 	fnmacs	s12, s11, s7
  564520:	ee456aa4 	fmacs	s13, s11, s9
  564524:	ee057a03 	fmacs	s14, s10, s6
  564528:	ee447a23 	fmacs	s15, s8, s7
  56452c:	ee046ac3 	fnmacs	s12, s9, s6
  564530:	ee436a63 	fnmacs	s13, s6, s7
  564534:	ed8d6a1a 	fsts	s12, [sp, #104]
  564538:	ee047a64 	fnmacs	s14, s8, s9
  56453c:	edcd6a17 	fsts	s13, [sp, #92]
  564540:	ee457a65 	fnmacs	s15, s10, s11
  564544:	ed8d7a18 	fsts	s14, [sp, #96]
  564548:	edcd7a19 	fsts	s15, [sp, #100]
  56454c:	e5933000 	ldr	r3, [r3]
  564550:	e1a0e00f 	mov	lr, pc
  564554:	e593f0a0 	ldr	pc, [r3, #160]
  564558:	e5940430 	ldr	r0, [r4, #1072]
  56455c:	eb04cdd9 	bl	697cc8 <_ZNK6glitch5scene10ISceneNode25getRelativeTransformationEv>
  564560:	e1a01000 	mov	r1, r0
  564564:	e1a00008 	mov	r0, r8
  564568:	eb00d27e 	bl	598f68 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xcf4>
  56456c:	e1a01008 	mov	r1, r8
  564570:	e1a00005 	mov	r0, r5
  564574:	ebfcfa29 	bl	4a2e20 <_ZN6glitch4core10quaternionC1ERKNS0_8CMatrix4IfEE>
  564578:	e3001fdb 	movw	r1, #4059	; 0xfdb
  56457c:	e28d004c 	add	r0, sp, #76	; 0x4c
  564580:	e34b1fc9 	movt	r1, #49097	; 0xbfc9
  564584:	eb00d239 	bl	598e70 <_ZSt22__uninitialized_move_aIPN12CharacterTab10ModuleInfoES2_13GameAllocatorIS1_EET0_T_S6_S5_RT1_+0xbfc>
  564588:	ed9d5a17 	flds	s10, [sp, #92]
  56458c:	ed9d2a1a 	flds	s4, [sp, #104]
  564590:	ed9d4a13 	flds	s8, [sp, #76]
  564594:	eddd5a14 	flds	s11, [sp, #80]
  564598:	ed9d3a15 	flds	s6, [sp, #84]
  56459c:	ee256a04 	fmuls	s12, s10, s8
  5645a0:	eddd4a19 	flds	s9, [sp, #100]
  5645a4:	eddd3a18 	flds	s7, [sp, #96]
  5645a8:	eddd2a16 	flds	s5, [sp, #88]
  5645ac:	e5943430 	ldr	r3, [r4, #1072]
  5645b0:	e1a01005 	mov	r1, r5
  5645b4:	e1a00003 	mov	r0, r3
  5645b8:	ee646a02 	fmuls	s13, s8, s4
  5645bc:	ee227a25 	fmuls	s14, s4, s11
  5645c0:	ee627a03 	fmuls	s15, s4, s6
  5645c4:	ee126a82 	fmscs	s12, s5, s4
  5645c8:	ee426a85 	fmacs	s13, s5, s10
  5645cc:	ee027aa3 	fmacs	s14, s5, s7
  5645d0:	ee427aa4 	fmacs	s15, s5, s9
  5645d4:	ee056ae3 	fnmacs	s12, s11, s7
  5645d8:	ee456aa4 	fmacs	s13, s11, s9
  5645dc:	ee057a03 	fmacs	s14, s10, s6
  5645e0:	ee447a23 	fmacs	s15, s8, s7
  5645e4:	ee046ac3 	fnmacs	s12, s9, s6
  5645e8:	ee436a63 	fnmacs	s13, s6, s7
  5645ec:	ed8d6a1a 	fsts	s12, [sp, #104]
  5645f0:	ee047a64 	fnmacs	s14, s8, s9
  5645f4:	edcd6a17 	fsts	s13, [sp, #92]
  5645f8:	ee457a65 	fnmacs	s15, s10, s11
  5645fc:	ed8d7a18 	fsts	s14, [sp, #96]
  564600:	edcd7a19 	fsts	s15, [sp, #100]
  564604:	e5933000 	ldr	r3, [r3]
  564608:	e1a0e00f 	mov	lr, pc
  56460c:	e593f0a0 	ldr	pc, [r3, #160]
  564610:	e5940024 	ldr	r0, [r4, #36]
  564614:	e3a01001 	mov	r1, #1	; 0x1
  564618:	eb04d1b8 	bl	698d00 <_ZN6glitch5scene10ISceneNode22updateAbsolutePositionEb>
  56461c:	eaffff01 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564620:	00000000 	.word	0x00000000
  564624:	459c4000 	.word	0x459c4000
  564628:	00921608 	.word	0x00921608
  56462c:	000047e0 	.word	0x000047e0
  564630:	00003748 	.word	0x00003748
  564634:	00002344 	.word	0x00002344
  564638:	00002340 	.word	0x00002340
  56463c:	e3a0107d 	mov	r1, #125	; 0x7d
  564640:	e1a00004 	mov	r0, r4
  564644:	eb004c75 	bl	577820 <_ZN9Character18removeSubAnimationEi>
  564648:	e1a00004 	mov	r0, r4
  56464c:	eb0019ac 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  564650:	e3500000 	cmp	r0, #0	; 0x0
  564654:	1a000260 	bne	564fdc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x116c>
  564658:	e1a00004 	mov	r0, r4
  56465c:	eb005b16 	bl	57b2bc <_ZNK9Character16isLockedToTargetEv>
  564660:	e3500000 	cmp	r0, #0	; 0x0
  564664:	0afffeee 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564668:	e1a00004 	mov	r0, r4
  56466c:	e3a07000 	mov	r7, #0	; 0x0
  564670:	eb00561b 	bl	579ee4 <_ZNK9Character15getAimAnimationEv>
  564674:	e3a01001 	mov	r1, #1	; 0x1
  564678:	e1a02000 	mov	r2, r0
  56467c:	e1a00004 	mov	r0, r4
  564680:	eb004ac9 	bl	5771ac <_ZN9Character9setActionEii>
  564684:	e51fc054 	ldr	ip, [pc, #-84]	; 564638 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c8>
  564688:	e1a00004 	mov	r0, r4
  56468c:	e3a01001 	mov	r1, #1	; 0x1
  564690:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564694:	e3a0307d 	mov	r3, #125	; 0x7d
  564698:	e795c00c 	ldr	ip, [r5, ip]
  56469c:	e58dc000 	str	ip, [sp]
  5646a0:	eb004bf9 	bl	57768c <_ZN9Character16setNextAnimationEifiPFbPS_N16AnimationManager4ClipEE>
  5646a4:	eafffedf 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5646a8:	e284806c 	add	r8, r4, #108	; 0x6c
  5646ac:	e3a0109b 	mov	r1, #155	; 0x9b
  5646b0:	e1a00008 	mov	r0, r8
  5646b4:	ebfda966 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5646b8:	e1500007 	cmp	r0, r7
  5646bc:	01a00004 	moveq	r0, r4
  5646c0:	03a01052 	moveq	r1, #82	; 0x52
  5646c4:	0a000224 	beq	564f5c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x10ec>
  5646c8:	e1a00008 	mov	r0, r8
  5646cc:	e3a0109c 	mov	r1, #156	; 0x9c
  5646d0:	ebfda95f 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5646d4:	e1500007 	cmp	r0, r7
  5646d8:	13a07000 	movne	r7, #0	; 0x0
  5646dc:	0a00021c 	beq	564f54 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x10e4>
  5646e0:	e1a00004 	mov	r0, r4
  5646e4:	e3a01001 	mov	r1, #1	; 0x1
  5646e8:	eb00bc0b 	bl	59371c <_ZN9Character13setCoverStateEb>
  5646ec:	eafffecd 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5646f0:	e1a00007 	mov	r0, r7
  5646f4:	eb020572 	bl	5e5cc4 <_ZN16AnimationManager14isSubAnimationEi>
  5646f8:	e2507000 	subs	r7, r0, #0	; 0x0
  5646fc:	1a00024a 	bne	56502c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x11bc>
  564700:	e5d43554 	ldrb	r3, [r4, #1364]
  564704:	e3530000 	cmp	r3, #0	; 0x0
  564708:	0afffec6 	beq	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  56470c:	e1a00004 	mov	r0, r4
  564710:	eb00197b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  564714:	e3500000 	cmp	r0, #0	; 0x0
  564718:	0a00027f 	beq	56511c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x12ac>
  56471c:	e284006c 	add	r0, r4, #108	; 0x6c
  564720:	e3a010aa 	mov	r1, #170	; 0xaa
  564724:	e5948488 	ldr	r8, [r4, #1160]
  564728:	ebfda949 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  56472c:	e1580000 	cmp	r8, r0
  564730:	1afffebc 	bne	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564734:	e51f310c 	ldr	r3, [pc, #-268]	; 564630 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c0>
  564738:	e3a02001 	mov	r2, #1	; 0x1
  56473c:	e1a00004 	mov	r0, r4
  564740:	e7958003 	ldr	r8, [r5, r3]
  564744:	e51f3118 	ldr	r3, [pc, #-280]	; 564634 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c4>
  564748:	e598a000 	ldr	sl, [r8]
  56474c:	e7953003 	ldr	r3, [r5, r3]
  564750:	e5c32000 	strb	r2, [r3]
  564754:	e59a2000 	ldr	r2, [sl]
  564758:	e5943000 	ldr	r3, [r4]
  56475c:	e5925120 	ldr	r5, [r2, #288]
  564760:	e1a0e00f 	mov	lr, pc
  564764:	e593f164 	ldr	pc, [r3, #356]
  564768:	ebfb956b 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  56476c:	e1a01000 	mov	r1, r0
  564770:	e1a0000a 	mov	r0, sl
  564774:	e12fff35 	blx	r5
  564778:	e5980000 	ldr	r0, [r8]
  56477c:	eb0056a6 	bl	57a21c <_ZN9Character11leaveCombatEv>
  564780:	eafffea8 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564784:	e1a00004 	mov	r0, r4
  564788:	e3a0104f 	mov	r1, #79	; 0x4f
  56478c:	e51fc15c 	ldr	ip, [pc, #-348]	; 564638 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c8>
  564790:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564794:	e3a0307d 	mov	r3, #125	; 0x7d
  564798:	e3a0e000 	mov	lr, #0	; 0x0
  56479c:	e58de004 	str	lr, [sp, #4]
  5647a0:	e795c00c 	ldr	ip, [r5, ip]
  5647a4:	e58dc000 	str	ip, [sp]
  5647a8:	eb004ab4 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  5647ac:	e1a07000 	mov	r7, r0
  5647b0:	eafffe9c 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5647b4:	e1a00004 	mov	r0, r4
  5647b8:	e3a010db 	mov	r1, #219	; 0xdb
  5647bc:	eafffff2 	b	56478c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x91c>
  5647c0:	e5943000 	ldr	r3, [r4]
  5647c4:	e1a00004 	mov	r0, r4
  5647c8:	e1a0e00f 	mov	lr, pc
  5647cc:	e593f164 	ldr	pc, [r3, #356]
  5647d0:	e3500000 	cmp	r0, #0	; 0x0
  5647d4:	0afffe92 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5647d8:	e5d47554 	ldrb	r7, [r4, #1364]
  5647dc:	e3570000 	cmp	r7, #0	; 0x0
  5647e0:	0a000225 	beq	56507c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x120c>
  5647e4:	e5d4c556 	ldrb	ip, [r4, #1366]
  5647e8:	e35c0000 	cmp	ip, #0	; 0x0
  5647ec:	0a0001e4 	beq	564f84 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1114>
  5647f0:	e51fc1c0 	ldr	ip, [pc, #-448]	; 564638 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c8>
  5647f4:	e1a00004 	mov	r0, r4
  5647f8:	e3a01052 	mov	r1, #82	; 0x52
  5647fc:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564800:	e3a0307d 	mov	r3, #125	; 0x7d
  564804:	e3a0e000 	mov	lr, #0	; 0x0
  564808:	e795c00c 	ldr	ip, [r5, ip]
  56480c:	e88d5000 	stm	sp, {ip, lr}
  564810:	eb004a9a 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564814:	e1a07000 	mov	r7, r0
  564818:	e5943000 	ldr	r3, [r4]
  56481c:	e1a00004 	mov	r0, r4
  564820:	e1a0e00f 	mov	lr, pc
  564824:	e593f164 	ldr	pc, [r3, #356]
  564828:	e5941700 	ldr	r1, [r4, #1792]
  56482c:	ebfb944a 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  564830:	e1a00004 	mov	r0, r4
  564834:	eb001932 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  564838:	e3500000 	cmp	r0, #0	; 0x0
  56483c:	0a000002 	beq	56484c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9dc>
  564840:	e5d43a08 	ldrb	r3, [r4, #2568]
  564844:	e3530000 	cmp	r3, #0	; 0x0
  564848:	1a00026a 	bne	5651f8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1388>
  56484c:	e5943000 	ldr	r3, [r4]
  564850:	e1a00004 	mov	r0, r4
  564854:	e1a0e00f 	mov	lr, pc
  564858:	e593f164 	ldr	pc, [r3, #356]
  56485c:	ebfb952e 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  564860:	e3500021 	cmp	r0, #33	; 0x21
  564864:	1a000246 	bne	565184 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1314>
  564868:	e5943000 	ldr	r3, [r4]
  56486c:	e1a00004 	mov	r0, r4
  564870:	e1a0e00f 	mov	lr, pc
  564874:	e593f164 	ldr	pc, [r3, #356]
  564878:	e5941700 	ldr	r1, [r4, #1792]
  56487c:	ebfb947c 	bl	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  564880:	e5d43554 	ldrb	r3, [r4, #1364]
  564884:	e1a00004 	mov	r0, r4
  564888:	e3530000 	cmp	r3, #0	; 0x0
  56488c:	03a03001 	moveq	r3, #1	; 0x1
  564890:	05c43ab8 	strbeq	r3, [r4, #2744]
  564894:	e3a03000 	mov	r3, #0	; 0x0
  564898:	e5c436eb 	strb	r3, [r4, #1771]
  56489c:	e5c436ea 	strb	r3, [r4, #1770]
  5648a0:	eb00ba59 	bl	59320c <_ZN9Character14setAimingTimerEv>
  5648a4:	eafffe5f 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5648a8:	e284806c 	add	r8, r4, #108	; 0x6c
  5648ac:	e3a01053 	mov	r1, #83	; 0x53
  5648b0:	e1a00008 	mov	r0, r8
  5648b4:	ebfda8e6 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5648b8:	e1500007 	cmp	r0, r7
  5648bc:	1afffe53 	bne	564210 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3a0>
  5648c0:	e3a01004 	mov	r1, #4	; 0x4
  5648c4:	e1a00004 	mov	r0, r4
  5648c8:	eb004a17 	bl	57712c <_ZNK9Character16isAnimationValidEi>
  5648cc:	e3500000 	cmp	r0, #0	; 0x0
  5648d0:	11a00004 	movne	r0, r4
  5648d4:	13a01004 	movne	r1, #4	; 0x4
  5648d8:	0afffe51 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5648dc:	eaffffaa 	b	56478c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x91c>
  5648e0:	e284506c 	add	r5, r4, #108	; 0x6c
  5648e4:	e3a010af 	mov	r1, #175	; 0xaf
  5648e8:	e1a00005 	mov	r0, r5
  5648ec:	ebfda8d8 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5648f0:	e1500007 	cmp	r0, r7
  5648f4:	1a000182 	bne	564f04 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1094>
  5648f8:	e5943000 	ldr	r3, [r4]
  5648fc:	e1a00004 	mov	r0, r4
  564900:	e1a0e00f 	mov	lr, pc
  564904:	e593f1fc 	ldr	pc, [r3, #508]
  564908:	e3a07000 	mov	r7, #0	; 0x0
  56490c:	eafffe45 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564910:	e1a00004 	mov	r0, r4
  564914:	e3a010d4 	mov	r1, #212	; 0xd4
  564918:	eaffff9b 	b	56478c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x91c>
  56491c:	e1a00004 	mov	r0, r4
  564920:	e30c7ccd 	movw	r7, #52429	; 0xcccd
  564924:	eb002929 	bl	56edd0 <_ZN9Character9resetMassEv>
  564928:	e1a00004 	mov	r0, r4
  56492c:	eb002c78 	bl	56fb14 <_ZN9Character15resetCollisionsEv>
  564930:	e5943000 	ldr	r3, [r4]
  564934:	e1a00004 	mov	r0, r4
  564938:	e3437fec 	movt	r7, #16364	; 0x3fec
  56493c:	e1a0e00f 	mov	lr, pc
  564940:	e593f08c 	ldr	pc, [r3, #140]
  564944:	e1a01007 	mov	r1, r7
  564948:	e5903078 	ldr	r3, [r0, #120]
  56494c:	e5930024 	ldr	r0, [r3, #36]
  564950:	eb100d21 	bl	967ddc <_ZN13b2CircleShape7SetZMaxEf>
  564954:	e5943000 	ldr	r3, [r4]
  564958:	e1a00004 	mov	r0, r4
  56495c:	e1a0e00f 	mov	lr, pc
  564960:	e593f08c 	ldr	pc, [r3, #140]
  564964:	e51fe334 	ldr	lr, [pc, #-820]	; 564638 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7c8>
  564968:	e3a0c000 	mov	ip, #0	; 0x0
  56496c:	e3a0104f 	mov	r1, #79	; 0x4f
  564970:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564974:	e3a0307d 	mov	r3, #125	; 0x7d
  564978:	e795e00e 	ldr	lr, [r5, lr]
  56497c:	e58070ac 	str	r7, [r0, #172]
  564980:	e1a00004 	mov	r0, r4
  564984:	e584c888 	str	ip, [r4, #2184]
  564988:	e584c88c 	str	ip, [r4, #2188]
  56498c:	e58de000 	str	lr, [sp]
  564990:	e58dc004 	str	ip, [sp, #4]
  564994:	eb004a39 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564998:	e1a07000 	mov	r7, r0
  56499c:	eafffe21 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5649a0:	e30038b8 	movw	r3, #2232	; 0x8b8
  5649a4:	e3a02a01 	mov	r2, #4096	; 0x1000
  5649a8:	e18400d3 	ldrd	r0, [r4, r3]
  5649ac:	e3a03000 	mov	r3, #0	; 0x0
  5649b0:	e0008002 	and	r8, r0, r2
  5649b4:	e0019003 	and	r9, r1, r3
  5649b8:	e3580a01 	cmp	r8, #4096	; 0x1000
  5649bc:	0a00017b 	beq	564fb0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1140>
  5649c0:	e1a00004 	mov	r0, r4
  5649c4:	e3a0107d 	mov	r1, #125	; 0x7d
  5649c8:	eb004b7e 	bl	5777c8 <_ZN9Character19removeMainAnimationEi>
  5649cc:	e1a07000 	mov	r7, r0
  5649d0:	eafffe14 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5649d4:	e30038b8 	movw	r3, #2232	; 0x8b8
  5649d8:	e3a02a01 	mov	r2, #4096	; 0x1000
  5649dc:	e18400d3 	ldrd	r0, [r4, r3]
  5649e0:	e3a03000 	mov	r3, #0	; 0x0
  5649e4:	e0008002 	and	r8, r0, r2
  5649e8:	e0019003 	and	r9, r1, r3
  5649ec:	e3580a01 	cmp	r8, #4096	; 0x1000
  5649f0:	1afffe0b 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5649f4:	e3590000 	cmp	r9, #0	; 0x0
  5649f8:	1afffe09 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  5649fc:	e1a01009 	mov	r1, r9
  564a00:	e1a00004 	mov	r0, r4
  564a04:	eb002c22 	bl	56fa94 <_ZN9Character16removeCollisionsEb>
  564a08:	e1a00004 	mov	r0, r4
  564a0c:	eb002b33 	bl	56f6e0 <_ZN9Character13finalizeDeathEv>
  564a10:	e1a07009 	mov	r7, r9
  564a14:	eafffe03 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564a18:	e3a07000 	mov	r7, #0	; 0x0
  564a1c:	e5c4761f 	strb	r7, [r4, #1567]
  564a20:	eafffe00 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564a24:	e3a03001 	mov	r3, #1	; 0x1
  564a28:	e3a07000 	mov	r7, #0	; 0x0
  564a2c:	e5c4361f 	strb	r3, [r4, #1567]
  564a30:	eafffdfc 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564a34:	e5943000 	ldr	r3, [r4]
  564a38:	e1a00004 	mov	r0, r4
  564a3c:	e1a0e00f 	mov	lr, pc
  564a40:	e593f140 	ldr	pc, [r3, #320]
  564a44:	e3500000 	cmp	r0, #0	; 0x0
  564a48:	0afffdf5 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564a4c:	e5943000 	ldr	r3, [r4]
  564a50:	e1a00004 	mov	r0, r4
  564a54:	e1a0e00f 	mov	lr, pc
  564a58:	e593f140 	ldr	pc, [r3, #320]
  564a5c:	e5d037d8 	ldrb	r3, [r0, #2008]
  564a60:	e3530000 	cmp	r3, #0	; 0x0
  564a64:	0afffdee 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564a68:	e5943000 	ldr	r3, [r4]
  564a6c:	e1a00004 	mov	r0, r4
  564a70:	e1a0e00f 	mov	lr, pc
  564a74:	e593f140 	ldr	pc, [r3, #320]
  564a78:	e3a07000 	mov	r7, #0	; 0x0
  564a7c:	eb03001d 	bl	624af8 <_ZNK7Vehicle14areDoorsClosedEv>
  564a80:	eafffde8 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564a84:	e5943778 	ldr	r3, [r4, #1912]
  564a88:	e3530005 	cmp	r3, #5	; 0x5
  564a8c:	1afffde4 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564a90:	e5943000 	ldr	r3, [r4]
  564a94:	e1a00004 	mov	r0, r4
  564a98:	e1a0e00f 	mov	lr, pc
  564a9c:	e593f070 	ldr	pc, [r3, #112]
  564aa0:	e5943430 	ldr	r3, [r4, #1072]
  564aa4:	e28d805c 	add	r8, sp, #92	; 0x5c
  564aa8:	e28d9094 	add	r9, sp, #148	; 0x94
  564aac:	e28db088 	add	fp, sp, #136	; 0x88
  564ab0:	ed9f8ad1 	flds	s16, [pc, #836]
  564ab4:	e3a07000 	mov	r7, #0	; 0x0
  564ab8:	e1a0a000 	mov	sl, r0
  564abc:	e1a00003 	mov	r0, r3
  564ac0:	e5933000 	ldr	r3, [r3]
  564ac4:	e1a0e00f 	mov	lr, pc
  564ac8:	e593f0a4 	ldr	pc, [r3, #164]
  564acc:	e1a0100a 	mov	r1, sl
  564ad0:	e1a02000 	mov	r2, r0
  564ad4:	e1a00008 	mov	r0, r8
  564ad8:	ebf891fa 	bl	3892c8 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  564adc:	e2843e66 	add	r3, r4, #1632	; 0x660
  564ae0:	e2833004 	add	r3, r3, #4	; 0x4
  564ae4:	edd37a00 	flds	s15, [r3]
  564ae8:	e5943000 	ldr	r3, [r4]
  564aec:	e1a00009 	mov	r0, r9
  564af0:	edcd7a19 	fsts	s15, [sp, #100]
  564af4:	e1a01004 	mov	r1, r4
  564af8:	e593a07c 	ldr	sl, [r3, #124]
  564afc:	e1a0e00f 	mov	lr, pc
  564b00:	e593f06c 	ldr	pc, [r3, #108]
  564b04:	e1a02008 	mov	r2, r8
  564b08:	e1a01009 	mov	r1, r9
  564b0c:	e1a0000b 	mov	r0, fp
  564b10:	ebfa3f20 	bl	3f4798 <_ZNK6glitch4core8vector3dIfEplERKS2_>
  564b14:	e1a00004 	mov	r0, r4
  564b18:	e1a0100b 	mov	r1, fp
  564b1c:	e12fff3a 	blx	sl
  564b20:	e5943430 	ldr	r3, [r4, #1072]
  564b24:	e28d107c 	add	r1, sp, #124	; 0x7c
  564b28:	e1a00003 	mov	r0, r3
  564b2c:	e5933000 	ldr	r3, [r3]
  564b30:	e59330a8 	ldr	r3, [r3, #168]
  564b34:	ed8d8a1f 	fsts	s16, [sp, #124]
  564b38:	ed8d8a20 	fsts	s16, [sp, #128]
  564b3c:	ed8d8a21 	fsts	s16, [sp, #132]
  564b40:	e12fff33 	blx	r3
  564b44:	e59fc2c4 	ldr	ip, [pc, #708]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  564b48:	e3a0104f 	mov	r1, #79	; 0x4f
  564b4c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564b50:	e1a03007 	mov	r3, r7
  564b54:	e1a00004 	mov	r0, r4
  564b58:	e795500c 	ldr	r5, [r5, ip]
  564b5c:	e88d00a0 	stm	sp, {r5, r7}
  564b60:	eb0049c6 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564b64:	e3a01059 	mov	r1, #89	; 0x59
  564b68:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564b6c:	e1a03007 	mov	r3, r7
  564b70:	e1a00004 	mov	r0, r4
  564b74:	e88d00a0 	stm	sp, {r5, r7}
  564b78:	eb0049c0 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564b7c:	e3a03001 	mov	r3, #1	; 0x1
  564b80:	ee182a10 	fmrs	r2, s16
  564b84:	eddf7a9d 	flds	s15, [pc, #628]
  564b88:	e58426bc 	str	r2, [r4, #1724]
  564b8c:	e5c43654 	strb	r3, [r4, #1620]
  564b90:	ee172a90 	fmrs	r2, s15
  564b94:	e1a00004 	mov	r0, r4
  564b98:	e5842658 	str	r2, [r4, #1624]
  564b9c:	e5c43520 	strb	r3, [r4, #1312]
  564ba0:	ee182a10 	fmrs	r2, s16
  564ba4:	e5c43521 	strb	r3, [r4, #1313]
  564ba8:	e5847778 	str	r7, [r4, #1912]
  564bac:	e5c4766a 	strb	r7, [r4, #1642]
  564bb0:	e5c4765c 	strb	r7, [r4, #1628]
  564bb4:	e5842660 	str	r2, [r4, #1632]
  564bb8:	e5842664 	str	r2, [r4, #1636]
  564bbc:	e5842640 	str	r2, [r4, #1600]
  564bc0:	e5842648 	str	r2, [r4, #1608]
  564bc4:	e5842644 	str	r2, [r4, #1604]
  564bc8:	e584264c 	str	r2, [r4, #1612]
  564bcc:	e5843650 	str	r3, [r4, #1616]
  564bd0:	eb00184b 	bl	56ad04 <_ZNK9Character15isCurrentPlayerEv>
  564bd4:	e1500007 	cmp	r0, r7
  564bd8:	0afffd91 	beq	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564bdc:	ebfe7270 	bl	5015a4 <_ZN13CameraManager11getInstanceEv>
  564be0:	e1a01007 	mov	r1, r7
  564be4:	ebfe7d1d 	bl	504060 <_ZN13CameraManager15setClimbingModeEb>
  564be8:	eafffd8e 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564bec:	e3a03006 	mov	r3, #6	; 0x6
  564bf0:	e3a07000 	mov	r7, #0	; 0x0
  564bf4:	e5843778 	str	r3, [r4, #1912]
  564bf8:	e3a03001 	mov	r3, #1	; 0x1
  564bfc:	e5c4366a 	strb	r3, [r4, #1642]
  564c00:	eafffd88 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564c04:	e284806c 	add	r8, r4, #108	; 0x6c
  564c08:	e3a010dc 	mov	r1, #220	; 0xdc
  564c0c:	e1a00008 	mov	r0, r8
  564c10:	ebfda80f 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564c14:	e1500007 	cmp	r0, r7
  564c18:	0a000108 	beq	565040 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x11d0>
  564c1c:	e1a00008 	mov	r0, r8
  564c20:	e3a0104b 	mov	r1, #75	; 0x4b
  564c24:	ebfda80a 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564c28:	e1500007 	cmp	r0, r7
  564c2c:	03a07000 	moveq	r7, #0	; 0x0
  564c30:	05c478de 	strbeq	r7, [r4, #2270]
  564c34:	0a000011 	beq	564c80 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe10>
  564c38:	e5943960 	ldr	r3, [r4, #2400]
  564c3c:	e3530000 	cmp	r3, #0	; 0x0
  564c40:	0a00000a 	beq	564c70 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe00>
  564c44:	e593204c 	ldr	r2, [r3, #76]
  564c48:	e3a08002 	mov	r8, #2	; 0x2
  564c4c:	e3a09000 	mov	r9, #0	; 0x0
  564c50:	e1c2a1d8 	ldrd	sl, [r2, #24]
  564c54:	e00a0008 	and	r0, sl, r8
  564c58:	e00b1009 	and	r1, fp, r9
  564c5c:	e1902001 	orrs	r2, r0, r1
  564c60:	0a000002 	beq	564c70 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe00>
  564c64:	e5d335ec 	ldrb	r3, [r3, #1516]
  564c68:	e3530000 	cmp	r3, #0	; 0x0
  564c6c:	1a000002 	bne	564c7c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe0c>
  564c70:	e59435f8 	ldr	r3, [r4, #1528]
  564c74:	e3530001 	cmp	r3, #1	; 0x1
  564c78:	9a000065 	bls	564e14 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa4>
  564c7c:	e3a07000 	mov	r7, #0	; 0x0
  564c80:	e3a01000 	mov	r1, #0	; 0x0
  564c84:	e3e03000 	mvn	r3, #0	; 0x0
  564c88:	e1a00004 	mov	r0, r4
  564c8c:	e58d3000 	str	r3, [sp]
  564c90:	e3a0200e 	mov	r2, #14	; 0xe
  564c94:	e594c000 	ldr	ip, [r4]
  564c98:	e1a03001 	mov	r3, r1
  564c9c:	e1a0e00f 	mov	lr, pc
  564ca0:	e59cf0d0 	ldr	pc, [ip, #208]
  564ca4:	eafffd5f 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564ca8:	e5943888 	ldr	r3, [r4, #2184]
  564cac:	e3530000 	cmp	r3, #0	; 0x0
  564cb0:	0a0000f5 	beq	56508c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x121c>
  564cb4:	e284506c 	add	r5, r4, #108	; 0x6c
  564cb8:	e3a0101f 	mov	r1, #31	; 0x1f
  564cbc:	e1a00005 	mov	r0, r5
  564cc0:	ebfda7e3 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564cc4:	e1500007 	cmp	r0, r7
  564cc8:	1a0000f3 	bne	56509c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x122c>
  564ccc:	e5943000 	ldr	r3, [r4]
  564cd0:	e1a00004 	mov	r0, r4
  564cd4:	e1a0e00f 	mov	lr, pc
  564cd8:	e593f08c 	ldr	pc, [r3, #140]
  564cdc:	e30c5ccd 	movw	r5, #52429	; 0xcccd
  564ce0:	e3435dcc 	movt	r5, #15820	; 0x3dcc
  564ce4:	e1a01005 	mov	r1, r5
  564ce8:	e5903078 	ldr	r3, [r0, #120]
  564cec:	e5930024 	ldr	r0, [r3, #36]
  564cf0:	eb100c39 	bl	967ddc <_ZN13b2CircleShape7SetZMaxEf>
  564cf4:	e5943000 	ldr	r3, [r4]
  564cf8:	e1a00004 	mov	r0, r4
  564cfc:	e1a0e00f 	mov	lr, pc
  564d00:	e593f08c 	ldr	pc, [r3, #140]
  564d04:	e58050ac 	str	r5, [r0, #172]
  564d08:	e1a00004 	mov	r0, r4
  564d0c:	e3a07000 	mov	r7, #0	; 0x0
  564d10:	eb00528c 	bl	579748 <_ZN9Character12stopShootingEv>
  564d14:	e30d170a 	movw	r1, #55050	; 0xd70a
  564d18:	e1a00004 	mov	r0, r4
  564d1c:	e3431c23 	movt	r1, #15395	; 0x3c23
  564d20:	eb002826 	bl	56edc0 <_ZN9Character7setMassEf>
  564d24:	eafffd3f 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564d28:	e5943778 	ldr	r3, [r4, #1912]
  564d2c:	e3530004 	cmp	r3, #4	; 0x4
  564d30:	1afffd3b 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564d34:	e59fe0d4 	ldr	lr, [pc, #212]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  564d38:	e3a0c000 	mov	ip, #0	; 0x0
  564d3c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564d40:	e1a0300c 	mov	r3, ip
  564d44:	e1a00004 	mov	r0, r4
  564d48:	e3a01065 	mov	r1, #101	; 0x65
  564d4c:	e795e00e 	ldr	lr, [r5, lr]
  564d50:	e1a0700c 	mov	r7, ip
  564d54:	e58dc004 	str	ip, [sp, #4]
  564d58:	e58de000 	str	lr, [sp]
  564d5c:	eb004947 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564d60:	e3a02005 	mov	r2, #5	; 0x5
  564d64:	eddf7a24 	flds	s15, [pc, #144]
  564d68:	ee173a90 	fmrs	r3, s15
  564d6c:	e584364c 	str	r3, [r4, #1612]
  564d70:	e5843640 	str	r3, [r4, #1600]
  564d74:	e3a03001 	mov	r3, #1	; 0x1
  564d78:	e5c43654 	strb	r3, [r4, #1620]
  564d7c:	e5842778 	str	r2, [r4, #1912]
  564d80:	ed9f7a1e 	flds	s14, [pc, #120]
  564d84:	e5c4365c 	strb	r3, [r4, #1628]
  564d88:	ee172a10 	fmrs	r2, s14
  564d8c:	e5843650 	str	r3, [r4, #1616]
  564d90:	e5842658 	str	r2, [r4, #1624]
  564d94:	ee172a90 	fmrs	r2, s15
  564d98:	e5842648 	str	r2, [r4, #1608]
  564d9c:	e5842644 	str	r2, [r4, #1604]
  564da0:	eafffd20 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564da4:	e5943778 	ldr	r3, [r4, #1912]
  564da8:	e3530003 	cmp	r3, #3	; 0x3
  564dac:	1afffd1c 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564db0:	e59fe058 	ldr	lr, [pc, #88]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  564db4:	e3a0c000 	mov	ip, #0	; 0x0
  564db8:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564dbc:	e1a0300c 	mov	r3, ip
  564dc0:	e1a00004 	mov	r0, r4
  564dc4:	e3a01067 	mov	r1, #103	; 0x67
  564dc8:	e795e00e 	ldr	lr, [r5, lr]
  564dcc:	e1a0700c 	mov	r7, ip
  564dd0:	e58dc004 	str	ip, [sp, #4]
  564dd4:	e58de000 	str	lr, [sp]
  564dd8:	eb004928 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564ddc:	eddf7a06 	flds	s15, [pc, #24]
  564de0:	e3a03001 	mov	r3, #1	; 0x1
  564de4:	ee172a90 	fmrs	r2, s15
  564de8:	e5c43654 	strb	r3, [r4, #1620]
  564dec:	e584264c 	str	r2, [r4, #1612]
  564df0:	e5842640 	str	r2, [r4, #1600]
  564df4:	e3a02004 	mov	r2, #4	; 0x4
  564df8:	eaffffdf 	b	564d7c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xf0c>
  564dfc:	00000000 	.word	0x00000000
  564e00:	459c4000 	.word	0x459c4000
  564e04:	00001464 	.word	0x00001464
  564e08:	00003748 	.word	0x00003748
  564e0c:	00002344 	.word	0x00002344
  564e10:	00002340 	.word	0x00002340
  564e14:	e3a01014 	mov	r1, #20	; 0x14
  564e18:	e5943000 	ldr	r3, [r4]
  564e1c:	e1a00004 	mov	r0, r4
  564e20:	e2847070 	add	r7, r4, #112	; 0x70
  564e24:	e1a0e00f 	mov	lr, pc
  564e28:	e593f0d8 	ldr	pc, [r3, #216]
  564e2c:	ebfcfb0a 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  564e30:	e594c5f8 	ldr	ip, [r4, #1528]
  564e34:	e1a03007 	mov	r3, r7
  564e38:	e1a01007 	mov	r1, r7
  564e3c:	e3a02047 	mov	r2, #71	; 0x47
  564e40:	e28cc07b 	add	ip, ip, #123	; 0x7b
  564e44:	e58dc000 	str	ip, [sp]
  564e48:	eb020330 	bl	5e5b10 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  564e4c:	ebfcfb02 	bl	4a3a5c <_ZN16AnimationManager11getInstanceEv>
  564e50:	e1a01007 	mov	r1, r7
  564e54:	e3a02047 	mov	r2, #71	; 0x47
  564e58:	eb0207fd 	bl	5e6e54 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  564e5c:	e3500000 	cmp	r0, #0	; 0x0
  564e60:	d3a07000 	movle	r7, #0	; 0x0
  564e64:	da000009 	ble	564e90 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1020>
  564e68:	e51fc06c 	ldr	ip, [pc, #-108]	; 564e04 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xf94>
  564e6c:	e1a00004 	mov	r0, r4
  564e70:	e3a01047 	mov	r1, #71	; 0x47
  564e74:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564e78:	e3a03001 	mov	r3, #1	; 0x1
  564e7c:	e3a0e000 	mov	lr, #0	; 0x0
  564e80:	e795c00c 	ldr	ip, [r5, ip]
  564e84:	e88d5000 	stm	sp, {ip, lr}
  564e88:	eb0048fc 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564e8c:	e1a07000 	mov	r7, r0
  564e90:	e3e03000 	mvn	r3, #0	; 0x0
  564e94:	e58435f8 	str	r3, [r4, #1528]
  564e98:	eaffff78 	b	564c80 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe10>
  564e9c:	e1a00005 	mov	r0, r5
  564ea0:	e3a01034 	mov	r1, #52	; 0x34
  564ea4:	ebfda76a 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564ea8:	e1500007 	cmp	r0, r7
  564eac:	0afffd49 	beq	5643d8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x568>
  564eb0:	e1a00005 	mov	r0, r5
  564eb4:	e3a0102e 	mov	r1, #46	; 0x2e
  564eb8:	ebfda765 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564ebc:	e1500007 	cmp	r0, r7
  564ec0:	0afffd44 	beq	5643d8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x568>
  564ec4:	e1a00005 	mov	r0, r5
  564ec8:	e3a01031 	mov	r1, #49	; 0x31
  564ecc:	ebfda760 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564ed0:	e1500007 	cmp	r0, r7
  564ed4:	0afffd3f 	beq	5643d8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x568>
  564ed8:	e1a00005 	mov	r0, r5
  564edc:	e3a01032 	mov	r1, #50	; 0x32
  564ee0:	ebfda75b 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564ee4:	e1500007 	cmp	r0, r7
  564ee8:	1a000080 	bne	5650f0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1280>
  564eec:	e3a03003 	mov	r3, #3	; 0x3
  564ef0:	e3a07000 	mov	r7, #0	; 0x0
  564ef4:	e5843638 	str	r3, [r4, #1592]
  564ef8:	e3a03001 	mov	r3, #1	; 0x1
  564efc:	e5c4363c 	strb	r3, [r4, #1596]
  564f00:	eafffcc8 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  564f04:	e1a00005 	mov	r0, r5
  564f08:	e3a010b0 	mov	r1, #176	; 0xb0
  564f0c:	ebfda750 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  564f10:	e1500007 	cmp	r0, r7
  564f14:	1afffcc2 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  564f18:	eafffe76 	b	5648f8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xa88>
  564f1c:	e594c778 	ldr	ip, [r4, #1912]
  564f20:	e35c0000 	cmp	ip, #0	; 0x0
  564f24:	1afffd5b 	bne	564498 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x628>
  564f28:	e51fe120 	ldr	lr, [pc, #-288]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  564f2c:	e1a0300c 	mov	r3, ip
  564f30:	e1a00004 	mov	r0, r4
  564f34:	e3a0104f 	mov	r1, #79	; 0x4f
  564f38:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564f3c:	e58dc004 	str	ip, [sp, #4]
  564f40:	e795e00e 	ldr	lr, [r5, lr]
  564f44:	e58de000 	str	lr, [sp]
  564f48:	eb0048cc 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564f4c:	e1a07000 	mov	r7, r0
  564f50:	eafffd50 	b	564498 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x628>
  564f54:	e1a00004 	mov	r0, r4
  564f58:	e3a01054 	mov	r1, #84	; 0x54
  564f5c:	e51fc154 	ldr	ip, [pc, #-340]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  564f60:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564f64:	e3a0307d 	mov	r3, #125	; 0x7d
  564f68:	e3a0e000 	mov	lr, #0	; 0x0
  564f6c:	e58de004 	str	lr, [sp, #4]
  564f70:	e795c00c 	ldr	ip, [r5, ip]
  564f74:	e58dc000 	str	ip, [sp]
  564f78:	eb0048c0 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564f7c:	e1a07000 	mov	r7, r0
  564f80:	eafffdd6 	b	5646e0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x870>
  564f84:	e58dc004 	str	ip, [sp, #4]
  564f88:	e1a00004 	mov	r0, r4
  564f8c:	e51fc184 	ldr	ip, [pc, #-388]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  564f90:	e3a01054 	mov	r1, #84	; 0x54
  564f94:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  564f98:	e3a0307d 	mov	r3, #125	; 0x7d
  564f9c:	e795c00c 	ldr	ip, [r5, ip]
  564fa0:	e58dc000 	str	ip, [sp]
  564fa4:	eb0048b5 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  564fa8:	e1a07000 	mov	r7, r0
  564fac:	eafffe19 	b	564818 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9a8>
  564fb0:	e3590000 	cmp	r9, #0	; 0x0
  564fb4:	1afffe81 	bne	5649c0 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xb50>
  564fb8:	eafffe8f 	b	5649fc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xb8c>
  564fbc:	e3590000 	cmp	r9, #0	; 0x0
  564fc0:	1afffd2d 	bne	56447c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x60c>
  564fc4:	e3e0a101 	mvn	sl, #1073741824	; 0x40000000
  564fc8:	e3e0b000 	mvn	fp, #0	; 0x0
  564fcc:	e000800a 	and	r8, r0, sl
  564fd0:	e001900b 	and	r9, r1, fp
  564fd4:	e18480f3 	strd	r8, [r4, r3]
  564fd8:	eafffd27 	b	56447c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x60c>
  564fdc:	e51f31dc 	ldr	r3, [pc, #-476]	; 564e08 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xf98>
  564fe0:	e3a02001 	mov	r2, #1	; 0x1
  564fe4:	e1a00004 	mov	r0, r4
  564fe8:	e7957003 	ldr	r7, [r5, r3]
  564fec:	e51f31e8 	ldr	r3, [pc, #-488]	; 564e0c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xf9c>
  564ff0:	e597a000 	ldr	sl, [r7]
  564ff4:	e7953003 	ldr	r3, [r5, r3]
  564ff8:	e5c32000 	strb	r2, [r3]
  564ffc:	e59a2000 	ldr	r2, [sl]
  565000:	e5943000 	ldr	r3, [r4]
  565004:	e5928120 	ldr	r8, [r2, #288]
  565008:	e1a0e00f 	mov	lr, pc
  56500c:	e593f164 	ldr	pc, [r3, #356]
  565010:	ebfb9341 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  565014:	e1a01000 	mov	r1, r0
  565018:	e1a0000a 	mov	r0, sl
  56501c:	e12fff38 	blx	r8
  565020:	e5970000 	ldr	r0, [r7]
  565024:	eb00547c 	bl	57a21c <_ZN9Character11leaveCombatEv>
  565028:	eafffd8a 	b	564658 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x7e8>
  56502c:	e1a00004 	mov	r0, r4
  565030:	e3a01000 	mov	r1, #0	; 0x0
  565034:	eb0049f9 	bl	577820 <_ZN9Character18removeSubAnimationEi>
  565038:	e1a07000 	mov	r7, r0
  56503c:	eafffdaf 	b	564700 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x890>
  565040:	e51f3238 	ldr	r3, [pc, #-568]	; 564e10 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xfa0>
  565044:	e3a0c000 	mov	ip, #0	; 0x0
  565048:	e1a00004 	mov	r0, r4
  56504c:	e584c888 	str	ip, [r4, #2184]
  565050:	e584c88c 	str	ip, [r4, #2188]
  565054:	e3a010a1 	mov	r1, #161	; 0xa1
  565058:	e795e003 	ldr	lr, [r5, r3]
  56505c:	e3a025fe 	mov	r2, #1065353216	; 0x3f800000
  565060:	e5c4c8de 	strb	ip, [r4, #2270]
  565064:	e3a0307d 	mov	r3, #125	; 0x7d
  565068:	e58dc004 	str	ip, [sp, #4]
  56506c:	e58de000 	str	lr, [sp]
  565070:	eb004882 	bl	577280 <_ZN9Character12setAnimationEifiPFbPS_N16AnimationManager4ClipEEb>
  565074:	e1a07000 	mov	r7, r0
  565078:	eaffff00 	b	564c80 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe10>
  56507c:	e1a00004 	mov	r0, r4
  565080:	e1a01007 	mov	r1, r7
  565084:	eb0049e5 	bl	577820 <_ZN9Character18removeSubAnimationEi>
  565088:	eafffde2 	b	564818 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9a8>
  56508c:	e594388c 	ldr	r3, [r4, #2188]
  565090:	e3530000 	cmp	r3, #0	; 0x0
  565094:	1affff06 	bne	564cb4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe44>
  565098:	eaffff1a 	b	564d08 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe98>
  56509c:	e1a00005 	mov	r0, r5
  5650a0:	e3a01019 	mov	r1, #25	; 0x19
  5650a4:	ebfda6ea 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5650a8:	e1500007 	cmp	r0, r7
  5650ac:	0affff06 	beq	564ccc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe5c>
  5650b0:	e1a00005 	mov	r0, r5
  5650b4:	e3a0101a 	mov	r1, #26	; 0x1a
  5650b8:	ebfda6e5 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5650bc:	e1500007 	cmp	r0, r7
  5650c0:	0affff01 	beq	564ccc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe5c>
  5650c4:	e1a00005 	mov	r0, r5
  5650c8:	e3a01022 	mov	r1, #34	; 0x22
  5650cc:	ebfda6e0 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5650d0:	e1500007 	cmp	r0, r7
  5650d4:	0afffefc 	beq	564ccc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe5c>
  5650d8:	e1a00005 	mov	r0, r5
  5650dc:	e3a01025 	mov	r1, #37	; 0x25
  5650e0:	ebfda6db 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5650e4:	e1500007 	cmp	r0, r7
  5650e8:	1affff06 	bne	564d08 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe98>
  5650ec:	eafffef6 	b	564ccc <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xe5c>
  5650f0:	e1a00005 	mov	r0, r5
  5650f4:	e3a01033 	mov	r1, #51	; 0x33
  5650f8:	ebfda6d5 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5650fc:	e1500007 	cmp	r0, r7
  565100:	1a00004b 	bne	565234 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x13c4>
  565104:	e3a03004 	mov	r3, #4	; 0x4
  565108:	e3a07000 	mov	r7, #0	; 0x0
  56510c:	e5843638 	str	r3, [r4, #1592]
  565110:	e3a03001 	mov	r3, #1	; 0x1
  565114:	e5c4363c 	strb	r3, [r4, #1596]
  565118:	eafffc42 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  56511c:	e5943000 	ldr	r3, [r4]
  565120:	e1a00004 	mov	r0, r4
  565124:	e1a0e00f 	mov	lr, pc
  565128:	e593f164 	ldr	pc, [r3, #356]
  56512c:	e3500000 	cmp	r0, #0	; 0x0
  565130:	0afffc3c 	beq	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  565134:	e5943000 	ldr	r3, [r4]
  565138:	e1a00004 	mov	r0, r4
  56513c:	e1a0e00f 	mov	lr, pc
  565140:	e593f164 	ldr	pc, [r3, #356]
  565144:	ebfb92f4 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  565148:	e350001c 	cmp	r0, #28	; 0x1c
  56514c:	1a000043 	bne	565260 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x13f0>
  565150:	e5943000 	ldr	r3, [r4]
  565154:	e1a00004 	mov	r0, r4
  565158:	e1a0e00f 	mov	lr, pc
  56515c:	e593f164 	ldr	pc, [r3, #356]
  565160:	e5941700 	ldr	r1, [r4, #1792]
  565164:	ebfb91fc 	bl	44995c <_ZN6Weapon6reloadEP11WeaponInfos>
  565168:	e5943000 	ldr	r3, [r4]
  56516c:	e1a00004 	mov	r0, r4
  565170:	e1a0e00f 	mov	lr, pc
  565174:	e593f164 	ldr	pc, [r3, #356]
  565178:	e5941700 	ldr	r1, [r4, #1792]
  56517c:	ebfb923c 	bl	449a74 <_ZN6Weapon16reloadProjectileEP11WeaponInfos>
  565180:	eafffc28 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  565184:	e5943000 	ldr	r3, [r4]
  565188:	e1a00004 	mov	r0, r4
  56518c:	e1a0e00f 	mov	lr, pc
  565190:	e593f164 	ldr	pc, [r3, #356]
  565194:	ebfb92e0 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  565198:	e3500022 	cmp	r0, #34	; 0x22
  56519c:	0afffdb1 	beq	564868 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9f8>
  5651a0:	e5943000 	ldr	r3, [r4]
  5651a4:	e1a00004 	mov	r0, r4
  5651a8:	e1a0e00f 	mov	lr, pc
  5651ac:	e593f164 	ldr	pc, [r3, #356]
  5651b0:	ebfb92d9 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5651b4:	e350001c 	cmp	r0, #28	; 0x1c
  5651b8:	0afffdaa 	beq	564868 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9f8>
  5651bc:	e5943000 	ldr	r3, [r4]
  5651c0:	e1a00004 	mov	r0, r4
  5651c4:	e1a0e00f 	mov	lr, pc
  5651c8:	e593f164 	ldr	pc, [r3, #356]
  5651cc:	ebfb92d2 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5651d0:	e350001d 	cmp	r0, #29	; 0x1d
  5651d4:	0afffda3 	beq	564868 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9f8>
  5651d8:	e5943000 	ldr	r3, [r4]
  5651dc:	e1a00004 	mov	r0, r4
  5651e0:	e1a0e00f 	mov	lr, pc
  5651e4:	e593f164 	ldr	pc, [r3, #356]
  5651e8:	ebfb92cb 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  5651ec:	e350001e 	cmp	r0, #30	; 0x1e
  5651f0:	1afffda2 	bne	564880 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xa10>
  5651f4:	eafffd9b 	b	564868 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9f8>
  5651f8:	e5943000 	ldr	r3, [r4]
  5651fc:	e1a00004 	mov	r0, r4
  565200:	e1a0e00f 	mov	lr, pc
  565204:	e593f164 	ldr	pc, [r3, #356]
  565208:	ebfb935a 	bl	449f78 <_ZNK6Weapon13hasSpecialHUDEv>
  56520c:	e3500000 	cmp	r0, #0	; 0x0
  565210:	0afffd8d 	beq	56484c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x9dc>
  565214:	e5943670 	ldr	r3, [r4, #1648]
  565218:	e3a02001 	mov	r2, #1	; 0x1
  56521c:	e5c42a07 	strb	r2, [r4, #2567]
  565220:	e3a02000 	mov	r2, #0	; 0x0
  565224:	e3c33040 	bic	r3, r3, #64	; 0x40
  565228:	e5c42a08 	strb	r2, [r4, #2568]
  56522c:	e5843670 	str	r3, [r4, #1648]
  565230:	eafffd92 	b	564880 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0xa10>
  565234:	e1a00005 	mov	r0, r5
  565238:	e3a0102c 	mov	r1, #44	; 0x2c
  56523c:	ebfda684 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  565240:	e1500007 	cmp	r0, r7
  565244:	1a000014 	bne	56529c <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x142c>
  565248:	e3a03006 	mov	r3, #6	; 0x6
  56524c:	e3a07000 	mov	r7, #0	; 0x0
  565250:	e5843638 	str	r3, [r4, #1592]
  565254:	e3a03001 	mov	r3, #1	; 0x1
  565258:	e5c4363c 	strb	r3, [r4, #1596]
  56525c:	eafffbf1 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  565260:	e5943000 	ldr	r3, [r4]
  565264:	e1a00004 	mov	r0, r4
  565268:	e1a0e00f 	mov	lr, pc
  56526c:	e593f164 	ldr	pc, [r3, #356]
  565270:	ebfb92a9 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  565274:	e350001d 	cmp	r0, #29	; 0x1d
  565278:	0affffb4 	beq	565150 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x12e0>
  56527c:	e5943000 	ldr	r3, [r4]
  565280:	e1a00004 	mov	r0, r4
  565284:	e1a0e00f 	mov	lr, pc
  565288:	e593f164 	ldr	pc, [r3, #356]
  56528c:	ebfb92a2 	bl	449d1c <_ZNK6Weapon13getWeaponTypeEv>
  565290:	e350001e 	cmp	r0, #30	; 0x1e
  565294:	1afffbe3 	bne	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  565298:	eaffffac 	b	565150 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x12e0>
  56529c:	e1a00005 	mov	r0, r5
  5652a0:	e3a0102d 	mov	r1, #45	; 0x2d
  5652a4:	ebfda66a 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5652a8:	e1500007 	cmp	r0, r7
  5652ac:	1a000005 	bne	5652c8 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1458>
  5652b0:	e3a03007 	mov	r3, #7	; 0x7
  5652b4:	e3a07000 	mov	r7, #0	; 0x0
  5652b8:	e5843638 	str	r3, [r4, #1592]
  5652bc:	e3a03001 	mov	r3, #1	; 0x1
  5652c0:	e5c4363c 	strb	r3, [r4, #1596]
  5652c4:	eafffbd7 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5652c8:	e1a00005 	mov	r0, r5
  5652cc:	e3a0102f 	mov	r1, #47	; 0x2f
  5652d0:	ebfda65f 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  5652d4:	e1500007 	cmp	r0, r7
  5652d8:	1a000005 	bne	5652f4 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x1484>
  5652dc:	e3a03009 	mov	r3, #9	; 0x9
  5652e0:	e3a07000 	mov	r7, #0	; 0x0
  5652e4:	e5843638 	str	r3, [r4, #1592]
  5652e8:	e3a03001 	mov	r3, #1	; 0x1
  5652ec:	e5c4363c 	strb	r3, [r4, #1596]
  5652f0:	eafffbcc 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
  5652f4:	e1a00005 	mov	r0, r5
  5652f8:	e3a01030 	mov	r1, #48	; 0x30
  5652fc:	ebfda654 	bl	4cec54 <_ZNK17CharacterAnimator15getDescriptorIDEi>
  565300:	e1500007 	cmp	r0, r7
  565304:	1afffbc6 	bne	564224 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b4>
  565308:	e3a0300a 	mov	r3, #10	; 0xa
  56530c:	e3a07000 	mov	r7, #0	; 0x0
  565310:	e5843638 	str	r3, [r4, #1592]
  565314:	e3a03001 	mov	r3, #1	; 0x1
  565318:	e5c4363c 	strb	r3, [r4, #1596]
  56531c:	eafffbc1 	b	564228 <_ZN9Character14onAnimationEndEPS_N16AnimationManager4ClipE+0x3b8>
