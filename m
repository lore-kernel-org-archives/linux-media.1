Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974996;
	b=YI0/Sqj9Rzt6CErGKquodzIlNSrGxtxE9gMXQdosrthti4GNx3K8GAiMrGoriyZ+7g91
	 wcizivPR2+1SFwg+um7Mncl25pN/+VBZUCkFzz+h8dovVyowa0MHjQwxYD0kTcUdps9o2
	 Rfoqb2hxv5XDR26Ngj01HvkZC+Z2Pmea/tbidV0A90C3qmzWeoqGvBfsmqHWJQmlG9CXs
	 HqWldKFYJSLC8+R6Nv6tMy8L3CxaWSn3Y750MR3zHBlrgKiH6mb80zFhwifyYgiwmQ5Xw
	 mxlro1oX8OCDlZFfSUp29qIfDuOhfioudT4IWRJsTfOFR2BMweFJHqDfqI5ud6rK1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974996;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PLH1trY9oqrNlx25YsZM1EmtOhPEX+VI5fedDzEP5mY=;
	b=Loc1wiWUcj4rGmn22mMQW1LEeygvZMkW0EVFGn88GL8viiO9JsPsISWYAGQscc4B/PiT
	 65mmz6Xh0yzD+r5rzZ6a6vZzsnttchU73wQ/l8pyElNK/0V8M4SOVnY/zHV5JkdmBfPSh
	 7bjgxIuu/qi27v+PRirjgFPwBlxUV7Ztr5Xr1q3JA5ZcK18ROdemHy74ez/d9nLP2u0UK
	 NqPg/McIA4JT0R6xnTd92th/HAUODM4LSbOsgOb32FctsaIhAr/3D/Ea96j6shMrY0mDS
	 WTHu0LmZJRlYrBnC7FGRUQwQNJX2W9quQDhUZK7TqokLhBToZ0a/la9Z/4wztLQHU8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="buz/zl6I";
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBD9606A693
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 17:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBD9606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=buz/zl6I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795974989; bh=PLH1trY9oqrNlx25YsZM1EmtOhPEX+VI5fedDzEP5mY=;
	h=From:To:Cc:Subject:Date;
	b=buz/zl6I56d1uwQhBJLOUCaVrIwcb+6LxCWuVmFFHSxd7dyUgh0BiHRsl8llt/sxb
	 IaKvFdUV8+SanzaOYkkRBQN42nksSXHfQXnK4nZjB1KGMM6j5iFh8ykkH46/b2iJpY
	 v/W7604npkRVwP+TwwEDrIv6szZTNQGn07kDpono=
