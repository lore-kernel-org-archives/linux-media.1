Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569941;
	b=b3bBeNnql996INu0aEoXZjiSGV1CA9UEFLcHW5z5M+Aag87sXVTRS4y+xeQVzHpC+eMr
	 n7Hv6s/77eamB7nIdEoi0qFucCI3igcGplnOdIz7aLHcJFblTskXeTt30KGEPHwOuj4eO
	 vIgn6qT/NM0ofuV5cmUzRtE00DBmWBNTuBtlz6perIoi4ho3e74zdSdjmJoZJv2jAipVF
	 UIgoMZlvRBu7dbjMIQmOcukN+10ZovsG3hRiijSHIee4SXO2XMZTjlg4yQNmJCsTK42re
	 WCDk/GUpAduCnZD+3UMOFKbW7nXD3WUy/ZY0Uilc+NFu1FOU6zr+459fRRC7Khho5Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T3SSXgRN4V3IkIBMS/daG86ilP14YfePVngH8jOYBUg=;
	b=Pt8/5RuBTtkKZ/z5M4q+A8SOV8nSZTJgBHp5L8EuTnjp0AtFKt+GUIprqI7gfLzXnd2k
	 tvdSpwYdfTOghoTkemjC9nIlCOMAPT8hYkOlgTfpE7FRbzxBHjhz1dIyFnuPzsi76+RcU
	 O26gz0NJZQM+s335GZPHuAEySteUFzuOrN6yoTp8BtusKxpSm7T5aqg1oCKFLRriRM4Ts
	 +PTinXofcLTU5uhAaUpEipJCMAPqijKZ0vp7v12QPknPwOpON5gqhUiU1v1GI3sBAzrXc
	 TaeQV4PpgXOG7g86OnBZV0NQcb7hBBSpQoT8gbBEMy2NxTl4vrNwlxzul9WncL/ONUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKBqOO37;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBEE606A321
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 15:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBEE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bKBqOO37
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15995175e9.3
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 07:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569939; x=1797174739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3SSXgRN4V3IkIBMS/daG86ilP14YfePVngH8jOYBUg=;
        b=bKBqOO37X3k0T+UW3G1dyquUReF+AL7Ce+a9mIAE/mIyTQC5t9aZOhpEYoJqPuCzgg
         xxuCWm1VGR+wBzWFqZrH4cz/rfkuVSElLZGLPTHC3ULaGcYV3bh+2KPo+n8vl4a+Kiqn
         UeAlcEYYV29O2tcg3qT9wfWJeyMn8SCyNDA2qkkAakyoejzjd6oQl/q3WBZv2i2eB3JM
         80BSd2+3EfFqE39AD9apn8LcwEkij0+U/Px82sDNicFA2VMsWDEneCQVKMfIUollof7u
         b6MHQ4llUZzSJ+nHtZcJdI8kgBmY+ssqMVXCevYOYJYrg8X610vWAzrvT097qyHBySN0
         0HXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569939; x=1797174739;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3SSXgRN4V3IkIBMS/daG86ilP14YfePVngH8jOYBUg=;
        b=SU0BfPgBmfJx2HE9IidS8biaj8WZo5+m3kzkFmld3K8G0TRuFDMTSZ1e2ACq0cDPbm
         WXzxiT0ri5pIIr1gKdPOwrXi6OPH6xxyGh7seSlvvVFIInCpDzN1WaJiJYrJY9Oza7yD
         dUvZmdqFa9mGMgW7mCkHKVmh1gRxPDhRlIBqc0RwGf5L6ASFqO1js4CxGo3cYhcmdJtV
         brS6ACblayJ7AkQGA+ZzTkr37laIzrwXSfFClNxw9MHEM4+4N6NeV8saI7erXRRtdAF5
         KVQLfC+5/9ShAHnN3x1sFPNDr6kipPcyOH4XP4duyGopV95V6UH9y6FHrzKkQJsRRnBg
         C8EA==
X-Gm-Message-State: APuU4Z9Ms1tmdlkSWM7xKPfLXXd9nWQXFeTi2mro6leoF6GpCScEuIBg
	REaEoT6QZ6CWBnNbrWqJMnl9nGIuOhqp1oX24wRXRbeB3eEScWo3ZHej
X-Gm-Gg: AZFdTZdxZdIzlmXk4NbX+zr45+Si8IfpCagzj3nb6djPrwEwNvhmg6+Pg1YzGmgVLuk
	MOvr9HIRSeefrwYDDBKsjrxjrXAE1Hlc1C0FcyJIvlUJ/8Xo6ouLIZYw/RJwTR0192/drMkiTv4
	PwJR5EmpVdhL0b4KYsiaqo8g1YiIT7oworOPGBnLUEgnnWdfL/FGTFW10tX+q+rMgX7kTPBP0pz
	2XzMd7ZzwwVTSWSMiz8ScsUYVKoF1xAav4Imz+GMtdVwDx3ZpMuSmgiq9aZltQjqrqO0M9IL5IM
	S9OFyWW8g/UBOOKtB7QotWtCUIKNQ4JX7+pr7lo52NcJtHq+SJKiLn7lFnFKp41tydoz06HylNJ
	DclIUaWHQJqgfJPJIdT54AZNOfyneBD2Az6SA3Z9ggjq5Mhmdl/2gbDgzkQLBrVTZQmvVGbJkfO
	2djqlui4aTEanubl3eSK60Soh8ItSo6UbtfblsJelBKrDNnbdJNLrPHCA9XvTC3uaXhk8DDrBca
	KIRKXonsuKgx/w37wR6xSrhSAphXPeGlQ2R6esqx1AWF/LjoArKPChxtVML+ZSkk/EQR0HhWbWs
	XW1kA0yrauOJcsFSKPxD5XlCsDrvAi9cxG/DotBB7r04DfE+VHfCGbrZapktV/Rj13P6S9lLInm
	qcCVrm6WW00Ln8BgBs/9E5edRKK17TPaqWOCtg9haLM+3odbn5fnqFhSWjhN/jc0sL/LH2LWF/g
	==
X-Received: by 2002:a05:600c:b90:b0:4bb:e287:f4ca with SMTP id 5b1f17b1804b1-4bbeb8eba6amr158189495e9.19.1796569939490;
        Sun, 06 Dec 2026 07:12:19 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:d25b:9f7b:26c2:f4bf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeeef5176sm191695285e9.0.2026.12.06.07.12.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:12:19 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH] media: rcar-fcp: Request the shared reset control
Date: Sun,  6 Dec 2026 15:12:10 +0000
Message-ID: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Several RZ SoCs have an FCP and VSP that share a reset line. FCP
requests it exclusively, while VSP requests it shared. On RZ/V2N,
this causes VSP probe to fail with -EBUSY:

  vsp1 16480000.vsp: error -EBUSY: failed to get reset control

Request the FCP reset as shared so both drivers can acquire it and
the reset remains deasserted while either consumer needs it.

Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")
Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
 drivers/media/platform/renesas/rcar-fcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
index 157d4d697571..ab5d792372ad 100644
--- a/drivers/media/platform/renesas/rcar-fcp.c
+++ b/drivers/media/platform/renesas/rcar-fcp.c
@@ -172,7 +172,7 @@ static int rcar_fcp_probe(struct platform_device *pdev)
 
 	dma_set_max_seg_size(fcp->dev, UINT_MAX);
 
-	fcp->rstc = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
+	fcp->rstc = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
 	if (IS_ERR(fcp->rstc))
 		return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
 				     "failed to get reset control\n");
-- 
2.56.1

