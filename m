Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611338;
	b=2czVifFki11eW17Q2+WzY6GKpBn8jGpRrRVcRQvqgooVivNTN8J8mscmtcoXTomFo/Gm
	 nUgZNYqMKe86jf5yZXT7pqo76rgqlCLdM/1fxNb31uSTI5yhz0DhWP54f5sZOKTuVval9
	 +tYM7dKCixl6CyjG/PukkWr+gGCr7uNjY8uB76W96a24u1SCxDzvS7rI4MPn5P/U30qKT
	 pk5RfzzWk6R+YNcZ4lmN6dgzHYQ2zS9Z54QjQGrSqfYYI/egaMJ34KxjvBOep8u4I8JVz
	 JNWnbVFtxdp33C8wjbzbUSR70vUdOB5n61eOJEDUqndKV0JHJniSqqfrsVlM8md/4Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
	b=GxGUXMXB37JrnTr81QtFyW+7kX+plfyy+2ERxp+cQL/9Ln6HE5QOeqhoiFK+61fbvGJA
	 8bbijmRj5IRC/dWaDtL4PWqO+ZrurDCr2Sq+sVGIwB/35Mssl6zkJXvLZN3iHR9p1Xgz9
	 OolyEdoyKDr1+lwxns+sb4T3/EN1lco3AEBKbpPC6PXBAOGSD+aps9cmEPkN52alpb13k
	 zMTDFK9E6R1Zx75kgHw5Fv5vEM60D8Qubw1dxg+NTHQzi4o9m7bRn8rd3P4ry4BIQtTrO
	 uj7SRcfTVKhMmt4FBRzLgQ87oT/qcTfM2v9zCL30hJQn4QZFp/4cDQICASUsDbcHFkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P7aKbuMx;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A35606A684
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A35606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LzndK2x+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P7aKbuMx
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU2Z2Nu925667
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=; b=LzndK2x+PtnzTX1+
	bCIlBEgtpWH8IYc/Nyb35scOyF/U5MtlOs/aJnVH8YS2Ns/alu1TZxXS9BfvoPdz
	OQ/ukS6wnRR79mnmBfAeMegvVTfLjM4jpGUXeg47pBoDaHs8RYgHQdfXKpVRnAEv
	dSye6ZD2HYNOYOaNF9W3SVlvxzAv7NnLUiJRCwWPwIouxSJjFI0+CAfNSerzeyiO
	/Y8jbbaOpjRhvbWySyRMGSiU6IXPbalLjvHOtdFAahVsmPHvkvyjSpzoHPr1ahl+
	SvzZS9XNFwNpKykNCJXpOXdeORHMt1IEQ6YPC2y/I2DMHaypC7Lt0uxcYsxkEc9W
	PV2P3A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40kpu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:37 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bbb34bd09aso7544246a91.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611336; x=1799216136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=P7aKbuMx84hEUDICYK7D9ip/+GEA131+Ypdt/8gm7mslOQjoXj7YMPHVNi8UDscRBw
         TZS4LuTsAEKZl7rK39/CfLjkeIoeKZxTzXAnKgssfD3Fuj2wZUuoNA8nVBuTEqA1HuNE
         xT5dzTdMYif6xINWwApUi7go11B8es3OnmCBRsoYusXVPFF2bC+Ylfa2l2KH53SYpaFT
         Zpk3jvV7n0TjQjWbNORPaexHKuEGxXE9JvZliIrScqI8wZBuKV+o3wNXvvpE0UDfgCne
         9pMqeD+9adgKL9NxD6dQKmV4Jxh9SZCv4D70Q//dJk7fdPKvyfsHXS64mMV0g5dpu2tT
         u9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611336; x=1799216136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leTYqn0X3lAUVVBl7YoUXsxzYQz0pQvGOJcrDkNMllM=;
        b=ySUNb0V7fnDQq3U1FEs9WR84fPEoZ9rQvUX4JAWVA6uPHtAVGy0X6T1kZ2zuVRh2Gf
         4lwRz41ho8B3Z0QzRbtQ7ck3t5l+yFDxVN6XZCE6C27T0kp6LRov74AhrfWkO7fZ8ww3
         r2hmcw852bnvos7P/+3e3GgSmmZn0mbgj7NzTVzlL6lC3NJipqGpCLG6cj9qIa+CMcJD
         LtvIhUWSlvlVNQ1u90Mh2Eh3qkTXLxx9sVo9KZeSMNNjJC3OiEvTviDHQXwTn9760U+w
         MhSW6pWwpZMODgFRnzj7Bax8SPUK2NtntPss/ajvIKO579Uz4+PVzmIRmtl7ELEKbPqO
         Xezg==
