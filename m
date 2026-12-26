Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285315;
	b=zHjv8xpcGgWcSePmqDNd0un53bCHtfSfNcbKr6rCFTrnGcyveUEI0iGNIoqlOhWLIyBK
	 lnSG3tT+8z3UNS0kQX66T6J3BZlqIA1jPOb2xlLZCQlM2w0RumIGSA1XnfG5KT6txj7hP
	 5rSP++rWUa8TNRaYvyZsCMGGErLA3Mh08Uv9ql4NFhz8co3CRZIdiQSsihkGMQL5Hlce9
	 /pHlRMwKpLwEEsDIfbpRMarPNalgeUWnaGZz3B9ewU8iALFv0tY01WDYY+nm0SVQPhUgk
	 Vt6RRqBQtcs6kbxl6JJyMD442/38mIsWZR5DlMjR/zmLFqUXrd0kE4g7kq0cQuFSahA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MocoesWDIVCNSJZPnEnfyMuCtSMYA3puGSg85Ij3LtU=;
	b=UdFqk8IzwSUTLIWlQQoZjuZqnAefuYXiFVLnTqG3kuP1m8CQU9Fsletsz1LDz4IYcOQ+
	 bIZy/BamKuEkLInS+jAuOzFkvm5PPqHPkrfi2VfV9mzOJXbGfrzjo4OL10spha9qqTSv9
	 VFtFiihBktJFXSMA/LCo5YUGa/AJgj50RJDeuSIrCcw8QWvX6dTRQnoR8j1jmgl/REr0b
	 lCZvBtOuxTvfN2QR7ajKt9W2cPewexT9GIiuEs2h+0cHmwhNK/wJrBIZC7Hpg9U8dxwy0
	 JRk3MUgtIy+1wuMZ20B3J9PvRDqQZKf98KgOkEXNJ0LUf9E+8kjnheqaWUL4uLPSixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWSOXIUd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AXAZkBQv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21948606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21948606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jWSOXIUd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AXAZkBQv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7asJl1733200
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MocoesWDIVC
	NSJZPnEnfyMuCtSMYA3puGSg85Ij3LtU=; b=jWSOXIUdFt9+d33AjHNMHyMAAtG
	lBlAyUrtKHZMeuiViaoblvUtfd58f+KdlSWY0PCoexUZe9572HneCaE4cPwij9mE
	lc9TOfFTcPyNEU3ov7nzMzzaYEeb9K7Scre9KAJOvPMsTam4ijiPHzl+OLV3w9Qw
	4tyO5F2wjNHmrUc2wIGBb9nw3pHPtaLg8NNzCvhwSGDGjGwpsgHNCcjNXw3qN6Yb
	bUjUHZroF4+32Z0EP3/l6TzR8+CYZKRvABYvXh++RIUdsBP6aE73NmwQi7fYbQL9
	+i6wl+2oSQIrHEhhhHfSvYAqPrWgQ0zsDewmaiB6Hr/JMSkoYpx8GTkwkwg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4k68pt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so755611185a.3
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 03:41:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798285313; x=1798890113; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MocoesWDIVCNSJZPnEnfyMuCtSMYA3puGSg85Ij3LtU=;
        b=AXAZkBQvND9A5DIK3AL09pjEAP3W85foVB4e+FkP14sRS5hFeMoNShn20dO4cCRAtf
         xRpyN+YpY0XEMOCmF5y5b8y5jnCzrdJs2clBhGMn87WlyMZ7JHTeVq7/LbOzYth0CUdX
         eVEV7f5b8ukdBJYkvVJgUIt+VUoZ+1e+aup4lCEOv6IFjoy1HGhOANIdXWDnNp751JZn
         pGSEVzueQtLGxyZ6M8AP6zru5Q2JD/VQJ5xtFwMvYIDv2YQL+dA3xFWDZ5w5EC8B/mN0
         oniBviYk1qqM18d0x3RFT44/hxu7zEVfueQJtRuDL7MBXKX6uM4jB2cls6QalQ3WfPvL
         3Z8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285313; x=1798890113;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MocoesWDIVCNSJZPnEnfyMuCtSMYA3puGSg85Ij3LtU=;
        b=YN1Mz0DghgYP4UYOZZA37U3kpMj6I79n9gIXH9xu3kzsW9gcGf0o+3eFb4Kw7GugeL
         19pN41X1D1c62RoDzJP3KvOd24V++CLaqpOArFo6qvdtzrOFiklsJShNI+jXzkfFV/Hq
         4Y/6trW8jGfNdnxtRlvmYQR1wo9Q2Y7CxcDc6vTVWGF5DjD68iOECYe83nurruoyGo4L
         9TuGY5aGOGRVYQzw8kNySIChAk8ULt6v7ih8qGz0srbi8uW3a9+nt80Nmwn0R6sD0jg2
         8symxMJaO93sNRalfelViGoi8c7lC/IdvqRFskTnvK9F3dYpscGzY+Yo/6vPAhQhuiNH
         qvPQ==
