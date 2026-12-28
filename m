Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491424;
	b=0ExiNHcd9P5ny4QwJIkC+FPH6WsFkocE0UFesXugcHHpCY1BzoPICikMdCDX2uLL3eOb
	 ytLgUsiJWjxUO25J+7tIo6Sy1Gm0Hf3V/6/VkMY/cG9smiFMW9/DCIbmioaCgC2nzr53T
	 3691YzsrqZnhXPamv9YfQJvAm4CGgThxWPdjg+oIFpu2lIWVpf3ECF/frY8+YoD0b2Q35
	 szXOGj07ctjtUwveZcYKvJYJDM2bYluteWYDtCTa3dMW2Qa96YCtlhyy6aoppt3XP/SBW
	 HSBDhD9SmgBRni+pyqTnIWb1qOcNuxeCY3+kU6ibD9vHAwhcGdTZ+HiniSpCbXh+YwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491424;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 DKIM-Signature;
	bh=BBHBz9i1X/snyRAeUsLoPa5xawvUh/UZRnUondkVDvs=;
	b=FjZelDrarYT+DwyCvWTjepPiqo2bv7/hAhqFgqa49Fw/4Oo6nAsX843iFd4NsqPSNXzu
	 XTi/ztAkWwHep5ZY+M/3qWMyYa4+cx9hQ0ky8lnBzIz/zDhNS9mtq1wJRc0EnByo/YsY0
	 lb5lK0GSOlvkCx4PhQ4l/+XVuEDF2g8d9jHo+xVsutY1m9APsBo1QhAup4HCG0XjYySsC
	 D4WLaSuU/+rkQIBfqeWg1ecMc+/NhzTTeGqgmKxJZ5hd0CJgCDJyaVnz/3csq6gTC6lmA
	 ZrJuYugEVujNhShKk6w2sQZAeUzAoN1UQwfWFxiZJdLlboYl8jEvaVDP9BlDHxq4g/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=F8FW479S;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D567606A31F;
	Mon, 28 Dec 2026 20:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D567606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=F8FW479S
Received: from abreu (ip-095-090-242-213.vkd79.pools.vodafone-ip.de [95.90.242.213])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id ED75F4C2F3FFB0;
	Mon, 28 Dec 2026 21:56:09 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] media: mediatek: vcodec: Print error code if encoder debugfs setup fails
Date: Mon, 28 Dec 2026 21:55:28 +0100
Message-ID: <20261228205527.445612-4-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261228205527.445612-2-pmenzel@molgen.mpg.de>
References: <20261228205527.445612-2-pmenzel@molgen.mpg.de>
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798491370; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=BBHBz9i1X/snyRAeUsLoPa5xawvUh/UZRnUondkVDvs=; 
	b=F8FW479S/grUkWPZ0mki2WeRXeWoHalnshVREI2Qvb1oXSXQ+e5M5EQruGIBeaPYNDkADhZJ5Ke4
	frIQ2XNR0BXMoBlCIGlwoE0BFb2T8CgJ/jmE4Xx7uNUGvE0RaNWzaWkr1BfbbuwIq0BHbq3oaBNAcN
	iW0zysSAbtSi9NwLwZth2/0foDuCeTlqSOm1ZnmM+4C2bgEfGeHOakWztj5muiXsP1dQttfyj0dWIS
	WelJQPsocmaWvdPfrsZ0+uYdbZXsH67ACsgktzz7GAn/D+7pDEr8cBQa1NHDJc8xDEGBTZTMtrQLyN
	vylSKwgBUmFChQgr/z0AUSoDbKKZ3dyg==

The message prints the result of IS_ERR(), which is always 1 there:

    mtk-vcodec-enc 19002000.vcodec: create venc dir err:1

Print the error itself with %pe, as the decoder already does.

Boot-tested on the Acer Chromebook R13 (elm) as backport on Linux 6.12.123.

Fixes: 5910584b560b ("media: mediatek: vcodec: Change dbgfs interface to support encode")
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    Written with Claude Code, claude-opus-5-6.
    
 .../media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
index 8afefe87a06cc..452c9e6906bc1 100644
--- a/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
+++ b/drivers/media/platform/mediatek/vcodec/common/mtk_vcodec_dbgfs.c
@@ -210,8 +210,8 @@ static void mtk_vcodec_dbgfs_venc_init(struct mtk_vcodec_enc_dev *vcodec_dev)
 
 	vcodec_dev->dbgfs.vcodec_root = debugfs_create_dir(name, NULL);
 	if (IS_ERR(vcodec_dev->dbgfs.vcodec_root))
-		dev_err(&vcodec_dev->plat_dev->dev, "create venc dir err:%d\n",
-			IS_ERR(vcodec_dev->dbgfs.vcodec_root));
+		dev_err(&vcodec_dev->plat_dev->dev, "create venc dir err:%pe\n",
+			vcodec_dev->dbgfs.vcodec_root);
 
 	vcodec_root = vcodec_dev->dbgfs.vcodec_root;
 	debugfs_create_x32("mtk_v4l2_dbg_level", 0644, vcodec_root, &mtk_v4l2_dbg_level);
-- 
2.56.1

