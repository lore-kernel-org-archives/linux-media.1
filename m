Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428319;
	b=lm2Miu9PW5tVECIlWVXmdbWPnEF06UhYOPaXGZT1mTY00dYPCddHpQosdQ9blgOF/0rg
	 kgm6gUEpyexG59HPK9wfEjn0rhQMTEuJS+FZi0h0u23D8c2GB0JmUCAj/O4SfP1SVcZuQ
	 pG+sjhZLA0410fdh5ocAWQR2gOoc9meCXR9dy6Gfc6yJxAmX0JhlPfpsCdyv6/QeIi6UN
	 B1RtjMNExYIeLDSrhV5F9BCH7p1aKK02ekTUutzwmm4r7FCq4WnLMoKnQ6xu07DtxT1XQ
	 u+FluvH80d+xKt24exox68zGd1mB1BBbFsckp6bMZjOYacSv163B8SwuKHYO2YoGCUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58UvdGmdXZoajy25B0gzxvsYJhl+xpbjRnp6FOdpOAg=;
	b=JGJTHmEbaaGdYhYwwsUTD/g3PuzyE2DqgHLeQPOyJDE5kWMm6zAqmrVsOpEwWLcj91Jl
	 RPkBkPpAH+0rVblaGfkJkK7ECaH/SWYg9rBaswug/3KBX1/D7o7m94EmBCfQgnFxyxDCw
	 21dUwTJ6ev9QxBijkMelWuqv2cN6fjbi3RmFue97FOBw0KvIz3ej5d5dtXKQT5nn1dI+X
	 hkzKlZwKfEOnjc2xDRdpQha+0Oks9ItCwVMz+5mdkJTB+12WjSH4VqFnSnLmwUTmSgCsF
	 ovTqKFVdnaVv/dTp0w4kvFm2cf/9TVXKAGxvARlCUR6Rm0b78bLbUI8IAGtZ/wFHl2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUhnaakR;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB25606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 23:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUhnaakR
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3282db206d3so887325eec.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 15:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428319; x=1797033119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58UvdGmdXZoajy25B0gzxvsYJhl+xpbjRnp6FOdpOAg=;
        b=AUhnaakRGGtu/HnOvJjQih16+xbzu43KiPBk5J3/FFIPeAJ98wTIABCVOCr/zsb+ig
         tX77f+i3HxswwhfcibI4yGi3ucUtzSOcf9oAGs9PXdUq+g7vgz/QBnDm5KMXoxDk/XbP
         6aBY5CaLJHgr0Xyv2QW4FcaW1Mf+c5goZ3GadiQhjf+nnkafECFs2BudPj2veNiheHFv
         Y8TwFzg0N6aKKXvtienIghBLkR3Wf1oAVy63271N5b1fKb8GzAfa9CNHnRQXq32kYpBZ
         S1rr3iyYkgVupDaQioz9/8y9JAed+7FiE9GpiGSn8u1yl6FJFZ3hoAnM8i9OMbdGq9hq
         SJyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428319; x=1797033119;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58UvdGmdXZoajy25B0gzxvsYJhl+xpbjRnp6FOdpOAg=;
        b=ostyBmHNzvgpFIkyfFvRq5qn6xMsFjwWN/Cky3kMuRdYd+LhdDb+8Iy7odxF4t2+aP
         iND6fHsmzdXLf8S/109FNW+QAv1BKewH8+m9xUc7Gd2h3R1XFM9MQhGHvqP1wahvQfqV
         lLDi9egVkGUT9ivQQGS7z3W9I2Z+DTjgBym6jkwEMLzoOwJV+cBM1gZ3ZH694JMNSrOc
         P9kRAK91Y52my/kfeO/I9uBtcfr7WVYY52dqKWnfdOcHypYjiInKEf3NGJlsLPaqrLi4
         eW7XKUkn9+dQGwOAfQV4cKjGqo4VSUUjRPu3d42u4Ih0twQHC4FQAo1aFw8eBmeKEsMt
         dA+A==
X-Forwarded-Encrypted: i=1; AL+hErE3HL6WNehio7OMLQZ9U1gmznAIslZTJFGq2cGhnoGzUzU/4u7ij1UlI9f/1B2FmnLUHuPHWGy/ClfJDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uF/n302QB1P5a+d9uwYDB/6e5r+Hm8r6MiVgPAfrjFxToFBJXkI
	y+AiFgcCvlWw6I2JVFsrFo+25HRznQ+symxngZP/tLrS1KvJvccEnnxo
