Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971949;
	b=X0ddfmgpmZyYeB+58R940RoAIw+X3wK6z9YqCmpxdC4yOjl7XMz5BYag3LCOOoAzldjc
	 4lFuo4NUHGJeBlDraEP6ZRb7OWKj6UFH1aeiCM56HaaB1sAofKrFQBVcMYiL/c8JeQOQA
	 7nEui+ND+xDaNP7TSLxdr4UrYZBlcIbYhiC3Zh9dCJdxpQNRI+mOnxijY58Q4j0Aj0BcP
	 e/8voBkZJnBCq4qLTpd1B77gTdNpJk5lKmCYXuH+JGfwibEZ6X2JZDqQTYh3mqbsPDYj3
	 sIpRRGxj7vQ18dt4ugNj0m2zUfKfA1E0JdL0FLzAC8QgtlmkeyFa9rwzKX4/bfL1AbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i++XJxMyQFOKfxCZPYwuFr4esrLUytUoKHxpCGE66xY=;
	b=CmUCUgTMYuMqHmrzn9CHRCK6RlNfzEANiDIzdAgnFw7aT0reTpuiqiDq/csebL7jLwlR
	 ufQHOU96+rsXYnxwVJaMwYgQJXNw7G5TDoE7XsZvJSIGXN3jpQ2/MwFBpERnezX6fWzp1
	 8tAdzX0C6iwC1QOIyydJXH88b0LYe7/oVn4nmWMD0wPJeQJridiTyhTCUonOt+DfXWVWO
	 wsG/vsPKY6PgcDTZtNhf5gzyzFKzK6MDozJw6eYY02s+G9R43pxJKUOgRZQanddIMjgjG
	 EyqQ15Q38/loim8bYgT7/XZBViZWIDKC0Q2UIQp2qQrzwPZ3b+x317iTiSGKSC2HmMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFbR+3dD;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B461606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 20:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B461606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZFbR+3dD
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso9350125e9.1
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 12:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797971948; x=1798576748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i++XJxMyQFOKfxCZPYwuFr4esrLUytUoKHxpCGE66xY=;
        b=ZFbR+3dDayNlujObbgGneYYOjVmEbWm3rtX4vTUydsTUQO+//+4UVIguD5Z3BBH3/R
         iIVsYXz1Y0cnYMBkraDaiMumpkouwJjnZYPptMJAbGuJvuMD+DDi+nFqGAkP4NBUwYd5
         D0Ab+vmT5G+bkbsv0BO99OWxa9jGCNpJ/NbljKzg1HIhGzkwE9m1m+gDaCDI6fHACVh4
         Vt1qREjEEFfW3kyC9CyZgJPA2Xk6BJBF5RHL30JAiuA4vUkJab3HS0eSafL4kx11ccas
         BmJSvGiy/Sp60mynl7MBnlv8qnPW5TLM5sOLi8f/7RGH4NB1g7WYmw+Dfyw5sqySHhPj
         5QUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971948; x=1798576748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i++XJxMyQFOKfxCZPYwuFr4esrLUytUoKHxpCGE66xY=;
        b=lGY5tz8ePTBTPQn7Qr06mdNqhf21vVyyqyAUnEywBgWim22b39dXdzHynNgBoHviOa
         A2ImqSpTQaZuCybNuHeO9RQfWMKaiiz0kfthHrPYX2LR507qwwvkapsnVCLbSpUmB3+t
         u9aQN4KKwxXMsNGoncmVUadrzXPvUrHmN7E560A90NNlhLlYCLxfVIKYMV4L7XLqHhlG
         EkFM7Y5b7WimHadPWUhKTXDmRPxDA+FsXsZf9yzAQeAt6hKl8cDCavQIaxDJMNQD2t2U
         pjMhJkUw/PCg6PCaGZ1t8SnMWeyhEY9eQllvjULIgSk4GMW+3N52fit9nlkz7sCG+p57
         8vUw==
X-Forwarded-Encrypted: i=1; AL+hErHWU4wKjct269GxJCAgHe+lZH6ovElaAukamN+ZiilPGq3Qtipuz2WFpiqKknVSx8xnzDE1TpsYoYCyvQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG9XbJnWk2EdWDyopJgDxn9PJARJ5ptuTnPvvUi3KoqcYcnGtyM
	mh9z+Gm2sA67IC0ffCDqQhwP+seiK7Qk4hWvmMOaH/BMcq7OCZUySj96
