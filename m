Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611360;
	b=4EiegaMfEpOPpY8D5Ngq5V3oOt5wB1hD08fNL8s5tHO9KYYJdvNO+3Y8+JI4+D6yZ/Pb
	 1+NwsNAYiCy7apaCXS8bVohWUjz1meqyBRMG/m/DM1gvdcf8TbGGCbk0A3ulHWOnukHWm
	 H3kPuqxVk1f5qdwC+R7BdS3549p3wKBydmFXdhUFxVPUXi9tCPpvW4NWM7wXVNPbaTN0G
	 2EpSMRhovFZ98XxLVFrFC8cFE/dyNOEMl/mR3x5roGM1oG/hoX+XoiejIjx+UXYcevcZY
	 6/QkPpipLZqc4b+gV8Zyfrb6IyFk6zCRJlxo4Qm2n35NEcCK1x+h1WzWgV/nR1o9FWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
	b=NO94K+T0XqJSFXTLoCMBnI7TWWwFSnaktG60Bqh+UzeXsnHuMeT0ThYXgVuckKMoZPns
	 NcNYdZ0cKD/9oe5uP1huUTy/fYK3gc53z5dm5/BZdr4vnvHUTiWMiwFCi5gYIURB4k48G
	 906+m4b7hvC0gG+7vFgigtt+SM1miMCaagemNefDIthbdf7JLo6VM7+ef2yzNpvbmy9A8
	 fnuOE0CbHbmSc1qeeqi551Sf5b2TuvI5bpr9brjHITF+uLsG99UuS6mHMVEqsfwNCEW8v
	 00TRrXZybOBVUkUxkv0ZHSDo9zc/7K+CfXZHA/Uq/lE05VKYZe4axzmL5sEXQ8JLipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGW8GvGL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF50606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF50606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gd2fpZ5U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGW8GvGL
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNb3fc2515520
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=; b=gd2fpZ5UabO3FiRW
	5lj30K2FADLEog6lwD0S0VVYlmlLLM3FbgfMe8uEpyfOArtlrv7ehwS7/757zRcU
	mq/sb3/g+tvNgSTiz3dakO4ZsLsCCRv+X84wYFbmksBSD9OSiGFe1whW2pGKQrmo
	xNtdWuCu8HjsR2DUUtDhIZhukf4WHSLg9hOe1kRQhnkd7b7+JI3fufT+fA5tBCXk
	6wjT95zrIdce9he1Q86Qe2S8vcNihXPaGFPykFD/JMij2FT2jEiTUC7nczBDPFhB
	yO/zKodLMrwUXWk3x6HIxYqwCa/jo2TUZsB8vU45VNFDunghNuDjuUNKrNe65sgd
	cqjknQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31kpg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:15:58 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso2536386a91.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611358; x=1799216158; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
        b=EGW8GvGLhwONqhkxEh005aerNj9Gubu3C7OnHEzdLetnCYVffWDvPAvEcmQMLocL8T
         9Lo6eoMDGkMzDBNGFEpCIoOf3bZReOMhVZ+uA0BLP/mUFkO1eA6UR7Zu7uodv0aHEf+O
         sThCKQAwSn36SrTxc8ylV7sMSrmcaX3lPtht3Sz6CU3l3ow+saSvdS5kpKP5mYoAdJT0
         oSYhJUDCxmIVgbToB0cCuKzmE+u1znXFz/i2PKT7aeI3Kw74UvFfzrOc9QdeKd07Nia2
         dilAx5iBbXGNQlbCzbSpoNjK6pBYI5/XFJS1uvSZLNIxm0GKdSaX7DS7UbJeDpxcVxLs
         niVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611358; x=1799216158;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CC4ytSCxlpKnk58iSKc3hCOkWcQtHSDnPA7tluYG1ZQ=;
        b=EFpNY4EmIvW25EuoCsTFel5ntsSn1lkUB/7liLNbYrLplZ2YQsGqDVXwv18+r86BMp
         fnCPts7lgtaRvnz759szjXm6aAD8ibtfQ/9IBYkT+zO8x+bi+e3wMQw7NE77jUyL/chr
         cI9g4gzHLH0kSDWmhxXhr2KFxJQFkuwsTdqWWTIqFZi1J/poYiTpH2QxJuYWXQ9JuAn9
         tCvlydU9mTgbIigXoFNBX65/Jz+0a554B1ZpP+DYH8KlTUTut8HsyDxJ4WY+hwiprghS
         xMgh4gqqtcDTSoRTK2xjg3+vHb/0XBLYa8t16yEh1Y48qfVgY53B2iavgCy3THQP06Md
         xtDg==
