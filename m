Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613673;
	b=4pszVoFr5CqTQAPlTWddlXjYn+gKcSTIuJWUF6KhTSOfojYTNiw8Selad/mTG7zCGSvC
	 OFwO7k+Od+Yq6c+R1QeeuSvAiqxy82rbFjls0Ug6s1UlBEG5HBinsPhtaf6o6H6gJo13P
	 TRBfXnUTtqTIkePdIDDUQ3bvzZa8txUwa0f5HbrTcxB84j09LN+0NtF96g/Jw+nTeWLAZ
	 lW3Of2ayZ+wCGkw6sh6UVJPQP1I39QIqHqce+e56uxCrP4nOMQbyCYVAJ05eufvGuYaLq
	 +8trySPQ41Y9H/d8uIsi8PH23jtDEaMPo0mUw8IjG4vR9+DK6nPmodoh0AwdhVr56dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SmYBKpZnWR54Gfui3C5UxVjra4SIeqjuIIvPAIkxYBM=;
	b=qtnFY4mQCWUGiYK+EyGWwVGmdTGM0ApSeI1buOWHE1ld5OcbU4Y13SLYxS6oH2ayCoST
	 ASiVxoyUQl69abmNmkX11WjVigNwCsyheA36bii6vTVrht20yHs/8RA0KeYwPumhzqjGt
	 9JK0ptMz6+m2sgTgN+B1eG6hKs90NJPS6McjHcWZPZRIJSu+21+KPHvQnqUl7QgiO74ZZ
	 /a6b1p2E4vC2MhClMaUTwcLhQyo2H/FUYBGbMpzO0APHYd0cOV8ronxF/oK2vpGBhPsQq
	 3nlFTag5zQQy2b1IgJWsTw+Ox+XlKMmXBY4H344lRNep6fN6RrfWWuAwae620OUbXEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0xdkMiz;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2C55606A33B
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 17:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2C55606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e0xdkMiz
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8f22cb83019so419072b3a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:07:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613672; x=1798218472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SmYBKpZnWR54Gfui3C5UxVjra4SIeqjuIIvPAIkxYBM=;
        b=e0xdkMizDTGworidcpYDe5TTnbkXfItQ/kMY/8uWsHqhKEGTAvmt8ActaFkkYPssMN
         5SI5xuDqg98GytQNNuJly1fV6fFjynGZQ1Ed9QqE822dUXuGdAIc7x6d1QPCJvrh+s1X
         135fM3WSrpol+TD36pOehJn83s8gwqoA1inlpU/ix8T9UhgQR6vstZMxcWQ+u5Y/+c2Y
         7USms5mB+EcvqvENkZ15gqJZ1a7mPypFzbYuG0QtYeVLnCNz7zrTgzX6DqU9bX+6KxnG
         uagaq4R0B8lqjPGodrHwUryPhA0BKeW1cUm2b0kHcNZhp2fsKLdW9rST+yvBxSKmfdXj
         7GFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613672; x=1798218472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SmYBKpZnWR54Gfui3C5UxVjra4SIeqjuIIvPAIkxYBM=;
        b=eX88OlO+hC6Ev+PsJCDI6/xC5Qrn9AReDQ3oIRUIrbop0dXb+blSE0jVqcOpwlw4pn
         5T4WTA4dQ6/N61EpTxVxL/KU6c4nV2bf6EHSX5mngMyZ+6WLmpgHuF7yXZG1jOXfyJoH
         SeY4+3rnsjGLuLRZAjfruRzw5H2guYagMYC4LCmIjvywX/RBoH/YOPnAFS9x+PiPbKID
         TVh9tD1+4jTnanWHH/49kQqRfM6lb6kSHIBVPg54IC/V9GWIBms/Mugm8DlrKyup7PQo
         1ZRpPp7c8304MC2lPPotPaVTckacSpu0IkwKtPE5LJ3l2UaSBQuZJe8IrtANmVQbYoCh
         pClQ==
X-Gm-Message-State: AB4q+uFqBkP7BOjqd9O025UMPycV195OAfQztvZFrE2kqzbpZPrYV5Im
	TvaiAZRAiSP5z0c4yhEhTVidC5VEtQTOilPXYzAoKmooRXa8TkfHknvAqf49QaXWhQQ=
