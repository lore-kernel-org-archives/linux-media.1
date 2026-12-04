Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408718;
	b=miakpbxmqdqEAcfhKmIlmGZgtv1jGBvBk6MxcI3mVJ3NAGqu7OR1utvi9oL7r/3mhAef
	 7bbHIi91d6oCSWjQbiOu6cK3DglWzs+cENbi77WabKTAIlfSUN1XPCNpFNQtK4EJP6WdX
	 fnp7M9gvaD6Tlgmj5JhCt5xwVXLZisyXexQ8oO/9u1hOTjlXiIIMn9OfY6LDZBXPrrqPD
	 Z0Gi3hRlv3b23ssdHtPpLjZF2eQ+IbfI2DhYLNoJskF2BNNzvlniWg50zCfJsVxF2UziW
	 KtPWfz1YkRLHAKAt6AaygQpd6+IK+XAQlbs7o8sURCsaBc9pygRbgTsMoyrqz5hnOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408718;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0t4SgEae6yJwwd+CTYjqMsXP0VEQ4ljxk+okBeNZywc=;
	b=LZdRKRwZB/M9x9hwrxY0MTiyfkK+jwK5SgFF+uPyCxVGLQ437LFKlrMSnZyzskVGTSFU
	 +yLqeaM8agrRr825EKEMYXyO6/WOvk4SsQGjvIanONfFyfQfeFEzr8j12BNVjj/hN2HcG
	 c0COOlUF+owtNWbJON1BVWd1rkTONXdNqTubI1H6fQwi2AaUbB173rqTOU9s8Hiiy+Pby
	 wkHIGV/rc6ufTGC6bTAsX31D62BUq4s10d1YjlOtNj4OeNt4Gm8BdzEkgjT0jh/AU7N8M
	 u/xXgEoiipyVsoLGrI3XdUFyTzQib8qNqsoEVTgmwjHSBgflow3YgsSX5AHrGRHKnBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez8LAtVn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0pmm7kD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFAE2606A68F
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFAE2606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ez8LAtVn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0pmm7kD
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6jcZ3740770
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0t4SgEae6yJwwd+CTYjqMsXP0VEQ4ljxk+okBeNZywc=; b=Ez8LAtVnVwnx2C3E
	69tUx/zixiCsft+5o1gjTMSyzQxHIQKi/Gr+SLQF0zkacnvRYMkr1m7WsA2MvFzH
	NzTx9HAtRNOGBgwSGMo7o+454Q4f5x6XzeM0K+c8bX6zYUwipCeFlOyUirhUKMqT
	a7OBC884LALQyaIddqAkomDA9gagycY/Mpf3xzM5K32cr8yUMhi6T6dQg818/754
	XY+bxThOvmIBNE5ZFIbKVTHk9bYhzJrxwkTb7Y5UgJWHPLVMAiEmBemi9PMewTwB
	Zb6+CTeDJKlWsyoc2uJM1azI3YMGgQixqfVX7P8Hk+C3TM2SgwK19euyMq2TF0za
	xC9CUw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qjfx6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so166283585a.2
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408716; x=1797013516; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0t4SgEae6yJwwd+CTYjqMsXP0VEQ4ljxk+okBeNZywc=;
        b=I0pmm7kDl8kUzWv8VLxiius1LBglCZ6htTLwudN/h4xOyPHmZvyJtXxeY51PI1tIji
         duCF7Fcj+GsNWpOp1GlHG/TRXpeouTJpUZ45dPT7F5RoWlEg33JlzP+a0KsFh/qrwTxh
         V904d5ipKK6rKN/kmb54kbw0waEsHWaTU9nA8BKNIioc05VDlMuPQYWWeTiCvMOwAHOB
         rG/JV9bWtaNWzTfY4UojATGYKedo39wwv9ok5d6wUn/0NqSAUwWhrXChXaf1Bt4EsMnU
         Dbp4o8EX5CNp30/aTtzJ/qI2f+zdSNScZ1yLjAaq2Tbgot5VKQEFt/atUtyJFBJNX/KG
         mZaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408716; x=1797013516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0t4SgEae6yJwwd+CTYjqMsXP0VEQ4ljxk+okBeNZywc=;
        b=tgO7t5YVJp1PoPPounkgf7+3DHFo87AB2opT+dAEGjKQG9QmY2GWMQmIb9XTJNeigB
         DzD0cR276IeK+vDuT2C74vxU54GlCA/V2uKYxhohK05yfD2iKPgeclDihke6oFGmFih5
         yN2PIN1fQ27i6PXR/cyrE7Z3yV0J3D92boijX0ZTiFhpYBHhlzR19lXZChYxSV+wI2oi
         uIUoqs1LduAQ+yz+IWHEvhfjQaElYOIbmEVYF0J3DXMqj/y+LMGwHSZ2EVHC4ud97cS+
         rsa1BJX6UUd6EoK4Ol0fMQd2767VuDswbuwePbK4NyhMjlJGDMMqJb9qkdIBXq+Rohxn
         X3nw==