X-Forwarded-Encrypted: i=1; AL+hErFr4XrMDmxDLoaGTQ7gz/CEdz0cPIh4hYQgsPYW/BAhZUWQEKsjqUMxBh7MoXTY96HGmL9qWv0xFRuwMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBa23BXUbIIkONm3/xQF2k5rNSJ/OYxhdffbaldYR85AwroiBP
	QWaEtDhhVMMtbroxAboVBl9VghAOQUxjqDAKdnzW5/qFtuhz0QCHVefKnDjewvEZcWqVbXoTF1Y
	UU27IJW4SbuTWDBrh/L/7NfeEMYs6rf4vuJu94Ha1Bmj+MmO8q8VUTfdWdf6mqrH+og==
X-Gm-Gg: AZFdTZeOR/6ibZq7wwp6MzhKHIn8Dr1dVkSwkl05gKvyDnbEX1HZgEooS2/PyhKmzNO
	1e/PGHv0rueiSwhEk0UUaqNUwJ+v3tByOMrOoNFsQGbJuKiVDmvyQl4dQziqyauspxJH2LGhb5k
	soxSRsT18hoTTYRYBzSS2TqxSMvXQw+T9LBoAkRCRmMJnkYLYvs0yMDQHWroGZ0fgMC7qqLg/9f
	HoYbA47yCk8G/Eb0M0FEh0FKsHyj8hQvIY3HamdXHdCDcgIvbXm+yamniGzrWZB8IGnsNH6pphJ
	vAL6JdlWejUDUIYSMlJISg7Aks4BKTB7ghDr3N6shS3R06jJiMmi9LwrDxwyhcLBIkdxTS5u0KX
	Ta2m+/Vd9FZqqDReH/mdhoFbk8XKXQCptxSgNAdh4wVDKodb8gXvhupS9VFZmKLlA/oqHGSPlxf
	Pl+SfMFhFU36utKyFqKS3dnlrk+Gk5MPTDJkzLAJVIRxGV5KJrmJn3MZnACQWk70iT04ObDpo0h
	znCA8jqtpzGgx5CHDM4N9mEPA==
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr2502611985a.81.1798285312802;
        Sat, 26 Dec 2026 03:41:52 -0800 (PST)
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr2502609385a.81.1798285312349;
        Sat, 26 Dec 2026 03:41:52 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm602717366b.21.2026.12.26.03.41.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:41:50 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 3/5] media: v4l2-ml-sensor: Add get_selection support
Date: Sat, 26 Dec 2026 12:41:38 +0100
Message-ID: <20261226114140.45586-4-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: -AtbQMT8dPIkT8kp_V8gECDqnYZu1Amu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfXwrtt3LzRKS/F
 Rj688yWH0GA6kAG5cRIi4X+ce6eGNP0DoJ+zXWkJrdHar5MYkS3S0TTBFr/Y5i7W+OI2g/Ufge/
 BZAc1YnaxUZ8IZTvqL6t0n5j+eytYQQ=
X-Proofpoint-GUID: -AtbQMT8dPIkT8kp_V8gECDqnYZu1Amu
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX/4Kyt8Ta57ar
 GN43Y4T6WopOM7m+D0QryQplKGayKMCUJgYJteZktqT5/YvnWk8JOLqKa9w9A7lFkD4UpyHGIK3
 lSjT/7kEGIkKIyxI/P6oSsgFjDnBVi72XP4zjMIlAZ6mgxqT4RHj01NVLawDe7rG0/HYE4guPWX
 ReApipOophmeUFgvJYIptKS1gIrMEkK5l9Cwf+ydVU8qrQmD/bt8aj46lwOhI7qAUKRbf4zRuaQ
 MU1yBGwN8S2WIw1oN3A0vyfBGZgDoc40T74qujRonhFc/+z/SmwN0IpUKHZGnxIdG+WuA5TlOdq
 eJIUhu0a3w+VbA/9vH82yTxVRMT9Tti6PbuBhY8shnq7/Yvq04i8iJorEjOdyQaJbYSSkT+QWAV
 UDH5hiEKdnWoiSO+OiUwy1lRMac8RXwAzTX0LU8P8CZLWldlq+J3EbdVDTFzyNdtSDI7jgIi4A5
 iuywJPmjqGvfvw0I5lQ==
