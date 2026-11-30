Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032262;
	b=0D79WKuo8A1FTkdRVUgjW1g/JEGmEtbNggHp0CWQsNDPnvLwAsvUPzdfVD3cQTo6PU3R
	 QXBhCb09FrrkqajSR9WyAv35Y0nrdL1K1MX20pDSqJxPu9BQjIVj6VN8rsIJrE2dAiZC1
	 EqjiqQ5DbGD//EPKmUE4f17JKm+OdcbH/Lp8lbPlqcDujXqs6BCm475OWgPGo3S87JDQ2
	 ek8/DpFzh1kfcrlE46oCUrNh0PAqOnRwR5vNCZqUmAIJLHrMZqxAnu4ANNx45LQGXpAbr
	 nIkMW/OKoH0NwMprXmlj+iJRFS/Wi5VPg2n7LNgyGVtDtqD6uH7ZVUeXKJT9GAkjBaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032262;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=McRAXB8BE13Dy7M3KFJMnjCE2cY8O9+8Py7QCFgulns=;
	b=L6T7degitMwgrtiglINAHmPu9HApBrXodAgcAoWQ6Hm+KioxqKkoBjMLSqoukWIcIlgy
	 AKh1fXtZeVAYWCCdrkuXE7HrjbIBQ5htx+qcUTuZqpBK4EG+zMg2s+o7epIc9kPdtuNE4
	 McRb/GZR7VohepbcSK0yEXHWO5Mvj13YL+cp77x1zAB7rUCrFNwokwdSN/t0G4rGCFojI
	 kbYhuSqM404iaxou4X2qTss9ClpZszXayLwyam9ov4sPXo4awxCjE7r+yQPGzqYGRJ6hK
	 tEyk8kfdNQFTcl8nZ09r8A3Zw2LGvHv0ix7ZExvoQOCuQERKO1WN/+Pu4UfUqCUoWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1YtIk9z;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414D3606A320
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 414D3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=H1YtIk9z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Mc
	RAXB8BE13Dy7M3KFJMnjCE2cY8O9+8Py7QCFgulns=; b=H1YtIk9zibJnz4nO3k
	GRXmYLiLGstehQJdt6rs8vYb/YXOzNDIbVTPS7sP7LvQll2LYKB/DkW43BJ3JMo/
	wpOjudYT+l8prM/qGDXics2QJyquZa5v6YOQ+oW2wHZvMRT4HAqeFf+G5kEK593J
	Uo2nQCl++J/ZIpnfV3Swk9vE0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgA35CzoRg1rp5iUJA--.43246S2;
	Mon, 30 Nov 2026 17:50:34 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: awalls@md.metrocast.net,
	mchehab@kernel.org,
	hverkuil@kernel.org
Cc: linux-media@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] media: ivtv: Stop IRQ worker on control handler initialization failure
Date: Mon, 30 Nov 2026 17:50:32 +0800
Message-Id: <20261130095032.2410214-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:PigvCgA35CzoRg1rp5iUJA--.43246S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7XrWfArWrurWxWrWftryUGFg_yoWkGwc_ur
	WvqF17ZFs8Cr15Aw1fAr1fZF97KayFqrWvvF1FqrZ5KFyfCryDurW5ZFnxGFyUWa1YyF9r
	G34DJF10k3yxCjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRKqXHDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7QrpWGsNRuqkuAAA3A

ivtv_init_struct1() starts an IRQ worker thread. If the subsequent
call to cx2341x_handler_init() fails, ivtv_probe() frees the device
without stopping the worker, resulting in a thread leak and a
potential use-after-free. Fix this by jumping to the existing
free_worker label on failure.

Fixes: f7b80e6919df ("V4L/DVB: ivtv: convert to the new control framework")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/media/pci/ivtv/ivtv-driver.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/pci/ivtv/ivtv-driver.c b/drivers/media/pci/ivtv/ivtv-driver.c
index b9ea56ec9593..2eee7a304710 100644
--- a/drivers/media/pci/ivtv/ivtv-driver.c
+++ b/drivers/media/pci/ivtv/ivtv-driver.c
@@ -976,7 +976,7 @@ static int ivtv_probe(struct pci_dev *pdev, const struct pci_device_id *pci_id)
 	}
 	retval = cx2341x_handler_init(&itv->cxhdl, 50);
 	if (retval)
-		goto err;
+		goto free_worker;
 	itv->v4l2_dev.ctrl_handler = &itv->cxhdl.hdl;
 	itv->cxhdl.ops = &ivtv_cxhdl_ops;
 	itv->cxhdl.priv = itv;
-- 
2.25.1

