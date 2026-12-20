Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764894;
	b=WQP7t4FihwZlJoZHuzzoZY62OqQ5Ej7muiQTamUT2TWBH3XWxPKD75VKSKUQQZb0SPLO
	 AFkBd5d4+Buphro4yF9GPtYy332q+jM2M2y99GXv60/Dt94lcXyOx6uG2Np3becgOS0A2
	 45DJURmmyHsDIr5lN/SDj2yuwxQdymmhyr7eyZvm/0ofyGIlXBgvE0GFGI+ZN58zX8jek
	 2TK2JMsEguWStS7L1ZfGFLg2r2jt0Fun2+Eor9wTro5vqxuNw5UaNvmi7aZFJLqgq5eJc
	 W4znZaw7AJ74RO1/qQyvq2UGGtNSJDoIO/D+4jUj8IQSmbem9ubQFoxYVXqWvzOPDqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
	b=h0dq/ANVxhCFfyDvGKGmSB2Veh0dZStnRPaz5ccFigdkSqIEOxJo2yaWORLfENerKqQw
	 s38gf3qctoPe28ZnnOql7NmXo7EPsrNEghnebQWA75SUFj7wMP1RZYknU3ykzfdHjQaR5
	 8Fl2sPf0xcHkTeveq5+7kk1zfw1S2KRdRrD09kOv5O51283lVocNW3Ytku8Il+daYWyQu
	 Sa488+OABI1QmbfbO3Jx4Qap/FvUuOiXhFp6HScEqoomuNP5rU6YFtlDEJMOUPSfp3Sgr
	 wXKbh2Uu88ke/BX2P02w/s7IiTkldvt+6NlwgVFR7WrA97YFTgj0jH7lBS5H3/s91dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OS/7glpL";
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B19606A325
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 11:08:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OS/7glpL
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1738101a12.2
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 03:08:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797764894; x=1798369694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=OS/7glpLGNKhmsONsG5jNsgo9xH2u0sfgEBzmZczEBOSxBTDFG/b9ZJ1K0shOuB1XY
         5gvB6GUwOfvU4IKr+Q4C8OaUZY6m74Voqs7c5sFt/aNVWi1yHDDa/4B2nkFBHso4Plds
         ORwcX7ZCo/E2gSkw5Dg5FY2lxPmUOJhzp6ZWv8bffF6f1m6DF7HWZldfkkXCGMNd+Ptu
         B/pSQg+eUJ5TPDyF9dZNrPghpMRwXInP/inr5SlDfgk6VOoBf8vokpR6Mitoni5LdHGS
         bCsPfN5zpwzIhGJh51BPL0QpFMbh9XeZxWcF3yh52AqO8bXUj1G4qcKDZiOIHw01gDz2
         sa+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797764894; x=1798369694;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7icNefcRjM+HvBAPBFwgglvvx4WG3/d10TibGWVkD+4=;
        b=XrqWKh0blWdBuJzVtDfd0OZZT5JibevqLOMZZch+4BFlQMcU8iNwBaCXtUyAmAV5R+
         AwAadg7vxSimNH0K4o8a9ufREoUrOTh+fbyEMf1id30TQtJJUSdtdwYowcPsu7iLavJo
         docKfuqjhXGAwwEI/H/NOHyoyA6vQfkmnOM9ySEk/z2UYhro8iCAKmsCLPUcvGg6Dvvp
         rW81SO+5JawYCsdhWUlU//RiN0Hg21JT8qDfIxMpWvLgbyvf9i8ULdr0pCPwH6UJyiR6
         QX6RB5wziJ/nlcS6p4DytmrigJ6DJa8+yg26kP56y5oehankBquixfVNQX/YpIvj5XJQ
         GTCg==
X-Forwarded-Encrypted: i=1; AL+hErHikVtgzDPKqX33gi4KDb7Mw+isNx6H+3xkDWgM8Wjdt9I0bFUIkoy8AMjDGwHfScq+TEDttMab6sSkBg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHG3Qzpo0mrYLMcxgrw9ggVOPXBahePPWH2rJ+ldJdxjzT8w+vi
	HPsK/cMhEwkv9IxQTkm0Q4/NW1K2Jh6KQfayZogbXPJN99TXBrTMn0eK
