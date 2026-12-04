Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428325;
	b=lr0jv4/XXb1wcvanXOfg6Sihyu6uNSBiITHf8SWSxw7o5hZv8uWC2ShjMfpxZOCIeXRt
	 ghczrl8pv0IzGrEbIKqgnnM5/lwauaB0O0zI/X2Yrd21wWEAaASpw6aMV2doEODjGm0Lc
	 TNAnHuUVB8BlBon99bVN96jUCeTiGXhCLAkijHst8VKyQGr+mVqB6Pd8T/k7sXb5KX882
	 pf0sGttaBzTXgqKfrmu/Bzk/vGeKbygIisKVlXkCKzYWWkCV791xnVZ/bqvjPTGDDTCMR
	 hPbOnC5RcIDZjsE5yNczWP/itdRDh/873fNewZV2m2vwo5kewRU14/Sgma5sa2aKkwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
	b=bJFR7lyTxcMSaJ54w6Z6/Dtwhd0kqDq6cKmaHoK/9a5F4speIgtF7Ixh+N/01NWyEcf1
	 pO0SXQC3W16dq6eUS7MwcCCYd6+nnK92IywQCvMfnKn3yx7JH4znBWMbiGyKOdy0ut1B/
	 32rO5ja7m0uZcd8F+R9LieF9FLHtSjZIYYibRxnR8NAFDlCC/mjG1pzd+9TfCa0wIMwpt
	 hUCs7Qt1UdyLbFn4GBraoZvp5anYGEYy629SjnMFkuz73YwpEiFZGgBBRu+75hRFVoOaD
	 86Q8qTYj1mxerIr3Gkvjk+1F2+3+tHZt97Ca4PzHRmlhX3M2kDKpLNhNmBxgOaOe/Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C105D606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 23:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C105D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h7gnESaH
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3869f03af6aso1863357eec.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 15:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796428324; x=1797033124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=h7gnESaHuAFrMLckHovgRhG/bKXlmVmDK2HVWTp3fiBh5fZzLE8hM3TQ4eK73gxpWj
         Gp+Mt5wbQpXjyUfWL6stJAywqu6XZjRMZ/kZZbJSjqmirrLg7GhL9tw8+19G6yyWh/Qx
         lDPeZFJErHLggWKPK/g7xBjYOlHpcPqlpLcx2tjARwPiBmAUtP5vV9vvNH1CqJrsATDk
         fEEEeiAi5hzBwT/4nT+ShO5nWciNrUXTlUBhgHGtgvxhUxk4jG+erjDKzZlqdrMijE5f
         A9NovyqF93KiED4NmJIiay6GYJ+S2Nghk4y7PzyvXtkl/nusk+auuyH+GchWjHBvoPXX
         OjaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428324; x=1797033124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/ECHwzZmtbH0UYloM2qo9yyx3XrQOVu8ZMSm1dhoKpQ=;
        b=tBqShy7jzb+SumzmBCAaIp1N5g7roi4BcENm7gS5TQH4fvcj2Rhw2qFPMvx/fRu3my
         N90pYAjRuNA/OrA2ROkP2HpBdxWVa0v0FqPpAIcxCMSr1D6naRlB3ONWVfOPP2o2AlNc
         GP2IzhpOKN6NHyKI1HfIwjafMrqiFWWklwxv3/Tya0VwfCbaxgopv/l689V/+/WZz6Jo
         EV5HXSFtIs+VuOv6uIlgLDmCM+8pHDZfJbw0ZKEiBzhQb4RGRUy6qNWuqX0T1HTaSdEo
         8hjZku9wcrhKg6aR37zreGX92oIp8V9Lm3XSc8PydvIoG+MjlaDz/5XsCn5BrUhyW0k3
         aspA==
X-Forwarded-Encrypted: i=1; AL+hErHiVcaCQ31NWXis7JlJBuaD9AbCbQxe8sxDDBd1UQRshMaL3kT3vksEMrEyPexbmmpuxCt5wTuaXkvR1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHngZ5fGPErAVNUwdhKnV64oFeeh0eU7x3Bn1WBgE5LNthD9UWg
	COXZZCT0UDF/5at/5mtVee2lp2UqoqAp3LZeRTzRPVZ6LuEhGLk+E6e8
