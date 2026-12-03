Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342156;
	b=MuGk0E7No3Gx/ZRoTz6Yo07d7HfHKmO6f06euOuWXgk28fUAyeLpaazoIB+KiJ6RhdTm
	 W2ClsBzH+Tfn6Iu23bIpZDg9IaL0zgtlXQXZBe/TKSdRLfe8+yAgxo6DfnmTEmZqfVav5
	 o+EL0eDicUMMRzHs5X9WzJRuc0t1QA7XA6fN7Nkd3KJ8sf377+JgtFixC++yMSzlYutjO
	 LrHrlokR3zIHMxYC2pSrTRx++TRFyndgfW7EfrosmqvaWpIIlTUMD4QUJDXamwudq+Ydr
	 fggLcta/YqHrKOdEzklrDIT8UOPtFO8+IEmPrKUfK0diMWAXeqw8NX0a1EO5xRod24g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
	b=lRgx43exj80Q2C9q73hz5eG1pgGLouZMt7uEaQ9ifdIm/e7PZdsKbJeVH+v2nU0qTAwx
	 OaeTSHK7f+h/i4rOVtBVR2PCaOv/ZEOdRvLfLO4sjDwPw/6iXA09n6XUyfLTwIRJ5nVNl
	 1QXBEYUlaD8yjzLilWQD3Ytoti/+kaU0skGm4tWpUtexKIWZ61vIewhi6dc8OKg1olcLL
	 /vMz4pKezIyD38azvRfdg0D1JYlvuRshm/puaXinOblUHsVZm7RpzNfUq3Z/cB98W75xe
	 1t/WcaKawNhI8dkmA9Otq2E+mf+3cE1TvpL83pXdDjpsYGSi1ysYINzFGYslYYUmtLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCWKBcWB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ed5lNDcC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD603606A687
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 23:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD603606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCWKBcWB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ed5lNDcC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6fJc2563954
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 23:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=; b=kCWKBcWBcwZ1CCFV
	Y7WqVv5ea3WcWNFwyhOEjWdubVPxbJkIpEjQHya+cah169qKKFDA1wDL8O77PQ+I
	l7FGH8DZLeQUzJoS0vDjRmFy/uO/vSGL2O+bzt8u7TmkbiyGVKwbdpkKnj51iOO4
	zVnduPOE+xFHjjSRRVROcuBKmJWJR5YOXXAxtCtjzSyT1+5BNJxmCTln5IYPgI9G
	pMmbFRCmK3mNGdsUu/NzrGlmGDkAYlYDsarxEqlMgyIqvl4Fc6n77aYIpsmO0wMp
	jpVQEPq2HukwoT5ZW1A3pyTBlQ5IGu4+ZvNvJMi0g1bgSetlgcBKPoFzTfUHhCfz
	oBHl6g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg250nx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 23:55:54 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-384c1cdccaaso49520eec.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 15:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796342154; x=1796946954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=ed5lNDcCv7pO8BKN+Q22AWGZCmkO6xTbE4UAj5h6ePqV1w4y2cmFfbU0vvp6Hho1m/
         Wx8rbPkQEyiVZOr43PaOBjEc85qHbme5CY4VqU/Xs/N0bImI24MGjVzmIAa7Npd8kSbG
         2f3vTDm8uP+3o423YB4inzf6MXiloLRuDCi7UTO3nKo7Ww0sMCH7cZ2x7Sh+QkCLRmO0
         ooTobSEX4VTvdgUqjvrdAazQp04OJRgRr7EugwUMAJZvFEVivgff+TdrEzfbB1upz89G
         G2Et+hWD0WIaNpfvvE6Zc+qDWbgG4cScL+wJ0uyi6RrvTQJ8m4sZB532G2X7yYqaRlC2
         W9oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342154; x=1796946954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g2xB28x5tFq/i+P+yjee3msopUUOoQ+g80Z96/sxrIE=;
        b=g3XlLsZw4wM0sCK6QTEBRS3wiPgn0cHJFlPC+xzcKVB3e5r2A4VKGQKyLHJ6aOHkQO
         sfOv50vb572ZHUw+HJxt6J8o4R/6CXU9FC4NDWBSMcnzO7v+H5VSLhnUPcO2y8uQHMpp
         QPin4Y8RF2xfxxq5wgN3++MSRhoYqYRz84j3efMUx1ZjTdNsA60OMkB+XZ4cvpk++wsZ
         53BZ5YpYuLw4FnV6kuegJjfOMClBwwWZFYrwiKwcVkNiTM6TXR8HRJ2u7zGAiU/c5/Ty
         OqdYdnYE92aHykoe83meeIXUgBiTXVNXixFHlxM+XSX6v6bZMKJs2/vyLRq+WjENm67n
         l3Yw==
