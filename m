Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092071;
	b=ycQa6a8fjojzTQU66badt64oFtM3k5xmQmBDIFz2crMX8NaDrbPo7GafmNDBynIZJpIo
	 GQwroFQHWW1xhko7Laelgp5QzlNG0FyKD5bKOqJvL0vvyMTMUyrRJMxjSEIc5HKtZWroG
	 gnuH8nutxIDqxYX4RZfLfhsUQUho4ZY1tAkeIXbyDg93Udm5Nkd1KvU3SiZMUSBtBYzMq
	 2kry8YL9fTtplAre0K64ZF8RVPRCEfe2LvkpOYaYI/VayZXX4/AzD7dtMFhYzAlXsvdgL
	 IYHrAOIVpkEm5VXbHjhIT1n73BwPMJ5a2c60zcB6oCweIZgyRnjXqOPKvON7iMVu5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092071;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=;
	b=cSthlWtNp3BXYA+gHHWQ3GZfNCwQ4cRfJkOXJ47pKpLQ1ebeGHuFcvkRb1gi+ZnQ8Lik
	 27gXaztigCIiWvTTVkXN4TrkvR6HH2rG9czrG4gG046vZ7dHM3a6s9GN8FBxmMDKrBs8h
	 UV8YxppUep407BmUBku+FTaDUlmSk3q65iqRhoJidijrpjpfemNd9GFAUWFISfAfFdRxr
	 uUloPyuJyG+YvN+LRc2AmwoFsXVkaOFXRj1Pk1l+UVQ/czQg4RllZo6fmK2WGIYbysYS8
	 cruDee8calGz3l1IDkb7540lK634rVtlhaJosUavvi07vVlZyqKnqKvW+YLRTs6iUZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vt60i3PV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OykEQcTt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C9A606A31F
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39C9A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vt60i3PV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OykEQcTt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SFrs3367074
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=; b=Vt60i3PVWo/dft7x
	GbcVEcCqtF2fgxi6o4F91WtShahJkTqW+hyXzukbntfZeNH+gCfst3y3NfDYXXww
	ms8JVTxUl4uLPTFfrgW2rfKfEUL47soIKTPsaD+Qh+5uCvV4cqAqYhtalPD4AbiX
	AT57fVeJhEzL64v8mA2e5Rmk+WuTzoW6G07g1VFQ8hXo1ItiZFQPtrxZXnz2a23j
	kpttY/DZ03G8juR3ayVVuNW4E0PnXZFIABkcGMIx6+tirak3MPJ1kPxEKNjObCaS
	8Z/GiQVCag12mZO9IZ4Fdhxz82+1BVv0+Zq3EO1uEfqL8uTGW9Kqq3M4nYK49yo2
	ipzCwg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0u62q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:10 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f238eedbceso2191660b3a.2
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 22:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092070; x=1798696870; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=;
        b=OykEQcTtzJTg4q7YR3RgT4xAepD36Oq8xtED8bpWpv9yBw8DQar4V4zX2Z35xDijXt
         phfIEC+hRs1R8RpfUATuxMd4blbwsrE/ZzeAWx/yC5E5jkYP8VxX4OMVvTEnO4riAYfA
         tu8yQ4pYZCun61eJLr6UtSlc6E3grpA85LG1Zjk92yci3w/kwCcx9gMhK2wx5GheFUIL
         x+BEOClR5KeO12B1i5LgV95X5FvrcPskKnCbEH9IibbGFq2jqNmeugHNVIVSgKx1R3h2
         Xv7Lm3k69JPUw6vdxd86ML9t8T5/lytB/1x4hNc0ttTfpaS0vpSvnNbExoFj+4fBU3Jf
         wwjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092070; x=1798696870;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jv7nnEzr05Jy+UZP4G1WvAshj4jDkCPlaRAHxz4Dctw=;
        b=PYP2F5PCWnzJvumVliaWhoUH3B/RzBKxlCumMXQqgHVBUQM68Kk20ReHJ1qZUXECI0
         FsRPYT9JqAG373xJSZho4KJb6ArTYYKZX9NfgZIzcpx+j1YUEJuwMcszotBppm85klGH
         ilezAdIfEg83gOfq24+UPGzh4kz6ZCF4jI55bCYt4za4WEvPvkWYDKDB69h8w2x9GhuV
         rUn6QG8Prr3OY5JTmuOnl8CKDp6Ia8B+h0KoL1BJlRRw7KOxRaXP401sZtZc0CR7nm/r
         BRwN8P0vr5qRCKlzVGnxHG1fAXyfF51OiMXHL3XbLciC8A3XmqDdbcToZUw+JQybK5MG
         O0AA==
