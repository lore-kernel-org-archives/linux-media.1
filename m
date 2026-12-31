Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705241;
	b=EvfGDCvP5Hlg/Usp+nS8XYG/X+J+3Ak1jMA9XqXU/rahn90It4r+RSO47w1VdKwhc8/O
	 Z8ukzzvWRUohrNh4oVp70o7NY16bJDWZtOMLRvKESHBFLC6HVGYOUYAo/Md0iI76kJfzu
	 UGpUM6/u6jdL+MWgtgVoIaf7Qbrkol0XU/Lt07+h0tffbmuNHnns/0whiODKmF8VRDWpk
	 Cc9rcMG0/08IhzqMIYtdPcHgh2VvCq15Ur1kvQoyaH3uddioV3YrQkJwxIycQTBts8y6O
	 ZqjSzVMcoaFKc9C0EdjRBRs5crCj+ZXaOJ5admPyF7TVVVwTW8cS7GPf+ihyPHGbyGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=imieJl1yKXkudFdmzi/eCk1Bd4R6YMvcf5UOMTZYvGA=;
	b=UNBROg9gsaZ3KIzabjs9HKridlciM/xkDpYb5KbR1Ooqvq1Qsxe+uW+yWuC0Jk/wpTbo
	 vdTC4fWjJufK7ugTbVI6m0/upsDo4jb+fH6bjaKNFWwoIKittUyCiLiFjdtXPAqWLiz7q
	 hby/UBP6+HmW6VphaHlwr7K5BxgGnmt3hzhl7mjANOyLyuJHsnI5LSyrLJsOBFUBmOhEM
	 leSEfypfgFoIn8SAoH6Nze5jjiGzSCzsXkKNsS/eiI4LyY37YP1hH5HrjraHwm42IGkHe
	 B0qeXmNZvHqfHNEL1Y4sJnBLbOYaJbeyOf34Lt1GklneNuMYfL7EUAGZGVlEl+9ZnQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H51jqE8G;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 258EF606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 08:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 258EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H51jqE8G
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so3531578b3a.2
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 00:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798705240; x=1799310040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=imieJl1yKXkudFdmzi/eCk1Bd4R6YMvcf5UOMTZYvGA=;
        b=H51jqE8G70v9MYL4+Dzcy1QH7SD8X3M3YMxUpJxqGZrUM2lDF7zLnTyT0Px5j4xpYh
         R2unX8NG0wl5SftPYjB3N29k40NV9feePxsceBGO7hPMtVeMDcuDWdSMO7FCMDKzYmwW
         pZYS8N1g4oLMbg1NTzQm+ueyXF/aH/PDH3OVFLY/5Fqz3OeOp7bakrrouQlsQRtolyHU
         uYaWi5Wrka/AjexQemfcIIMy+WwlX8axXbn31Rzp6l8cj1UieqdD1ZPSE/14qVLH4VGF
         xmUkqPE+9By2FtHLBptpsOYpdUipAmnyAwhwuGy9K/s4eEZ101uPUe4sHD2CrnQXbAFj
         xp/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705240; x=1799310040;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imieJl1yKXkudFdmzi/eCk1Bd4R6YMvcf5UOMTZYvGA=;
        b=fzMbn47G5504lCzjYd5OPTMpXbVvW/EbKDiQi3gkIwgmlIEykihK0N1UZ7Q6AyQaFj
         2w1lGr/sJc4ZZB+u+gw4EvhKjv3y6T36Cra+ScwGgHDiuv94DjeDf449MqGN2wuBjIy4
         mCX9OX+nwLFFhtLkd2xMckgI8H4d5a0uZBO8wsCGCO4ZlXZ4tXYGoMOmQ4ShXTa8WnVa
         2LdhwUkHg4jvgmiJMI2OiuAByDcCZfLIkxx6VWSa/snnSYDuvLiKP6K19Dac3SveWXC7
         S+KhGm5Nqan1dc/0f7d/TXpPqMnWgvIF3+ylpX5bRa9X67e/kM0JXOrK4vr1cvW3CqvG
         CgbQ==