X-Gm-Message-State: APuU4Z+7ODC1HxkgXgFAQ6LdF1Ok056V7CDK44dm+hravb9cfHtWlCbo
	hOqAQWRI4Q7A5H4XkD9DHWe4tohddvDev+WcBJ7yFI0NT7FUKtGH8RfZdakYkoO2hWthJQztQjO
	x6iOpDPSM4GRwvRqXtbPE4p+IylGmC7KZgmJUCVS4sR2SC4byKcoPhDWQ6/TQwQLiOQ==
X-Gm-Gg: AZFdTZesaKjf2humq1Em8TgrPIGUHZxX2PFuisGMGzrrVEBdaVv+Z3IiBiV7OQOf48Q
	tmJdXi1po+D6M377AfC7LQt4dPiTRP2JltTK3fhNWU6jSRHmM5zVY1rH+qUSiap+d53tX+d69E0
	IkzFqNYLh/OwTT64rhDm3tPDprhhA6MyUVhP0lJ7827TuZ2I1irBPEMh/xFcB3vfEEp73wOZEuT
	16lZvYCDy7GpMMhi7s0uLXVBoFqF7YeiIZqOGnRmLS9+cu7Cw0ACB2CqX5ThBwzyaAmdRGXtzS9
	9PbUu4OIsoTkoA2p0fDIRZVLXdhkq+Jotc/gUH3bhjndo5VgQ3ilUf/A9eB7MDbmxWsi1bspynu
	zmSTnhrAZkxQZZVU2/4OZJKp4b2RwJ3z8A0FWuDeQS2MCrxlMMChJizuOp6c5q44elg5ZhCRk1I
	TaFUtif/I+CiMTLnVwp6YPwR4dGDff/ZBZ
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr544629eec.1.1796342153337;
        Thu, 03 Dec 2026 15:55:53 -0800 (PST)
X-Received: by 2002:a05:7301:d80d:b0:384:a0cb:a6d0 with SMTP id 5a478bee46e88-387520a10e0mr544591eec.1.1796342152597;
        Thu, 03 Dec 2026 15:55:52 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm1141237eec.4.2026.12.03.15.55.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:55:52 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 15:55:45 -0800
Subject: [PATCH v13 2/6] media: uapi: Introduce new control for video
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
Message-Id: <20261203-enc_roi_enable-v13-2-d10229418161@oss.qualcomm.com>
References: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
In-Reply-To: <20261203-enc_roi_enable-v13-0-d10229418161@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796342148; l=5949;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=sv026//BjLrrFT/a9FBRofcr2RzwFWoIJXG9YvN4haE=;
 b=v57Plk0q+TkBisAPu3jn6HG3fgLsEq5WM/73rS8ZXKbMFdhlKeyZEaUpu1TXGCk22WrJxNEqf
 YafDBL+d1HNCRTDDeKGsYEiHURr6NBBoejD6TnBD1ZsgKI7EJUPBM9K
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX3J2qFa4BPljV
 KQQKDCVExzKBrNd4pDuoHvUV/23lLeMh9tJl4iJYPsWjbIFinNi472BA/bYw0gdnCITQHYTzhGJ
 kk1N+hXDPgN7oVmnie1WjAxfE35ewiQ=
X-Authority-Analysis: v=2.4 cv=Z655j3RA c=1 sm=1 tr=0 ts=6b12018a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Ap6q5WERqFDIfUOaLDQA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: SuqyJYdJAwU3QMAIlgjeq-5uBb4y7dLN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5NSBTYWx0ZWRfX9EwqHM2SMPwj
 zJ25jrlMiq6afQ1mzXpX4ZW7BTIkx3HFlg6WEQyI0phgBkbR5f/3nlEB0eFKA4tAsCTjHGHG2DF
 O7vQXTBnfQ3E8qootB3GU0rSswPVtIGrshc/RQ4LynXfyIARDzBgKt4jwx9pba6J7+JPm7QeSTE
 1R1YdoBw0SlmuTrnIuFXAG8aUHI3tpfF+ePszWpbFoaVkcS2E5stnFkjCSOsQp8xzK1QNRQBP0k
 Gp2HC6TsOCZShHS/KxXL0+iUVnJwWIFWbHG0fqCbx1i90aA0REKAopyEDESJBRMdim8dv55mRTC
 MCqsOmU1Bk0PVfN1mnPacKb6O/RLmnU/0KT3N9jCZ0xxpL9L9MP9IXad2TSIkRmwzfPiQDKe9SL
 2iQAqXi2SU2GNlrGRlAIP5uUDQhn4m5XYab744CUVpQWjhCnIdyAGHEBQd1Y56bjdaKCsEAlaza
 prNl9056OGCP36o9FBA==
X-Proofpoint-GUID: SuqyJYdJAwU3QMAIlgjeq-5uBb4y7dLN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 clxscore=1015 suspectscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030095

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