X-Forwarded-Encrypted: i=1; AL+hErEN8qejYkWh3gHIe1EFRoj5nGvGNj1DOarC8UkEMLf12fgHkiSwajKpM93guoJXBtXQPoHZsgjW12I/vA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkL/bxUc4YxV3lHMmmtkXze2Voedju1Ii13jb9/s3thR5SsdAF
	bQA9Du6RRcm7ERvl6i9ecxvK0mH6r6++/8iRG71UjRL6KhFwG9WqCxJ4sJuh4/Np7pAewULPB3l
	WnC0rQnVWJujzjIOrvC9MRLZHV8g9OUVtx4la5nlo7pcgrTNwcGDk0vYyx8MK7Pm98A==
X-Gm-Gg: AZFdTZemgONVlnKXb0P0fRSA0ACpDaMfxQh6sC5ZaBFrTu9bk7jnHIhCKwy0EXvGu0Y
	WbBdp3qyAw+VzxdHfbS23+kD+tslNNHHvMyk+XYU2bb9u+YX6ac6NKTYNvkjz9IBKGYml6KMk6B
	4dTsyF0RZ2ud71LHUG9LbhC/nPAn1zXz4etimwr2hz0WP+YBT7BZeiRX5ZauGAS4GqBGgMSg57y
	dvqDHcJFY1DfYcZo25mFOC8Q6E0/4Sp0MmhE8RQmtbTMioZ4N5hKmJ78mxV5Lke13w+nyU2SNCj
	R0fPUeRRw5otgbhFMrDzEixwTiP7Vk3O4Iq2YAjLeMTIO9YJ/S4/+iYEYv/gltIa6zmxs+KlCbK
	yLvOrJDIpRXj8HU5K5wWS65OqDtUyqoMLKjbfG8eDAm070opVB+reP1bgfMjXoJEqk74NjeY1tG
	TAawPhjIlgYeo9Evti97Y=
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17154026a91.59.1798611336107;
        Tue, 29 Dec 2026 22:15:36 -0800 (PST)
X-Received: by 2002:a17:90b:4acf:b0:3bb:f047:8ac0 with SMTP id 98e67ed59e1d1-3bbf0479f2dmr17153971a91.59.1798611335615;
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:35 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:49 +0530
Subject: [PATCH v5 15/25] drm/msm/dcp: Add DCP encoder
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-15-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2725;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=cqxqXxDeu6/EytWV/zoYMaQ2AGKtrpSIKLC4sRCGmHc=;
 b=EoTzhNjsP0XqxLJrUGWDFRawNgzBC6r/BkEMu356vjj+sWDy2xyJy2CN3ag+T40xe30rtZE5g
 hYGSYFpDbRKAccKicmIsJSONMBsOmHOFsh3r0Mb/YOCTIHamzDsVeXy
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX15ZsLo+75AZp
 G7wg36hDPF8CnIjsLMVZBH2atW6j/7yeXEK9S74SEB8UQ9a8UttBZxlYgBT0nKcBTOVJzsh2Sac
 r9HLV6bjt/CACxBKWnq8raaUsFzo/1M6V/ax0lUhkIkfFSH3GtvVb/K02esm3zxTotKdzXqmDfX
 xoCz5OJ/Pujd9fp4kEK0I8HKeSEtRHBNtoW/orUBIQ43dzhSrjXN8PPRyxjBWP4YWtTd7jy9jWY
 tz9s9vCRC5Vm2W2Z8Cnv+0K5/UnpwBGOj0Fq5Wp25qKDk+ZoyHDCmRmOKbeCBwn9CYiAz1UATYi
 knjryaTgexGkk7ciriIjzKXYtMKoPbAD6ypThaYTdv1wD0rTVD7eq0GYufgWjqGN9tEdFvpmWyK
 n4sMP4NzchFgFS+K28zMUjXpNh+X8Y4zJt7rm5K35lYZR1VtRb/AeHbjoW1kRyYj9wuMX6K8EC0
 rUaDWE7mpZM343MYfBg==
