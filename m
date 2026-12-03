Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796339779;
	b=koQIqwriRqbV57ED5w8Zx7zPfinmd5jdZZ+l1W0Jy2afYL6V9Zmpfod1AQluh+7qPScC
	 V0prwstwV4DpfMsIfo3pKbr5FaCcDEusSpF3RWic1E2E8yNXrPg6UJZw0yYjWE6bcn1lp
	 yNjseNCQtP7UMcJI4ACqEUZqOGdE8vZRR+OmzcH4k/KFTlxir8MxnYHQd+R+1HWIlI06m
	 GEn9GQHt5tbydUz1K75KedGXp6gPgVyiAusJ8FnE3rhY8kxjwU6fa5N7I/3qvV5jCLI5a
	 FRbIB4E9BlixUyPczfCMTYMEpM5zsovF/BRj4PPPDT/YLk9/Wc4HkDPfHZQPAF5Dilg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796339779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
	b=JnE5MA5EI6zs45pBmbv9rWx+l5v2HzI0sn60kvLASBbn/COrog4q7x0ZV4nx6m5uSBiL
	 1BXtvyqItzSx61WaaPYRE8XfxhcJ1qt7MwSkkkvM0Oh4F8MVyz6N7TCOMYP24Qyg50OEi
	 AsUmjsNMkkdRpJP814B5TmQLXaYciJ/vlOEMQxAFhlOx6xx4Two+CWf6B61Ig+kuLnuhm
	 fupCEeQyWlHnSfU1Dv2hvKiHdTiToxH1Ocw2azPNdIjL7Df1wRca3fawjdLxGCpCIl9C6
	 QKcjWbVjvQc+hZnsdEKcXHKojKiZYeTL6mFmF1ZGBU51t7BMM4Jwx5N2uOwKr0YvhMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UJILExgN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs4H2b0U;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53A1606A688
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 23:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53A1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UJILExgN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bs4H2b0U
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6ipq2564000
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 23:16:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=; b=UJILExgN2JUhis4b
	v1sRTkylkhFptx84L4ysfYin/F4oTDIJd8da0FhQGYC9uJJSGWi32mfRcegK4khB
	iSVUB8bbbrILGnS+M61Ld9PBtIxfygj1pap58WuYau3ShZNk4s5lTaM2V+rNY66H
	pu6Y9LMMqASPr2W2CEO5hYw6GBPXCDwBOotuUNgW0wdPDlbLf8/tv4KBoCB1J2kU
	gp1xK+gyGiTiKCR8uEIyX/lqdUhW938+nmY2MIku2TRALluxXN+5iB+JuEGZwIVO
	iVCeqJqw+np5R7hZziS5JDuUF2dmiPFkxbQPiZFWYXLVheBCrTuZJxcSs2UnnkDO
	XYqZBA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg250jav-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:16:17 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-387504ebc5cso38869eec.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 15:16:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796339777; x=1796944577; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=bs4H2b0U4cVTSsEhqzhjMleZnXBPBZA2Fi4dD5UKPGCcefHAYV1eOA8xM3UUMZmdog
         aSajV32I93E0A9x/GY8UmIQohmUAF2mygoXloJW6EzgdpYe9S0ZtbEJHz3agvETeIfYj
         FftfphnzOK0x5QcTttuDLLPSu1zvYPWp33pV2fDzDPbXdO3lnD8t55kWlvA6klbzd/zb
         YVoQ2TH+o0tTZEeuvHzNf1tZyLTJhLL6IulBIovKQ22X05IpOvnyMvLOlt+XvwTpFr43
         zjndkS3H6MS/RbLBTqUgmgFYEsrFlhVwZWrZv0yQ+dP5sY7efGkKzCmUMyqPOZnywzMI
         T8Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796339777; x=1796944577;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=Iy54c4OoQERphbkU0WcUOb05Z5/E/T4751pxh4zhhMw0BJ1hvK6s8UTD4wmxtS56Xp
         wjl735Pn72AC9mHF2E86m3IAeUYmObINMj08YnYJrUsIE9iomUgX/rDjuZhFNpan7Ur7
         R35KzhbhXCFMHz45OeuqwIDbJg+4SxT9CqUne0bIheJS4Wt4G9YVw0JxU8U0M9u8Fik5
         /szGO8qmgaReaWdTxTT3FRLmSHZiBT9cC68Vr2JArhjULWEmRiDFwoiaB7RMyXMNsmlm
         K9KSgvFlI0anTJhQH+G63Wt+K+munOtQvdw+a/bWVe4lcDiUu5nAgpY6GdgiTKu+SzOY
         2hFQ==
