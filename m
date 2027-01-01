Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774108;
	b=5gbCc2zOKc9Bkm/+vKnABm/SRvLIpAJO4qnS2cHCsYKIVOTA6zJCbqbGXGItb8562Xss
	 5i0aFKbVedNEOey5KyB83Jki1eB7iB677PfcXnhn1oj8fdVwLMokgWgFjYmaxjXLDUuXz
	 Rya8W4RQT4LzEcnWPGWRN9qj1iJQ1XCG0OyHzYSJKeKPuwY27YpLE09P8ySoih05rgrhC
	 MzFgOBfYdScQx6W1dtoKWZMK4CokYLAM/KmXwC1z7wO5q0+hJpbcv7V66ZgYodLn+74up
	 NqkfzFKTDag3F9/qCYsOt656kmtCw83Q6VZ335KemsIrKT/rYHmLgnz0LXwWTIZLFaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774108;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=QnnGQ4+4wIvbrltkGxYUpnUUF6cNgvJFfUqW/zgmdls=;
	b=quIr8Ta75cr/RS3XGxV3IWh1CBVumtheuBqQq9y13N37nHiAF3Uwy7h99zNqytdAr/Nc
	 fANFuvXWHHMjbXUzvtAxJlSWb7B5ZU1O4001A8Nel+nbzVHjKZQXBG1041Nph1YVi8llo
	 CJww8YYMA0zDguuTJUoeOENiXuKDPnBx3rL4bWn0AG2nvgPTEt+lSoivxcJkP2rFqXewM
	 AH/UrA9GO97EUkQV/i5bClMet1zndT9ueGwFvJKUx9RcyBWxY7ePgu/3cfz6SW5sBML7P
	 T/pyh6MRTqhit240uypJCCKGoQOhBjylX5dKL+SiB4C7CFRcgPhKfLcNC0Bp8PMocvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64551606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 03:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64551606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-588370d9f6aso2889499b6e.1
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 19:28:28 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798774107; x=1799378907;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QnnGQ4+4wIvbrltkGxYUpnUUF6cNgvJFfUqW/zgmdls=;
        b=gKWalgHLIop4XA8D5sCJ3JNVftd+ZEahCbfuYYJgydWFoMe/Vy38c+fSLYdt0oK5aM
         Ls5RcvlZtYfJONYecllwqKV0HkIfngLEH/UxkeLjh6RZLK8vc7Rb2C0UHAsKRqnlerLr
         NIGDv3agJUpcFSZDPtwXU3QyX1P6Ja+jd9c7Zqa7assK5OKestI2w9apcuong4jDCNkL
         HgJ0LOktY9AoLmnV2RaxSCmymbKAygqySfJbmIkWYdtA2/EDkTNR9crdiEwyVALdY4WW
         zTdZe8RSjFewKJNkiPiP8w+2pQzXip2b2Iyc9fxS8i9dcEhEU20Ble2TUGgc8s/U+Rdf
         ryfA==
X-Forwarded-Encrypted: i=1; AL+hErFGdUYbh0TihVErNLHFxURlh6CYU3ObcaeD8vLBx/CjTVyHmjMXKd+dr98zNABzlrliMg0A2g6Xtu+vwQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEiBu/LA09mdApgd+ICa3oRReU/3T2614G02jF1bY/lLrLjGarF
	YwQfSSQ0FEK39sMNBeZc5HEr1mo9ndkLGPAHZaxrJEzMc0qmKU/9keO0+z5dKrQUizYhDL2PsGv
	ZgZFVfYnk4L4oLSe7yWRwepguBGoKOD6T4DkhGC+HEQleKZHmTJxvUGgLWNM=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:1907:b0:4b5:5bfb:f25d with SMTP id
 5614622812f47-589a2727c2cmr27237431b6e.20.1798774107466; Thu, 31 Dec 2026
 19:28:27 -0800 (PST)