X-Proofpoint-ORIG-GUID: tNErkGAs3r8ovnIgrZrYFztt6HYH6vpZ
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34a189 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=qqiwZq75wgHyRPlt0ZYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX0g6b3UHZm154
 VqzW3890Mrtm+ljnmBROwWs+QIfG+zjGZzeWc6WkFcYl2Q3gZrmAbLv2tKp0FgJdVQaaBvNqaj6
 XWi3mGma5XZVoh4AmOuasJ02gEEynSI=
X-Proofpoint-GUID: tNErkGAs3r8ovnIgrZrYFztt6HYH6vpZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Create the DRM encoder required to connect a DCP CRTC to its
firmware-backed output bridge. The encoder must fit the existing MSM
DRM object model while remaining independent of bridge discovery and
KMS registration.

Implement the DCP encoder wrapper, allocation, and DRM object
initialization.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/Makefile          |  1 +
 drivers/gpu/drm/msm/dcp/dcp_encoder.c | 29 +++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_encoder.h | 16 ++++++++++++++++
 3 files changed, 46 insertions(+)

diff --git a/drivers/gpu/drm/msm/Makefile b/drivers/gpu/drm/msm/Makefile
index 2c3fe86322e5..795f70f65b22 100644
--- a/drivers/gpu/drm/msm/Makefile
+++ b/drivers/gpu/drm/msm/Makefile
@@ -84,6 +84,7 @@ msm-display-$(CONFIG_DRM_MSM_DCP) += \
 	dcp/dcp_hfi_encoder.o \
 	dcp/dcp_hfi_kms.o \
 	dcp/dcp_hfi_plane.o \
+	dcp/dcp_encoder.o \
 	dcp/hfi/hfi_packer.o \
 	dcp/hfi/hfi_unpacker.o \
 	dcp/hfi/hfi_utils.o
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.c b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
new file mode 100644
index 000000000000..e7a64c960bdc
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder wrapper for the CRTC-to-bridge connection.
+ * Hardware programming and mode sequencing are handled by the bridge and HFI.
+ */
+
+#include <drm/drm_encoder.h>
+#include <drm/drm_managed.h>
+
+#include "dcp_encoder.h"
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type)
+{
+	struct drm_encoder *encoder;
+	int ret;
+
+	encoder = drmm_kzalloc(dev, sizeof(*encoder), GFP_KERNEL);
+	if (!encoder)
+		return ERR_PTR(-ENOMEM);
+
+	ret = drmm_encoder_init(dev, encoder, NULL, enc_type, "encoder%d",
+				dev->mode_config.num_encoder);
+	if (ret)
+		return ERR_PTR(ret);
+
+	return encoder;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_encoder.h b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
new file mode 100644
index 000000000000..de40c9bca4bb
--- /dev/null
+++ b/drivers/gpu/drm/msm/dcp/dcp_encoder.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ *
+ * DCP encoder interface between the CRTC and bridge chain.
+ * Hardware programming is delegated to DCP firmware.
+ */
+
+#ifndef __DCP_ENCODER_H__
+#define __DCP_ENCODER_H__
+
+#include <drm/drm_encoder.h>
+
+struct drm_encoder *dcp_encoder_init(struct drm_device *dev, int enc_type);
+
+#endif /* __DCP_ENCODER_H__ */

-- 
2.43.0

