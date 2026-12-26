Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798325089;
	b=NjjcckWmd1/W3L2v0bw6IbA5WMlawOxqPaYpQzOXZFvmIqREU19lZrqjI5ZYW0OLXcnQ
	 Q0pUKEVi9kUxIdCUkMfJeLteX0dnFGljgD4Kejn7sXuLIEnVXYGEQhDrq0miFtDuSnbHh
	 qUhBWcIDN/zanMSoXtmcAGLxWbUCkHnIsdZxbWM+MMXPAkwNoJNJADQBjbwutc/cX5rAJ
	 8Vd6AtPm55PplLIlJRiS3wdEI9+PJLqqI191OMofQMyuGtyqDYXG5hgiQbW6enpO0wf+E
	 xIcWGr3sDrDb7Ei11emVaYL3hS0DsycIUeWH0MmCzfRaRCjidn1GW0pzUxEThzbAvaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798325089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xgw9zDpLu5PT/NSpL1Sl0VCtjLyUsNZcqKV4n05KLtg=;
	b=L6ysXSPgY0b9NFu1XDFFkKYoLQla35424ZFSJrZXcOKNqCut5FTn2yfjjKQcyALWMfBq
	 vTyXBu7KEmTbiYPHFzLpGgQfXCh4XgR20GKFYh+79fpdZcRD4Q853pzF7kr/SrlVhvwVp
	 kJJgZ8+0hdOs8taVbSCVe4inWvCKW3/KEV5Bj0jj5IhC9dKhkPUpmRXByTxg7fUpqyGaE
	 EdczheD2zgN0m33WvzlKzRLoNjuwlNuRyvCjG3zsnD8izjNrs8wGBKU8UO2r2Gaac/ZaX
	 WQjoPH4CTUtMxqzM6ZnJY1JYHVb+GCASMpuUGzHswVIOIKDSXMqNU4eZb8SUZ3BUXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orFKu07z;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AF1606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 22:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orFKu07z
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso7060934eec.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 14:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798325088; x=1798929888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xgw9zDpLu5PT/NSpL1Sl0VCtjLyUsNZcqKV4n05KLtg=;
        b=orFKu07zjrbVL1HqOSDCYq6w8LOW0Izf1HjfdWsslSYR2tbq9BfLs6tjH0X2SoPdGt
         xMO0XM+2WQ/wJoRB7KwPTY8Eo0Szyi8UOPd8nM7TKzyL53sCT5NKTkj2DA+SYKA5Y4gh
         uL33IMnVJ/EkJPnE6t8dXXTnc7+cZBNJdFfkhRlZb9iZeH4Q4rSGV/dvw21ohDm6qFfF
         xSaNfUXnr2RZfz7WATVd31pXGwERrI93uJgz/nSZPmHJDVJtieL+H9GjoPiUt56I9ikN
         wzTJUu7lXbHHZcU7znWgTTQlrOdIjatnWNTrUKlXY67+bTM1ktsBymQlhga3txHZCmnd
         VjzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798325088; x=1798929888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgw9zDpLu5PT/NSpL1Sl0VCtjLyUsNZcqKV4n05KLtg=;
        b=jeoDAh59y1VhDTwIxYJBmNc2wBA+97JNEWDn2UTWWNDjKJZE7Is6C0IWsqvCnWfvu0
         rhSvLouweL9QNvfMSMICdKPExYG3UdqCGbEpV6FdGv0rikKxTzrrF9zqqHadymDPXC2s
         l5sANvjo8a1UdwTjCsycDLXE0qdW9xrvhrzjDoXVUioK41tKJHyJ2ZMgO26rVTBv5LYh
         L0di8SShT+G27Dg6Fy7egWaeIcOWGlTGJeLWkdetz6sXWwNOsLwxi7/J+d2NFW/RQCeY
         NWEJSn8SZL9i0Qp4bBAWw2eHjKxuGIGnD2kCPDFfNMhcz3+AiL+CBRbQtfT4VHc9edK/
         5YPw==
X-Forwarded-Encrypted: i=1; AL+hErF8Pcwgb5v5afjcEEnnmNa5C0my/7G6vR3Bs5oUjpgtFDQeasPIxbzRMd3i05OwzppjcC7Oach/wpcF2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFm9qjIAWcIHnkJrcfsg7FYKLdjQCVa2KbqoZVAGYY0xDXsPRX8
	gKNSrzyLkS1c5C4vk7q7UtmggrEL1K00YxXZ2nKApojFKPzZS3wAuLa1