X-Forwarded-Encrypted: i=1; AL+hErGSfCH1f4cdihKh2cyNEW8zd0Yayb5CBAfg2xYyaobDRD+pMbB/2FqK5g1Daq7O/k5Popk7PR5ePeI4HQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjM+Jef7b1DSSe5zc0FPAgREEjDvrwglp/SVkL83rwi43PGNcx
	tf1Sx6saxVZpVbWOiX6g5mGDjQWpacCbAmOopiG/V7XKmSebuIP0Zbdsb0FeZI44e4MetSw8emi
	u5+sxXFWapQrDhO4vwzhHFvdRDKwWsVkEwn8IUjgYqyEtP9Bo1pxxxKhQceN36irglmgVLPonbQ
	==
X-Gm-Gg: AZFdTZfH47c5YJ6cRxeM7Z3BWZSxrB3PT44IKvN6Hi7h0vPT7wvZd+AzgbI8aVg4y2g
	yqCvussnlXJxKl4S1WpRzPpRm/bhUA3W29sy7m0kcwL+hBcqVLce2OpMl2bFRTsi/i09ornHEXn
	McRM5OOh7641sNmjZ7DrSw8SReCzV1HMmuR3FlknXUQNzucSSIMYHTGWlctC4DdP40grQdj9lMv
	DWna3JjUcLyHO2nEXTm14XxHYd4D/pfRhzr8dzV2ipICB45PiTl60qlXk+GxH+jMaOnURyndncH
	Ppcqqbib35COv6Pa86e1YAK7xDRIfIqZc6645enqJgc2JLcJCCkxfDpynB1IcJi3JrjThabEwfX
	cVraCur/7C0WPQsozYmdCCw+EYxpZMUxVTk4etVbaResgPhFLznFifJpqRUjpmMH7mFz8RXR6ky
	1cSKiWX19qpLPYyXeojf0=
X-Received: by 2002:a05:6a00:3409:b0:8f2:4952:ad11 with SMTP id d2e1a72fcca58-8f274d9266amr6870426b3a.42.1798092069836;
        Wed, 23 Dec 2026 22:01:09 -0800 (PST)
X-Received: by 2002:a05:6a00:3409:b0:8f2:4952:ad11 with SMTP id d2e1a72fcca58-8f274d9266amr6870403b3a.42.1798092069338;
        Wed, 23 Dec 2026 22:01:09 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:01:09 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:21 +0530
Subject: [PATCH v4 21/25] drm/msm/dcp: Add DCP power provider
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-21-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=12047;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=JXrzoTR0attpQNI2aksGIgO4ubcLCllyZ8Vj2vsfavQ=;
 b=zPpF19wAa1EyP9H3NoGtH4GRq0Y3plofWFkhqvKsJuASyxjzbXS350oo3XotB6aHFLxF88xFJ
 SbMar9CnCgQBIQXG49xgTbNp2MNUyJnIvMZ1JEgvedx3oesTV7k9v7H
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX+QyBYkDhg9zj
 RUIktbHAF8XWcgZYnukJYHO/ykWERwEf1gbwst0KQgN2M4MrZU2+cgw5XAEoWPZSvNzwhsNZSe9
 HkV6AfcKJsf0cxjdJO6/4RdXdK1Bo/qEZjl5MCX3r0yCeLjeGu4/nBwwfhMI7ZgPwTNrVGBfDx/
 9e4NWYi1yjvc6UV2kjTat84HcpGPbQPntXUAV9gNYQ+Gi9FXoDfuSZAGIDdKgOYnKD+NTEJXV1H
 iAufhlIoRlRSsmgH/dbi1/zsc5k1RH86JJqAGwdovFg86VhB2yAmQC/dG8fI+SGtF6LAqCNzlvp
 oVQi0x7PZ32d8CODnN8Cy+MxOmOHNu3CC0PDOXTT6JaUeoDXxjXBSJXw1ZJtsf5w3gvp2TQEbco
 +2vpK+BJeUt3LM1+4Xsn/d9+Day8S+UnzN8XQnBglM/1li38a5OWQ8KEiNMFqq5pFrMigIwDwYn
 nAuCnr8wz0ohxrPCAgQ==