X-Gm-Message-State: APuU4Z+XEuUlPYsHxyL4kVn4IfRjURbIAMs0R+ZosBziPcOqyGIpjkl2
	KOLoajIVm+1VR9wNzu1bdZxLTo3fZJLA6wb2fRv011oE+tBJKB9UK8Bb+KU9i15TMOvTsXnxTCQ
	1U08PS0U42H6cyu57/beS9jS5acA//0JG5f27pylbEjJ48W/IcIqt12JBRj1ww1dlBg==
X-Gm-Gg: AZFdTZehBFW6NbPqh0k5hCjo3ZoatiYC+7q6Ez6WpnW8lsyjT0e+z8U4vdNi7xvBVVp
	Lehc/zdVQ0pCNvVZ8wTzT5eNsMLOMdmO+vGX4kNrKQLN7oMVb/0mrPgZnEO2IYnPgsUPw95rLgk
	YnfVPE1AcWMqlHSJpJS79qb5Lr9cBqDpjdgCTpNCA574olg60wn4QI8WKdWbWk1YD5c4eVPmIkI
	01ubpbqhg1IpwQdsFffSEIc5jxYo5LmoxrBkHZN76g9hFhxRVHQcgthZrwVY89ZNSeD3FHT+pil
	j3Ik4+OrpPnv2YlOlCAjNuBJ5fK/5Di+FcCIVx70TqE+nUx/Rzhz4Jac1gBwGAW9tLjFSGdqKuG
	y489nm76aonjKtEaWtvq09V6ZxY/Lkq46kxxndgnr7GmlGNppYlOyIi/M6f2bgix2kB1Xv651dO
	4BPMYu0fYqToJAcqbw0jXIhKVotws/l9/Zol6+h8yKU6v/EqNCW6DIEniEe6+wow==
X-Received: by 2002:a05:620a:1a10:b0:945:fe1c:82b9 with SMTP id af79cd13be357-94a82e09ea8mr454414485a.46.1796408716145;
        Fri, 04 Dec 2026 10:25:16 -0800 (PST)
X-Received: by 2002:a05:620a:1a10:b0:945:fe1c:82b9 with SMTP id af79cd13be357-94a82e09ea8mr454408985a.46.1796408715633;
        Fri, 04 Dec 2026 10:25:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:48 +0200