Received: from AllGood.lan ([125.70.184.188])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id E1A0B6DE; Mon, 30 Nov 2026 01:56:26 +0800
X-QQ-mid: xmsmtpt1795974986tky99ay2c
Message-ID: <tencent_483F24D9AB110D265C57269A06513AB53506@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLSDe0H8ZDRhADwfjLLrW4QP28C2dOAuiC3qvEuFX1PG7VMvy42n
	 ekPqE9o6F5G7HiHMhe3GHlxcEHcD4Wcu09ZCqEJBxfq6vVa17qWnqDYdvFzx5ezYvwVc30Em/8gj
	 jb2YYadSjW278kdYe771UsLG8EtAZ/GRXA73lE4zqOsf2NuOSGN0s0FOfVJeBVZ/GxQlvU+jvmix
	 zt5B9B/kfwyRr3oq7HH2+QBkj71VFmJ1F7SnYRTc5jqsSCzbQOIF/nCkKGGO6Vgec9hr6YS4ZOoY
	 SKZcwHPMRuc2TZg3CrmTpBTc6Qhp7JLc0JJMNmCJsg3IP3/jo0ojWfU8bEwUcVngrC7LyT0RI+f2
	 lW+w1QZJBDVwIeHe6sO+FeiYelwcZ6wWa4W3txI7976oC2ElgcyZEK1o7ONzDDxCZg4A/MEwJj4R
	 b06LLJ4sFamkA1WyfYDehOYMekAH+jTRozT3OQcxRE6MsQLS/bvmJzhTEvaWMXG3mKyDFjFDsW6H
	 NOzXjHW0xlzmRHSUFk6gTRjby4rOamsgibfYPrgRi2oKpqQCp34c4e72dZtmaq16aDXHxblJLMql
	 xno1NGxaRfIxTDlKpihJsrZNsVGhOLOqXxlPLzEnnt4ZSCsGNo2R4jAWkDRJV1j79NPaROjJmRtj
	 CTkr3+6xERD3+Q+ynrjOBngT1MSfL6hSv1dJePunbEqfoQpRvJKoi6Jkatxp3G6pTsZUIhkOOaPz
	 YkZD0ESJaPHm3qJj0zyJ/ROYO9d+0yP88JdMGoVS0oJ1dXN6YZlBie9/rW9JD0GRZcVXyUKTGJQW
	 nUHqI6u8VgXYJ4KB/38W7LMJYrgCDQ8/gNAAGwQrbIxbt7DrfjygnJonZMWpQxBOATEVx3GA+qjk
	 hnpxq3IQQfcyIg7w/u5vxkf6JLwIvWwbkTdVPXzxLdVvSy9KdRtHH6LGRNOqieIwlJAouPkFh/9P
	 iFb7kpqEpqIkT06M8aHf1go7gwH0YH8KF7FwywQweOY/6O5/cKFvsmdfSJo8QzPgGv3IaxQjOXQn
	 mI+vGK6A0MPCHoFDQYaOhKixmIQ8LxqUrdTvMzCl3FMyi6R/T/kIkNOO0EmRaWbNT89Xjv23tqwu
	 RVygz1fw3mlUTqMlI2e+z5o812WkPx97+aolPWB/wmOqKC1ks=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
X-QQ-USESPAMBG: true
From: Lin Huiyi <xinghui79@qq.com>
To: hoff.benjamin.k@gmail.com
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Lin Huiyi <xinghui79@qq.com>
Subject: [PATCH] media: pci: hws: Fix unlocked v->active clear racing the monitor thread
Date: Mon, 30 Nov 2026 01:56:20 +0800
X-OQ-MSGID: <20261129175620.844343-1-xinghui79@qq.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hws_video_handle_vdone() runs from the hard IRQ and clears v->active
after releasing v->irq_lock, while the "hws-mon" kthread concurrently
re-arms v->active through hws_force_no_signal_frame() when the input
signal is lost (holding the same lock and reprogramming the DMA
address). If the kthread swaps in a new buffer between the IRQ's
locked read and the unlocked clear, the write orphans the newly
armed buffer: the hardware keeps DMA-ing into it but it is never
completed, stalling DQBUF on the channel and leaking the vb2 buffer.

Clear v->active under the lock and only if it still points at the
buffer that was just completed.

Fixes: ba07fd2f5742 ("media: pci: add AVMatrix HWS capture driver")
Signed-off-by: Lin Huiyi <xinghui79@qq.com>
---
 drivers/media/pci/hws/hws_irq.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/hws/hws_irq.c b/drivers/media/pci/hws/hws_irq.c
index eebb4b8a5c..1cdc531d0d 100644
--- a/drivers/media/pci/hws/hws_irq.c
+++ b/drivers/media/pci/hws/hws_irq.c
@@ -154,8 +154,17 @@ static void hws_video_handle_vdone(struct hws_video *v)
 			ch, done, vb2v->sequence, v->half_seen,
 			v->last_buf_half_toggle);
 
-		if (!promoted)
-			v->active = NULL;	/* channel no longer owns this buffer */
+		if (!promoted) {
+			/*
+			 * The monitor kthread may have re-armed v->active
+			 * while we were completing the buffer; only clear it
+			 * if it still points at the buffer we finished.
+			 */
+			spin_lock_irqsave(&v->irq_lock, flags);
+			if (v->active == done)
+				v->active = NULL;
+			spin_unlock_irqrestore(&v->irq_lock, flags);
+		}
 		vb2_buffer_done(&vb2v->vb2_buf, VB2_BUF_STATE_DONE);
 	}
 
-- 
2.56.1

