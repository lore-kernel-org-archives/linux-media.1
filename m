Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276716;
	b=35iJZgrAj8HQ64N0die396+qQ9iHxM4pB6GVwQ2UTzFsWeZOz763ibnhejnty5OIet5O
	 ELqJMUaqtrfVSRoXqY1UdAGEb1wZbVSGremhK2DiE5v8CwNMhf15PcaSlVOeXhdCeomh8
	 4hhkjYiuJppefWMGEz00vQu6nvZti3bQImZvgQNVekC49QhsZPzmUqVX/1JEjOvwWlVFF
	 Yk53EF5i7wNunXCB2LFPfW+0VB1DICF4SJmfj0eiyT3tEiAH+jgz5130jgXytMnUj26Fr
	 9OBy7oAGm8xrr8AObkAiZqF6CKUYJPV3SNLngwUulu7KFB4wNxgs1ulhS2bXfu4iW3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=ZDGiAL7/Vle5aPqSD/cMASRMC1+Tylfzd3ZMXXlntis=;
	b=N9dDih5zUNIeK72ZUaa+GqqoKf9iO7EWfZgFZwW80pi9ZdrnbpDwCsf7pD7yDaLz+bXB
	 XUaaFpiG8GpnF6hft26ss6lyu0PQ7CY3h1mghXJWdJX2FWZSabbUDXVN991TLQGqd6z1y
	 JoMMCFVSjNDbfgrkiwhxS7RIiIeAj9rSzFfn5Bkf185JUKaH+OlBl0Fk6nzOvXElIUNgj
	 aIEj9LXfGkrFUV+LGcHVQF2z5uKUeBN+8fzMxiD81C3wpypD5bR/9jpZY0h/sqiqPQ6zk
	 oGdOPZLYsnpOHtsTa8r7vTOK7BPjXGot9o89/S7jBfrAvzPRgAKcQs1DeGBLJIZVA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC1A606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 09:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5804db92640so4595139b6e.2
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 01:18:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276715; x=1798881515;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDGiAL7/Vle5aPqSD/cMASRMC1+Tylfzd3ZMXXlntis=;
        b=sx9M2pkBArUCqfbzGP1jFdIs6Pni2FsfvWZ/iHOEn27t1Za0tLS+rx44wBkRhY4xOc
         M9IH1geCNnjFsRNVDpZyUIL58ZrEWQej8LJyM3PoU8gFRxhrZfiSuUeMQlUhlTR6WnEA
         6Eu+E5fHjfI/A1fsVJMNvT3V4cqzKNnZcK8rkN7lUgwTBqJq9SJhrfPSPetgK7Jxizs8
         ReqvG35rgghthor31hl3Kw5c2RVkYnxFlMUafCajbLpW4agk2hROe3ysvkI/tacLCc+B
         MFgiwic/h65vEsdde2D4JTvciv9VcymYicyq6CktssQ/TWzHBKjq0+NAIPwg0WF1PBZo
         aCVQ==
X-Forwarded-Encrypted: i=1; AL+hErFiUM51S7gFB8D5QIu+MxzjkLO5YkaRzLwpx8xlu3F8n70Ol4Wjwhao6FjXuzG+BY1Ge09wL53hdeQutA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFcdCxoJDbNBz04ZRQ2Sbugf+qJfz+T9/bMSv+DpNPDm79wLUeJ
	efXmyU/tdGecK4Civd6K06eVjF7RPrRSpN/fS3QLdGEHE8BwDkc/SI37mVSAZq0lgs+VtQ2PUlO
	IgeUKHqw+rYsjbab6ndtPwIrETY/vNO0vhnD+sYhtSwW5m+qhF0dAHh7Bg84=
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:3c4c:b0:583:50ec:bb21 with SMTP id
 5614622812f47-5899c4c01e1mr13997004b6e.22.1798276714804; Sat, 26 Dec 2026
 01:18:34 -0800 (PST)