X-Forwarded-Encrypted: i=1; AL+hErF/d1lItqkwrZxOjrfmrioOX5Q4qkeOmiIyjnsm2DDwk3Nexc9CeEZeXlfdvoummPFSuCkw4jIPnAMZ3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFedAvjpiD3YGUQ3BZLfzzpHKJfTQ3BNgK6A6edQT1ZPGjvLiv+
	QhTBxEMQWvqJiXLYVcuFhoq9ifSg6SJAYcPO6OqIqJJjb0JGzFlL2wJtOONqM3hSkM7szxR49ru
	S4bffrQrk4bhC25rryqzqhbctTxZK/MkMjLp30aCqyKf8lG7FKYKEiU1cOYaCtNSq0g==
X-Gm-Gg: AZFdTZebIByYfLIUtjW7lZ5Dg1TNK53V2AyRG5e0qeTT1VSkLxMgV1bT7ldkZUyP/bQ
	IL9/J8TaZGSjsfcXBcK8sJslZNMn9qPx8+DxUX6wG2AOYEVS9SBjqprH9oql06cAyjdcBW3oj0h
	GxLCixWhRveUv4AP1EjkMZuAPoQnKv1JwIJWYrZjM3lFVmqeLtT+R/c2bGz/60BdAc//jrIjoLp
	qUOem+c8y+Fg7+0OdkYlwoLbSHJqmw367Qga0ITmwdb7aYm7oLc03db84gYRcLhK73FCWr4wDaY
	uk5yAQp7g6yPYQ2bvq4jz8X31EY5l2MfMQ+PQGcQvO6LH/BKK3AFaoUeUL8Hz1PdnTzhMum/7Uc
	dg1segWEENqyDHlgLuVWgEc6wTOiNjAHw62WHQMX2UhAB7cQRroO8iuG6iZtjq8UN1s1KRe2Efh
	eFXLv82MvojkDz2Keziqo=
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8971135a91.12.1798611357809;
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8971112a91.12.1798611357296;
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:15:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:51 +0530
Subject: [PATCH v5 17/25] drm/msm/dcp: Integrate the DSI bridge with KMS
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-17-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=4300;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=9rfSOKEgU75rJDhlA3Hby3m+G6O8sbFLSyTjSFCaG8c=;
 b=oS59BeThn7GdJ4Vk6dum1YKINauwIifIqUyRrr5+zJdLloP4F48FYOONyaAuIvlFcV8qDbWbB
 lAHT+9DJ4maAifTPJKThnQI+k8wC+NeqCfkDllI9GbD0wcDs7TDqItJ
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX7s1yZmuL784W
 gSxCTKxZwHzeqIr8obzZaQHhZK3JwtUfp7acQa7JmYjSBFUXht0X6eFWXw0uNU2+S1PY+2hAjvK
 CF7VVTgWUnF3YJjUaY+4amCmkKAvly7QtpAPsjNil8hkRCvmbrUJdeE76uO/1paH4FAT+xAM9r2
 /T9TqpaRUBhWmItdZruW/lrk+ZT9/R9zgRDAMmEezsThoZWte70LaHrVS+z7cnprW2LJskF0kOZ
 9DvBfp2kK5ippBJdq1YiVzJWiiHX9YtE9xLwScD7apMZgTaglOAjWbQtOmUAhSJrplPOmQJZbpu
 JA1mP0QlvH+2QaKvC9+VgoPTJ3q5Ewdg7JM/Pte4aVK8rO0KS+CajLEU/VSb0gS1kzFDbEEskH1
 Sz5WTTRCehuQ8X2MOEn6Ux1liQGY4RNKq2v+1ecLcijFR9Jd5to7kb4vD4T2Z8pBSFTNlTTJybh
 KKABT8W8CAeShpsCqEw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXyCxW1KqqwtzX
 B+A5PmZdgn6tMDm43AwxquVk8opHZqnAmB2N36OFla6Zx/Hu36w+GJy87kOI3d6Mxui5wYcOxQi
 srurnWdPE2woiJemfwyl86zdzWJElRA=
X-Proofpoint-ORIG-GUID: fOx6qtm3COf-yuDs7AfR6G173gMYVlK5
X-Proofpoint-GUID: fOx6qtm3COf-yuDs7AfR6G173gMYVlK5
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a19e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=581yxh4kwjni02jZkRkA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Connect the DCP DSI host and panel bridge to the DCP KMS
pipeline. Without bridge integration, DRM cannot create display
sessions, attach connectors, or run the bridge enable and disable
sequence for atomic commits.