X-Proofpoint-ORIG-GUID: 2_KpTUKZyMHNuEftTp44xx1vfuh4bjbu
X-Proofpoint-GUID: 2_KpTUKZyMHNuEftTp44xx1vfuh4bjbu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX/ZC0uo0nGo8H
 eBIyvVymSAlYaE8W/zXASjPWNrjpD30Rjq2yW9FhRMwpLFpLfM1KwBfAKTi0txiAWn9/3B4824n
 7fPfVmJbAuuIRonMRD/8T5FTwvB31Xs=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2cb526 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Q2OJCK97k_zmqEAZYrsA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240023

Add the platform driver for DCP IPCC power notifications, generic
power-domain setup, and suspend coordination. Build it under
DRM_MSM_DCP with the required mailbox support; the VirtIO function
driver and provider registration follow in the next patch.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Kconfig         |   2 +-
 drivers/gpu/drm/msm/Makefile        |   1 +
 drivers/gpu/drm/msm/dcp/dcp_power.c | 358 ++++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_power.h |  17 ++
 4 files changed, 377 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/Kconfig b/drivers/gpu/drm/msm/Kconfig
index 4d678a8074fc..8a320d0a30e2 100644
--- a/drivers/gpu/drm/msm/Kconfig
+++ b/drivers/gpu/drm/msm/Kconfig
@@ -117,7 +117,7 @@ config DRM_MSM_DPU
 config DRM_MSM_DCP
 	bool "Enable DCP firmware-delegated display support in MSM DRM driver"
 	depends on DRM_MSM
-	depends on VIRTIO_MMIO=y && QCOM_IPCC=y
+	depends on VIRTIO_MMIO=y && QCOM_IPCC=y && MAILBOX
 	select DRM_MSM_KMS
 	select DRM_BRIDGE_CONNECTOR
 	select DRM_MIPI_DSI
diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index ddda5f665462..b6b6368ea227 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -85,6 +85,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_power.o \
 	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.c b/drivers/gpu/drm/msm/dcp/dcp_power.c
