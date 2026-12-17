Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.222
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497112;
	b=P57VcL1UueJG7ijcRz/P9FfClygq7M0BoImuU/+VHznkoR1V2s75lre8PAgCxfcMzGFe
	 ZAXT9G2sPvsd1OF+iSs2JIfmw4AluN5enl+mI7AW9p9lVj7M/1RoJNbc69R3DyUscMefh
	 7s7DvSzAh3dTUTnjFa2YUaZx7SFFlWzBPL9zkKMJLBDRdsrI+E1QAeAZtEqGI2UrBtC2p
	 pmeqQR5gcnDnQfCpGinEuj3+c859QuX3aBopI7uj2JeSh5nn8LkDqHDUeSZfE7X/3ALb0
	 veo9OXFnBDw1DPefj/DgEUk0+bH++ehGjXj/1zbkjGS9gPYw6ZFOdeGyh8QCHPMwG5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497112;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CNn7iZBpiX5FzMsYA3asp8xQb8t9YNWDhnNfy4Q1IEE=;
	b=QoqIGKpOZH4+W73Fgb8oc/X6rGavO3z0ThyPjmDTxzpnBjAOMHZU/N6YilN7+/UY7V9V
	 LGsF6hG7vKWCBOpwTmlDphLhYvm05dO41DPC+fajmO+Cb1GC+vFy8vvSdcZKpH9jCpWqT
	 KbW0ZY3Giqg+c2lznwfjraRYRGQldUL4KbtlH6fGZjuZZHBiACw80W+/3Ed48JVvPddzD
	 9jnqs2s0OfPY0L3TdjydyOoTJKZTc8z5dOyHfrSkSFxZHX5Teh/xlmqmQbEnmuqGYgUed
	 0ChUs7jtVbqPna/ay2rcLQmDfH19QmyQHm2teQ4PDlxXySuzC4q259xrRiJQ+1pFR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LUMsP0JY;
	arc=none smtp.remote-ip=113.46.200.222
Received: from canpmsgout07.his.huawei.com (canpmsgout07.his.huawei.com [113.46.200.222])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE04606A33F
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 08:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CE04606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=LUMsP0JY
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=CNn7iZBpiX5FzMsYA3asp8xQb8t9YNWDhnNfy4Q1IEE=;
	b=LUMsP0JYQMmObUT5lOsZn+pvFKd8PdKAW99dbZgre9xH0Vd11DWHc9peve2RGpcFqt6+HBcat
	NXupAQiN+QVOXtHGYDoN58K8cbsVYH20HiBh9+uxix+WNDCddoX8KmyLqhjAne/dVcL4sOEskh2
	S8hNEbGOacScCsP4MK9RstQ=
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout07.his.huawei.com (SkyGuard) with ESMTPS id 4jqkp634njzLlVd;
	Thu, 17 Dec 2026 16:43:26 +0800 (CST)
Received: from whupemp100012.china.huawei.com (unknown [7.152.185.135])
	by mail.maildlp.com (Postfix) with ESMTPS id DAC5340572;
	Thu, 17 Dec 2026 16:45:05 +0800 (CST)
Received: from huawei.com (10.67.174.121) by whupemp100012.china.huawei.com
 (7.152.185.135) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 17 Dec
 2026 16:45:04 +0800
From: Yao Yiqi <yaoyiqi3@huawei.com>
To: <sean@mess.org>, <mchehab@kernel.org>, <hverkuil+cisco@kernel.org>
CC: <linux-media@vger.kernel.org>, <tanghui20@huawei.com>,
	<yusongping@huawei.com>
Subject: [PATCH] media: rc: Don't free rc_map for IR raw TX devices
Date: Thu, 17 Dec 2026 08:25:11 +0000
Message-ID: <20261217082511.1625284-1-yaoyiqi3@huawei.com>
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100002.china.huawei.com (7.221.188.206) To
 whupemp100012.china.huawei.com (7.152.185.135)

ir_free_table() takes rc_map->lock, but rc_map->lock is only
initialized in rc_allocate_device() for non-TX devices. Commit
ab9567336171 ("media: rc: Add missing locking for keymap") added
the spinlock to ir_free_table() and skipped the call for TX devices
in rc_register_device(), but rc_unregister_device() still calls
rc_free_rx_device() which unconditionally calls ir_free_table().
This results in taking an uninitialized spinlock when an IR raw TX
device is removed.

Skip ir_free_table() for TX devices in rc_free_rx_device() as well,
matching the check in rc_register_device() and the original intent
that TX devices don't use rc_map.

Fixes: ab9567336171e4 ("media: rc: Add missing locking for keymap")
Signed-off-by: Yao Yiqi <yaoyiqi3@huawei.com>
---
 drivers/media/rc/rc-main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/media/rc/rc-main.c b/drivers/media/rc/rc-main.c
index 4bf645ac8d7b..268a39d5b4b7 100644
--- a/drivers/media/rc/rc-main.c
+++ b/drivers/media/rc/rc-main.c
@@ -1933,7 +1933,8 @@ static void rc_free_rx_device(struct rc_dev *dev)
 	if (dev->input_dev)
 		input_unregister_device(dev->input_dev);
 
-	ir_free_table(&dev->rc_map);
+	if (dev->driver_type != RC_DRIVER_IR_RAW_TX)
+		ir_free_table(&dev->rc_map);
 }
 
 int rc_register_device(struct rc_dev *dev)
-- 
2.34.1

