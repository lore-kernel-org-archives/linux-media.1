Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633788;
	b=qvOG6cZBMlFvMoNd2lyOT8zJwW25QjNoh+5b/ujya7Jn6Q1GcTb61gUvOg8nPNPeKIsI
	 O8t+61HfDoHwQ+LKEzVmvMaoRqkaUUYoNCYl31Q7bUcFoWsQVgIfBP/JKjxiEBjq0295p
	 yxs/XddPr7NUECkEWXhn2NjoR3keo0nTzxUD+8FDFbqwlQS4xmJNum11xmNL7Cu3+H8sn
	 LwEGtWvU9j+tZ/TWCXs03in+zIWWRWDjeuHoffUBYpt2F+BFw7AXUfjhUaXwec2fHr5f1
	 PrZOSu8Dt/Q0Ur3YnJDmfI7xV0Ysb2VBalULEbQAnOlG1NvRyG5w2FreXCXgfvfqbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633788;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RniTtbNNBYwAaMok8rolI/67xDIQuQxlEhxfbtYg1nU=;
	b=NdoOmkflx2RRjVfzi+Cof89fxNKk7/RfxxJ7/3nc6JhQhFBntPu453pZGaNDEnRTq7jP
	 iv+0ihZxSNgraLbYy0ljvZQolgIBpQXHoPD4luomubN6CTiu8QBwYQwpt+7PxhEyvAJJV
	 3/Co1oZjPJqAycBJt4V808sJkrYj1Qkr/MPt35Bewe8sAZfqpaR0Zk/qluSBbVZxGCyj4
	 wcsY7HFpLtHFopjs0wHxP3qNbhJqZ1rWEoMkMzp6GKLRWUQziZFzxpC4PbaH2SNI5m9EI
	 kHn/L3136AiI4MGv2QPD4mU1n3b7oY6CWNjlBCiVuXi+YPIunznUGO7LbXnUnBzdJbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=slq9DK0s;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCC26606A31F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCC26606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=slq9DK0s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796633776; bh=RniTtbNNBYwAaMok8rolI/67xDIQuQxlEhxfbtYg1nU=;
	h=From:To:Cc:Subject:Date;
	b=slq9DK0sZZCyYCGUP1Yre7rzIsBRznpQbS04vCw7rzT/RCquiGPQZNMSLX4PIJV4d
	 75V7cl0zxAORRxfJyJsf80dt4fTZIO+4QxtTZ5gLYPwuF6bExvDYyfzbdwMnE88s94
	 p+Aj09VLNiMp9+wb/LGQK/tMaKvIzWVeCs0N3ook=