new file mode 100644
index 000000000000..55b27256029d
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.c
@@ -0,0 +1,358 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * Qualcomm DCP power and IPCC notification support.
+ */
+
+#include <linux/completion.h>
+#include <linux/device.h>
+#include <linux/err.h>
+#include <linux/interrupt.h>
+#include <linux/jiffies.h>
+#include <linux/mailbox_client.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/of.h>
+#include <linux/of_platform.h>
+#include <linux/platform_device.h>
+#include <linux/pm.h>
+#include <linux/pm_domain.h>
+#include <linux/slab.h>
+#include <linux/spinlock.h>
+#include <linux/virtio.h>
+#include <linux/virtio_ring.h>
+
+#include "dcp_power.h"
+
+#define DCP_POWER_NOTIFY_TIMEOUT_MS	10000
+
+struct dcp_power {
+	struct device *dev;
+	struct platform_device *virtio_pdev;
+	struct generic_pm_domain genpd;
+	struct mbox_client client;
+	struct mbox_chan *power_chan;
+	struct completion power_notify_done;
+	/* Serializes power notifications and their completion waits. */
+	struct mutex power_notify_lock;
+	/* Protects shutdown and response-queue state shared with IRQ callbacks. */
+	spinlock_t irq_lock;
+	struct virtqueue *resp_vq;
+	int power_notify_irq;
+	bool irq_wake_enabled;
+	bool system_suspended;
+	bool shutting_down;
+};
+
+static void dcp_power_mbox_release(void *data)
+{
+	mbox_free_channel(data);
+}
+
+static void dcp_power_handle_rx(struct dcp_power *power)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (!power->shutting_down) {
+		complete(&power->power_notify_done);
+		if (power->resp_vq)
+			vring_interrupt(0, power->resp_vq);
+	}
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+}
+
+static void dcp_power_rx_callback(struct mbox_client *client, void *data)
+{
+	struct dcp_power *power = container_of(client, struct dcp_power, client);
+
+	dcp_power_handle_rx(power);
+}
+
+static irqreturn_t dcp_power_irq(int irq, void *data)
+{
+	struct dcp_power *power = data;
+
+	dcp_power_handle_rx(power);
+
+	return IRQ_HANDLED;
+}
+
+static int dcp_power_send_notify(struct dcp_power *power)
+{
+	unsigned long timeout;
+	int ret;
+
+	mutex_lock(&power->power_notify_lock);
+	reinit_completion(&power->power_notify_done);
+
+	ret = mbox_send_message(power->power_chan, NULL);
+	if (ret < 0) {
+		dev_err(power->dev, "IPCC power notification failed: %d\n", ret);
+		goto out_unlock;
+	}
+
+	mbox_client_txdone(power->power_chan, ret);
+	timeout = wait_for_completion_timeout(&power->power_notify_done,
+					      msecs_to_jiffies(DCP_POWER_NOTIFY_TIMEOUT_MS));
+	if (!timeout) {
+		dev_err(power->dev, "IPCC power notification timed out\n");
+		ret = -ETIMEDOUT;
+	} else {
+		ret = 0;
+	}
+
+out_unlock:
+	mutex_unlock(&power->power_notify_lock);
+	return ret;
+}
+
+static int dcp_power_domain_on(struct generic_pm_domain *genpd)
+{
+	struct dcp_power *power = container_of(genpd, struct dcp_power, genpd);
+
+	/* System resume notifies from the parent after device IRQs are restored. */
+	if (power->system_suspended)
+		return 0;
+
+	return dcp_power_send_notify(power);
+}
+
+static struct dcp_power *dcp_power_get_from_vdev(struct device *dev)
+{
+	struct device *power_dev;
+	struct dcp_power *power;
+
+	if (!dev->parent || !dev->parent->parent)
+		return ERR_PTR(-ENODEV);
+
+	power_dev = dev->parent->parent;
+	power = dev_get_drvdata(power_dev);
+	if (!power)
+		return ERR_PTR(-EPROBE_DEFER);
+
+	return power;
+}
+
+int dcp_power_notify(struct device *dev)
+{
+	struct dcp_power *power = dcp_power_get_from_vdev(dev);
+
+	if (IS_ERR(power))
+		return PTR_ERR(power);
+
+	return dcp_power_send_notify(power);
+}
+
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq)
+{
+	struct dcp_power *power = dcp_power_get_from_vdev(dev);
+	unsigned long flags;
+
+	if (IS_ERR(power))
+		return PTR_ERR(power);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	if (power->shutting_down) {
+		spin_unlock_irqrestore(&power->irq_lock, flags);
+		return -ESHUTDOWN;
+	}
+	power->resp_vq = vq;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	return 0;
+}
+
+#ifdef CONFIG_PM_SLEEP
+static int dcp_power_suspend(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = enable_irq_wake(power->power_notify_irq);
+	if (ret)
+		return ret;
+	power->irq_wake_enabled = true;
+
+	ret = dcp_power_send_notify(power);
+	if (ret) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	power->system_suspended = !ret;
+	return ret;
+}
+
+static int dcp_power_resume(struct device *dev)
+{
+	struct dcp_power *power = dev_get_drvdata(dev);
+	int ret;
+
+	ret = dcp_power_send_notify(power);
+	power->system_suspended = false;
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	return ret;
+}
+#endif
+
+static const struct dev_pm_ops dcp_power_pm_ops = {
+	SET_SYSTEM_SLEEP_PM_OPS(dcp_power_suspend, dcp_power_resume)
+};
+
+static int dcp_power_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	struct device_node *virtio_np;
+	struct dcp_power *power;
+	int ret;
+
+	power = devm_kzalloc(dev, sizeof(*power), GFP_KERNEL);
+	if (!power)
+		return -ENOMEM;
+
+	power->dev = dev;
+	init_completion(&power->power_notify_done);
+	mutex_init(&power->power_notify_lock);
+	spin_lock_init(&power->irq_lock);
+
+	power->client.dev = dev;
+	power->client.tx_block = false;
+	power->client.tx_tout = 0;
+	power->client.knows_txdone = true;
+	power->client.rx_callback = dcp_power_rx_callback;
+
+	power->power_chan =
+		mbox_request_channel_byname(&power->client,
+					    "dcp-power-tx");
+	if (IS_ERR(power->power_chan))
+		return dev_err_probe(dev, PTR_ERR(power->power_chan),
+				     "failed to get DCP power mailbox\n");
+
+	ret = devm_add_action_or_reset(dev, dcp_power_mbox_release,
+				       power->power_chan);
+	if (ret)
+		return ret;
+
+	power->power_notify_irq = platform_get_irq_byname(pdev, "dcp-power-rx");
+	if (power->power_notify_irq < 0)
+		return dev_err_probe(dev, power->power_notify_irq,
+				     "failed to get DCP power notification IRQ\n");
+
+	ret = devm_request_irq(dev, power->power_notify_irq, dcp_power_irq, 0,
+			       dev_name(dev), power);
+	if (ret)
+		return dev_err_probe(dev, ret,
+				     "failed to request DCP power notification IRQ\n");
+
+	power->genpd.name = dev_name(dev);
+	power->genpd.power_on = dcp_power_domain_on;
+	ret = pm_genpd_init(&power->genpd, NULL, true);
+	if (ret)
+		return dev_err_probe(dev, ret, "failed to initialize DCP power domain\n");
+
+	ret = of_genpd_add_provider_simple(dev->of_node, &power->genpd);
+	if (ret)
+		goto err_genpd_remove;
+
+	platform_set_drvdata(pdev, power);
+
+	/*
+	 * Do not let virtio-mmio enumerate its registers until the power-domain
+	 * provider is available. Attaching the child to this genpd performs the
+	 * initial IPCC handshake before the virtio-mmio probe runs.
+	 */
+	if (of_get_available_child_count(dev->of_node) != 1) {
+		dev_err(dev, "expected exactly one VirtIO-MMIO child\n");
+		ret = -EINVAL;
+		goto err_del_provider;
+	}
+
+	virtio_np = of_get_next_available_child(dev->of_node, NULL);
+	if (!virtio_np) {
+		ret = -ENODEV;
+		goto err_del_provider;
+	}
+
+	if (!of_device_is_compatible(virtio_np, "virtio,mmio")) {
+		dev_err(dev, "DCP child must be compatible with virtio,mmio\n");
+		ret = -EINVAL;
+		goto err_put_node;
+	}
+
+	power->virtio_pdev = of_platform_device_create(virtio_np, NULL, dev);
+	of_node_put(virtio_np);
+	if (!power->virtio_pdev) {
+		dev_err(dev, "failed to create VirtIO-MMIO child device\n");
+		ret = -ENODEV;
+		goto err_del_provider;
+	}
+
+	return 0;
+
+err_put_node:
+	of_node_put(virtio_np);
+err_del_provider:
+	platform_set_drvdata(pdev, NULL);
+	of_genpd_del_provider(dev->of_node);
+err_genpd_remove:
+	pm_genpd_remove(&power->genpd);
+	return ret;
+}
+
+static void dcp_power_remove(struct platform_device *pdev)
+{
+	struct dcp_power *power = platform_get_drvdata(pdev);
+	unsigned long flags;
+	int ret;
+
+	/* Unbind VirtIO and its function driver while IPCC is still available. */
+	if (power->virtio_pdev)
+		of_platform_device_destroy(&power->virtio_pdev->dev, NULL);
+
+	spin_lock_irqsave(&power->irq_lock, flags);
+	power->shutting_down = true;
+	power->resp_vq = NULL;
+	spin_unlock_irqrestore(&power->irq_lock, flags);
+
+	if (power->irq_wake_enabled) {
+		disable_irq_wake(power->power_notify_irq);
+		power->irq_wake_enabled = false;
+	}
+
+	of_genpd_del_provider(pdev->dev.of_node);
+	ret = pm_genpd_remove(&power->genpd);
+	if (ret)
+		dev_err(&pdev->dev, "failed to remove DCP power domain: %d\n", ret);
+}
+
+static const struct of_device_id dcp_power_of_match[] = {
+	{ .compatible = "qcom,dcp-power" },
+	{ }
+};
+MODULE_DEVICE_TABLE(of, dcp_power_of_match);
+
+static struct platform_driver dcp_power_driver = {
+	.probe = dcp_power_probe,
+	.remove = dcp_power_remove,
+	.driver = {
+		.name = "qcom-dcp-power",
+		.of_match_table = dcp_power_of_match,
+		.pm = pm_sleep_ptr(&dcp_power_pm_ops),
+	},
+};
+
+int dcp_power_register(void)
+{
+	return platform_driver_register(&dcp_power_driver);
+}
+
+void dcp_power_unregister(void)
+{
+	platform_driver_unregister(&dcp_power_driver);
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_power.h b/drivers/gpu/drm/msm/dcp/dcp_power.h
new file mode 100644
index 000000000000..9fd8575f3dfe
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_power.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DCP_POWER_H__
+#define __DCP_POWER_H__
+
+struct device;
+struct virtqueue;
+
+int dcp_power_register(void);
+void dcp_power_unregister(void);
+int dcp_power_notify(struct device *dev);
+int dcp_power_set_resp_vq(struct device *dev, struct virtqueue *vq);
+
+#endif /* __DCP_POWER_H__ */

-- 
2.43.0