X-Gm-Gg: AZFdTZf9Y/s7/ccpTd50c+vSo9HjA5LSPPtt0quNMxJ9aiyjNjjL6HQGydnfaPJBWtR
	HZIXD8inT8igIRT/cswuvOKd9MLU5GCVp/DSESzcpt2K4xgaYIkYLM4Yo1hlxUu9mrkd3K1iK1J
	SJXvbyA4BchYYuwk2tbVkMOYEgV++qvDj3JgRVW5P4yUaKGmFiHtwj5L+1L9Ohgc0yNJI3sUaAM
	gxSMO6hoSsJNMww3Z7orR2sYb1MzoQLb0a9X66X2nye5d3K3wr0YzTqhx86oNiFGHelVixl/TTv
	Zq7JSrQNHEC+tUmf6zHJCKxoZEwqXRE/vZUL2I5tM52MSYX32XQJke/mgr0ny6aVL2t4vFe6CKL
	wW5hNJKXMCQ67olhNuFlx97ArtIEXug9FB31OaPg9VgO80OJxQkpa7HtCx75/KM3Vx8Ofa+qu5j
	p2fnlakootF8AJvOWX0rnbdGfxM3RiZ2AMx1IOQ8RSfhTiaKjBuF36Yh1WG7Lsz3pVPEmA/pxMR
	34NvOWsu74n8aSU79x5NMhSFIGjxpSnMcUmif7oFa4g0m6O5c/lrGdUquMC1KHeYil/N/nWZU+n
	J531V7K1mJIuCxn92Fm4q/xCI1VTJcSWr/rABJR9D+x+wjetyeKmWlpqPusLEVaC2EcCAYx51SA
	84DhanouHX+nLm/n63NRTkpK+isyOA7kFNQ==
X-Received: by 2002:a17:90b:578f:b0:3b4:1cd1:c1c5 with SMTP id 98e67ed59e1d1-3b98f695d87mr2544250a91.29.1797613672070;
        Fri, 18 Dec 2026 09:07:52 -0800 (PST)
Received: from DESKTOP-GS8NDGJ.tail1c3199.ts.net ([150.117.25.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm367299a91.14.2026.12.18.09.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:51 -0800 (PST)
From: Tommy Hsu <toy26zq@gmail.com>
To: linux-media@vger.kernel.org
Cc: Michael Riesch <michael.riesch@collabora.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	Tommy Hsu <toy26zq@gmail.com>
Subject: [PATCH 2/2] media: synopsys: dw-mipi-csi2rx: Translate source streams to sink streams
Date: Sat, 19 Dec 2026 01:07:40 +0800
Message-ID: <20261218170740.14325-3-toy26zq@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218170740.14325-1-toy26zq@gmail.com>
References: <20261218170740.14325-1-toy26zq@gmail.com>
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

The enable_streams and disable_streams operations are called on the
source pad with a mask of source pad streams. Both functions pass this
mask to v4l2_subdev_state_xlate_streams() with the sink pad as pad0 and
the source pad as pad1, which treats it as a mask of sink pad streams.

With non-identity routing, the wrong streams, or none at all, are then
enabled and disabled on the remote subdevice.

Swap the pad arguments so that the source pad streams are translated to
the sink pad streams that are passed to the remote subdevice.

The bug was found and this fix was written with the help of an AI
assistant (Claude, by Anthropic). I reviewed the change and
compile-tested it; it was not tested on hardware.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Tommy Hsu <toy26zq@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 62a1f1759..d272e86cc 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -569,8 +569,8 @@ static int dw_mipi_csi2rx_enable_streams(struct v4l2_subdev *sd,
 	remote_pad = media_pad_remote_pad_first(sink_pad);
 	remote_sd = media_entity_to_v4l2_subdev(remote_pad->entity);
 
-	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SINK,
-					       DW_MIPI_CSI2RX_PAD_SRC,
+	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SRC,
+					       DW_MIPI_CSI2RX_PAD_SINK,
 					       &streams_mask);
 
 	if (!csi2->enabled_streams) {
@@ -628,8 +628,8 @@ static int dw_mipi_csi2rx_disable_streams(struct v4l2_subdev *sd,
 	remote_pad = media_pad_remote_pad_first(sink_pad);
 	remote_sd = media_entity_to_v4l2_subdev(remote_pad->entity);
 
-	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SINK,
-					       DW_MIPI_CSI2RX_PAD_SRC,
+	mask = v4l2_subdev_state_xlate_streams(state, DW_MIPI_CSI2RX_PAD_SRC,
+					       DW_MIPI_CSI2RX_PAD_SINK,
 					       &streams_mask);
 
 	ret = v4l2_subdev_disable_streams(remote_sd, remote_pad->index, mask);
-- 
2.53.0