Received: from localhost.localdomain ([106.11.30.38])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id D39A7C73; Mon, 07 Dec 2026 16:52:57 +0800
X-QQ-mid: xmsmtpt1796633577t2dz8aluz
Message-ID: <tencent_655884D7E0693CC56A31C4BEB2C01CAE5B05@qq.com>
X-QQ-XMAILINFO: OFpInORavztREBpvsUx41cS7eQE6x4zoz6QeGbP9vZnwXFOpbUDgPqU0JPpMNw
	 chYBe7izaq2d/fxBtby7wXdhODQrEc0G4uu3QEGCkc16T2fasnUYPOK1REjIGbBktrhcES9vaWR/
	 pnIrSY/YrjwMMThR77HAODRZD16P+7zBNffYP6SB87b4CQKkXN0DpLfIcFVJCk6iaP2aTSq0yOjT
	 aLRp4cd8GujOlKFUy2jTPB1FviVA+1UDWikS2JMo+kWpjJS7GyehdCQDgpnIQeT8GqqyVXf+55kR
	 kvlL16/V3TwUcJsLbK4YEKXCsuFBOeEpiNkHHmCIbK7hNX7tYGnSYLuYL89PH35AqU6BTFagrnLX
	 2kEun5RulSr/C8wSooswJH3cauWMqnBrsY+UCC31g9JmiFbRuYrC9IWtzVLHb4A0uzy3ntGxx3VP
	 CaH9E/ZEfnY7wEX4wWUO3g/TSMHbSm7DX6AfwSy6iJUGTGy2uzLvDUG4q9jvR4VtZcDhfCQtG1Vi
	 RUzm29hdVsnvQWQA7X/7H8Z0JGRlOEwaD0wi+eeRffPl+QRExMBnulGffl+chjg7ULBg0HJPdCft
	 fFUaWWHI32cIXYiRqoeADdx7caTLeA5cVzHxopl3NpbkYTVHWd//Nd/xYCIb4o//vkzGcGchSOd+
	 f4IWsw3Ss9Qvj9k9Qh9ArqwtUtnXmCrZvvYVOwXQzNDgzaUapdoms9TSY0VG9Hz9CzlKgJCUhu4v
	 FqqlVyGEyoCiRjkmd0l2dFHIxr2iwCXZr2Nyhsop6/Ob+H4qWoZC7QS8a9HocOdV2KLSdY4PHlSd
	 FT9nbIiXxSXfcp+JeVjncwSRyswmMWw3aGngW7LBPA2c/S08CfcGw6kCy0V75tR551NQmb78+DEp
	 3nMjYhxuu745Wb9R0bZjBMH3eqdJ12tQZKYmEJfiHW1Jkgy75hokfsub6RkDeMgsrVJluEdos0Aq
	 xevdNrkMG2o0sI15mT/DSbrs+gZBQaxejLPvxiJXqEnnG+7uua9fXfqThQoUlo6v+Hg22cj8+MYm
	 z9Gp1C2OZVJ4oXwIng
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: neoLsH <906344049@qq.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH] media: i2c: tvp514x: guard media_entity_cleanup() with CONFIG_MEDIA_CONTROLLER
Date: Mon,  7 Dec 2026 16:51:04 +0800
X-OQ-MSGID: <20261207085105.7416-1-906344049@qq.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

struct v4l2_subdev only contains the entity member when
CONFIG_MEDIA_CONTROLLER is enabled, but tvp514x calls
media_entity_cleanup(&decoder->sd.entity) unconditionally in the probe
error path and in tvp514x_remove(). The driver's Kconfig entry does not
select MEDIA_CONTROLLER, so building with CONFIG_MEDIA_CONTROLLER=n
fails:

  drivers/media/i2c/tvp514x.c:1065:50: error: 'struct v4l2_subdev' has no member named 'entity'
  drivers/media/i2c/tvp514x.c:1076:42: error: 'struct v4l2_subdev' has no member named 'entity'

Wrap the two calls in #if defined(CONFIG_MEDIA_CONTROLLER) blocks, as is
already done for the initialization side and as other drivers such as
tvp7002 do.

Signed-off-by: neoLsH <906344049@qq.com>
---
Qoder assisted with finding the build failure, drafting the fix and
commit message, and running build checks. With CONFIG_MEDIA_CONTROLLER
disabled, the unpatched driver failed to compile and the patched kernel
completed a full arm64 build. The patched driver also compiled with
CONFIG_MEDIA_CONTROLLER enabled.

 drivers/media/i2c/tvp514x.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/media/i2c/tvp514x.c b/drivers/media/i2c/tvp514x.c
index 4ac3c6e4b..acaaea18f 100644
--- a/drivers/media/i2c/tvp514x.c
+++ b/drivers/media/i2c/tvp514x.c
@@ -1062,7 +1062,9 @@ static int tvp514x_probe(struct i2c_client *client)
 done:
 	if (ret < 0) {
 		v4l2_ctrl_handler_free(&decoder->hdl);
+#if defined(CONFIG_MEDIA_CONTROLLER)
 		media_entity_cleanup(&decoder->sd.entity);
+#endif
 	}
 	return ret;
 }
@@ -1073,7 +1075,9 @@ static void tvp514x_remove(struct i2c_client *client)
 	struct tvp514x_decoder *decoder = to_decoder(sd);
 
 	v4l2_async_unregister_subdev(&decoder->sd);
+#if defined(CONFIG_MEDIA_CONTROLLER)
 	media_entity_cleanup(&decoder->sd.entity);
+#endif
 	v4l2_ctrl_handler_free(&decoder->hdl);
 }
 /* TVP5146 Init/Power on Sequence */
-- 
2.39.5 (Apple Git-154)