X-Gm-Message-State: APuU4Z+lk/c4aWVLc2hqvmFqU9No+ImPolE0ro8Hc4a3bb5IBfwjyNon
	MvuWzd85edEDITgWalwjGO8zANIOkCPW9QpNWf6g1W8PwprWTrWSHyGqdZ3FF82C0Q1vHYWxNWS
	FXoC91nKigup70DFqURdOB5gr/Um+QWtogAOHGqTBI3QiFTNC0J6HS774cnsbIy9J+S0/6j2d2A
	==
X-Gm-Gg: AZFdTZfI3Mca63WIWI7zLIoXGhBs10wSKMgwrGtRhro4P2WWxMQxCTMHH4vyw3YzJ1r
	D9odCXIazbIYUPEejnq6MYjUpTJr8w2iYUy84eCg/PddHB2bxtADGBjE8jrl+Ev98flJQ0jaAgG
	FNkSxBFMiTt1vBSPcVkcdqLEwLiKMGkLIPAqQt3LDCnI5nXwGwebRGBejdTDhPfcrqqbAriXztL
	xcgBnp/IyRGozFndkzEHzSkkGJ9shb2Bc1veRm1cchCjvYFQSMVpVqMhdcqW6n/cazWRlm2kT4V
	mjWFB2lFL+XCanXDXLkzzjrgJnoNvEGl73R5M4ZnXqB8VUduAoof4XQrfi/r9K8RsziSPeFJ3iT
	yY7qWMUGYptjVFVtYZzV5E8tcNatMT4B9QKpvBiUewZKd44S9hz7lriMsrDoG9SdF+0iBgf56rG
	a5L4E1X+pX+NTjWtUlKnTpyd2bY5uFZLLsjw==
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr428307eec.1.1796339776631;
        Thu, 03 Dec 2026 15:16:16 -0800 (PST)
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr428268eec.1.1796339775898;
        Thu, 03 Dec 2026 15:16:15 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm756186eec.25.2026.12.03.15.16.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:16:15 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:16:10 -0800
