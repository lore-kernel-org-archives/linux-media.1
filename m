Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652748;
	b=JA8IQQ9v9U/j+ncx8i77HQQUAGdkOz1xjzvIokMwN5R8WFcRhLgZOwg8w7tGQyOcVtlS
	 Bnc3boK83P1GGbqZOTc6ne5kIwS9K7xy3y6xY9XTHfCZVEKeSZown7hI/U3T+tG4hZncS
	 MGPSYSnktWvUQuLP7ZsKXwJdE9D+//aNizRK7HSHa3fW9lNHm7i6jVLMPqmm7Ka79ZpcD
	 ezkKIMqdxIWitcN9WoDdhiazKgywry71YMWo1W0I2VVqvwHmFsp6tjEbpYwVLuILl/kRJ
	 WAwBNhcXIkWpcrLQwa+4nkpAVHexc+ZpJz8Yho96ocMEh3pxFyth5OFuqngzdKF/Ovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652748;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ue0u5rAg/uZzeeXBDHEhV1jw6YFfHbqQ+mODX+t0tqc=;
	b=RUyP1iRVSVAsjKTQXw8F8lwng27g2YbWtalt/m9nS7QENhRqW4E/4j0Jz9ARTXUJ/3UQ
	 KtwpuMGAkwxXpLc3D0tGLIQDID7TPcf7ZQIHlu8uzGVAHbU/+Za3g2crOUyBdm8BqI111
	 nJJN7wevxr2z2XM4005MCQPc/9YZylpGWygCR3ZRoyb/dHWR+pR7GbUGt2e35YgL3Y/7P
	 lQkGBfqL3wikRy5Xbo9uEK7XlMGh3dBhOr3uqbTkk2qkvzaqcqvY3E1F3X+flJ5O0AomY
	 vix8RpjXs9H/RdjKlraYZqqins4wVmkQk/traL4EPP21uUHJIKINwWQERlqOHPJx/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCF0606A685
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 17:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCF0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-56d3169ad31so876639b6e.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 09:45:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798652747; x=1799257547;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ue0u5rAg/uZzeeXBDHEhV1jw6YFfHbqQ+mODX+t0tqc=;
        b=U92xZaaAofUdwerqDfkDL6e361ZJWPAgOCTytOROeTtXgdiU1jQHMBNyN50aPwe6RK
         3SoVHam3qf1Oe3a+H4xSCuR7Wst5SNmnnpnmxAaDcbh11CEzf7ju09LpF1z1xCUJmoeO
         7PaVYCr7scQM8rKkeQJuXHaalGcke0Hd4L/+09/qlQCD9lgAk8X6yVUCFKsC38+BMtFD
         XXwpcTvgd3Me9EJsVdVD48YRjXydYGYlQf1hzRdJQ41tA2EBuXSksBWq2OTbnHJoe7M9
         k4RPW9vyPgOkGQNZ3UG/5rDfaTmMAJC+4JSyldQAqpBXFKcSwqtk4iLrB36i6BEpZqLq
         pTgg==
X-Forwarded-Encrypted: i=1; AL+hErEi6CGnAGmwEyliXRazIxA2wuxP0RoWp2D7IbRkKdyj0Qhm9KlXSPDk7AOiGVtVbgVe6PtjeEE5JQjlBQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFFtGKbYeoDppSXVuUX59/kpLgbSUjEvQ3uAHJg+/rOYBhy5eGq
	lADcYw0GH9enlI+D3o4iY+AYFqZOX1ndIJFSQN0GCrUItOXCeuvQdTDyyDHilOcpsNdXxMTwkA5
	CbPVW+ZKJ1PZ0IiF/aSI2HQe3QR/FedTztHJnNeCZyOQjfuM9w+ce++5z3AA=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1b09:b0:573:5cd9:3111 with SMTP id
 5614622812f47-5899b58e0f6mr24204587b6e.9.1798652746768; Wed, 30 Dec 2026
 09:45:46 -0800 (PST)
Date: Wed, 30 Dec 2026 09:45:46 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b35434a.00b9346b.be1cf.0778.GAE@google.com>
Subject: [syzbot] [input?] KASAN: slab-use-after-free Read in v4l2_ioctl (3)
From: syzbot <syzbot+a5dd23205f1dd13082a2@syzkaller.appspotmail.com>
To: floe@butterbrot.org, hans.verkuil@cisco.com, hverkuil+cisco@kernel.org, 
	laurent.pinchart+renesas@ideasonboard.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, mchehab@kernel.org, 
	mchehab@osg.samsung.com, ribalda@chromium.org, sakari.ailus@linux.intel.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    c912c0c963de Merge tag 'for-linus' of git://git.kernel.org..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=177c2511580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=a8575b34a1cb9f79
