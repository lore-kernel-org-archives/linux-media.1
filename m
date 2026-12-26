Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276716;
	b=BjpLUYT75giFHUi45cr+tuChJOjZDcvP46ypz56iGyR9yS9AuVghcGQ0vwALekBLSasN
	 /dR97ZETdqHgE+Nbg/csZW5/kJFb5RTHKNw0Wo3SJaiBtpQJ/gNAdfP1l99yy14mVos9Q
	 P8PvuEc8pZ3POhbk/vMip4PkVo3Sfadd8EE1wf2UmE9s5R3i2io986nGHDm7ud8XR+iB4
	 ZKSfytHNls9yOSquupcPHzE61ezgFbfFW9Dl+MqDwPQzFz5BUuxfYeByFeeeZsPhQLyrc
	 nD924TGHc4NlKTaTobxo68dVYLElOxzosHWJAqWoaoQoJgBadu6g72kjSQRzZGhFhEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=e3NLKxvPDT6jFiFakOSnPrC2mGDJmhkwFchLx4SL8jM=;
	b=HN5HY3DcYaHqArNQFlvh/jF8JaetBsaCoD/9eB1Y6FLVeIpxbOhTFwFZDiuG0mqYufPw
	 aL/0/NWAYBaPrB8+vQNmkREIwML02sNrNrquRE301zXcY8BgOFdPzZBM8v/EWptzWwU7e
	 A1O6tHxkroSbuCTVVMvz6qZ+PJSh2OGh6IHltlY57/vNQz5ugYWkYocxDK58l6ES20Qde
	 8soZf+8JA4nvaW3K5KboYHXY4zV/WzAWIE5FpxJuBJ24HrRrBK/s1CtJOwFRbsf26ugzx
	 6U2g9KEtp5gtjqNHrOLPNKl6dWA6KCnon9uhW/h6NKWsw2KOj45NsEJyLrstLZWvDcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4964606A320
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 09:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4964606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-4fb73e868aaso4270833b6e.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 01:18:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276715; x=1798881515;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3NLKxvPDT6jFiFakOSnPrC2mGDJmhkwFchLx4SL8jM=;
        b=0O/2XojOYlFstqiLw1yJBDieRQpwTZEL88ZyUqURs3lkPoAUnXtiGu4Up/qqwmBRvC
         xSiitsIew3GfakDqmtQXiqHeXIEdQUUflkLMHa33M/fotopvi/1n07tvSalMC/G50itA
         9MDfvZkWQ738I4y3gE0dJgEyR0R3B0xqzoEtS8piXNRe30w5ZEaZXDOdq0r0AWONs3wy
         rNTDJMUxQZ2Pei3sBYXpVQMy9vk7uy2aQ1ouI/jTJhwbOo3nCgh6AakpDhhAKcsSCEL/
         Dwe/6VxhXxjhQSTibtcpMQtl4gvlJ5+Nh9Rg0kve+Jf9jf1dk1FKmjyvZB7DOhc/Y1EH
         xJHQ==
X-Forwarded-Encrypted: i=1; AL+hErH4BnLLwFtpYrlbSjQEtM0Z+5fvL1GDthS99jx+NadcaEROov/xUsEWvizRd2tVtsU0lQTIcJDQB6qc9Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGhvTng06L0UIAHF7PyvLnfBlDYg1F+9aLWcbBkICbeAeMk64at
	kFGwf8eXc2DHK5a9P0xRJ521BDgp3zwNe2q9qI/PSlXxSZ1QboK1cZ+58oNAWt3MFu96pqYMGR8
	KGVmHsSJygBFjpx+U5Ia6qliDtQyAi5JcDP+Rrg0NlZqr6bG9dehkY2FzikI=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:171a:b0:572:f1d1:d6c3 with SMTP id
 5614622812f47-589a376b781mr10897118b6e.41.1798276715063; Sat, 26 Dec 2026
 01:18:35 -0800 (PST)
Date: Sat, 26 Dec 2026 01:18:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f866b.cb0b2b3a.6cf20.0063.GAE@google.com>
Subject: [syzbot] [media?] KASAN: vmalloc-out-of-bounds Write in tpg_fill_plane_pattern
From: syzbot <syzbot+22410cdef2f649f80393@syzkaller.appspotmail.com>
To: arnd@arndb.de, hans.verkuil@cisco.com, hverkuil+cisco@kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	m.chehab@samsung.com, mchehab@kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    9c9253b2eda8 Merge branch 'for-next/core' into for-kernelci
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=11a71365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=17a56a55036ef4ac
dashboard link: https://syzkaller.appspot.com/bug?extid=22410cdef2f649f80393
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
userspace arch: arm64
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=15a71365580000