X-Gm-Gg: AZFdTZcIAcDvWMHIxY33kEgdBRkShs2QJQFQLbeV9sU/Lc6SvNTpjWsJDN8zpRim7sH
	j5Tmu1AquF7BNSmzFa9gorMyDnw1HAVu27+3u0rqzZk57oV7rA2zio/vowRsbIa01hOPH3qvDAV
	s4iU1gT80cne5/DRhp57Nq7lf7qD+bRe+rr8NMhtyN0a8tFcW9jHazoOnR3AUFgkBUvcWXcFyIQ
	kUNBj+F8mW9HuW47pwXdBJBUJeaDDnKIgQ7G0BMTMAFfT4TBjydd6yTyxd1qnpwg59yJJ1R83nN
	0zItKjeK7qjjtmmhcK0cwN1IxbNWP0ghDW6WYFcABkq63K39wyXl3YZf6lJ9kGTrc3TuqL4zxsL
	+Ng0VaELHO1NMi56L5fHfZO/qTXn2p3Ryxzdx6bkRyb4zYywUIUu36mi0pg/BQhQYCCAwz+pHbX
	Ztw4UKe32k2gMt4M2dt2vuIxYz8O5o/UqsYoIS6OX7zYIGpM9Yefdtqg0+W44Kjg3gbL1dA/rGS
	ET0zpeHEa7ZVmUugXfZ8Fz1du2220AShsWmia5ksxP3vrfi0er21BPrUMU/wx9ZFfsgTTI9OMdg
	ppK8QyJNxTtK6bzXhcaMP2ygKr/sRdUPnYT3kJXy6A7aE9nSjN1qg0HeacGrHDo1EnmzuXhu3wO
	f/U19
X-Received: by 2002:a05:693c:83ce:20b0:385:ce95:2e14 with SMTP id 5a478bee46e88-3875216af6amr3321933eec.30.1796428318632;
        Fri, 04 Dec 2026 15:51:58 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm11499796eec.15.2026.12.04.15.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:51:58 -0800 (PST)
From: Kel Modderman <kelvmod@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Kel Modderman <kelvmod@gmail.com>,
	Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: iris: Skip the IOVA reservation when the range is already reserved
Date: Sat,  5 Dec 2026 09:51:38 +1000
Message-ID: <20261204235141.1264368-2-kelvmod@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261204235141.1264368-1-kelvmod@gmail.com>
References: <20261204235141.1264368-1-kelvmod@gmail.com>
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

iris_reserve_iova_region() allocates IOVA 0 to 0x25800000 with
dma_iova_try_alloc() and fails the probe if it can't. A device tree
can already reserve that range for the video codec with an
"iommu-addresses" reserved-memory node, as the firmware device tree of
the Radxa Dragon Q6A does. dma-iommu then keeps the range out of the
IOVA allocator, so dma_iova_try_alloc() fails and Iris does not probe:

  qcom-iris aa00000.video-codec: probe with driver qcom-iris failed with error -12

The range can't be used for DMA mappings either way, so skip the
reservation when an IOMMU_RESV_RESERVED region already covers it.

Claude Code (Claude Opus 5.5) found the cause, and wrote this change
and its changelog, after being asked why Iris stopped probing on the
board after a stable update. I reviewed the change and tested it on a
Radxa Dragon Q6A with v7.3.5 stable: Iris probes again, and H.264,
HEVC and VP9 decode with no SMMU faults.

Fixes: 200473c198b2 ("media: iris: Fix iova allocation from restrict region")
Cc: stable@vger.kernel.org
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 drivers/media/platform/qcom/iris/iris_probe.c | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 41dec90f3e2..65fd5e993ab 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -5,6 +5,7 @@
 
 #include <linux/clk.h>
 #include <linux/interconnect.h>
+#include <linux/iommu.h>
 #include <linux/module.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
@@ -158,6 +159,26 @@ static void iris_unreserve_iova_region(struct device *dev, struct dma_iova_state
 		dma_iova_free(dev, &iova_state[i]);
 }
 
+static bool iris_iova_region_reserved(struct device *dev, unsigned long start,
+				      unsigned long size)
+{
+	struct iommu_resv_region *region;
+	LIST_HEAD(resv_regions);
+	bool reserved = false;
+
+	iommu_get_resv_regions(dev, &resv_regions);
+	list_for_each_entry(region, &resv_regions, list) {
+		if (region->type == IOMMU_RESV_RESERVED && region->start <= start &&
+		    region->start + region->length >= start + size) {
+			reserved = true;
+			break;
+		}
+	}
+	iommu_put_resv_regions(dev, &resv_regions);
+
+	return reserved;
+}
+
 static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **iova_state,
 				    unsigned long start, unsigned long size)
 {
@@ -171,6 +192,11 @@ static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **
 	if (!state)
 		return ret;
 
+	if (iris_iova_region_reserved(dev, start, size)) {
+		*iova_state = state;
+		return 0;
+	}
+
 	end = start + size;
 	rem = end - max(start, PAGE_SIZE);
 	dev->bus_dma_limit = end - 1;
-- 
2.55.0