X-Gm-Message-State: AB4q+uFbuLYB51Zy0bMIeNeesRfGsIKkyJAwbzRChRIX2dmKTw2Myn34
	ZgZ/agXQXEqxXPWMn+KiOju6CKcjXPWzoqjNG7DHwPxtLXJXfQZVVpxU2E859UvXR1SwAQ==
X-Gm-Gg: AZFdTZfi5veD7n1I3Z8lx/lZUwYNd+88CG/GCoTgF5RxaEcfpAO6B0Nx0EdH0/DoviB
	s9dlDPzcPoMPSQIx9uhQM79a00ZfnfbLts6FJqui+TFtTzBjqiVppn8m6voCx5VEJMUyAKC7x1w
	aneTWLhIx81hZBr9Wz5UVv6uJGBea8LfoBaaxzcn05auR9PxvUydYtULvGHOC8Cj+Ghxi8B5syw
	Dqen5qdHlPI0cUlJEaiwlHwNhs0B6bZ68Y53+hsG1RmPiJz+lTJmIITxL960DSqgu93K8rvYcaj
	MZ3iMPLlqFD5D+oozXyD9W/jmfUjEj/oUsNj9v4VjfudeVuBCWd6kqdQ6OW5DSaxOJ2CkG9gclA
	EBSFhAvmiFDTAT7nAKFfoJcBWIBWi6txMQ32ePoMSxzJPYcC1zzygPorBTcEjwa4SN4Tcvq/2AT
	w8/s0noly7SnrPH3vwQ+jUJdKMBosIYT05hYA0Jz9gHebaTc0NhT9JJn0l5yLS2Lftv9IXFRYKM
	Pfjd+y/UzGQCjrl31kY7hWNPb8s/WTE874hYkCwL5B47PxWhrvWJVVlFS8g38kz3VQBqf7Kv4jQ
	vh/ZIHhVh5EVhoCbm7kN0f64pTq3g0gLTdlSYgLMZV0CFTboCkFcHvMGzMV6DlFrpu4nQuf6SmK
	i
X-Received: by 2002:a17:90b:2fcb:b0:3bb:a3ae:9d18 with SMTP id 98e67ed59e1d1-3bbbb7c6519mr23054090a91.51.1798705240195;
        Thu, 31 Dec 2026 00:20:40 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm21416182a91.2.2026.12.31.00.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:20:39 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Keke Li <keke.li@amlogic.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH] media: platform: c3-isp: Read the buffer under buff_lock
Date: Thu, 31 Dec 2026 16:20:36 +0800
Message-Id: <20261231082036.847130-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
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

c3_isp_cap_done() loads cap->buff before it takes buff_lock:

  CPU0 c3_isp_cap_done()           CPU1 c3_isp_cap_return_buffers()
  buff = cap->buff
                                   guard(spinlock_irqsave)(&cap->buff_lock)
                                   vb2_buffer_done(&cap->buff->vb.vb2_buf)
                                   cap->buff = NULL
  guard(spinlock_irqsave)(&cap->buff_lock)
  vb2_buffer_done(&buff->vb.vb2_buf)
    -> the buffer is completed twice

Load the pointer after the lock has been taken such that its
TOCTTOU is consistently protected by cap->buff_lock.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
@@ -298,10 +298,11 @@ static void c3_isp_cap_stop(struct c3_isp_capture *cap)
 
 static void c3_isp_cap_done(struct c3_isp_capture *cap)
 {
-	struct c3_isp_cap_buffer *buff = cap->buff;
+	struct c3_isp_cap_buffer *buff;
 
 	guard(spinlock_irqsave)(&cap->buff_lock);
 
+	buff = cap->buff;
 	if (buff) {
 		buff->vb.sequence = cap->isp->frm_sequence;
 		buff->vb.vb2_buf.timestamp = ktime_get();
--
2.46.0