X-Gm-Gg: AZFdTZf7O1Xgp1wkPRge1a9Z470R0tJdRWVBTEsVP0gZnmTLPnXiKSHfVFEhTrGVZia
	153PA0PvbcUP0le20m9kbwaYE5ItZ6Ia0TrCliF7bPZ29KIfC0Ob9PnuJxlulrMYvJduzNzXgqi
	13Rhkn5tzIw+IM4aE83tBzjElbs8pCtNlUFlJAf+nhsK6bjkI3MP9/oqf0pzhMmFGikVf1RPLDX
	wih/QZCXW4wb/3XKEXCaqzwjIUZh0ao5j+l2etV23FYo3+ebm1N2Qfwrb9+YyZgtzFiEyFgG2mM
	i9T7ReqLZjXhEH5UmiGsgLIvk1uWa4zWX0lo4bwXXZoswPeh4cx99JQPMruNZPd6tZVc0B+L5jv
	c6L0LvS2EPbEH6eB2eRYo4xw4xXJKGzK9JAzhHHRJy7TR8DdibWGJCSt3LmCBTDXit9SS0A4ZCf
	Qapg3KJFsLMRJ4SEoVany2R4bH/4EQovJMp/U9ZZG/H+uoWbvedXyW/QBrFesl86u4ko7AdYKYl
	uYjP5+S/hYAmy7aP7iEr6mtdsEc2AWzrgw8DbjT6sqOnWwPpSSDwvmH7B2VNxuzhMhtkY13vWKn
	8NhENYrf1JHRroiE5NKTDGIaIKrWwbpPvZkAMpTzoIj+upheajJFUeAwZMYIQw==
X-Received: by 2002:a17:90b:2804:b0:3b9:ba79:fcd0 with SMTP id 98e67ed59e1d1-3b9ba7a017dmr2329503a91.15.1797764893615;
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
Received: from localhost ([47.82.67.168])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm6482141a91.6.2026.12.20.03.08.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 03:08:13 -0800 (PST)
From: Guangshuo Li <lgs201920130244@gmail.com>
To: nicolas.dufresne@collabora.com,
	tiffany.lin@mediatek.com,
	andrew-ct.chen@mediatek.com,
	yunfei.dong@mediatek.com,
	mchehab@kernel.org
Cc: hverkuil+cisco@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH v2] media: mediatek: vcodec: fix decoder child device leaks
Date: Sun, 20 Dec 2026 19:08:04 +0800
Message-ID: <20261220110804.47045-1-lgs201920130244@gmail.com>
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

mtk_vcodec_probe() populates decoder hardware child platform devices via
of_platform_populate() when dev->vdec_pdata->is_subdev_supported is set,
but neither the probe error path (err_reg_cont) nor
mtk_vcodec_dec_remove() calls of_platform_depopulate().

If a later probe step such as video_register_device() or media
controller registration fails, or when the parent decoder driver is
removed, the child platform devices remain registered with
subdev_dev->main_dev pointing to the torn-down parent state.

Call of_platform_depopulate() in err_reg_cont after destroying
decode_workqueue, and in mtk_vcodec_dec_remove() after destroying the
workqueues and unregistering the media and V4L2 devices so no queued
decode work or open file handle can access the child subdevices during
teardown.

Fixes: c05bada35f01 ("media: mtk-vcodec: Add to support multi hardware decode")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
---
Changes in v2:
  - Rebase onto mainline after commit ceb6e96122e1 ("media: mediatek:
    vcodec: destroy core workqueue on remove").
  - Keep destroy_workqueue() first in mtk_vcodec_dec_remove() (and
    before of_platform_depopulate() in err_reg_cont) as requested by
    Nicolas Dufresne, depopulating the child subdevices after V4L2
    unregistration.
  - Compile-tested with W=1 (CONFIG_VIDEO_MEDIATEK_VCODEC=m); not tested
    on MediaTek hardware.
  - Link to v1: https://lore.kernel.org/linux-media/20260921090808.336112-1-lgs201920130244@gmail.com/

 .../platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c   | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
index 426d060d937c..9ba38ef3982f 100644
--- a/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
+++ b/drivers/media/platform/mediatek/vcodec/decoder/mtk_vcodec_dec_drv.c
@@ -520,6 +520,8 @@ static int mtk_vcodec_probe(struct platform_device *pdev)
 	if (dev->vdec_pdata->uses_stateless_api)
 		media_device_cleanup(&dev->mdev_dec);
 	destroy_workqueue(dev->decode_workqueue);
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
 err_event_workq:
 	v4l2_m2m_release(dev->m2m_dev_dec);
 err_dec_alloc:
@@ -587,7 +589,9 @@ static void mtk_vcodec_dec_remove(struct platform_device *pdev)
 
 	mtk_vcodec_dbgfs_deinit(&dev->dbgfs);
 	v4l2_device_unregister(&dev->v4l2_dev);
-	if (!dev->vdec_pdata->is_subdev_supported)
+	if (dev->vdec_pdata->is_subdev_supported)
+		of_platform_depopulate(&pdev->dev);
+	else
 		pm_runtime_disable(dev->pm.dev);
 	mtk_vcodec_fw_release(dev->fw_handler);
 }

base-commit: d89e1d186ec9271bf78e62771779e9fc03bf0fc3
-- 
2.43.0

