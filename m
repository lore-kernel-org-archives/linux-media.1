Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916154;
	b=E5eEHRGH9IYcfjQUp45RuLTI8MN5PtK3Jw2taglFmJksMxK6ePx1xqkbMN91gGIpcXDC
	 FJZREEB5faiciuFcAW+5FCJk0O8+ypz3Q/MsCU0S/OSGYZfGkrbcdF1qrK9CjEoeJhLRv
	 rDBofbYBBIRc2QlYnuOMK/63lP+8BQAu6Io37MuMBEgMcVeZyK8C1C4n5+FrzX0TETehN
	 1NcXy2t5fbY/qFhrw7ofab0Fi4736JYI6EzrCTG4t54yUeIHYt7IsZ/JblT3cxDYg1TIv
	 MRufCar9BWor12mvmJf7HI9v//E5ySxyrTNGTUHfP8GHQ8QsnOPg3m9pKs3IB9dA1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916154;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=oW+T4KvN8ULlNHgr6eB1DWdqKMMlKYEV/xUJGddjjzA=;
	b=NjJLQRloN892L0mnGISw4msEXwzJGCe/3qCA6NS8Iml8H+FZG1BNrGO5mh9owxFMAkai
	 XBbkuAWOHOGEAeoPXQz8DABysO+Bi6IbzUAGfGWrSDTkZBS7TKoVxC9jMmHWGJ2VLv951
	 Fjscn9HZ2ycbu/d+TKcQdy4HXa780fW2WpM66awDg8WPUtFlHLZDOwpnDpQoSHHTVGShn
	 5v3TjBE4RGOnZAfJIgonO4sNo2mJRzfN/Z8A9NH9GtnCtpqQE5G073UEm4rPxtPPo9MYl
	 qEuxsem/D7dk+5MqiXBeiqhgDi/smBo+Odgez1NZHMXJpbUaPjA3OEOf+gsaog3gnkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QHpmto3x;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E11E606A325;
	Thu, 10 Dec 2026 15:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E11E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=QHpmto3x
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079c3604;
	Thu, 10 Dec 2026 23:22:28 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: budget: Fix potential UAF after demux init failure
Date: Thu, 10 Dec 2026 23:22:09 +0800
Message-ID: <20261210152209.443017-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2608c78fc03a2kunm82c0587688fb5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSRpPVkJJGhodGE4aS01LHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=QHpmto3xYro7HiBEd6lOgMMjt860nzh/dmnMhy7G1aWHpb5rouar6WC277fYsyqf2rJHuGAM5vDw793ZDZFItjSiRHL0bo3nx7yZ1RK496psJVwm1bv5xuQZ9Vyyo8wTq1XoEvRb9990jAtejDjVQKMeqYFwsBlCnc3fAIicjSw=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=oW+T4KvN8ULlNHgr6eB1DWdqKMMlKYEV/xUJGddjjzA=;
	h=date:mime-version:subject:message-id:from;

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

budget_register() ignores dvb_dmxdev_init() failures. A failed DVR
registration has already unregistered the DEMUX device, so later detach
can access the freed device through dvb_dmxdev_release().

Propagate demux initialization errors and unwind only completed stages.

This issue was found by our static analysis tool under development.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/pci/ttpci/budget-core.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/media/pci/ttpci/budget-core.c b/drivers/media/pci/ttpci/budget-core.c
index 29531d9c9db0..98e61a7f658e 100644
--- a/drivers/media/pci/ttpci/budget-core.c
+++ b/drivers/media/pci/ttpci/budget-core.c
@@ -360,13 +360,17 @@ static int budget_register(struct budget *budget)
 	dvbdemux->dmx.capabilities = (DMX_TS_FILTERING | DMX_SECTION_FILTERING |
 				      DMX_MEMORY_BASED_FILTERING);
 
-	dvb_dmx_init(&budget->demux);
+	ret = dvb_dmx_init(&budget->demux);
+	if (ret)
+		return ret;
 
 	budget->dmxdev.filternum = 256;
 	budget->dmxdev.demux = &dvbdemux->dmx;
 	budget->dmxdev.capabilities = 0;
 
-	dvb_dmxdev_init(&budget->dmxdev, &budget->dvb_adapter);
+	ret = dvb_dmxdev_init(&budget->dmxdev, &budget->dvb_adapter);
+	if (ret)
+		goto err_release_demux;
 
 	budget->hw_frontend.source = DMX_FRONTEND_0;
 
@@ -390,6 +394,7 @@ static int budget_register(struct budget *budget)
 
 err_release_dmx:
 	dvb_dmxdev_release(&budget->dmxdev);
+err_release_demux:
 	dvb_dmx_release(&budget->demux);
 	return ret;
 }

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
