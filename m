Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608181;
	b=lf72eWC8T5Y/NmPhawAEnPvjbSFxtTmEbLF0RCn6sjqvzGFkoQUHsVic3m5yKDpOqMuV
	 xvXHSuvKTwsCUBNpqIwhkl+/+Am4BctaJkmpbX4NJ/J+cLZTBioQkRxMewyLSGcBvC2Jk
	 sctpoflLbUc1ubOvXshQBBTiXG7qZXKUr5DzyqHFyCmR5FDJvFtYejRuMHSL9l8qiDOjN
	 OJivD+0MaQqFYUgXTFYqsA0vrt5mL8MnNlsRiv6LqPG5eOVu+1Uf84lmiwbqMwVecKJ89
	 xYlXwuSh4u0ZkBO7DjwDewiZqIulTUSjPPrqygurES087SodI0fg8IUTp89YcGLBtcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
	b=EwiuQytvJvpeNgYdk5wX/2KyOYj35akZZSSiQJyZd1sDBp0pncNItyEhE1OfFquEBhYI
	 XbL8+SddYfnplN3VJ2sL+bX1jwQIrEvzFqXtyksvTvv6Aib5INQZib5OZQwg7AvXn30+K
	 n/8gljJfbm+64VAePwnzMYC5OpMd9A/ZAFriLeAgvUQTd32B6SVI2QnZ4mdeHQkLPzF5A
	 NQR4XS2D4gJvnN6QLuc0T6ZczsIjE1ZGgohhWO2i5l4qH+0RBx6/6r9cTS/ezbgggXVnV
	 3W/GOLdGcLCDt6SiLuY1PT6xjjuJ+iDbotrcWfKLBh/dhwVmQivg2DwieykQj3HYL/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuIslVGh;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E049606A68D
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 05:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E049606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IuIslVGh
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866a9a463b2so3487343a34.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 21:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608180; x=1799212980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
        b=IuIslVGhdNZLwSl55HVDzN7A4IY8pTorlG/d7p9ry6zm5OZcAnATpGKh8iEMNsODPg
         WV0y1Lmk4HMFwjPVSDI505RALBVWGxJRNpNNMN/O/BJkH1WYG3cZ2mE9QBOgvawCtq/P
         //TsjfWO2BS5U3kM6T7PgR/HFuuQwEUCHOL9r1Vkj3GPBy3uMPx2/gohYeNSPBO3EV6D
         QFjl/XwIIkjuf66vD6CQ1S+SJQEtDxvRQsC0LVa50lYcFcRsS00clAGul29pAUgYbb+h
         5oIYZ9Xd7fpzwRnW1cOBgTld3rUZXuuKdmaLja9/eiJBKDHARpylWO5Xwp3MuITfje1z
         cIgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608180; x=1799212980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=L0N/vyLJlP2fvfBhZjyCC04RxgJR1qHfmzvmY/1shwQ=;
        b=eJp5tXb49+id6G53Q7APBi8nll9agwUWzILPt9hf0a77pigLXbet5aPry6uLxjKUtQ
         +qVIRweCFjHYb2JASLIXDiAM8w/EUQ+9WLK0apoc9tbofGH/JeT3JR9Korxhk54syFNX
         KLs4OwzQ8wisuPWoIccWe2m/3tnXNrf1AfzWhm/dRCiV4yjrppmTxK2v1gLHpv4Gijtm
         qCw4ndpZ2caLZHXHksJrk1PqrOSBjj3DZa12zuSrbw+UbCte1pRItM81bQhXO+8n3AGD
         1HsgXG2iM9bojzSPujpXIVTZLp1c9L7bVbLxD2iani4tMFqvMMSdjjQhmtbxzNo34QpS
         15oQ==
X-Forwarded-Encrypted: i=1; AL+hErGAa3H44Btqzmvo4Tkc0BxtmnAQqhz+mFLvdlr1eC3FggPRycijS/T+irmUmCLlDo4WsgsFVghv1DYpIA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHhaU5W1vJFqA11+BFXhPC487Tu4ljeXXHLqAGo0aCL4Y4if4BO
	UkAc7qw87ZsqOypvSvtxMIcQtG/VzlJkq/CfNUokj7HQRUE/g3Em97Pz