X-Gm-Gg: AZFdTZcd4Dv8OAdqmXdwbgCGZuR7mBQd/U++5RIdRlu1g3yPOoceCOw9bNbErSOFWCS
	WM3f1SnierT9EtZRQt13nGUvQJYdD8IHrDvCQzW6I0o8KvxNRULVZLmbNWuWR2v2Y5h86PPhYCs
	fdPuH3jXJwOlCCzCfOI614s3kcEZElx5aKiV+BDBFAqHFG3yXSAmJ2Uokds4eGLvq5jxht5/D/X
	kp6prXKnYRfaCFoy7ohgSUw+C0uBhq5hkBAkBNTrj6Lq/9Og3XsKCeZylTA8ljZdOSb4jJpUu3Y
	wyuJqI04IDMsrhPRlAK04VOzdyzfe9VntTukaXX57afp9jUSEJ5OVCkSAeDhltvw8fSiT0MY3DO
	MD9KRaCI8MVCPho1dKM8fC3tU6N6GD/vOFjmICFBNXFJAbkAgg2UaIpH9F1WEDzXMTzn4EEoOTX
	9cOZhdLui8qIK4wSwZhx60T6WozWZ6Zem2NH5HeHR7XM+9t6RAWdj/87a1ImwD2aAkWk6kZqHCR
	Xf8r3EiyoMSOst5VkG328kMW851A53FsdsPMKVyUg8f8OIOgQU8eGVljv2TSTFDZvRnKvIhMvDk
	SfHuhoTHTRurYfwZc+61P7VfoIZtKRtZcprzd6TpdB/kzhXxealtkP1YeJ1CI+Iea+J9C63b4Kp
	taizU7w==
X-Received: by 2002:a05:7301:f2e:b0:387:3d8a:d7f6 with SMTP id 5a478bee46e88-38742a0b7ebmr5627226eec.0.1796428323906;
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
Received: from flipper.lan (2403-580b-35b2-8--9d8.ip6.aussiebb.net. [2403:580b:35b2:8::9d8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm11499796eec.15.2026.12.04.15.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:52:03 -0800 (PST)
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
Subject: [PATCH 2/2] media: venus: Skip the IOVA reservation when the range is already reserved
Date: Sat,  5 Dec 2026 09:51:39 +1000
Message-ID: <20261204235141.1264368-3-kelvmod@gmail.com>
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

venus_reserve_iova_region() has the same problem as Iris: when the
device tree already reserves IOVA 0 to 0x25800000 for the video codec
with an "iommu-addresses" reserved-memory node, dma_iova_try_alloc()
can't get the range and the probe fails with -ENOMEM.

Skip the reservation when an IOMMU_RESV_RESERVED region already covers
it, as for Iris.

Claude Code (Claude Opus 5.5) wrote this change and its changelog
together with the Iris one. It is compile-tested only.

Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
Cc: stable@vger.kernel.org
Signed-off-by: Kel Modderman <kelvmod@gmail.com>
---
 drivers/media/platform/qcom/venus/core.c | 26 ++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index 7087af32060..07d216e8c05 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -7,6 +7,7 @@
 #include <linux/interconnect.h>
 #include <linux/io.h>
 #include <linux/ioctl.h>
+#include <linux/iommu.h>
 #include <linux/delay.h>
 #include <linux/devcoredump.h>
 #include <linux/list.h>
@@ -385,6 +386,26 @@ static void venus_unreserve_iova_region(struct device *dev, struct dma_iova_stat
 		dma_iova_free(dev, &state[i]);
 }
 
+static bool venus_iova_region_reserved(struct device *dev, unsigned long start,
+				       unsigned long size)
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
 static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state **iova_state,
 				     unsigned long start, unsigned long size)
 {
@@ -398,6 +419,11 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
 	if (!state)
 		return ret;
 
+	if (venus_iova_region_reserved(dev, start, size)) {
+		*iova_state = state;
+		return 0;
+	}
+
 	end = start + size;
 	rem = end - max(start, PAGE_SIZE);
 	dev->bus_dma_limit = end - 1;
-- 
2.55.0