The issue was bisected by AI to:

commit ef834f7836ec0502f49f20bbc42f1240577a9c83
Author: Hans Verkuil <hans.verkuil@cisco.com>
Date:   Mon Aug 25 10:56:18 2014 +0000

    [media] vivid: add the video capture and output parts

reasoning:      https://syzkaller.appspot.com/ai_job?id=9b4b7a6a-d739-4862-a3e9-1fb4a8954fec

AI-generated root cause summary:
In `vivid_vid_cap_s_selection()`
(`drivers/media/test-drivers/vivid/vivid-vid-cap.c:945-1005`), all three
branches handling `V4L2_SEL_TGT_CROP` can enlarge `dev->fmt_cap_rect` (and
`compose`) and update `tpg->buf_height` and `tpg->compose` without calling
`tpg_s_bytesperline()` to keep `dev->tpg.bytesperline[p]` large enough for the
new `dev->fmt_cap_rect.width`, and without rounding `fmt.height` down to a
multiple of the maximum `vdownsampling[p]`. Because `vid_cap_queue_setup()` and
`vid_cap_buf_prepare()` compute buffer sizes using the stale
`tpg->bytesperline[p]` (and unrounded `dev->fmt_cap_rect.height`), the allocated
vmalloc buffer is smaller than what `tpg_fill_plane_buffer()` writes. During
capture, `tpg_fill_plane_buffer()` passes `params.img_width = tpg_hdiv(tpg, p,
tpg->compose.width)` (e.g., 1440 bytes for 720-wide 16bpp formats) and the stale
`params.stride = tpg->bytesperline[p]` (e.g., 1024 bytes) to
`tpg_fill_plane_pattern()`, whose `memcpy()` writes past the end of the buffer
(e.g., at offset `15 * 1024 = 0x3c00` in a 16 KiB 4-page allocation, overflowing
by 416 bytes). A secondary defect in the same branches allows odd heights for
vertically subsampled formats (e.g., `NV12M`, `YUV420M`) after dividing by
`factor` (2) or `MAX_ZOOM` (4), bypassing the `rounddown(mp->height, vdiv)`
invariant enforced in `vivid_try_fmt_vid_cap()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=22410cdef2f649f80393

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+22410cdef2f649f80393@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: ef834f7836ec ("[media] vivid: add the video capture and output parts")

==================================================================
BUG: KASAN: vmalloc-out-of-bounds in tpg_fill_plane_pattern+0x5bc/0x1264 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c:-1
Write of size 1440 at addr ffff8000934fec00 by task vivid-000-vid-c/5075

CPU: 0 UID: 0 PID: 5075 Comm: vivid-000-vid-c Not tainted syzkaller #0 PREEMPT 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call trace:
 show_stack+0x2c/0x3c arch/arm64/kernel/stacktrace.c:499 (C)
 __dump_stack+0x30/0x40 lib/dump_stack.c:94
 dump_stack_lvl+0xd8/0x12c lib/dump_stack.c:120
 print_address_description+0xb0/0x238 mm/kasan/report.c:378
 print_report+0x68/0x84 mm/kasan/report.c:482
 kasan_report+0x8c/0xc4 mm/kasan/report.c:595
 check_region_inline mm/kasan/generic.c:-1 [inline]
 kasan_check_range+0x17c/0x1ac mm/kasan/generic.c:200
 __asan_memcpy+0x54/0x84 mm/kasan/shadow.c:106
 tpg_fill_plane_pattern+0x5bc/0x1264 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c:-1
 tpg_fill_plane_buffer+0xcd4/0x1ae0 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c:2707
 vivid_fillbuff drivers/media/test-drivers/vivid/vivid-kthread-cap.c:470 [inline]
 vivid_thread_vid_cap_tick+0x130c/0x4b58 drivers/media/test-drivers/vivid/vivid-kthread-cap.c:629
 vivid_thread_vid_cap+0x6f0/0xe28 drivers/media/test-drivers/vivid/vivid-kthread-cap.c:767
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854

The buggy address belongs to a 4-page vmalloc region starting at 0xffff8000934fb000 allocated at vb2_vmalloc_alloc+0xf8/0x304 drivers/media/common/videobuf2/videobuf2-vmalloc.c:47
The buggy address belongs to the physical page:
page: refcount:2 mapcount:1 mapping:0000000000000000 index:0x0 pfn:0x131233
flags: 0x5ffc00000000000(node=0|zone=2|lastcpupid=0x7ff)
raw: 05ffc0000
raw: 05ffc00000000000 0000000000000000 fffffdffc3c48cc8 0000000000000000
raw: 0000000000000000 0000000000000000 0000000200000000 0000000000000000
page dumped because: kasan: bad access detected

Memory state around the buggy address:
 ffff8000934fef00: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
 ffff8000934fef80: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
>ffff8000934ff000: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
                   ^
 ffff8000934ff080: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
 ffff8000934ff100: f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8 f8
==================================================================
Unable to handle kernel paging request at virtual address ffff80009382d000
KASAN: probably user-memory-access in range [0x000000049c168000-0x000000049c168007]
Mem abort info:
  ESR = 0x0000000096000047
  EC = 0x25: DABT (current EL), IL = 32 bits
  SET = 0, FnV = 0
  EA = 0, S1PTW = 0
  FSC = 0x07: level 3 translation fault
Data abort info:
  ISV = 0, ISS = 0x00000047, ISS2 = 0x00000000
  CM = 0, WnR = 1, TnD = 0, TagAccess = 0
  GCS = 0, Overlay = 0, DirtyBit = 0
swapper pgtable: 4k pages, 48-bit VAs, pgdp=00000002193fe000
[ffff80009382d000] pgd=0000000000000000, p4d=100000021f734003, pud=100000021f735003, pmd=10000001059ef403, pte=0000000000000000
Internal error: Oops: 0000000096000047 [#1]  SMP
Modules linked in:
CPU: 1 UID: 0 PID: 5075 Comm: vivid-000-vid-c Tainted: G    B               syzkaller #0 PREEMPT 
Tainted: [B]=BAD_PAGE
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
pstate: 23400005 (nzCv daif +PAN -UAO +TCO +DIT -SSBS BTYPE=--)
pc : __pi_memcpy_generic+0x158/0x22c arch/arm64/lib/memcpy.S:175
lr : __asan_memcpy+0x68/0x84 mm/kasan/shadow.c:109
sp : ffff80009acf7590
x29: ffff80009acf7590 x28: 000000000000000f x27: ffff8000982aa000
x26: 000000000000000f x25: 0000000000000001 x24: ffff8000982aa000
x23: ffff8000982aa000 x22: ffff800083bad30c x21: ffff80009382cc00
x20: ffff8000982aa000 x19: 00000000000005a0 x18: 1fffe000359cae30
x17: 0000000000000003 x16: ffff8000898f7000 x15: 1080108010801080
x14: 0000000000000000 x13: 40d3406340d34063 x12: 40d3406340d34063
x11: 227222d3227222d3 x10: 40d3406340d34063 x9 : 40d3406340d34063
x8 : 40d3406340d34063 x7 : 40d3406340d34063 x6 : 40d3406340d34063
x5 : ffff80009382d1a0 x4 : ffff8000982aa5a0 x3 : ffff80009382cfc0
x2 : 0000000000000150 x1 : ffff8000982aa400 x0 : ffff80009382cc00
Call trace:
 __pi_memcpy_generic+0x158/0x22c arch/arm64/lib/memcpy.S:174 (P)
 tpg_fill_plane_pattern+0x5bc/0x1264 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c:-1
 tpg_fill_plane_buffer+0xcd4/0x1ae0 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c:2707
 vivid_fillbuff drivers/media/test-drivers/vivid/vivid-kthread-cap.c:470 [inline]
 vivid_thread_vid_cap_tick+0x130c/0x4b58 drivers/media/test-drivers/vivid/vivid-kthread-cap.c:629
 vivid_thread_vid_cap+0x6f0/0xe28 drivers/media/test-drivers/vivid/vivid-kthread-cap.c:767
 kthread+0x304/0x3d4 kernel/kthread.c:436
 ret_from_fork+0x10/0x20 arch/arm64/kernel/entry.S:854
Code: a9022468 a9422428 a9032c6a a9432c2a (a984346c) 
---[ end trace 0000000000000000 ]---
----------------
Code disassembly (best guess):
   0:	a9022468 	stp	x8, x9, [x3, #32]
   4:	a9422428 	ldp	x8, x9, [x1, #32]
   8:	a9032c6a 	stp	x10, x11, [x3, #48]
   c:	a9432c2a 	ldp	x10, x11, [x1, #48]
* 10:	a984346c 	stp	x12, x13, [x3, #64]! <-- trapping instruction


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