dashboard link: https://syzkaller.appspot.com/bug?extid=a5dd23205f1dd13082a2
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=144367bb580000

The issue was bisected by AI to:

commit e831cd251fb91d6c25352d322743db0d17ea11dd
Author: Florian Echtler <floe@butterbrot.org>
Date:   Mon Mar 16 09:48:23 2015 +0000

    [media] add raw video stream support for Samsung SUR40

reasoning:      https://syzkaller.appspot.com/ai_job?id=66eb87f5-a6b7-4b11-b444-be21d08dff1f

AI-generated root cause summary:
In `drivers/input/touchscreen/sur40.c`, `sur40_disconnect()` unconditionally
calls `kfree(sur40)` immediately after `video_unregister_device(&sur40->vdev)`
and `v4l2_device_unregister(&sur40->v4l2)` without tying the lifetime of `struct
sur40_state` to the V4L2 device reference count. Because `sur40_video_device`
uses `.release = video_device_release_empty` and `sur40->v4l2.release` is left
`NULL`, any open `/dev/v4l-touch*` file descriptor continues to hold a dangling
reference to the embedded `struct video_device` in `video_devices[vdev->minor]`
after `sur40` is freed. When another task invokes an `ioctl()` on that open
descriptor, `v4l2_ioctl()` fetches the freed `struct video_device` via
`video_devdata(filp)` and reads `vdev->fops` at offset 376 inside the freed
4096-byte `sur40_state` object, triggering a slab-use-after-free.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=a5dd23205f1dd13082a2

AI patch candidate, your feedback is welcome:
Input: sur40 - tie state lifetime to v4l2_device release
https://lore.kernel.org/all/0912b374-3214-4dbd-9794-a09011391382@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+a5dd23205f1dd13082a2@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: e831cd251fb9 ("[media] add raw video stream support for Samsung SUR40")

=========================================
==================================================================
BUG: KASAN: slab-use-after-free in v4l2_ioctl+0x1ff/0x250 drivers/media/v4l2-core/v4l2-dev.c:364
Read of size 8 at addr ffff88807bb98178 by task syz-executor175/5984

CPU: 0 UID: 0 PID: 5984 Comm: syz-executor175 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 __dump_stack lib/dump_stack.c:94 [inline]
 dump_stack_lvl+0x100/0x190 lib/dump_stack.c:120
 print_address_description mm/kasan/report.c:378 [inline]
 print_report+0x13d/0x4b0 mm/kasan/report.c:482
 kasan_report+0xdf/0x1c0 mm/kasan/report.c:595
 v4l2_ioctl+0x1ff/0x250 drivers/media/v4l2-core/v4l2-dev.c:364
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl fs/ioctl.c:590 [inline]
 __x64_sys_ioctl+0x18e/0x210 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7f704060630b
Code: 00 48 89 44 24 18 31 c0 48 8d 44 24 60 c7 04 24 10 00 00 00 48 89 44 24 08 48 8d 44 24 20 48 89 44 24 10 b8 10 00 00 00 0f 05 <89> c2 3d 00 f0 ff ff 77 1c 48 8b 44 24 18 64 48 2b 04 25 28 00 00
RSP: 002b:00007f703fdc30d0 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007f703fdc3170 RCX: 00007f704060630b
RDX: 00007f703fdc3170 RSI: 0000000080685600 RDI: 0000000000000005
RBP: 0000000000000005 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000005
R13: 000000000000013d R14: 0000000080685600 R15: 00007ffc47239708
 </TASK>

