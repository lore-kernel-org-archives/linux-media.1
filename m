Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029094;
	b=HLrEUDe+4qidcxvMqJWrT9+sGb2lYqnUh3tzkco4vSCR3I6FR7XEZhYsoy3XA5iWRLLb
	 nsnG7bkaqVsvi6b1j/1mriMVQGQpjir9yJVVSQ56soNwBiSlEwJgiQoDA+hWOC7Jeyoap
	 jwLQcpZkH61m7CQSjRx6V0zysFgyHv220fuOQ9mUUq3G4Y01EKreYbXtyh3ONrYCW9bRM
	 kG8QkhsiU6KrN+67WkuZ5pFKI8P4yEYOc6U7sdCf5e3/yeRxGLMd7I1u2fpdPCcQV5qzr
	 UT0e7CKTBHMGwjdBziCKK4Q8DDA8AeksBGW7cgd/2ApKJUou0E7aGKgICktl3TLbVFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029094;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=sfhwoYdH8ffMmmXQn9lqlu4Y4hY4dBUAbTdHIZRBZl0=;
	b=S+jQqapwCiW/itt2GUyUC3pPno7x0u/kXBdPWGJYF18jxsdk/FIVOTjWUbxzTAzOh9UR
	 w6Mm8NpCJbxcFb2GhNDUwwfWpJpyRAZVEXEZufWo/74JbpcqUO9hvY4I4F4E8BJjLcREM
	 gCeHwVEjJDgqdUFaPaWMU+4d4otMZjTdkVh2HSQexUAiPfDNV+E+JYWapQ0xJBwxMzqAo
	 oFvr74kALVAak2bS7E7HiIodwWEPP3deBaHlZByp+nGwjg91SAZ4kLLy0KBqh5wfMRhLR
	 /bAQ1CjxZOcUeqCafudDSPmsFlLL7t+79V4p9zHuOUkSMdMYa990fmKHNQokltloLnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LnikDMoc;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A824D606A325
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 08:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A824D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LnikDMoc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=sf
	hwoYdH8ffMmmXQn9lqlu4Y4hY4dBUAbTdHIZRBZl0=; b=LnikDMocZ4RfKHxad5
	OREfrCDe1SyvMEeZej4cru+UlIhsqtkd5eqABMY1PWn6ItqOGOalHx+egDqvFttZ
	fbPbuesef6UaONam9Xd4HOWEhn1o/P9C8eFj2C4cqORqaHDjr6XSlf4SvztetKJg
	BmCrsjisVr+n9fRWW+V0RtY/0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDHV6iIOg1rbUoAJA--.5610S2;
	Mon, 30 Nov 2026 16:57:44 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: hugues.fruchet@foss.st.com,
	mchehab@kernel.org,
	peter.griffin@linaro.org
Cc: linux-media@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] media: st-delta: Unregister rpmsg driver on probe failure
Date: Mon, 30 Nov 2026 16:57:42 +0800
Message-Id: <20261130085742.2380728-1-haoxiang_li2024@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:QCgvCgDHV6iIOg1rbUoAJA--.5610S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFyUZFW8Jr1ftF48Ww47CFg_yoW8Gw4UpF
	WkZa4IkFWUGF4jgr1UJ3WUWF9xWw1rta4IkrWfu34aywn8JrWUJr1rta42qFWIyryrZ3Wa
	vw15Jry7CF4FvFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pixuctUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QnOPWsNOonXTwAA3a

delta_ipc_init() registers an rpmsg driver embedded in the
device's private data. If V4L2 registration or any subsequent
probe step fails, the rpmsg driver remains registered while
the device's private data is freed, potentially leading to
a use-after-free. Fix this by calling delta_ipc_exit() on
the corresponding error paths.

Fixes: 91c83f395fbe ("[media] st-delta: rpmsg ipc support")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/media/platform/st/sti/delta/delta-v4l2.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6fb3da..1500ea6e3a8a 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1868,7 +1868,7 @@ static int delta_probe(struct platform_device *pdev)
 	if (ret) {
 		dev_err(delta->dev, "%s failed to register V4L2 device\n",
 			DELTA_PREFIX);
-		goto err_pm_disable;
+		goto err_ipc;
 	}
 
 	delta->work_queue = create_workqueue(DELTA_NAME);
@@ -1893,6 +1893,8 @@ static int delta_probe(struct platform_device *pdev)
 	destroy_workqueue(delta->work_queue);
 err_v4l2:
 	v4l2_device_unregister(&delta->v4l2_dev);
+err_ipc:
+	delta_ipc_exit(delta);
 err_pm_disable:
 	pm_runtime_disable(dev);
 err:
-- 
2.25.1

