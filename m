Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613670;
	b=FUWmNAxP+wZ8vTuvH+x0/PhXr+iEO91tzhxnn8cQ7ZL1cfV69iJ4ppzUjpLEhYdg5UEs
	 eACJkzLhlcAFI0/8RQlj7qIt28YOpQ1rlsgfrr9R4cTqnJK10hYp7RTjHmOWP6Fv08wMP
	 jvra7LvxYkUOtBA5+a9Gl+Qy046wbhlGRYtAAtAyMI0S8fK54OHCtPXEeuHtnQPPtcC33
	 jdcOx9l+QJwQaY1b9xUojlGVJtoS9Meov4rOpNczzuO47J3lpM6BDKAv8xywXwDPgjLyY
	 jLbvOGjwXJVjIthyfxGQXgJiVOcAF0pLBvdjyAROKRhe1/UUIcSxVgN6gP9EW249+eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rmQZB4JqubKnhCjxckgos+o5xDygRlgkiHzBBLdJuA0=;
	b=NopK+nAeP4+P7eMZ3ipvyGOED3UC2EwaTa8widG+Ks+i65s3xqov2na4/v5wBBhROUkA
	 KncFwbWt9SegKLzFWJ6D0uxklIp8XN6Mt7fV9U+RF72NfwYXe/i5Lf05FSeQ1KYtv4oB4
	 zYbtHN8TZHofRC+EvsbzyJWewNO8FjHasrtf7Hfl7FSL5dqgNh39RjfkD4Nqgddb5R3xh
	 OTHe0EF/0zFOEj22Y01Hvtx0pI9TR5FNr63l6JeBkyCZzSP9Ll83ICPj+Dezzn36wVBjS
	 KiUr5o2SM8DbZluDfdEGhPOUbIoVFcyiKhTVx0a988vzGN5tqAzE3JN2OVqzcbPhg9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqkIxHx8;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BAB6606A33A
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 17:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BAB6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FqkIxHx8
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so936123b3a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797613670; x=1798218470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rmQZB4JqubKnhCjxckgos+o5xDygRlgkiHzBBLdJuA0=;
        b=FqkIxHx8lX5sW2uGu462VXCEyGXBsd4g6W/GfKLH8LgP8oCoqy/2mh98AX+il92TXw
         CGHzdPNTeFJ6NQorSxUcCHBS3NTo/bLu6YJDlnGY+ArQo9VGEQlrO8oyuvYNXjFPXN3P
         KrbOLN9powTOE5O1Ehgdpguz++M/HMWMFGXHWzz2VSaLJAOMxI4h7v6Zv0j72P1wNQOg
         sfl5EfaQ13/RHYIpunC4u6zmufSTmWmdXRK1F/ehG/4nERfz3BzsAanLeDvWIDwC9z2U
         +TFzP7hGSMzZy9D0xTEm03zcEDT2aACGDKWgmeRK6Ec00rn46/y5jSGI7xgR6+DGqkob
         vxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613670; x=1798218470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rmQZB4JqubKnhCjxckgos+o5xDygRlgkiHzBBLdJuA0=;
        b=D51KWXtaoiMEDvYGUySsU55CqIVhlZcSfShvNMF4GkhzURqdSNiSR548nNGSK/QMnK
         WG5IQ/E9YVxpxjoSoXAIAG8Afyy71MDbjHwFE07jm+a3/EUL5zq2ZzWByvbAEEzfU5fL
         jSl1MNvIhm0tQ/lSLwyMKckJNgnKShV1cbph3D33L9ar7buQ9dermdTkAO1VD7gyJczB
         HV3cC+W6Ym9DPRxSD01IwHfKlo54mRG/A/wRerAdlW+q7luPEtgzfAeyHd3fIAhzdv2q
         lMrIw9Qi9z+ssCiEJm9wIf2NRWWIpG4QP3YtWIKPb+npyj3DC0xQtyyuTYA1ppli6rPI
         c0/A==
X-Gm-Message-State: AB4q+uFDBPSRe40Uh02hGygV48UWgIUPcNcyglCSgCNhAmSS7mSKjmuw
	HJm4VbNVjSGLrSS1Wqyw6xkJA60v2/gnVYOcKjmCkNHs/6uExcbdYAn/3zOMSVJ2