Date: Sat, 26 Dec 2026 01:18:34 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2f866a.cb0b2b3a.6cf20.0062.GAE@google.com>
Subject: [syzbot] [media?] BUG: spinlock bad magic in dvb_frontend_release
From: syzbot <syzbot+411cc3d819cd0e8ae553@syzkaller.appspotmail.com>
To: hverkuil+cisco@kernel.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, max@duempel.org, mchehab@kernel.org, 
	mchehab@s-opensource.com, ribalda@chromium.org, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    19ccdec18fd3 Merge tag 'for-v7.5' of git://git.kernel.org/..
git tree:       https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git
console output: https://syzkaller.appspot.com/x/log.txt?x=16b61365580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b3f1e1c92b3ef8ea
dashboard link: https://syzkaller.appspot.com/bug?extid=411cc3d819cd0e8ae553
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=13feda87580000

The issue was bisected by AI to:

commit fe35637b0a9f8837a63ec4ffc52831de2af98fe4
Author: Max Kellermann <max@duempel.org>
Date:   Mon Jul 4 12:08:51 2016 +0000

    [media] dvb_frontend: eliminate blocking wait in dvb_unregister_frontend()

reasoning:      https://syzkaller.appspot.com/ai_job?id=94c4469d-0bc5-41e3-a2cf-3bb4c16d800d

AI-generated root cause summary:
Use-after-free of `struct dvb_adapter` (`fe->dvb`) in `dvb_frontend_release()`
when a DVB device disconnects while userspace still holds an open frontend file
descriptor. Unlike `dvb_dmxdev_release()` and `dvb_ca_en50221_release()`,
`dvb_unregister_frontend()` never waits on `dvbdev->wait_queue` for active users
(`dvbdev->users`) to close, and `struct dvb_adapter` has no reference count
(`dvb_unregister_adapter()` only unlinks it from `dvb_adapter_list`). USB DVB
drivers (e.g., `dvb-usb`, `dvb-usb-v2`, `as102`, `ttusb-budget`, `ttusb-dec`,
`flexcop-usb`) immediately free their device struct containing the embedded
`struct dvb_adapter` on disconnect. When the orphaned frontend fd is later
closed (`do_exit()` -> `__fput()` -> `dvb_frontend_release()`), line 2942 calls
`mutex_lock(&fe->dvb->mdev_lock)` on freed/reallocated memory, triggering
`spinlock bad magic` (`.magic: ffffffff`) on the `rt_mutex` `wait_lock` and a
cascading `UBSAN: array-index-out-of-bounds` in `decode_tail()` from the
corrupted `qspinlock` tail value.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=411cc3d819cd0e8ae553

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+411cc3d819cd0e8ae553@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: fe35637b0a9f ("[media] dvb_frontend: eliminate blocking wait in dvb_unregister_frontend()")

BUG: spinlock bad magic on CPU#0, syz-executor229/6030
 lock: 0xffff888026248100, .magic: ffffffff, .owner: <none>/-1, .owner_cpu: -1
CPU: 0 UID: 0 PID: 6030 Comm: syz-executor229 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 spin_bug kernel/locking/spinlock_debug.c:78 [inline]
 debug_spin_lock_before kernel/locking/spinlock_debug.c:86 [inline]
 do_raw_spin_lock+0x1e5/0x2f0 kernel/locking/spinlock_debug.c:115
 __raw_spin_lock_irqsave include/linux/spinlock_api_smp.h:156 [inline]
 _raw_spin_lock_irqsave+0x4c/0x60 kernel/locking/spinlock.c:181
 rt_mutex_slowlock+0xe9/0x780 kernel/locking/rtmutex.c:1826
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 dvb_frontend_release+0x1c2/0x4d0 drivers/media/dvb-core/dvb_frontend.c:2942
 __fput+0x41a/0xa70 fs/file_table.c:512
 fput_close_sync+0x11f/0x240 fs/file_table.c:618
 filp_close_sync fs/open.c:1632 [inline]
 __do_sys_close fs/open.c:1655 [inline]
 __se_sys_close+0xa2/0x160 fs/open.c:1642
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fcec7d7068e
Code: 08 0f 85 45 ec ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007ffe1aec66d8 EFLAGS: 00000246 ORIG_RAX: 0000000000000003
RAX: ffffffffffffffda RBX: 000055558d913400 RCX: 00007fcec7d7068e
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000044
RBP: 0000000000000044 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000100
R13: 00007ffe1aec6bf0 R14: 00007ffe1aec6c00 R15: 00007ffe1aec69f0
 </TASK>
