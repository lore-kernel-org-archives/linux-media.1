Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381488;
	b=F6ztHv0+Xa+txoKMSl+3P0JcN00zui9FVTSzfWndYwS5CH2qPeRdtUkHBmG7fxl3bXKw
	 l8/1a8bOSE5NY51pANlXZvMZck1/NEfa34OdSFi123QiKLd7nHxJ5jYHuxvtuWlo8IWs+
	 FE6UIfLNbb5bvKyDr7XbCSSjav4iEnHUXO75OIe4Rt50pk1hW0RUQcpRiWAKcjcNYztqg
	 LJC2wEWbmdISiqQ/mqaCIflLi28qkTTPyDuks6PGo8Espzel4GVPoZO2waXOMWJkoEDoV
	 OH/XDsWqdir2bJxPWXHGZ/D4fvqS3dVeD/jrPtdeN5Ef0xHA9HUU0K8sBsCU5OM0epQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
	b=a6M9yeJi1YdlSTgEAjdL3N1vdqa00YUZzymwjLJP5uHuRnMXaDhix9/V8AiK3xRGNmky
	 ovr5h1XqLjnUZWmmTUPcY/MWxVsEiRK5Err0qC3JVgbrgHztQRSgegbiq3uaRq6+jHbOL
	 aXyPKjsXJXwzaG6Z/XYHFjWKTqkuNWOrpHHunB4DYuT43sQxuljQIJ+2omtz/OLKHE1Ym
	 qXXYsgkBOw5m2k0TYSv2HBWJWvnlVPM+JP6M68mxZL8xxgkKn62MUeYrIQx3fUbymQasE
	 oJ5YHMQXlkJppNmHMn8T/gNlACAIamPd4mRs7vtD5Ri1yMSLqEMWlWQpIErG9fG34NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLYdpG4m;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C5A606A33D
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 10:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C5A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLYdpG4m
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-491846221ffso674002f8f.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 02:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796381486; x=1796986286; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
        b=GLYdpG4meTyXiK7VoAu2jmoLUFIKz0tYgqGtUsa9kUG5ARFcGN3uxpud1/YI3W7h3v
         5V1JuKDDePvuyq21KXphmTnEoB+pDMTxvOof/ANVm3cpBonHZzocwPGWb+A7mGou/81r
         5mAlchotwHFIuKvyf1DXFgIXV7ncPk5gC6aAsiOlP4gPfEhyv62eWOg10WrfQIM9U9uJ
         NlFBywhb0pTMCFracVFh4FgcqeTrK50qxSen5AEumlzaDeNSGS0gnFyPTNeSMJ0gatu7
         5prM1VPNxqakpgWHbrmzRobmf4WdwqDpiEMqh7zAz8+VKAISyfQgT8SPu2OaaXevIFxQ
         9a3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381486; x=1796986286;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0lMJxcY3WWTKsNPbUrATiCHKaBVCw4kfInwHIufOs8=;
        b=g6LZk+y99DCsAyliuFKByjDnN95/MFW/LgKeJtfLN/KOFQ0DHkjtdFd8Rg5MDTo0og
         Tcn8uvQXHU0k2p7RhTSFHtKKpB8zI4ZMtlEGdJM0kNRUtebk87JWyfKnlbBqfDaC9Nq1
         GR4AIquZv0Buszx3bLq7TCqCn44ZYJTmhReJ0hDEtKHTko/HCKPkRApOXFSxg5H6fKld
         LM9SsGGYX7QLYeTMlTWl+mBQ+QpFCo6s+u/G1MLkhkiP/MQEPjF5iG9OtqQ3GPRFrqTM
         Zmp1vo7R5bl/9WAtgtAcISHUeia8WQ5XQoTu5tLCHJCyNLhxk915vzNMTBRGOSL1qExU
         y44A==
X-Gm-Message-State: APuU4Z8hdUqH0Cn2DWJEatZU206JRe1nmgdGmoUzqpz2ZXtGTw2wFu/G
	NPUhwhlZm1oNuUYCXUGUZjIwQrqJHYoPeZ5uaXEztDgtmN0P32OzRhCN