X-Gm-Gg: AZFdTZfqNtkcPXpeTASl5eD2oYstL7Rjfb+eG571eXkAn7eHrYtj+Srxr87z6HN+pid
	9yGhfrFNifBucULWNz25YIzSKRmDSDFA7vUjOIJiTtMrGPS5+/6Q0tC4dCLt66iTaBiuc7DUaJU
	BJy4D79f8eo0D5vWmhzKVoTGR2l+lQsIJoFA8Y7CrxOv1XMkAQqAx7lAlzuPYfOscv7lUcWGHPU
	MRJcelj05bxbfEdmt3DUiWYWfNLB7Gx8tKwCuFLbOdz3E3EwqvRN3A5ADT0GwiW+TXoHlYM7o+J
	Ol2xfp61giLz1NoUoySRV3LAH9qwHI6bgNXUKbg9007AAA9mAaYyg3ofcbKqHGejqFJ4fDqL3Yz
	BlhvfRO50IltAW+PjOK6BsCnokrGylPKlSvj06Lviewo/tN8OFtZTHrAyIWtFWqYPD0lBXQVefH
	yqfZB3Ey+zWw85M/bEG0NcckxNcU6sfXZU/d1EwZlqlv1fSSlLyJXp2D3CHGLtSzXQdqtMoIE9S
	0OZ99clTUCbnG8IbPdGTuMN84jXLeIAopa1W/h+7iPFKsB2rLuPMwEU3A9UQpU3UKVu8f/xDH9G
	zyrvf9Xdjzngdb9YnacVj7FMFvEtINfa4aOyE2EIj5x8zo1IV34qRhi5+957ibgy3fMV4HnEsl7
	ABiQhMX2L0t4fOe1L4U9qcLB/KPCJkrW+2A==
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr4841859a91.29.1797613669740;
        Fri, 18 Dec 2026 09:07:49 -0800 (PST)
Received: from DESKTOP-GS8NDGJ.tail1c3199.ts.net ([150.117.25.129])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6aa88ccsm367299a91.14.2026.12.18.09.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:07:49 -0800 (PST)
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
Subject: [PATCH 1/2] media: synopsys: dw-mipi-csi2rx: Honour the stream in enum_mbus_code
Date: Sat, 19 Dec 2026 01:07:39 +0800
Message-ID: <20261218170740.14325-2-toy26zq@gmail.com>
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

The driver supports routing, but on the source pad
dw_mipi_csi2rx_enum_mbus_code() ignores code->stream and always reports
the format of sink stream 0.

With non-identity routing this returns the code of the wrong stream. If
the routing table has no sink stream 0, v4l2_subdev_state_get_format()
returns NULL and the dereference crashes the kernel.

Look up the format on the other end of the route for the requested
source stream instead, and return -EINVAL if there is no such route.

The bug was found and this fix was written with the help of an AI
assistant (Claude, by Anthropic). I reviewed the change and
compile-tested it; it was not tested on hardware.

Fixes: 355a11004066 ("media: synopsys: add driver for the designware mipi csi-2 receiver")
Signed-off-by: Tommy Hsu <toy26zq@gmail.com>
---
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
index 745a180a1..62a1f1759 100644
--- a/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
+++ b/drivers/media/platform/synopsys/dw-mipi-csi2rx.c
@@ -466,15 +466,20 @@ dw_mipi_csi2rx_enum_mbus_code(struct v4l2_subdev *sd,
 			      struct v4l2_subdev_mbus_code_enum *code)
 {
 	struct dw_mipi_csi2rx_device *csi2 = to_csi2(sd);
+	struct v4l2_mbus_framefmt *fmt;
 
 	switch (code->pad) {
 	case DW_MIPI_CSI2RX_PAD_SRC:
 		if (code->index)
 			return -EINVAL;
 
-		code->code =
-			v4l2_subdev_state_get_format(sd_state,
-						     DW_MIPI_CSI2RX_PAD_SINK)->code;
+		fmt = v4l2_subdev_state_get_opposite_stream_format(sd_state,
+								   code->pad,
+								   code->stream);
+		if (!fmt)
+			return -EINVAL;
+
+		code->code = fmt->code;
 
 		return 0;
 	case DW_MIPI_CSI2RX_PAD_SINK:
-- 
2.53.0