X-Gm-Gg: AZFdTZdaFXN/SYA0C+OrMTNEKLZi4gfz2J5RAMHjIso3J9Nvxpp7BBLLSgdBnYPDZeV
	PDuPL03BImSpvVcaGrhNui0nBvuzOFzgPQb1DBtSiAWTMaAroVfn7N6h917e++PpnzpqBJJ7z05
	Ye32SoEgaHTlDm2ynyt6S9I2R31LVqCt66dcW19gwTa/bFJwQRgsZCmsZpKcPKrt8W5ONqngIgH
	H3pi8B2i0HnJ84PKAdrOlSYzKY1DFck7dcBuN6iMWFIUaI59oghw/49zBCOGF74cu4lSqx9MKW6
	NmwWluf0QiwGKZtCx22Y3qRpfZnAOy6l8NyQOMymnL2MCPWmt1eXgj4YEmQNhBlYJ1jSmrM794N
	WmSgG6SCX3QHy5Eln1yTjKAdK3c7VZx5MuVCuKJcYC6as2Q2UPyi0+n5A3+U2IvBDBhuspU4Xcx
	zP8xTPyCJQHw+pZQDOA5CDk8cx558zqpVRlFMJh/8GabJhQmRzZSxSRQAWIn67bXD7MOauhU4+T
	uUuFS0vPJE02FF6lUa0VVDwEBW5HSEpAPAfJu+zxocI/XsCVWVeRxnkId9a0YQzoSiGJbjrHFSY
	raGUyI/R+jx8NcDG1FUBsT6gGpx7RyZif0ikqTjjOFLJ6C+uHd73c/mzoMOkZS8x9sy91q3fFJA
	0YkUjRGAcqos=
X-Received: by 2002:a05:7300:8c2c:b0:38a:44df:5d21 with SMTP id 5a478bee46e88-38b27905219mr22407658eec.25.1798325087861;
        Sat, 26 Dec 2026 14:44:47 -0800 (PST)
Received: from archlinux ([2800:a4:1bc5:fc00:204c:58cb:b4ce:1278])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm27651762eec.2.2026.12.26.14.44.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:44:47 -0800 (PST)
From: Manuel-Amarillo <manuamarillo833@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Manuel-Amarillo <manuamarillo833@gmail.com>
Subject: [PATCH] media: vivid: Fix TPG stride after crop selection
Date: Sat, 26 Dec 2026 19:44:13 -0300
Message-ID: <20261226224413.30575-1-manuamarillo833@gmail.com>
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

A crop selection can enlarge fmt_cap_rect without updating the
TPG's bytesperline. This can cause tpg_fill_plane_pattern() to
memcpy beyond the allocated video buffer when the new image width
needs a larger stride.

Ensure that the TPG's bytesperline is large enough for the new
format width after a crop selection, while preserving any larger
user configured stride.

Tested with KASAN-enabled Vivid capture using YUYV, YU12 and NM12
formats. Streaming succeeded after enlarging the crop selection.
Also tested with a custom YUYV bytesperline larger than the minimum.

v4l2-compliance: 125 tests passed, 0 failed, 3 warnings for both
single-planar and multiplanar capture.

Fixes: ef834f7836ec ("[media] vivid: add the video capture and output parts")
Signed-off-by: Manuel-Amarillo <manuamarillo833@gmail.com>
---
 drivers/media/test-drivers/vivid/vivid-vid-cap.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b077..95de73fa8c34 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -1053,6 +1053,22 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	default:
 		return -EINVAL;
 	}
+	/*
+	 * A crop selection can enlarge fmt_cap_rect. Ensure that the
+	 * TPG's bytesperline is large enough for the new format width.
+	 */
+	if (s->target == V4L2_SEL_TGT_CROP) {
+		unsigned int p;
+
+		for (p = 0; p < tpg_g_buffers(&dev->tpg); p++) {
+			unsigned int min_bpl =
+				(dev->fmt_cap_rect.width *
+				 dev->fmt_cap->bit_depth[p]) >> 3;
+
+			if (tpg_g_bytesperline(&dev->tpg, p) < min_bpl)
+				tpg_s_bytesperline(&dev->tpg, p, min_bpl);
+		}
+	}
 
 	tpg_s_crop_compose(&dev->tpg, crop, compose);
 	return 0;
-- 
2.56.1