X-Gm-Gg: AZFdTZdmSt19eE+wqcF4S4Qf2nnisKdDXuJg3bDO5vBzsGqcFds8KyXXFIzlAGCl2CO
	e5o9lJgsuD6C0oDAODOJplgsSuv8bUZM/UKYN61dxJldbpSh695wZBM9t37r9FqTWYUB6Krcmc5
	DjRYfR0QxtfP+7nXLXsNXVtgwAq9sXZcu+HKAKLUAHioLfWyNPGWubQ41Xn/wvqakhRxV2Lkevv
	od+7dZ7s3H+ZJ7Mzxe/DyvepFKY9aWXka++qG5NZv502BR+ylvk6TjRlc6Yvl74UjNds1YLDmIL
	lbiEk+f7SCIxKRIJcNVhlIVdNFF1HaPZRDFPHrz8BgM1K2i4C9xwOaLUk/4ChN0Vdnu9ik+Xc7j
	5WrRvPjCPusGiir8qIAq9eEHQfht6rjYvCHBTyValMMnuHPcZ2b7u8o7bPTYSNqfAN3QIs5FY7v
	csQoMn5jNlWSIvQB99Ylc2TOb1Ie6Q63AvCfC4ovwTowMtHHz/09QUqaAtSj0BMshxcm7SMoSBy
	tzzMur1rtZQQOCy/IbB83U1CJNMIhpdlaE22rPO8ZCgrPpRbensGN2Cc0gjPgqTaHcEBFbvWD2b
	j2/kjdfxQHKAPnziuQnSnKpzZ8tBPJKDnbBDBwUFL+ySnissG6gth9OPFtV2o5ALAb4MQChOCkr
	wYgvV11eQ1RQ5DPtvEjf6W771OduiF6Ja
X-Received: by 2002:a05:600c:1da2:b0:4bb:8701:a2df with SMTP id 5b1f17b1804b1-4bbeb895a79mr29938375e9.17.1796381485965;
        Fri, 04 Dec 2026 02:51:25 -0800 (PST)
Received: from thinkpad ([5.211.179.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm41159185e9.13.2026.12.04.02.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:51:25 -0800 (PST)
From: Arash Golgol <arash.golgol@gmail.com>
To: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Cc: yong.deng@magewell.com,
	paulk@sys-base.io,
	mchehab@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Arash Golgol <arash.golgol@gmail.com>
Subject: [PATCH v1 RESEND 0/3] media: sun6i-csi: Improve capture and bridge
Date: Fri,  4 Dec 2026 14:21:11 +0330
Message-Id: <20261204105114.23758-1-arash.golgol@gmail.com>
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

Hi,

I'm resending this series as I haven't received any feedback on the
initial submission. This series improves sun6i-csi capture and bridge.

Patch 1 fixes sun6i_csi_capture_format_prepare() to align both width
and height to 16 for NV12_16L16, as its 16x16 tiles require.

Patch 2 adds vidioc_enum_framesizes() to sun6i-csi-capture, using the
same alignment.

Patch 3 removes duplicated mbus codes from sun6i-csi-bridge. It was
posted earlier and carries Paul's Reviewed-by.
Link: https://patchwork.linuxtv.org/project/linux-media/patch/20260527124552.33815-1-arash.golgol@gmail.com/

Tested on LicheePi Zero Dock (Allwinner V3s) with:
  ov5647 -> sun6i-mipi-csi2 -> sun6i-csi-bridge -> sun6i-csi-capture

As ov5647 only outputs Bayer, streaming HM12/NV12 is not possible on
this setup, so I did not test real streaming. I checked that
v4l2-ctl --try-fmt-video, --set-fmt-video, --get-fmt-video and
--list-framesizes report the expected sizes for HM12 (16 aligned) and
NV12 (2 aligned).

Arash Golgol (3):
  media: sun6i-csi: capture: Align size to 16 for NV12_16L16
  media: sun6i-csi: capture: Add enum_framesizes support
  media: sun6i-csi: bridge: Remove duplicate mbus format entries

 .../sunxi/sun6i-csi/sun6i_csi_bridge.c        | 12 -----
 .../sunxi/sun6i-csi/sun6i_csi_capture.c       | 45 ++++++++++++++++---
 2 files changed, 39 insertions(+), 18 deletions(-)

-- 
2.34.1