Date: Thu, 31 Dec 2026 19:28:27 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b371d5b.be6d0952.1f44bd.0036.GAE@google.com>
Subject: [syzbot] [media?] BUG: corrupted list in em28xx_close_extension
From: syzbot <syzbot+b4d0b746d1f9ddc77fc4@syzkaller.appspotmail.com>
To: hverkuil+cisco@kernel.org, jiangong.han@windriver.com, 
	linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
	linux-usb@vger.kernel.org, mchehab@kernel.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    190437dbf86e usb: misc: onboard_usb_dev: Add Xiaomi Elish ..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git usb-testing
console output: https://syzkaller.appspot.com/x/log.txt?x=13f61fb5580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=8b8bf5eb8036c84b
dashboard link: https://syzkaller.appspot.com/bug?extid=b4d0b746d1f9ddc77fc4
compiler:       gcc (Debian 14.2.0-19) 14.2.0, GNU ld (GNU Binutils for Debian) 2.44
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=17e4d8a3580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=103280f3580000

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/7bd8f5c44d0a/disk-190437db.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/371e38814ebb/vmlinux-190437db.xz
kernel image: https://storage.googleapis.com/syzbot-assets/f59e8f5985a3/bzImage-190437db.xz

The issue was bisected by AI to:

commit 826915b6b65e2d3251e7248ea54289a22d748c84
Author: Jiangong.Han <jiangong.han@windriver.com>
Date:   Tue Jun 30 14:54:34 2026 +0000

    media: em28xx: fix use-after-free of dev_next->devlist on disconnect

reasoning:      https://syzkaller.appspot.com/ai_job?id=8cf9a762-690f-4e70-a3e9-d744aa05fde5

AI-generated root cause summary:
In drivers/media/usb/em28xx/em28xx-core.c, em28xx_close_extension() erroneously
calls list_del(&dev->dev_next->devlist) for dual-TS devices (dev->dev_next !=
NULL), even though em28xx_init_extension() only adds the primary dev->devlist to
em28xx_devlist and never inserts dev->dev_next->devlist. Because dev is
zero-allocated in em28xx_usb_probe() and duplicated via kmemdup() in
em28xx_duplicate_dev() before extensions are initialized, dev->dev_next->devlist
remains {NULL, NULL} for the entire device lifetime. On USB disconnect,
list_del() on this unlinked zero-initialized list_head triggers a list_del
corruption BUG() (with CONFIG_DEBUG_LIST/CONFIG_LIST_HARDENED and
CONFIG_BUG_ON_DATA_CORRUPTION) or a NULL-pointer dereference in __list_del(NULL,
NULL) inside the usb_hub_wq worker thread.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=b4d0b746d1f9ddc77fc4

AI patch candidate, your feedback is welcome:
media: em28xx: remove unmatched list_del of dev_next->devlist
https://lore.kernel.org/all/56ac4c24-d100-41eb-9c69-5ee98e59dc36@mail.kernel.org/T/

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+b4d0b746d1f9ddc77fc4@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 826915b6b65e ("media: em28xx: fix use-after-free of dev_next->devlist on disconnect")