X-Authority-Analysis: v=2.4 cv=Nu9E4MdJ c=1 sm=1 tr=0 ts=6b2fa801 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=-gjxBwF2Cs7xlprNtD4A:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0 phishscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612260046

Add support for the get_selection v4l2-subdev pad-operation.

This requires sensor drivers using the v4l2-ml-sensor helpers to provide
native_size and crop_bounds rects.

Sensor drivers can also optionally specify the active crop per mode in
v4l2_ml_sensor_mode. If no crop info is provided a crop centered on
the native_size will automatically be created.

Drivers providing binned modes and using auto crop rects *must* set
v4l2_ml_sensor_descs.binning_factors for this to work correctly. E.g. if
2x binning is supported set .binning_factors = BIT(2). For both 2x and 4x
set .binning_factors = BIT(2) | BIT(4).

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/v4l2-core/v4l2-ml-sensor.c | 72 ++++++++++++++++++++++++
 include/media/v4l2-ml-sensor.h           |  9 +++
 2 files changed, 81 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-ml-sensor.c b/drivers/media/v4l2-core/v4l2-ml-sensor.c
index 9ba05593dc2c..fa63e60be311 100644
--- a/drivers/media/v4l2-core/v4l2-ml-sensor.c
+++ b/drivers/media/v4l2-core/v4l2-ml-sensor.c
@@ -215,6 +215,37 @@ static u64 v4l2_ml_sensor_pixel_rate(struct v4l2_ml_sensor_data *mls, u32 code)
 	return pixel_rate;
 }
 
+static void v4l2_ml_sensor_set_crop(struct v4l2_ml_sensor_data *mls,
+				    const struct v4l2_ml_sensor_mode *mode,
+				    struct v4l2_subdev_state *sd_state)
+{
+	struct v4l2_rect *crop = v4l2_subdev_state_get_crop(sd_state, 0);
+	const struct v4l2_ml_sensor_desc *desc = mls->desc;
+	unsigned int i, bin_fact = 1;
+
+	/* Prefer driver specified crop */
+	if (mode->crop.width) {
+		*crop = mode->crop;
+		return;
+	}
+
+	/* Generate centered crop, with the biggest fitting binning factor */
+	for_each_set_bit(i, &desc->binning_factors, sizeof(unsigned long)) {
+		if (mode->width * i <= desc->native_size.width &&
+		    mode->height * i <= desc->native_size.height)
+			bin_fact = i;
+	}
+
+	u32 width = bin_fact * mode->width;
+	u32 height = bin_fact * mode->height;
+
+	/* Round-down left/top to leave bayer pattern unchanged */
+	crop->left = ((desc->native_size.width - width) / 2) & ~1;
+	crop->top = ((desc->native_size.height - height) / 2) & ~1;
+	crop->width = width;
+	crop->width = height;
+}
+
 static int v4l2_ml_sensor_set_fmt(struct v4l2_subdev *sd,
 				  const struct v4l2_subdev_client_info *ci,
 				  struct v4l2_subdev_state *sd_state,
@@ -241,6 +272,8 @@ static int v4l2_ml_sensor_set_fmt(struct v4l2_subdev *sd,
 	format->width = mode->width;
 	format->height = mode->height;
 
+	v4l2_ml_sensor_set_crop(mls, mode, sd_state);
+
 	fmt->format = *format;
 
 	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY)
@@ -373,6 +406,30 @@ static int v4l2_ml_sensor_disable_streams(struct v4l2_subdev *sd,
 	return 0;
 }
 
+static int
+v4l2_ml_sensor_get_selection(struct v4l2_subdev *sd,
+			     const struct v4l2_subdev_client_info *ci,
+			     struct v4l2_subdev_state *state,
+			     struct v4l2_subdev_selection *sel)
+{
+	struct v4l2_ml_sensor_data *mls = v4l2_ml_sensor_from_sd(sd);
+
+	switch (sel->target) {
+	case V4L2_SEL_TGT_CROP:
+		sel->r = *v4l2_subdev_state_get_crop(state, 0);
+		return 0;
+	case V4L2_SEL_TGT_NATIVE_SIZE:
+		sel->r = mls->desc->native_size;
+		return 0;
+	case V4L2_SEL_TGT_CROP_BOUNDS:
+	case V4L2_SEL_TGT_CROP_DEFAULT:
+		sel->r = mls->desc->crop_bounds;
+		return 0;
+	}
+
+	return -EINVAL;
+}
+
 static const struct v4l2_subdev_video_ops v4l2_ml_sensor_video_ops = {
 	.s_stream = v4l2_subdev_s_stream_helper,
 };
@@ -384,6 +441,8 @@ static const struct v4l2_subdev_pad_ops v4l2_ml_sensor_pad_ops = {
 	.enum_frame_size = v4l2_ml_sensor_enum_frame_size,
 	.enable_streams = v4l2_ml_sensor_enable_streams,
 	.disable_streams = v4l2_ml_sensor_disable_streams,
+	.get_selection = v4l2_ml_sensor_get_selection,
+	.set_selection = v4l2_ml_sensor_get_selection,
 };
 
 static const struct v4l2_subdev_ops v4l2_ml_sensor_subdev_ops = {
@@ -548,6 +607,8 @@ static int v4l2_ml_sensor_init_state(struct v4l2_subdev *sd,
 	format->field = V4L2_FIELD_NONE;
 	format->colorspace = V4L2_COLORSPACE_SRGB;
 
+	v4l2_ml_sensor_set_crop(mls, mode, sd_state);
+
 	return 0;
 }
 
@@ -649,6 +710,17 @@ static int v4l2_ml_sensor_check_desc(struct v4l2_ml_sensor_data *mls)
 					     desc->mbus_pixelcodes[i]);
 	}
 