X-Gm-Gg: AZFdTZdOSD03XfCeNVdgZn32S8VfwrihrWAYgxxV5+bkoJiewDANyYLLJijZFJ4+N0P
	5HyE9ceYlWg4zL7BRHqLpVSpUkRZt/ecLxeV8yltSiw7Lic0j41Roh+gJDEd/AHL6e+qff7U/At
	0TndEaN+LMhZjtHLK8T71ui+QLHl1b0Tw+h6L6KvKVmpEB+9dZq8pb8AK7Ls4+ngddNtHH8AfQJ
	CYIg8q65uTKTGXApUsgiFjlYh3Jg6cCpIHQl46ChPxzuzie+/30MxeAFBJzn0lVUvy0Whq9KXYO
	VYLoeghmNSHaItxONW//pCbqGvYvh97wlqRrkicHAXQiU6S0fW8dkbvJ+h+J3cQfpnUWBvXY45G
	VUvFRq6MjS+nbQKo29CVtvUBhpD7CAEx2QiezHprmMGQU81tJ51KTk8fOOBnZG3ULsRhDCyO/6a
	4SnqVLOIRk1wlncRE8y5Y4p+vlT7E6j0kFYMJtR6yLczp20OsQAMbxiQEx6+0HrHV10Yu8ci/Zw
	CmJCWQY4o5MaFcorc07fdVTSUH3L2pUDGsWBo3K0vlP5BRAHjw3SB1jvCfaZ6mhhy25pZyvBein
	tYXc2OMR3ghzrAhkiSWNdXzW+hzmREFYbL5nVRyTeUu7xplbQeMkdsLOLihz1Y+1dgcr50Ha50+
	5GQoogQ55
X-Received: by 2002:a05:600c:4e89:b0:4bd:b7cf:b1cb with SMTP id 5b1f17b1804b1-4bdcf8cc990mr62623155e9.20.1797971947726;
        Tue, 22 Dec 2026 12:39:07 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm178845605e9.1.2026.12.22.12.39.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:39:06 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Biju Das <biju.das.jz@bp.renesas.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Paul Elder <paul.elder@ideasonboard.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Biju Das <biju.das.au@gmail.com>
Subject: [PATCH] media: rcar-fcp: Suspend the device on system sleep
Date: Tue, 22 Dec 2026 20:39:02 +0000
Message-ID: <20261222203904.1216313-1-biju.das.au@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Biju Das <biju.das.jz@bp.renesas.com>

On SoCs where the FCP, VSP and DU share one reset line (e.g. RZ/G3L,
LCDC_RESET_N), the FCP now requests it as shared. A shared reset is
only asserted or deasserted in hardware when the first user deasserts
or the last user asserts it.

rcar_fcp_disable() drops its runtime PM reference with the asynchronous
pm_runtime_put(). When this happens during system suspend, the PM
workqueue is already frozen, so the FCP runtime suspend never runs and
the FCP keeps its deassert reference on the shared reset. The hardware
reset state is lost over suspend-to-RAM, but the reset core still sees
the line as deasserted. On resume the DU and VSP deasserts only
increment the count and never reach the hardware, leaving the LCDC in
reset. No VSP frame-end interrupt is raised and the DU fails with:

  [CRTC:45:crtc-0] vblank wait timed out

Add system sleep ops that use pm_runtime_force_suspend() and
pm_runtime_force_resume(), so the FCP always releases the reset on
suspend and reacquires it on resume.

Fixes: fe39b5f05004 ("media: rcar-fcp: Request the shared reset control")
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/media/platform/renesas/rcar-fcp.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
index ab5d792372ad..0821ed7fc769 100644
--- a/drivers/media/platform/renesas/rcar-fcp.c
+++ b/drivers/media/platform/renesas/rcar-fcp.c
@@ -211,7 +211,13 @@ static int fcp_pm_runtime_resume(struct device *dev)
 	return reset_control_deassert(fcp->rstc);
 }
 
+/*
+ * The asynchronous runtime suspend queued by rcar_fcp_disable() may never run
+ * once the PM workqueue is frozen. With a shared reset line the deassert count
+ * would then stay elevated across system suspend, so force the suspend here.
+ */
 static const struct dev_pm_ops fcp_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
 	RUNTIME_PM_OPS(fcp_pm_runtime_suspend, fcp_pm_runtime_resume, NULL)
 };
 
-- 
2.43.0