Subject: [PATCH v12 2/6] media: uapi: Introduce new control for video
 encoder ROI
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
Message-Id: <20261203-enc_roi_enable-v12-2-ce5c12d9a6ec@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v12-0-ce5c12d9a6ec@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796339773; l=5949;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=sv026//BjLrrFT/a9FBRofcr2RzwFWoIJXG9YvN4haE=;
 b=4qfBhd04vczM/pAWyYgzRX6bCVTDsATUTSREUesI5BdvNdgz7Bog/EWVkHSPxtV5rh/GrQjrZ
 y2+dQZlTmhpBebzu/OcddPEqXDlFy7jQ//wqvXEGxfzCaQprvNyblXo
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfXxHUCfqj6HFBD
 tdUFtiO9qkWD5uUWtD49H1BZZEDpm3TaVKMXSJ/GFGr2dERWsWOae+G0KOo6jsyal++dGaNq/y2
 4/Lg49XTMoYHPwk7qBhupd956Ub2E2U=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b11f841 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ap6q5WERqFDIfUOaLDQA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: ONi0kokTTMinp10DpAKHS7S1zkos8aqa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MiBTYWx0ZWRfX584ohRKDOLm8
 2Rt6wfMZyP0GCTNwoZA+hczZyMM2oVStlJVeNBPEak3R0/1Mh75PhALgrsoQGWo9LdUANDVGZ3T
 ZcIuqxM9PS7yPZJ+3sDjg59WLkmFl383bjojPyAsRi/uhR9cQil3uc2EAqY7fAmCknhj10WHy87
 IzyD0bNZcBSd1dIHUJABEJEBYY3f8g7WxcktS55sDKPJTxFOB70jIz98Iq6RsAYyAPbOXrFsyGY
 d2lQlxssFr/cQ5nd6L6JKiL0umN6nb4iI5VpurktEOxkmcQXQaTlPgYHUsvqbkQdBAhQEfYwJsd
 7To/DIlbzWFfX6lO/7YqEpyWPq6pIbGH0oKsPbViac0dEW6GhE5i8+KqrqJmB/WJiOSXwAojzyl
 m0Fk5D1KHa8Lb8O8lwGjuzSogya/lIKxagtE5sRCmRSDvZh+OYhWYe30d9eJJMWd+Lza2yv5fOj
 lXjOD1nYLT7uDZzheog==
X-Proofpoint-GUID: ONi0kokTTMinp10DpAKHS7S1zkos8aqa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030092

Add array control, V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP for
video encoder Region of Interest to allow applications to specify
different quality levels for specific regions in video frames. Define
V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE to retrieve supported MB size based on
codec from the hardware encoder and set the corresponding ROI MB delta_qp
map that adjusts quantization relative to the frame QP's base value.

This enables use cases like prioritizing quality for faces in video
conferencing or important objects in surveillance footage while reducing
bitrate for less critical areas.

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 .../userspace-api/media/v4l/ext-ctrls-codec.rst    | 27 ++++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |  3 +++
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          | 10 ++++++++
 include/uapi/linux/v4l2-controls.h                 |  2 ++
 4 files changed, 42 insertions(+)

diff --git a/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst b/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
index ab865a1a6ba929f1725ce2ab0fd3aeee4a69329a..28a47ca7b14397d3b7358c6a105f13092c6770f7 100644
--- a/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
+++ b/Documentation/userspace-api/media/v4l/ext-ctrls-codec.rst
@@ -1674,6 +1674,33 @@ enum v4l2_mpeg_video_h264_hierarchical_coding_type -
     Codecs need to always use the specified range, rather then a HW custom range.
     Applicable to encoders
 
+``V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP (__s8 array)``
+    This control is a dynamically sized 1-dimensional array,
+    V4L2_CTRL_FLAG_DYNAMIC_ARRAY flag must be set when using it.
+    This array control is used to set ROI MB map delta_Qp for the whole frame.
+    The frame is divided into a grid of MB Size by MB Size pixels (MB Size is
+    obtained from querying ``V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE``). Each block
+    is configured with delta_Qp in raster order. The valid range for delta_Qp
+    is encoder dependent. Driver can ignore the control if it is not set
+    along with the current frame.
+    Applicable to encoders.
+
+``V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE`` (integer)
+    A read-only control that reports the MB Size used for the ROI delta_QP map.
+    The supported MB Size depends on the encoder codec.
+    Only square MBs are supported. The value returned represents the
+    width and height of each block in pixels. The ROI delta_QP map provided
+    through the ROI control must use the MB Size reported by this control.
+    The number of entries in the ROI delta_QP array is determined by the
+    frame resolution and the reported MB Size. If frame_width or frame_height
+    is not MB Size aligned, they must be ceiled using ceil(frame_width/MB Size)
+    ceil(frame_height/MB Size) for calculating the array size.
+    For example, for a QCIF frame if reported MB Size is 16,
+    the delta_QP array must contain 99 entries, ceil(176/16) * ceil(144/16) = 99.
+    For frame resolutions that are not aligned to the MB size, for example
+    1920x1080, if the reported MB size is 32, the delta_qp array
+    must contain ceil(1920/32) * ceil(1080/32) = 2040 entries.
+
 .. raw:: latex
 
     \normalsize
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-core.c b/drivers/media/v4l2-core/v4l2-ctrls-core.c
index a34eb2a21abafe7b0f1e9509939edb9fbedf8030..7eeea60aeab174b89a621dd46375b5d6914dfaac 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-core.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-core.c
@@ -1442,6 +1442,9 @@ static int std_validate_compound(const struct v4l2_ctrl *ctrl, u32 idx,
 			return -EINVAL;
 		break;
 
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		break;
+
 	default:
 		return -EINVAL;
 	}
