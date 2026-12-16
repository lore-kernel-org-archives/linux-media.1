Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413519;
	b=zHMXAGzmQ0eBrhvmocDAHG7zUaPVZahxXELm4XsfGQpCsT8QJEsm9n9JjfGF4su1RuvL
	 nSnjofZQC7/KKibeNZNVTxdR9dPaQJ+i1G4d3JD+4zKnJCLoTWBh4ydRoLRbxQM9wyCm0
	 g7RHH/ts6ewdSOb1VgFbjUH6EeXCUpXPhEkk35zWjU38W1Oe71j7Aoe5xEpTknHqouJHb
	 iJmDAVyUYL0NPwRXLw3RzVWxEj0eZVrQxLxDKHjV84B5XsHz2kDcDtD9quM8wzRI2c8vZ
	 Vp73vFtIBR8Y5757caq4ef5DVgSQoxno8idzBjyAyOb+opUAGWi9mOHGQjW6xQZ9E2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
	b=0tXVOVGMP1aGmMq07mZrDEKLXN+qt7dxKpjJK68Jn+DQQXG7zd2b1WQpWAKHkZpazA5h
	 OvGCeAM/uxsXXKMiZ3UBTP/8MW6wWY52J3VbGmLDBvdaX/2JlCoS993lK22i+zbgdWxPK
	 Be6TLfvgJP3F7Ra1sNiBRtr54NgQ5Meuw2PwXh7PpVXa1rwAO/txvxZrR8z0uDYBOVRgZ
	 bS8Xp2sM7OHmGEX9zfLFHG9hjON1RmNFXKgIOq9szVNC6CnPHMxQzNMqoXLUO+T7eDUQp
	 DHY6wIE+0oJWuIjI0DdbBfO8lfvWN7EwsK+WllIabYiL28DAeru49Z96VvQGPMGrcUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT5d1lzO;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF58A606A324
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF58A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GT5d1lzO
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567aacc198so56176266b.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413517; x=1798018317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
        b=GT5d1lzOMvQyk/Uz2NfSBlQ+GTMtcU3l0UqMUILdE/Cx3fP7bPZAXPJ1E9OjgQlWlb
         4noQkLmTZbLa2mMuYUEL4v2IJkCfIB/uKu//dqwwDBP08N/TYddG56BKVtzfrR65v0Qw
         Tda4tAHRt2OjkaGpHf/q6pZ5wCA4K7TrDesazaAuNjBTOPqusY/lWqYjp4sZy44F3rWa
         oBQ9WmMcOe+6EkCKmhm6i0P5bTtWdGjAd7j+bRzPlQDurQjTieUU9u0U/REjcFpX/n9s
         Lx2NtgJqiXm/txa0fcM3gK4799u6Tq2hrT1TRFXBiq6KAA3IzR1/HFApWJBBB+Agqory
         QukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413517; x=1798018317;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nNb59jGja0SoDPdIQIhbeTD+8uwtJccuwbuxNxP+7GY=;
        b=iMzHVA+qVk4vMaHUk8JZkt3jJlKz/CR5gUg18oBLwQ6CepsA/e2F4ZSbz2h5pE8mdB
         yujcSWtbA7v3CxHqlFyJuIHkbrmQ1MliJa/080tz60No3isftdqZO8SBsMsr4oDPF6x1
         CYdLTJMreGvUGP7a3nRFVud0AD+5qk7bqiFKmuS0uhwrDAV9/f7pgmiABtd7ZYmCpN/p
         4NUN1V07bK2ASl/6Zh53Q5Ok9fUxRVKkQrVXlThIC0p8kehINyWEbkFSiOyrdhYfPP3t
         RkVpd+QknEnqT5w8nfLn2NXhOr7JYaCvQA3XXf5O2UgJeAuSP+3PaX5KfHmEGzjKjX3y
         vgpw==
X-Gm-Message-State: AB4q+uHoSkwRcGjklmKH0qeRKs9f6pphSXAHI3QkcWjeK6W3p0zslX7B
	5WCvm+QDuMIflKD1q7q/ggoGvYc6iUcdEgqt399p8L1sIVK5hLOXWVN0
X-Gm-Gg: AZFdTZf3VqeYWGTAysc1nLR8ZKU1xhvwL1reSSo4b67bsRVznN3mgpe/JbKgQ83lA+u
	RmsaW+Bso+I6aPq1KeO5soibxayuJIiAC3JZNp2KSO4Pc5KCv43I839ULe4OGDiD8cmwv8uiz/C
	HRUMLj0hUAEEjj8lWdEaZI42j+nM+PL7kc+cxZEVv0yQzKBZk7f+aPh6gycKnJGrnpI4m9ulQaT
	SHSUqX80ALod2ji0pcchM6fl9SGzkBd+N9ugP1kYNj6DUnUM+0nP9Hl9/bpD3k3xDSeQ3vrugna
	cRFghDjCy5xiMzDT5EXC4qbVxnwrfm/+uFK5JEDJF7CHJTs/MIMFrE59csXjJiZ4FEhhDWYukFe
	grRVsKsRrSi25FnHm9qGqBAXP0lsh7sowcaKNRASkFjpPH00u05JQ9xpqXx7c2e2LpVUal7YhYc
	htx2E0cSmnNKTma9YUrazK+VDUHvSt/cfaIm+uCNQLl3cCJ+1IC5xKvG73dOURSoL+O2SbhYca7
	bxKfONFFtzuF/cFuTxuRVUEpXxZPKetsb/Tt55BUT54HBxMNA2bDcruKVQvkXnqBTaUCHdgwJH5
	JElf6bJXgsLY9f9XiODtfyPJ1mbkVd+TOwZxKd/UbR3Ve5F9ofiT5XRHUJixw0YvB2N4CxSJo+5
	1c19wJlHOp8qviuLV4/OGOTqXqjDjyek=
X-Received: by 2002:a17:907:86aa:b0:c51:37ec:380f with SMTP id a640c23a62f3a-c566e0417a3mr186881866b.0.1797413516902;
        Wed, 16 Dec 2026 01:31:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:56 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 3/3] staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while queue is busy
Date: Wed, 16 Dec 2026 11:31:33 +0200
Message-ID: <20261216093133.148097-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

In vi_s_ctrl(), V4L2_CID_HFLIP and V4L2_CID_VFLIP update chan->hflip and
chan->vflip unconditionally without checking whether the vb2 queue is
already busy.

On Tegra20 and Tegra30, buffer start offsets and U/V plane offsets are
derived from the active flip configuration during queue setup. If
userspace allocates buffers with flipping disabled (start_offset = 0) and
subsequently enables horizontal or vertical flip before starting
streaming, the VI/CSI hardware programs reverse DMA scan direction while
buffer DMA addresses still point to the base offset, causing the VI engine
to write backward outside the allocated buffer.

Return -EBUSY from vi_s_ctrl() when V4L2_CID_HFLIP or V4L2_CID_VFLIP is
modified while vb2_is_busy(&chan->queue) is true.

Fixes: eeb036ab9ca9 ("staging: media: tegra-video: add H/V flip controls")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index d6dd6830e493f..7e091dd421202 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -917,9 +917,13 @@ static int vi_s_ctrl(struct v4l2_ctrl *ctrl)
 		chan->syncpt_timeout_retry = ctrl->val;
 		break;
 	case V4L2_CID_HFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->hflip = ctrl->val;
 		break;
 	case V4L2_CID_VFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->vflip = ctrl->val;
 		break;
 	default:
-- 
2.53.0