usb 4-1: USB disconnect, device number 2
em28xx 4-1:9.39: Disconnecting em28xx #1
em28xx 4-1:9.39: Disconnecting em28xx
em28xx 4-1:9.39: Closing input extension
em28xx 4-1:9.39: Closing input extension
list_del corruption, ffff888122120250->next is NULL
------------[ cut here ]------------
kernel BUG at lib/list_debug.c:52!
Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
CPU: 0 UID: 0 PID: 997 Comm: kworker/0:2 Not tainted syzkaller #0 PREEMPT(lazy) 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Workqueue: usb_hub_wq hub_event
RIP: 0010:__list_del_entry_valid_or_report.cold+0x22/0x2a lib/list_debug.c:52
Code: e8 cd a5 fa ff 90 0f 0b 48 89 de 48 c7 c7 e0 81 f3 87 e8 bb a5 fa ff 90 0f 0b 48 89 de 48 c7 c7 80 81 f3 87 e8 a9 a5 fa ff 90 <0f> 0b 66 0f 1f 44 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc90002e0f5e8 EFLAGS: 00010286
RAX: 0000000000000033 RBX: ffff888122120250 RCX: 0000000000000000
RDX: 0000000000000033 RSI: ffffffff8195d479 RDI: fffff520005c1eae
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: ffffffff899f33cb R11: 0000000000000001 R12: 0000000000000000
R13: ffff888122120250 R14: ffff888122120258 R15: ffffed10243fe46f
FS:  0000000000000000(0000) GS:ffff888268116000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055e30b884b60 CR3: 0000000117004000 CR4: 00000000003506f0
Call Trace:
 <TASK>
 __list_del_entry_valid include/linux/list.h:140 [inline]
 __list_del_entry include/linux/list.h:261 [inline]
 list_del include/linux/list.h:275 [inline]
 em28xx_close_extension+0x147/0x460 drivers/media/usb/em28xx/em28xx-core.c:1266
 em28xx_usb_disconnect.cold+0x13d/0x253 drivers/media/usb/em28xx/em28xx-cards.c:4488
 usb_unbind_interface+0x1dd/0x9b0 drivers/usb/core/driver.c:461
 device_remove drivers/base/dd.c:619 [inline]
 device_remove+0x12a/0x180 drivers/base/dd.c:611
 __device_release_driver drivers/base/dd.c:1357 [inline]
 device_release_driver_internal+0x441/0x610 drivers/base/dd.c:1380
 bus_remove_device+0x2bc/0x560 drivers/base/bus.c:678
 device_del+0x376/0x9b0 drivers/base/core.c:3967
 usb_disable_device+0x382/0x900 drivers/usb/core/message.c:1489
 usb_disconnect+0x2e2/0x9b0 drivers/usb/core/hub.c:2353
 hub_port_connect drivers/usb/core/hub.c:5426 [inline]
 hub_port_connect_change drivers/usb/core/hub.c:5739 [inline]
 port_event drivers/usb/core/hub.c:5903 [inline]
 hub_event+0x1d46/0x4520 drivers/usb/core/hub.c:5985
 process_one_work+0xaeb/0x1b40 kernel/workqueue.c:3512
 process_scheduled_works kernel/workqueue.c:3595 [inline]
 worker_thread+0x5ef/0xe50 kernel/workqueue.c:3676
 kthread+0x373/0x450 kernel/kthread.c:436
 ret_from_fork+0x69f/0xc90 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245
 </TASK>
Modules linked in:
---[ end trace 0000000000000000 ]---
RIP: 0010:__list_del_entry_valid_or_report.cold+0x22/0x2a lib/list_debug.c:52
Code: e8 cd a5 fa ff 90 0f 0b 48 89 de 48 c7 c7 e0 81 f3 87 e8 bb a5 fa ff 90 0f 0b 48 89 de 48 c7 c7 80 81 f3 87 e8 a9 a5 fa ff 90 <0f> 0b 66 0f 1f 44 00 00 90 90 90 90 90 90 90 90 90 90 90 90 90 90
RSP: 0018:ffffc90002e0f5e8 EFLAGS: 00010286
RAX: 0000000000000033 RBX: ffff888122120250 RCX: 0000000000000000
RDX: 0000000000000033 RSI: ffffffff8195d479 RDI: fffff520005c1eae
RBP: 0000000000000000 R08: 0000000000000000 R09: 0000000000000000
R10: ffffffff899f33cb R11: 0000000000000001 R12: 0000000000000000
R13: ffff888122120250 R14: ffff888122120258 R15: ffffed10243fe46f
FS:  0000000000000000(0000) GS:ffff888268116000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 00007ffefc4a98f8 CR3: 000000011c27c000 CR4: 00000000003506f0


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
