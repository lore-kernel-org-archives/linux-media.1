Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091996;
	b=2LKehiN+sdK8mjFkJ0V3c4UnUVoJk+vIkVEXduXk4ezlTladef6ZaBFFQ7YDksP2hApR
	 i7PX0zjhd6gpRT/NHYbJAdyjQewcrrG8mAdzQGRh/Xe7bBV4wBntfnzK99jFAh9dTg5Gk
	 0hMb5DULX6dBdXae3zznqQV4jIV9M3rFQEnEtXocAySxX9CxqPsreAyj8DB8BnGNUckKg
	 UJNmqhOQZA7s79GVXnH6U0DFnfvky8wRfCDbNTwqcadYHVZJSJeaaaAPHrIsS4QsD5xdu
	 q6BQvbS0M6rj14VVej28WuTkZf+EI0FTA59grDBYMOOgCNtRwFQfMTyuwzt0LfvlX4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091996;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
	b=u8zxi2wLv+Tvq89+8N70RJvq692OGZu7zJIYg4rediwAd4TAavkHAgbJv1qG3634fgkt
	 8q5EDBRhcgsKNgvV9kjI6HqN++UD4g8GbyrbsBGM7bsYqR3pKC4/WOrLiptWohn7JSiWk
	 PUUDIuJLP/7li4KandsEobVyFfyzL9jS8Wo9zUM8hHhfFMZqfVSc9YECf5qW/n0L49m+7
	 I17nXyEBsFP1gfipf+XaJwu8WbuC+dfBHEKZBjbq7eBlH7ckuOrK9OqmpjxWVSP+sWX7O
	 XrEtGzxoIDH6+Sf6hyHIfMo4AkU4XnIIZJTxg0TkkNKWheH6hqfoWil0gDsiNpHV6ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cWg+zWbu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A147D606A333
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A147D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pkb1P9QS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cWg+zWbu
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SP092278613
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:59:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=; b=pkb1P9QSz74JnkB5
	IV+CBzUOvgZ5IHaUsAURaf8hfv6yakZ3VoE9Yr7r5yeUC7ewK4hWzqnHmdEVmFm3
	JjjIakLr5AvjAItZbG+J+cAmYR06MOhC8xa3BPU97qhZJiclZ5FUGRIT07an/xwC
	Esd898BZavJh2wUZaGCT55f2k/aULfKEH6lQK+3zwCOOBpuk6doJSA3VqjQtlKcV
	DUjP7WwAkIKBTt9dTAlmwYccrnqlqQ09GFZDsuFlihDTTYaYluwVOlw+EMymmspH
	54BcCWcT0DlTHzV+kxIF2ael9HJm3Cle60QQbsbFPjV7QI0+0xij4QlhieGk7Ckq
	UcBfFg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw716wd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 05:59:54 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so1936651b3a.3
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 21:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091994; x=1798696794; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
        b=cWg+zWbuypEOUbv9fYQPwYvgBo/Lf9Kt3Wlyokaf1zYRWqWdQ7S1GwaHkxyPFHYUyq
         xpXfRD90eN8LF6INJV5dXAAAmP/l6FOEZQCpNHF8VY1qEvnldBdA4tlFWM7r5nWfKlu+
         fqelFZJGH3YA0ufcqPsPPTzxVHOsgk7/jVD3zDjUsCup7O/HbFvydcQBH/HyV4lYOJOm
         +kYccD+i5+MA82ZFJgJPtYFGx0DUW794nP5BOdScnE3V8Be1xAk3PPaSlr/nHRJVWu1i
         nNJmTPCAYm7p8K7rDoAW1ir8gCE/2DNYzAP2jjm9Vre78yIQEAcsq3VnQg9kx1jQQcWs
         H2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091994; x=1798696794;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=duc7aiwqdDQEjbNOIR6ZYc2tSS7ddRL9YXI+QERU6h8=;
        b=Qzo3sUqXNhWkbDIiy/3Df9b1GVZ+NRE6OoR8GobcXYozI3v0iTm+RSVcKBOvhDU3R/
         GxlqccChyrxF1+oKW5zHrRgDuG15VUjZEfnVNaOzm74KG10F7BZzqR1n9tT+ek17nJfS
         BCkTpTSGtm8oJ4nRHbCovJ2GtOjq3IkJcZt51mIW/pI9R9g7Agc9bFHuY1yCsLWYy6Rx
         qz4EbLnJmUBz4MTbRH5x02/GmDswU36RsJlfA4ztgSUZBVrnBwD512Z6B76wbp6odMhT
         ca4/t+v0j9V114uS0Y/moql61Mz8JGokDOUkY94m3gu63ybJDhRa55hHlsPfb2RNXTUo
         A3zg==