Allocated by task 2282:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 kasan_save_track+0x14/0x40 mm/kasan/common.c:79
 poison_kmalloc_redzone mm/kasan/common.c:412 [inline]
 __kasan_kmalloc+0xaa/0xb0 mm/kasan/common.c:429
 kasan_kmalloc include/linux/kasan.h:267 [inline]
 __kmalloc_cache_noprof+0x2f8/0x6d0 mm/slub.c:5680
 _kmalloc_noprof include/linux/slab.h:991 [inline]
 _kzalloc_noprof include/linux/slab.h:1312 [inline]
 sur40_probe+0x1a8/0x1580 drivers/input/touchscreen/sur40.c:675
 usb_probe_interface+0x386/0x980 drivers/usb/core/driver.c:399
 call_driver_probe drivers/base/dd.c:630 [inline]
 really_probe+0x241/0xa60 drivers/base/dd.c:708
 __driver_probe_device+0x210/0x460 drivers/base/dd.c:870
 driver_probe_device+0x4a/0x140 drivers/base/dd.c:900
 __device_attach_driver+0x1df/0x320 drivers/base/dd.c:1028
 bus_for_each_drv+0x159/0x1e0 drivers/base/bus.c:500
 __device_attach+0x1e4/0x4c0 drivers/base/dd.c:1132
 device_initial_probe+0xaf/0xf0 drivers/base/dd.c:1191
 __bus_probe_device+0x60/0x160 drivers/base/bus.c:614
 device_add+0x121d/0x1970 drivers/base/core.c:3778
 usb_set_configuration+0xd97/0x1dc0 drivers/usb/core/message.c:2280
 usb_generic_driver_probe+0xa1/0xe0 drivers/usb/core/generic.c:250
 usb_probe_device+0xef/0x400 drivers/usb/core/driver.c:293
 call_driver_probe drivers/base/dd.c:630 [inline]
 really_probe+0x241/0xa60 drivers/base/dd.c:708
 __driver_probe_device+0x210/0x460 drivers/base/dd.c:870
 driver_probe_device+0x4a/0x140 drivers/base/dd.c:900
 __device_attach_driver+0x1df/0x320 drivers/base/dd.c:1028
 bus_for_each_drv+0x159/0x1e0 drivers/base/bus.c:500
 __device_attach+0x1e4/0x4c0 drivers/base/dd.c:1132
 device_initial_probe+0xaf/0xf0 drivers/base/dd.c:1191
 __bus_probe_device+0x60/0x160 drivers/base/bus.c:614
 device_add+0x121d/0x1970 drivers/base/core.c:3778
 usb_new_device.part.0+0xcc2/0x1686 drivers/usb/core/hub.c:2713
 usb_new_device include/linux/workqueue.h:713 [inline]
 hub_port_connect drivers/usb/core/hub.c:5585 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event.cold+0x1e3/0xe90 drivers/usb/core/hub.c:5971
 process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
 process_scheduled_works kernel/workqueue.c:3606 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

Freed by task 2282:
 kasan_save_stack+0x30/0x50 mm/kasan/common.c:57
 kasan_save_track+0x14/0x40 mm/kasan/common.c:79
 kasan_save_free_info+0x3b/0x60 mm/kasan/generic.c:599
 poison_slab_object mm/kasan/common.c:267 [inline]
 __kasan_slab_free+0x73/0x90 mm/kasan/common.c:299
 kasan_slab_free include/linux/kasan.h:239 [inline]
 slab_free_hook mm/slub.c:2780 [inline]
 slab_free mm/slub.c:6637 [inline]
 kfree+0x22d/0x6d0 mm/slub.c:6930
 sur40_disconnect+0xb8/0x170 drivers/input/touchscreen/sur40.c:835
 usb_unbind_interface+0x1dd/0x9b0 drivers/usb/core/driver.c:460
 device_remove drivers/base/dd.c:620 [inline]
 device_remove+0x12a/0x180 drivers/base/dd.c:612
 __device_release_driver drivers/base/dd.c:1358 [inline]
 device_release_driver_internal+0x441/0x610 drivers/base/dd.c:1381
 bus_remove_device+0x2bc/0x560 drivers/base/bus.c:678
 device_del+0x376/0x9b0 drivers/base/core.c:3967
 usb_disable_device+0x367/0x810 drivers/usb/core/message.c:1484
 usb_disconnect+0x2e2/0x9a0 drivers/usb/core/hub.c:2355
 hub_port_connect drivers/usb/core/hub.c:5425 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5725 [inline]
 port_event drivers/usb/core/hub.c:5889 [inline]
 hub_event+0x1bb1/0x4420 drivers/usb/core/hub.c:5971
 process_one_work+0xaeb/0x1b20 kernel/workqueue.c:3522
 process_scheduled_works kernel/workqueue.c:3606 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3687
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x730/0xd60 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

The buggy address belongs to the object at ffff88807bb98000
 which belongs to the cache kmalloc-4k of size 4096
The buggy address is located 376 bytes inside of
 freed 4096-byte region [ffff88807bb98000, ffff88807bb99000)