Set up and tear down the bridge and CRTC relationship, pass panel
configuration through KMS, and connect bridge-backed display operations
to the DCP HFI commands.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_crtc.c    |  9 +++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c | 44 +++++++++++++++++++++++++++++++++++
 drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h |  2 ++
 drivers/gpu/drm/msm/dcp/dcp_plane.c   |  3 +++
 4 files changed, 58 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_crtc.c b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
index 527a73fb566a..8b1d92f6c2ad 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_crtc.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_crtc.c
@@ -153,6 +153,14 @@ static void dcp_crtc_atomic_begin(struct drm_crtc *crtc,
 		return;
 	}
 
+	if (drm_atomic_crtc_needs_modeset(crtc->state)) {
+		ret = dcp_dpu_kms_prepare_crtc_session(dcp_kms, crtc);
+		if (ret) {
+			cstate->hfi_error = ret;
+			return;
+		}
+	}
+
 	if (!dcp_crtc_get_session(crtc, &session_id)) {
 		cstate->hfi_error = -ENODEV;
 		return;
@@ -753,6 +761,7 @@ static void dcp_crtc_atomic_disable(struct drm_crtc *crtc,
 
 	drm_crtc_vblank_off(crtc);
 	dcp_crtc_clear_vblank_timestamp(to_dcp_crtc(crtc));
+	dcp_crtc_clear_session(crtc);
 }
 
 static const struct drm_crtc_funcs dcp_crtc_funcs = {
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
index 44b1c2200aee..62b9142e34f1 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.c
@@ -7,6 +7,27 @@
 #include <drm/drm_crtc.h>
 
 #include "dcp_dpu_kms.h"
+#include "dcp_dsi_bridge.h"
+
+int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
+				     struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+
+		if (!bridge)
+			continue;
+		if (dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		return dcp_dsi_bridge_prepare_session(bridge,
+						      &crtc->state->adjusted_mode);
+	}
+
+	return -ENODEV;
+}
 
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id)
@@ -19,3 +40,26 @@ struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 
 	return NULL;
 }
+
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc)
+{
+	u32 i;
+
+	for (i = 0; i < ARRAY_SIZE(dcp_kms->dsi_bridge); i++) {
+		struct dcp_dsi_bridge *bridge = dcp_kms->dsi_bridge[i];
+		bool needs_dirtyfb;
+
+		if (!bridge ||
+		    dcp_dpu_kms_get_crtc(dcp_kms, bridge->fw_display_id) != crtc)
+			continue;
+
+		mutex_lock(&bridge->dsi_lock);
+		needs_dirtyfb = bridge->dsi_device &&
+			!(bridge->dsi_device->mode_flags & MIPI_DSI_MODE_VIDEO);
+		mutex_unlock(&bridge->dsi_lock);
+		return needs_dirtyfb;
+	}
+
+	return false;
+}
diff --git a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
index 3ea641ad21c9..13e57cf0eebd 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
+++ b/drivers/gpu/drm/msm/dcp/dcp_dpu_kms.h
@@ -47,6 +47,8 @@ struct dcp_dpu_kms {
 #define to_dcp_dpu_kms(x) container_of(x, struct dcp_dpu_kms, base)
 struct drm_crtc *dcp_dpu_kms_get_crtc(struct dcp_dpu_kms *dcp_kms,
 				      u32 display_id);
+bool dcp_dpu_kms_needs_dirtyfb(struct dcp_dpu_kms *dcp_kms,
+			       struct drm_crtc *crtc);
 int dcp_dpu_kms_prepare_crtc_session(struct dcp_dpu_kms *dcp_kms,
 				     struct drm_crtc *crtc);
 
diff --git a/drivers/gpu/drm/msm/dcp/dcp_plane.c b/drivers/gpu/drm/msm/dcp/dcp_plane.c
index b9036209f66f..bf3a6719f019 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_plane.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_plane.c
@@ -835,6 +835,9 @@ static int dcp_plane_atomic_check(struct drm_plane *plane,
 		}
 	}
 
+	pstate->needs_dirtyfb = crtc_state->active &&
+		dcp_dpu_kms_needs_dirtyfb(dcp_kms, new_state->crtc);
+
 	return 0;
 }
 

-- 
2.43.0

