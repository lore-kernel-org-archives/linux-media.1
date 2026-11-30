Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796043629;
	b=St0NU/NcUXVcsJQf+i+gY6NBTMOJSfDOyvc7YWWF4/Dz3ciROymqqaWUjtTn5RqDHNj3
	 dvUxt5NDQNUzwl/3wvn2uCvYlN0WwvcGbvOIWNXHM5Hw2ra+U32eY+xpkDGWSY5wvr1Lp
	 qXI9Rcvj7Za31PLVdhR0HlP4BG57K6/d3jNGMin4WedhFxO2EIyp9CbSoAwFkMO2IBtHA
	 5JGS2VNDCH7RxjkhOWhhjsEUl7kszevyZ8bTshsk4tuLr8KSvm6lhDgxBt0EQA2YlGHPn
	 XxLGU68u2llhTBetohEC0ps2ykBTHZUrxr9epJKbmZ391zIq/yM+PwUYZTflrOMWhag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043629;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=tmGD0aElLZzNHjKSVXl0ma05sZOd8Sd5osAXqUDpu74=;
	b=v0MmdbIf5Y6CWGDAwnrA87c5rwSxaW+AEelsSHtLFSrcOJ/7M++JUzbF2IpNyVDi7rA9
	 asWWq0Yt7wzGqZALMjvtjd2IcZEvJiaYr1iwa7bp6zv5yZYPt8f2yhd57ew8IfJGsl8eX
	 YDHqhewXK07H8oVTFs1cFD4Bvy+JusHMnQe1iV9MRaWrDwm3hRVA2DY5EU0nWoSL01AjA
	 nAZalvKqzd/YLFbhpETdbmQ5KHZMIxbV7k2xmQWT2T8iaS/Ko1ZXuIFqH0mRkjW9FPw/g
	 J+s1t71GuFXCqPBBAszoEvQCI4wRW5rlGwT8MHNDeX/qPhbzbAbbWTQMcghRZPlZMiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZhXq7R7x;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FBA606A32E;
	Mon, 30 Nov 2026 13:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FBA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZhXq7R7x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=tm
	GD0aElLZzNHjKSVXl0ma05sZOd8Sd5osAXqUDpu74=; b=ZhXq7R7xdiFUEvP59Q
	5Gy5+90EFk8AjWzaLnXCnvRpJJEYU19a74hiy5hFb4wET3XGAAyqLIz8fGTO7F5O
	M6bjcdXFL0THah+yCBTiiezPMBAv9fCDnRsUdvHoomd6pYrXWIMPRreijv7EWdkw
	vqC1yv9WbjGy5n2S26+eVvpVk=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDnz79Ocw1rXqGLKw--.34858S2;
	Mon, 30 Nov 2026 20:59:59 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: mchehab@kernel.org
Cc: matt.ranostay@konsulko.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] media: video-i2c: select REGMAP_I2C
Date: Mon, 30 Nov 2026 20:59:57 +0800
Message-ID: <20261130125957.77808-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:_____wDnz79Ocw1rXqGLKw--.34858S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xr1kZF4fGF47AFy5CFW7Jwb_yoWkWrXEgF
	sYvryxXa1qgr9xCFnFqF4xZryrtan5ur1xJFZ5tw4fA347ZF1Sqrs09F9ruw1UJa18XF15
	Xwn5ZFW2kwnrWjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRE-BMDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7Q8O1msNc08v-AAA3z

video-i2c.c initializes an I2C regmap using regmap_init_i2c(), but
VIDEO_I2C does not select REGMAP_I2C. The driver can therefore be
enabled without the required register-transport implementation and
fail to build.

Select REGMAP_I2C so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: ae9e196dad3b ("media: video-i2c: use i2c regmap")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/media/i2c/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 11c3025..3e95b3d 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -1759,6 +1759,7 @@ config VIDEO_I2C
 	depends on VIDEO_DEV && I2C
 	select VIDEOBUF2_VMALLOC
 	imply HWMON
+	select REGMAP_I2C
 	help
 	  Enable the I2C transport video support which supports the
 	  following:

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