The buggy address belongs to the physical page:
page: refcount:0 mapcount:0 mapping:0000000000000000 index:0x0 pfn:0x7bb98
head: order:3 mapcount:0 entire_mapcount:0 nr_pages_mapped:0 pincount:0
flags: 0xfff00000000040(head|node=0|zone=1|lastcpupid=0x7ff)
page_type: f5(slab)
raw: 00fff00000000040 ffff88813ff16140 dead000000000100 dead000000000122
raw: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
head: 00fff00000000040 ffff88813ff16140 dead000000000100 dead000000000122
head: 0000000000000000 0000000000040004 00000000f5000000 0000000000000000
head: 00fff00000000003 fffffffffffffe01 00000000ffffffff 00000000ffffffff
head: ffffffffffffffff 0000000000000000 00000000ffffffff 0000000000000008
page dumped because: kasan: bad access detected
page_owner tracks the page as allocated
page last allocated via order 3, migratetype Unmovable, gfp_mask 0xd2040(__GFP_IO|__GFP_NOWARN|__GFP_NORETRY|__GFP_COMP|__GFP_NOMEMALLOC), pid 5175, tgid 5175 (v4l_id), ts 29995575020
 set_page_owner include/linux/page_owner.h:33 [inline]
 post_alloc_hook+0xfd/0x120 mm/page_alloc.c:1873
 prep_new_page mm/page_alloc.c:1881 [inline]
 get_page_from_freelist+0xdae/0x2c80 mm/page_alloc.c:3963
 __alloc_frozen_pages_noprof+0x2ad/0x31e0 mm/page_alloc.c:5505
 alloc_slab_page mm/slub.c:3384 [inline]
 allocate_slab mm/slub.c:3499 [inline]
 new_slab+0xb1/0x6d0 mm/slub.c:3550
 refill_objects+0xe3/0x410 mm/slub.c:7554
 refill_sheaf mm/slub.c:2917 [inline]
 __pcs_replace_empty_main+0x35e/0x650 mm/slub.c:4811
 alloc_from_pcs mm/slub.c:4887 [inline]
 slab_alloc_node mm/slub.c:5021 [inline]
 __do_kmalloc_node mm/slub.c:5530 [inline]
 __kmalloc_noprof+0x677/0x840 mm/slub.c:5556
 _kmalloc_noprof include/linux/slab.h:995 [inline]
 tomoyo_realpath_from_path+0xb6/0x690 security/tomoyo/realpath.c:251
 tomoyo_get_realpath security/tomoyo/file.c:151 [inline]
 tomoyo_path_perm+0x276/0x460 security/tomoyo/file.c:827
 security_inode_getattr+0x116/0x280 security/security.c:1918
 vfs_getattr fs/stat.c:268 [inline]
 vfs_fstat+0x4b/0xe0 fs/stat.c:290
 __do_sys_newfstat+0x8b/0x110 fs/stat.c:569
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
page last free pid 5002 tgid 5002 ts 29900463141 stack trace:
 reset_page_owner include/linux/page_owner.h:26 [inline]
 __free_pages_prepare mm/page_alloc.c:1415 [inline]
 __free_frozen_pages+0x7b1/0x10f0 mm/page_alloc.c:2971
 qlink_free mm/kasan/quarantine.c:163 [inline]
 qlist_free_all+0x47/0xf0 mm/kasan/quarantine.c:179
 kasan_quarantine_reduce+0x1a0/0x1f0 mm/kasan/quarantine.c:286
 __kasan_slab_alloc+0x69/0x90 mm/kasan/common.c:364
 kasan_slab_alloc include/linux/kasan.h:257 [inline]
 slab_post_alloc_hook mm/slub.c:4720 [inline]
 slab_alloc_node mm/slub.c:5033 [inline]
 kmem_cache_alloc_noprof+0x269/0x6a0 mm/slub.c:5047
 alloc_filename fs/namei.c:147 [inline]
 do_getname+0x35/0x390 fs/namei.c:187
 class_filename_flags_constructor include/linux/fs.h:2633 [inline]
 do_sys_openat2+0xc3/0x1d0 fs/open.c:1500
 do_sys_open fs/open.c:1507 [inline]
 __do_sys_openat fs/open.c:1523 [inline]
 __se_sys_openat fs/open.c:1518 [inline]
 __x64_sys_openat+0x12d/0x210 fs/open.c:1518
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x123/0x7b0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Memory state around the buggy address:
 ffff88807bb98000: fa fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff88807bb98080: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
>ffff88807bb98100: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
                                                                ^
 ffff88807bb98180: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
 ffff88807bb98200: fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb fb
==================================================================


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