X-Gm-Gg: AZFdTZfEbTBO6KYSL8KyssCqeLF3NYVwXCc0PI0Qa+HrgUpO6Ok6scNnUEKzsY8UJrD
	Nz2JPCF558+VqoI5ahAugNq+iRfxDW5Ea4U5M+MYQnIWrKl5WBSFm/5bc/RymIx60AScqkmuatD
	nHU1ezF7OVU2Wfpsf2RCYSycajlO53hMes2DC2A9bWWLM016FKntqSo+dn3bC4dwJlMi7J690WS
	2KreVqGTE8esMMRGJPTXqK9mww+Riwzgsltf97PPQDjN1XerqEbt0hqpltHhMAKQmW/ozwfly3U
	o3yOlV3uD93CY5xHXuZWPZ3I2oYq9oDWZTiBoIjX2k+SxL1X+XeJ1UYkHDP6QRmR3B44Zp+63zj
	x7rUT/RN6/RIdJpIVc7rvMC8sDTIlfv5QkxBVjhZKWnHqXxTWIYxO8Vkw3YpBaQk8LAuiOkFFj/
	xbR5xV6unatm2yQO7vZri7Aphgg8SJ8NR+0dbQ/t6Zl3pO5PIpXuT30FwTcADW0fIY8NBWdXaX/
	mDLlCeOA/e6yChJgRphSmAgLzPvXKL79MXrGfWvfRW4M1ZqlsDu42z8tkBgYCKzHFz3jHykVBdF
	KKShAXq6MhtysMD8peHb5r2sq5kvjy0JvzYYJ1fjz3SBvbWcW8zkm1WMDJLEEyMmrj9FFp4rjI5
	2OjMz0fT5RUuav3h2LvydZYzZkvfC57YpPtVZo/WiIBsvh9kv/zRc9XuuTeoKp9ZZLHEBcsR4rT
	xYARRCZLCQW+T4hw==
X-Received: by 2002:a05:6830:2302:b0:81e:a323:f3bc with SMTP id 46e09a7af769-86684008460mr22631271a34.13.1798608180394;
        Tue, 29 Dec 2026 21:23:00 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:22:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/4] media: i2c: ov64a40: Disable runtime PM on probe errors
Date: Wed, 30 Dec 2026 05:22:44 +0000
Message-ID: <20261230052254.667640-7-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052254.667640-6-oss.patchbox@gmail.com>
References: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

When a step after pm_runtime_enable() fails, ov64a40_probe() returns with
runtime PM enabled and a usage reference held. The next probe then prints
"Unbalanced pm_runtime_enable!" and the sensor never suspends again.

Undo both before powering off the sensor.

Fixes: 03d93f8ed7e3 ("media: i2c: Add driver for OmniVision OV64A40")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Tested as described in the cover letter.

 drivers/media/i2c/ov64a40.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov64a40.c b/drivers/media/i2c/ov64a40.c
index 6fa7070a969d..88b27c1a8dc0 100644
--- a/drivers/media/i2c/ov64a40.c
+++ b/drivers/media/i2c/ov64a40.c
@@ -3591,7 +3591,7 @@ static int ov64a40_probe(struct i2c_client *client)
 
 	ret = ov64a40_init_controls(ov64a40);
 	if (ret)
-		goto error_poweroff;
+		goto error_pm_disable;
 
 	/* Initialize subdev */
 	ov64a40->sd.internal_ops = &ov64a40_internal_ops;
@@ -3629,6 +3629,9 @@ error_media_entity:
 	media_entity_cleanup(&ov64a40->sd.entity);
 error_handler_free:
 	v4l2_ctrl_handler_free(ov64a40->sd.ctrl_handler);
+error_pm_disable:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_put_noidle(&client->dev);
 error_poweroff:
 	ov64a40_power_off(&client->dev);
 	pm_runtime_set_suspended(&client->dev);
-- 
2.56.1

