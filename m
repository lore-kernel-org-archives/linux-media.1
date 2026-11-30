Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033535;
	b=D0gwGVpNub4Ihc84L8gSfaaiRBvWU1w5TauRTjKUZrKuhHCbEEz3hQY78l6SjGWtEkK8
	 IXMARcBV2fiqmyqPaMq57fg9If4e8XXQFnKY6GWDzs0EU5jkLpz8kjISLJAgo9g3uNXP5
	 Q0xxN/xmXUtgveOVK4VGD3zCA2bWLy3VemClFUlCtlHuY8GOZx5HGnEZPYDKrtYVFal7Y
	 EnfJHerODicFmu4vIn7YV+l1O07UYltWCQowW3WInAxGVtnJjjNA16NvM+PWIq/8cw7mf
	 2n12fr9kYTpnNTuIZiOQgnGqETZh5YnV13tS1xJe+8IteEGYTjq2lgxZX9cH5Y09tNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033535;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=YXi1MkCdCbfaRL2FxoxcTsm/WNMoEVwzt/eMYJ9UpEM=;
	b=OUA8pq8ZOefHLj5CP24uc247wrpyAc40LjPDGC2po0tLEj4ffTjFHvCI4AHiKuF38r0j
	 Qf0F2i2yT8Z46lXtNmNIc2cWLznZ0GuiR/v6lh81o8Ie2MZlMK8fBz48wpSaaCHkouhN7
	 MLCjij8k/hkVnhsDFDnN8UBzEx582Lxo6Nasm1QFFkzfF2E9zCy1p0/M5+Fp6sQk8HTCM
	 UyinsYUMbTEBuj4x1Yd/SadlsgjAvWxoOTg6cByQ/xLDK2dNNAlqC8mM9EBIw8RR5nM/7
	 MNfeoYywKQHdX/Po/RuhaG9Vq6f5TMLUrgLtRT2mENoB069vE+7fJc6Cu1J3QdiAqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ogiREVh2;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC30606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC30606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ogiREVh2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=YX
	i1MkCdCbfaRL2FxoxcTsm/WNMoEVwzt/eMYJ9UpEM=; b=ogiREVh2VceNwWgSh8
	dVZY2LyrIffIAC2NLyuedpKrrnURtdPAQwWem/sqWFSNkPKtzjOfIuy5ql9UOgiM
	0Gnl+ytspZc/PiCe43Hvyf+owmBPUq/i5KuRbvNC8gX/wXbRWyi9VMtpG2dgfHT/
	HC98GPTmZ8jQ1Pd2dZt67yUjI=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD332PmSw1rnz1ILA--.33815S2;
	Mon, 30 Nov 2026 18:11:52 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: sakari.ailus@linux.intel.com,
	mchehab@kernel.org,
	gshark.jeong@gmail.com
Cc: linux-media@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] media: lm3646: Fix memory leak on hardware initialization failure
Date: Mon, 30 Nov 2026 18:11:41 +0800
Message-Id: <20261130101141.2423561-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD332PmSw1rnz1ILA--.33815S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKr1Dtr1DZr47Ar43KFy5CFg_yoWktFc_W3
	97Zwn7Wr1qkF1rKw1Dtr1rZFW3JFWIvFWxuFZ3Kr98JFyUXF18Za9Fv3sxAr1DWFWjvrZ8
	Crn0gFy29w13GjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRK1vVDUUUUU==
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7ggrmWsNS+i28gAA3V

If lm3646_init_device() fails, lm3646_probe() returns without freeing
the control handler initialized by lm3646_subdev_init(), causing a
memory leak. Fix this by calling v4l2_ctrl_handler_free() on the error
path.

Although media_entity_pads_init() does not allocate resources in this
case, also call media_entity_cleanup() for consistency with documented
media entity cleanup requirements and lm3646_remove().

Fixes: dc76df5d48ba ("[media] lm3646: add new dual LED Flash driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/media/i2c/lm3646.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/lm3646.c b/drivers/media/i2c/lm3646.c
index f3257d7b8966..c8a06460aae4 100644
--- a/drivers/media/i2c/lm3646.c
+++ b/drivers/media/i2c/lm3646.c
@@ -367,8 +367,11 @@ static int lm3646_probe(struct i2c_client *client)
 		return rval;
 
 	rval = lm3646_init_device(flash);
-	if (rval < 0)
+	if (rval < 0) {
+		v4l2_ctrl_handler_free(&flash->ctrls_led);
+		media_entity_cleanup(&flash->subdev_led.entity);
 		return rval;
+	}
 
 	i2c_set_clientdata(client, flash);
 
-- 
2.25.1