Subject: [PATCH v2 07/13] media: iris: support read-only controls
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
Message-Id: <20261204-iris-vp8-v2-7-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2268;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=j4EoLHHC64wEY6wgP6wDoIU89TdJG44SG8quGee9UFQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV1fdJfCsZptIP52KUXhLxDIosECXxN5gdUI
 DH3jY+1xiOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFdQAKCRCLPIo+Aiko
 1RwWB/9asRxTXaIKveJEVYJksLFZYp2RwR1Zqz+rovq6IHV3orJUlUllXeGwCMew+DvufNHtxmI
 584ccV7XbMTJQ8a2fDKMH8Gr+gNEYWY8GFSMvXUU03b+yDlMPWwhbIHLV0dAPlBlDHK+I2/cdT7
 YaicFxPveFcAbu6RglIlLTGO5q7rV2CG65Tq85IdGfX8nlzllYhmm/uu4cxoPU3ozDKVJSCK0jJ
 b5qToYXe2o+BJnwgUMZ5/y0ZTTbHPRA4v+anthFSOPrFXjyk1xLas0Lzns64setbJE8A0qFejIY
 Vk+4uZotGiGZvcjD/cGJoHbV8qz2tskJNPRTXYsfMa9b3bw6
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b13058c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=B1W3i8e_nRq3uElxhuIA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfXy5nl7guh255i
 wcjlv3nW//NXR84LyNG80rTMG5cMovUqQzjUShtd5xtpydOjc0Z1qfJNyv5laK9r8Yxq5hvWvCD
 7/A37X4BPg1lAFb710IksL2wp80YdCc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX2QmSrRBKs6Nw
 KEJSfhzifdD6s6PPByI1/Bj/4RHvJ9Jh6Ln7vVY+WndnxA/rnobeLlYvLrn6mfUv/WzaSh69NEb
 FZXy64dS082h6AMLwzvDVkTWIohDUuANHrmV8N9ZEZRtB2s5k6tQRkoxX3Ig4WW0aqgNNQWK9DB
 lE5gqbNuE4eNCnE3BkSRqMXriAKrCRhcwMVgvrjxbQg/hQyRWh1y4jQ+mGwiuUJ5OwT/WGYcuxV
 exDfLpMlN06OyuiWP/Rl3eYuZFKOIXjgkvPSMcrdKFvlRIe5fXv6VWK+SDx60G3t6AvToCeBZEH
 t/2tt3CH8+QTHrQVODVdts8K7UXIdOp3RwbGaBFfaEYZ/kDWvNAtrk3R/N5mfIyN5oQxkK0mH05
 RFWhX+wnWmJ0EkUfuO7X3y45vEcUHeADYom/vSV7o8AA9b1ouE1+hW+/pCooZKMxVLsEZjq7UdS
 04pzpTRh6rbAIYbjPaw==
X-Proofpoint-GUID: bQ09zUy63ZI68Eu-2cbdAbea9Nv6GXcK
X-Proofpoint-ORIG-GUID: bQ09zUy63ZI68Eu-2cbdAbea9Nv6GXcK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

Some decoder controls describe the bitstream rather than configure the
decoder, for example the profile and level of the stream being decoded.
Userspace cannot meaningfully set them, and the driver needs to update
them from the parameters reported by the firmware.

Add a CAP_FLAG_READ_ONLY capability flag that marks the V4L2 control
read-only. The V4L2 core already rejects writes from userspace to such
controls, so the only updates reaching the s_ctrl handler come from the
driver itself: store the value without the streaming-state checks that
apply to client-set controls, and without marking it as set by the client.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c           | 8 ++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 1 +
 2 files changed, 9 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..f1903e028ea8 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -331,6 +331,11 @@ static int iris_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	if (!iris_valid_cap_id(cap_id))
 		return -EINVAL;
 
+	if (ctrl->flags & V4L2_CTRL_FLAG_READ_ONLY) {
+		inst->fw_caps[cap_id].value = ctrl->val;
+		return 0;
+	}
+
 	q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	if (vb2_is_streaming(q) &&
 	    (!(inst->fw_caps[cap_id].flags & CAP_FLAG_DYNAMIC_ALLOWED)))
@@ -406,6 +411,9 @@ int iris_ctrls_init(struct iris_inst *inst)
 			goto error;
 		}
 
+		if (cap[idx].flags & CAP_FLAG_READ_ONLY)
+			ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
+
 		ctrl_idx++;
 	}
 
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 30cfa3d793b2..47bca539d50d 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -223,6 +223,7 @@ enum platform_inst_fw_cap_flags {
 	CAP_FLAG_CLIENT_SET		= BIT(4),
 	CAP_FLAG_BITMASK		= BIT(5),
 	CAP_FLAG_VOLATILE		= BIT(6),
+	CAP_FLAG_READ_ONLY		= BIT(7),
 };
 
 struct platform_inst_fw_cap {

-- 
2.47.3