------------[ cut here ]------------
UBSAN: array-index-out-of-bounds in kernel/locking/qspinlock.h:68:9
index 16382 is out of range for type 'unsigned long[8]'
CPU: 0 UID: 0 PID: 6030 Comm: syz-executor229 Not tainted syzkaller #0 PREEMPT_{RT,(full)} 
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Google 12/15/2026
Call Trace:
 <TASK>
 dump_stack_lvl+0xe8/0x150 lib/dump_stack.c:120
 ubsan_epilogue+0xa/0x30 lib/ubsan.c:233
 __ubsan_handle_out_of_bounds+0xe8/0xf0 lib/ubsan.c:455
 decode_tail kernel/locking/qspinlock.h:68 [inline]
 __pv_queued_spin_lock_slowpath+0xaf3/0xbc0 kernel/locking/qspinlock.c:307
 pv_queued_spin_lock_slowpath arch/x86/include/asm/paravirt-spinlock.h:37 [inline]
 queued_spin_lock_slowpath arch/x86/include/asm/paravirt-spinlock.h:71 [inline]
 queued_spin_lock include/asm-generic/qspinlock.h:115 [inline]
 do_raw_spin_lock+0x26c/0x2f0 kernel/locking/spinlock_debug.c:116
 __raw_spin_lock_irqsave include/linux/spinlock_api_smp.h:156 [inline]
 _raw_spin_lock_irqsave+0x4c/0x60 kernel/locking/spinlock.c:181
 rt_mutex_slowlock+0xe9/0x780 kernel/locking/rtmutex.c:1826
 __rt_mutex_lock kernel/locking/rtmutex.c:1842 [inline]
 __mutex_lock_common kernel/locking/rtmutex_api.c:562 [inline]
 mutex_lock_nested+0x163/0x1d0 kernel/locking/rtmutex_api.c:580
 dvb_frontend_release+0x1c2/0x4d0 drivers/media/dvb-core/dvb_frontend.c:2942
 __fput+0x41a/0xa70 fs/file_table.c:512
 fput_close_sync+0x11f/0x240 fs/file_table.c:618
 filp_close_sync fs/open.c:1632 [inline]
 __do_sys_close fs/open.c:1655 [inline]
 __se_sys_close+0xa2/0x160 fs/open.c:1642
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fcec7d7068e
Code: 08 0f 85 45 ec ff ff 49 89 fb 48 89 f0 48 89 d7 48 89 ce 4c 89 c2 4d 89 ca 4c 8b 44 24 08 4c 8b 4c 24 10 4c 89 5c 24 08 0f 05 <c3> 90 41 57 41 56 4d 89 c6 41 55 4d 89 cd 41 54 55 53 48 83 ec 08
RSP: 002b:00007ffe1aec66d8 EFLAGS: 00000246 ORIG_RAX: 0000000000000003
RAX: ffffffffffffffda RBX: 000055558d913400 RCX: 00007fcec7d7068e
RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000044
RBP: 0000000000000044 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000100
R13: 00007ffe1aec6bf0 R14: 00007ffe1aec6c00 R15: 00007ffe1aec69f0
 </TASK>
---[ end trace ]---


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