X-Forwarded-Encrypted: i=1; AL+hErGuiNo0AKmaa7yfVO/x6XUaGrqm8uk3c1nTy7vtksbEkTOEt9lZql+j12jAPi+R6GAeNT57a/gcBkMEyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHwrUXMk7UYzKyrz1qI8e0l7d8TGHIC+d9a+1GE5Z5gF4ZVHfL0
	Rf0sgJjplXvsh1JNT6YXNM2AmgayMCPs4fIsvlqJhRNDbsQOiVK2OfUKNbVwTU5dAZb/ZHjYhcm
	CjVxGHK4E6IL63KrsH6AO66rbikSWWDuigyqyc/8hWjAtUfa2d4+GhflWTIOFVY7CAQ==
X-Gm-Gg: AZFdTZfBgsykJiC2c+tD+F4cA9CzmZjelRgzDT8reWDOU73aHyaLz3Ke+6ASam2BQuy
	LsHZ/vL+YE0DrBVZ6XptL7CicTgNbXmZcuZ3SuK4ZIof+ZTvU06oH297H5IbEerP70icYh56DoQ
	vAI93EvVz9Cr8yYHCvaO1R+OCVNPAFhC22Z2R+15B6ETf0+qJW6fuI8SoyjzOfbMJxz7jUJeuBK
	gEncI3lcd+DxDbIsBjYRloPWRLI3G+ikrXBtzgO0nNjNYUBArYdxSMmdwxlc0C/8O8ucnP6AksA
	I+21MNxILAmmE6u02SKwACqF+f75Efmw5Eu4ylfCcvn35hWH6YIz5BHjRUo3kkCFDWbcmJxEsUv
	lMqgkdl8LdLkJXVwU8CVHD71BW43b+RBzw26ogfWuvLnCWZeVvFXXPSHmx53Sa9NZ9JuDAUjlVv
	ofHaUE5fX0tCU8vhYUZJY=
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id d2e1a72fcca58-8f274e224a2mr6198142b3a.50.1798091993576;
        Wed, 23 Dec 2026 21:59:53 -0800 (PST)
X-Received: by 2002:a05:6a00:801a:b0:8f2:453b:5b5e with SMTP id d2e1a72fcca58-8f274e224a2mr6198127b3a.50.1798091993138;
        Wed, 23 Dec 2026 21:59:53 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.21.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:59:52 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:14 +0530
Subject: [PATCH v4 14/25] drm/msm/dcp: Route HFI display events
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-14-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=3125;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=qs2rmaNvH655UI6gF3Ri2Sgb2R6IOZfAmg7n+9sJqAo=;
 b=vWU7DUl0bEa2Yw3RSPnsnXR6bwzryYiogbQ+/G34J9v5+qLJAFCdrS8ZOyUTwn9DjbVXj2jMV
 VyVoqElM1M8BeOHXikCtRjRhE1zB1j17DRKNy5NShpXKNEQP3cT+JVN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: SBL3p1-nrsjVKJeYDQtM5zLGT-S9KlI7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX2jzuLZzYl+VZ
 pgYyFRp16murwk/Zu++Ys6g+8OOvUVbe7EpZSURMbfkR+Onw40yIzkYl5vu9rHFDvtL/FED5Keo
 B0D3hpMnwVjllIbT81/c5el5UQnyamijdm8kVsSHAHEmfTqMahan4cPjofVKdg88ag626oBkJuV
 /ggS4WhJCaojfpMySINRw3ZJSMfqNmYTy5z17WDhkDwrOvT4x2lE9qTjrTGS4ZifyvzJbdBKkTU
 gGYkMfRgZZFdAF5WewCnVNJyiD5Qu6JXle6GogNWkb7D6Ov2aDnDxaBBJainQHzKC6f1TGXaz3j
 /MFBZEuAmhqnaWo2Fvgo5mRRjxWBUoQmgAanH2/0zceNgkL+Dyqy/kq8xJW2ejsD7Igrb3ISJkN
 1jTeY2mL0LU3KvlnU3PLT//lF9NRknEw8dTHWJJm8WnW3aikz9r4kf1rMznJWkqgRL1nd2E8Ito
 w1Zzq7AAgsjjjUuDPnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX6Db/sQVc6EzW
 1QQ17O/lgrWmrenTOBQ0CRqGzsZUOpasUpEGKkkDR374yi1wzG2xtZGGg4mm/iwI4V/eQjAMDXW
 kFsILe4K4V8lslSH72a8pR8ycs9GyUs=