diff --git a/drivers/media/v4l2-core/v4l2-ctrls-defs.c b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
index e062f2088490470c42d6c579ff7675be454a29b0..8f895060799ea13443143edd398dfb97f4ba0085 100644
--- a/drivers/media/v4l2-core/v4l2-ctrls-defs.c
+++ b/drivers/media/v4l2-core/v4l2-ctrls-defs.c
@@ -974,6 +974,8 @@ const char *v4l2_ctrl_get_name(u32 id)
 	case V4L2_CID_MPEG_VIDEO_AVERAGE_QP:			return "Average QP Value";
 	case V4L2_CID_FWHT_I_FRAME_QP:				return "FWHT I-Frame QP Value";
 	case V4L2_CID_FWHT_P_FRAME_QP:				return "FWHT P-Frame QP Value";
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:		return "Encoder ROI MB Delta QP";
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:			return "Encoder ROI MB Size";
 
 	/* VPX controls */
 	case V4L2_CID_MPEG_VIDEO_VPX_NUM_PARTITIONS:		return "VPX Number of Partitions";
@@ -1622,6 +1624,14 @@ void v4l2_ctrl_fill(u32 id, const char **name, enum v4l2_ctrl_type *type,
 	case V4L2_CID_COLORIMETRY_HDR10_MASTERING_DISPLAY:
 		*type = V4L2_CTRL_TYPE_HDR10_MASTERING_DISPLAY;
 		break;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP:
+		*type = V4L2_CTRL_TYPE_S8;
+		*flags |= V4L2_CTRL_FLAG_DYNAMIC_ARRAY;
+		break;
+	case V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE:
+		*type = V4L2_CTRL_TYPE_U8;
+		*flags |= V4L2_CTRL_FLAG_READ_ONLY;
+		break;
 	default:
 		*type = V4L2_CTRL_TYPE_INTEGER;
 		break;
diff --git a/include/uapi/linux/v4l2-controls.h b/include/uapi/linux/v4l2-controls.h
index d17e41d51d2ec1ccb9e8ceb3ccc89ebc4381a4cd..be484156ed35a19229be23ad24fd224cb5a8a0cc 100644
--- a/include/uapi/linux/v4l2-controls.h
+++ b/include/uapi/linux/v4l2-controls.h
@@ -941,6 +941,8 @@ enum v4l2_mpeg_video_av1_level {
 };
 
 #define V4L2_CID_MPEG_VIDEO_AVERAGE_QP  (V4L2_CID_CODEC_BASE + 657)
+#define V4L2_CID_MPEG_VIDEO_ROI_MB_DELTA_QP  (V4L2_CID_CODEC_BASE + 658)
+#define V4L2_CID_MPEG_VIDEO_ROI_MB_SIZE  (V4L2_CID_CODEC_BASE + 659)
 
 /*  MPEG-class control IDs specific to the CX2341x driver as defined by V4L2 */
 #define V4L2_CID_CODEC_CX2341X_BASE				(V4L2_CTRL_CLASS_CODEC | 0x1000)

-- 
2.34.1

