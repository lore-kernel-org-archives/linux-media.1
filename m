Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028218;
	b=MhI3KotnIRggBNt2ML6KXadi/be//A/a8evy3fG6S/hoUtvy6UGmU8CMZE9hwhFg4/A4
	 yey85E2RA4lowRb/ijAhgQPW8Sovv/sh9v00MDihQU7AukSX4xz+m2uc8c7wco6RHB/hL
	 gDZHc0Mx9wueXCXcBwE9HgEe7V3l0FsY8OKCXrImt38go95HMpyYHhT8ypY1GJy4QZpLD
	 sVeVhe17/BCHQiSMXSB+WSTxr7yiriNrU5FCAqZJ33SEi3chdUCyNjMqHQxV5vOBWGkRi
	 f3eToOvi07z/ClesWFK5XnDLw53fiJFmUpwZ1RF2nwh5Xgjn2b2ofGtD+9h0o4aYHcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028218;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=HnZKSZY5t3KRvMNXnX62muh+zyvq+sZzF18URpH56kg=;
	b=nrjy+AQsjtAb+cu/HTMxoKNxV5cjRhir/+mrizbhWn8zUVlualCzl5h2M3afLqEOb8zY
	 vzpRM+9Jx5yOA4vVRMOQpEY6byR0tmb23a6wC7cQ/A88f86acqtqYu0n5QNwz3zwR8b4q
	 GOOw34CBt627mypvD2KvAqS3LGcQggQ9PA5IfDXBygGQIhdwJYBtuATfUhVgvkuak41rT
	 3jBF2Hk2UOfiqYe7Gj8eh4CfVE4s2q7rgv+Ad7rb8arY3mwgNhvzEoOAheQH9oYvaXdxq
	 bGRp38jhopS1p4sFZMgsL339HqK3BrBThNiQxXAr7qzFrKj9C1HdPupRlsPTw2g9+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i5BtRCKA;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7869D606A6A8
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 08:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7869D606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=i5BtRCKA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Hn
	ZKSZY5t3KRvMNXnX62muh+zyvq+sZzF18URpH56kg=; b=i5BtRCKAzJ/4Do8utu
	N8x5woWfSX7tGNCQ/x6oOo2BsM4+owL3vmkin1wTiGvBYCVKUpk4LNvnEiIEjrh8
	9SIcycy8AVF9tNgG1T9p42tsV/kLDppQz3gUPBgDTZOx6uXg+rhcKa9+oDT48dAS
	0vPQbBKvSjqw3uzhC6bPhECag=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l8sUNw1rAjC6MA--.61302S2;
	Mon, 30 Nov 2026 16:43:02 +0800 (CST)
From: Haoxiang Li <haoxiang_li2024@163.com>
To: ming.qian@nxp.com,
	eagle.zhou@nxp.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	shijie.qin@nxp.com
Cc: linux-media@vger.kernel.org,
	Haoxiang Li <haoxiang_li2024@163.com>
Subject: [PATCH] media: amphion: Fix shared memory mapping leaks
Date: Mon, 30 Nov 2026 16:42:37 +0800
Message-Id: <20261130084237.2371200-1-haoxiang_li2024@163.com>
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
X-CM-TRANSID:_____wD3l8sUNw1rAjC6MA--.61302S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1xGr4xXw4kZr47Xw1fWFg_yoW8ZF18pr
	n7Xay5ArWUGr1aqr12vrn8uFyrAw1rtFWUWa47u3say3Z5AFyDJr109F10qrW5AF1ktF4S
	va1ftFZxCFW5ZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE8nYUUUUUU=
X-CM-SenderInfo: xkdr5xpdqjszblsqjki6rwjhhfrp/xtbC7hbwX2sNNxYj2gAA3p

vpu_core_parse_dt() maps the firmware and RPC memory using
memremap() without checking the return values. In addition,
these mappings are not released if the memory region check
or subsequent probe operations fail.

Use devm_memremap() to manage both mappings automatically
and check the return values. Remove the manual unmapping
from vpu_core_remove() to avoid double unmapping.

Fixes: 9f599f351e86 ("media: amphion: add vpu core driver")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
---
 drivers/media/platform/amphion/vpu_core.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/amphion/vpu_core.c b/drivers/media/platform/amphion/vpu_core.c
index fc66569426d1..b54fd76e03b4 100644
--- a/drivers/media/platform/amphion/vpu_core.c
+++ b/drivers/media/platform/amphion/vpu_core.c
@@ -567,8 +567,16 @@ static int vpu_core_parse_dt(struct vpu_core *core, struct device_node *np)
 		return -EINVAL;
 	}
 
-	core->fw.virt = memremap(core->fw.phys, core->fw.length, MEMREMAP_WC);
-	core->rpc.virt = memremap(core->rpc.phys, core->rpc.length, MEMREMAP_WC);
+	core->fw.virt = devm_memremap(core->dev, core->fw.phys,
+				      core->fw.length, MEMREMAP_WC);
+	if (IS_ERR(core->fw.virt))
+		return PTR_ERR(core->fw.virt);
+
+	core->rpc.virt = devm_memremap(core->dev, core->rpc.phys,
+				       core->rpc.length, MEMREMAP_WC);
+	if (IS_ERR(core->rpc.virt))
+		return PTR_ERR(core->rpc.virt);
+
 	memset(core->rpc.virt, 0, core->rpc.length);
 
 	ret = vpu_iface_check_memory_region(core, core->rpc.phys, core->rpc.length);
@@ -706,8 +714,6 @@ static void vpu_core_remove(struct platform_device *pdev)
 	pm_runtime_disable(dev);
 
 	vpu_core_unregister(core->parent, core);
-	memunmap(core->fw.virt);
-	memunmap(core->rpc.virt);
 	mutex_destroy(&core->lock);
 	mutex_destroy(&core->cmd_lock);
 }
-- 
2.25.1