X-Proofpoint-ORIG-GUID: SBL3p1-nrsjVKJeYDQtM5zLGT-S9KlI7
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cb4da cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=toYrUcbckEjHTJYCA90A:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Route asynchronous display events from DCP firmware into the DRM CRTC
objects. Without this mapping, VSYNC and frame-scan completion cannot
drive DRM vblank and page-flip completion.

Match firmware display events to the corresponding CRTC session and
deliver VSYNC and frame-scan completion notifications through the
MSM DRM callbacks.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dcp/dcp_hfi_core.c | 42 ++++++++++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
index 75261de74b20..506c7d792dda 100644
--- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
+++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
@@ -19,6 +19,7 @@
 #include "dcp_hfi.h"
 #include "dcp_hfi_priv.h"
 #include "dcp_drv.h"
+#include "dcp_crtc.h"
 #include "hfi/hfi_packet.h"
 #include "hfi/hfi_packer.h"
 #include "hfi/hfi_unpacker.h"
@@ -260,19 +261,57 @@ static void dcp_hfi_store_caps_payload(struct dcp_hfi *hfi,
 	dev_dbg(hfi->dev, "%s: stored %u bytes\n", name, n);
 }
 
+static void dcp_hfi_dispatch_frame_event(struct dcp_hfi *hfi,
+					 const struct hfi_packet_info *pkt_info,
+					 bool scan_start)
+{
+	const struct hfi_display_frame_event_data *frame = NULL;
+	u32 sequence_id = 0;
+	u64 timestamp_ns = 0;
+
+	if (pkt_info->payload_ptr &&
+	    pkt_info->payload_size >= sizeof(*frame)) {
+		frame = pkt_info->payload_ptr;
+		sequence_id = frame->bufferflip_index;
+		timestamp_ns = ((u64)frame->timestamp_hi << 32) |
+			       frame->timestamp_lo;
+	}
+	if (scan_start)
+		dcp_crtc_hfi_frame_scan_start_cb(hfi->drv,
+						 pkt_info->id & 0xFFFF,
+						 sequence_id, timestamp_ns);
+	else
+		dcp_crtc_hfi_frame_scan_complete_cb(hfi->drv,
+						    pkt_info->id & 0xFFFF,
+						    sequence_id, timestamp_ns);
+}
+
 /* Route asynchronous events and capability packets before flag handling. */
 static bool dcp_hfi_dispatch_event(struct dcp_hfi *hfi,
 				   const struct hfi_packet_info *pkt_info)
 {
 	switch (pkt_info->cmd) {
 	case HFI_COMMAND_DISPLAY_EVENT_VSYNC: {
+		const struct hfi_display_vsync_data *vsync = NULL;
+		u64 timestamp_ns = 0;
+
+		if (pkt_info->payload_ptr &&
+		    pkt_info->payload_size >= sizeof(*vsync)) {
+			vsync = pkt_info->payload_ptr;
+			timestamp_ns = ((u64)vsync->timestamp_hi << 32) |
+				       vsync->timestamp_lo;
+		}
+		dcp_crtc_hfi_vblank_cb(hfi->drv, pkt_info->id & 0xFFFF,
+				       timestamp_ns);
 		return true;
 	}
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_START:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, true);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_FRAME_SCAN_COMPLETE:
+		dcp_hfi_dispatch_frame_event(hfi, pkt_info, false);
 		return true;
 
 	case HFI_COMMAND_DISPLAY_EVENT_HPD_STATUS:
@@ -960,6 +999,9 @@ int dcp_hfi_init(struct dcp_drv *drv,
 	struct dcp_hfi *hfi;
 	int i, ret;
 
+	if (!dma_dev)
+		return -ENODEV;
+
 	hfi = devm_kzalloc(&vdev->dev, sizeof(*hfi), GFP_KERNEL);
 	if (!hfi)
 		return -ENOMEM;

-- 
2.43.0