+	for (int i = 0; i < desc->supported_modes_count; i++) {
+		if (desc->supported_modes[i].width > desc->native_size.width ||
+		    desc->supported_modes[i].height > desc->native_size.height)
+			return dev_err_probe(dev, -EINVAL,
+					     "invalid mode %dx%d > %dx%d\n",
+					     desc->supported_modes[i].width,
+					     desc->supported_modes[i].height,
+					     desc->native_size.width,
+					     desc->native_size.height);
+	}
+
 	return 0;
 }
 
diff --git a/include/media/v4l2-ml-sensor.h b/include/media/v4l2-ml-sensor.h
index 3aa791003025..6039547d2af5 100644
--- a/include/media/v4l2-ml-sensor.h
+++ b/include/media/v4l2-ml-sensor.h
@@ -33,6 +33,9 @@ struct v4l2_ml_sensor_mode {
 	/* Mode / resolution register-sequence */
 	struct v4l2_ml_sensor_reg_seq mode_regs;
 
+	/* Crop for this mode, leave empty for automatic centered wxh crop */
+	struct v4l2_rect crop;
+
 	/* Frame width in pixels */
 	u32 width;
 
@@ -80,6 +83,10 @@ struct v4l2_ml_sensor_mode {
 
 /* This entire structure should always be declared const */
 struct v4l2_ml_sensor_desc {
+	/* Sensor native size for get_sel() pad-op V4L2_SEL_TGT_NATIVE_SIZE */
+	struct v4l2_rect native_size;
+	/* Crop-bounds for get_sel() pad-op V4L2_SEL_TGT_CROP_BOUNDS */
+	struct v4l2_rect crop_bounds;
 	/* Supported modes */
 	const struct v4l2_ml_sensor_mode *supported_modes;
 	/* Supported mbus pixelcodes (from enum v4l2_mbus_pixelcode) */
@@ -100,6 +107,8 @@ struct v4l2_ml_sensor_desc {
 	unsigned long def_clk_rate;
 	/* From V4L2_ML_SENSOR_FL_* defines above */
 	unsigned long flags;
+	/* Bitmask with supported binning factors, for auto-centered crop */
+	unsigned long binning_factors;
 	/* Supported modes count */
 	int supported_modes_count;
 	/* Supported mbus pixelcodes count */
-- 
2.56.1

