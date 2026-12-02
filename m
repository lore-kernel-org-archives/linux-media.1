Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206484;
	b=kXYTRLZV8CaoHCEK/XreiUIb8a2pDCIz5QafYLUiFI29TVKhRgvgkA/lKFx3eS+jPsxg
	 ib+VhWsULoRrzwrg8XZBXs43D1HXvhuUCcbFkcYyXlal/CSawyYiJnChT5JW2jIwCw6nz
	 TNpWBsn2L7ru4h8PSabFnHqOmk8q/MqNSx4KKXGfleETaZLf3GYvwEFGgmQfHKnluJgNi
	 xt6rP0RHYDCZcAhXrKX08CUJBoM3gGuOuy7Wl3TkXhfUJdS62lhAJGj8kTDyKDxTjdWgK
	 ZW358HLcT112UlqRxcKzcKSRX08r4NasvLB76osikKMwUySZ09lhygZ91R6slGVyv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=b7rz76kJghnY1DCoDDr48skMB8BGlZ0NeVQl8FO3Ojk=;
	b=jrKzURlRgR6AG6QfmsdGZU4B5vDluf0xZg1yYcqv8sOGFwB+RcnhkARc/Qy8DqIdaU5b
	 rfmyB3fvCXHcuVa+mm+Q1O25LjB9aJbyqmYnpq6s7SJ4z2YJOrF9eqszOjx1bs7+t/BdX
	 bXMOh6MpTKaUPs0UJ8bLsw7qzvg5JgjqSjvTeoJ39q8ZPKPIajT0SmX17XtquPzwH5mCf
	 AC6A6GL3vG3VahHvk2+r3qyarKeTVUEaSOzpQF+BvzP/eRZTNrC4y02LTwWQIzeiBP5+f
	 RD01hqgTeJn9fUgG30+xOj/yN17nppmEXbo8nSlUKlqaoGapiavo1l323JJx9OwlrZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PAc7Qmsj;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C6A606A323
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 10:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C6A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PAc7Qmsj
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so7717909f8f.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 02:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796206483; x=1796811283; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b7rz76kJghnY1DCoDDr48skMB8BGlZ0NeVQl8FO3Ojk=;
        b=PAc7QmsjY9Jlb8CCS3xnjRFJA0O+/IxWaMlCLmdNmUirLeBn2IYyV1HopX1n1BsRW1
         OQtvN7CywH8cxNc3h3PbcV7CZP8oktZlXWUmVCcS5Cnw7Z1joJLXJrYsTzMUg/KcfoGE
         YwwU2wY49i5/mNzJgokbOCbFGj1HaaldbAkHyPKig7nh/LcLBibB30TQ9BFbniVM/Y9D
         US9ENP6ggR/WtTcZIRHypTPRhIk13fnz+R7+BdWlXdBwpxdySJ20pxeAcYQqyMbRF1SZ
         2ELjdRiL+b8kkqoKAi378+Z4j2Sxiu8GqS8i4SeoS6Hn5s/0+6lePARxgLEltDWxHTRq
         vNYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206483; x=1796811283;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b7rz76kJghnY1DCoDDr48skMB8BGlZ0NeVQl8FO3Ojk=;
        b=fk/swiyDJzpmVSXM3UtEJf2UQWdm1PaHY9dqRQYt80eDDU/X8lHC9346cQPSMpYGeL
         cbrL46PqAbbBvRa0dFURIRuFON9tDLd/gt5GmLEZOaosSXgQILSVBNbso9bvnHq4eCHA
         2VHS0EXVDBYFI0rwrPxb4ZMzZZlAFw5lz7cYurYpq4DOD2AgOdp/yp4OBFKcprT6kCa/
         9ryEK4Z3lqiQrmlhDyy7LMyhbgZJNw7YHn/iVPe/qaByv2dxO9wASkA09NCOzq0RF4h8
         ff6ujvoRR+jx/2ZKd2yGfYA8FPqfLd4Ow/kw4YJbPsmuodFABQZY8w4P8r2XB8WN68BI
         ZBOg==
X-Gm-Message-State: APuU4Z+05Ktp1NP4Rnk3NWzN7TF3YgaqBPgc2ZF7kGj9ekVGlcM4Cg2Q
	VRT4jflKpJgppPWq6PiUaIeN+kxS94UmssMq7N+O5VZfNhv27L+d5PQI9VeZSuz/Mfg=
X-Gm-Gg: AZFdTZf9RYCYccXPsZXIxC0Ky4mWnjg6aIGbPQQERQdoRwaVCaEiDjxjfHVOpZr1sY2
	mlNhzVxyPNCgWJKexEGnqMC/3NOgvdtcTtZbxtgUfFid89up3kxmaHF4UGjt88ShDMg6qg2bDJ8
	h6M9gOTdhaAiucAU8ZMqZqdCY6Z+8hugrFEOufQ9/o2UElPns55sn4VAM+Lmw5G/TNQi7T39Pe8
	9iXzZaeFfDWUzwMGil3wB/ORE4bYFSYRkDs5SRklGwZIT+feV0igyCeqLFhMhWjEXoeFLZnvQoq
	b+qI073zZXdh+4irH2nVU/LVkfbaWv+1lrlLzRgNtHic1JnglCsiaWae90Hsn6vnc50Zqs7aMhG
	bKcCW1U4VN3EsnL0KI6z73z5hbIMsLxL1Pd3vmy8iNWKyArUHOKCLsWbqPW14GHDULTsEo7cZnu
	OwHjVK4B+Xk5QirPB4p/1r+xZnT1rz1DmHEB80roG3cd0gCAKI8gKSeN/oR6fbcSsswRTcRNPIF
	FyRQPmj5/J5OxSOq+6U62K4EUqxtxmZGFIbFYf1zZAX6BzYkKn4CLalGSY6fhiOp0ymV/de8IDh
	3n1sg84a+JftyCG5uHCfD1V/FYRKryWIGlG9bqYsvk9bE/FSJOg=
X-Received: by 2002:a05:6000:455c:b0:4b2:1d92:211b with SMTP id ffacd0b85a97d-4b21d922811mr40546514f8f.17.1796206482495;
        Wed, 02 Dec 2026 02:14:42 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cd29a369c1sm2223116f8f.57.2026.12.02.02.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:14:41 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
Date: Wed, 02 Dec 2026 11:14:39 +0100
Subject: [PATCH] media: qcom: iris: gen2: support
 V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM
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
Message-Id: <20261202-topic-sm8x50-iris-venc-8x8-transform-v1-1-8f427de3b2a4@linaro.org>
X-B4-Tracking: v=1; b=H4sIAI7vD2sC/yXNQQrCMBCF4auUWTuQRCrBq4iLJp3oCE3KTCyB0
 rsbdfPg2/xvByVhUrgOOwhtrFxyhz0NEJ9TfhDy3A3OuIvtg7WsHFEX30aDLKy4UY7om8cqU9Z
 UZEHnxtmEEM/WJ+ipVShx+93c7n/rO7wo1m8bjuMDRcLSmogAAAA=
X-Change-ID: 20261202-topic-sm8x50-iris-venc-8x8-transform-225d0bbc318f
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 Neil Armstrong <neil.armstrong@linaro.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5813;
 i=neil.armstrong@linaro.org; h=from:subject:message-id;
 bh=up8GHhf0qnYy9zc+R2+Qbo+IpYPd3xdq1sTy9Fzx3sc=;
 b=owEBbQKS/ZANAwAKAXfc29rIyEnRAcsmYgBrD++RrnlYg5GN0/ntHuXvT1T0mKh7u2rnXZcqxAS4
 z3jKJiOJAjMEAAEKAB0WIQQ9U8YmyFYF/h30LIt33NvayMhJ0QUCaw/vkQAKCRB33NvayMhJ0cvYD/
 9mkA1WElFFB5VTE8WxQivk8IEzQpsmOAoTuMmfcZlMW/j73GnLu1cuuHChzD/XW+Uq9UTHgQbuvATo
 UNQncelfGoeC3R6hqPxWssaChXsgWMcNPhFV2EXkduB9hTBVTf2ZA7i4LVhYfSKhK8Zw/GZitTVuFc
 YckPYNx+sk6v9wavdZWo7pOeJPTohYVSLVOG9nQXEpv9fPwpr4kJeXscgVnya2hZsvq1w/GfFp3fqp
 IHB8z/+MmoY56v+oFqMG/Ivs0fzA5b2uGX2l/lMu3Q+pjrXBhy3U/42rTS+tyk5irTSBVFdLkZbZw8
 b/y0aulpov6boRI//GIS6xZkEGrnulQ8TLV0i4cRG34ctD7FBlTqaETj9C3ZK6im7eSFL64uThgT0o
 Dt/+FWnq0R3tNy6AdZppSJ40XdZ9rS+cFQyYky87wCKaOFRjrVppMV9BhKxzK50pdWc8DKrpt4XdCt
 G8bLf+/2z2HfHMBNnxgE+gpJevVzWuxNKYj4KrcPb8iPTHzsflYpKZIfRZlcp49bBA7NEc6i059n+P
 sfZYq0SmbukLSWhfgI4ya6ItuB+IlHQREBf3XJjaIQxX+4knQQ9iMex9K4xTiRiPqTjClS7rr13Eeg
 euwQ9tFRacyXK8TC+otFN9Hbh6laXbMszJUJd8LiNLcYw2v/cpdmTq9ce22g==
X-Developer-Key: i=neil.armstrong@linaro.org; a=openpgp;
 fpr=89EC3D058446217450F22848169AB7B1A4CFF8AE

Add support for the V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM control
to enable H.264 8x8 Transform with the HFI_PROP_8X8_TRANSFORM firmware
property. Only allow it for High Profile encodings.

Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 29 ++++++++++++++++++++++
 drivers/media/platform/qcom/iris/iris_ctrls.h      |  1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 10 ++++++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  1 +
 5 files changed, 42 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..2c794102a7bf 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -55,6 +55,8 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return GOP_SIZE;
 	case V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE:
 		return ENTROPY_MODE;
+	case V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM:
+		return TRANSFORM_8X8;
 	case V4L2_CID_MPEG_VIDEO_H264_MIN_QP:
 		return MIN_FRAME_QP_H264;
 	case V4L2_CID_MPEG_VIDEO_HEVC_MIN_QP:
@@ -206,6 +208,8 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_GOP_SIZE;
 	case ENTROPY_MODE:
 		return V4L2_CID_MPEG_VIDEO_H264_ENTROPY_MODE;
+	case TRANSFORM_8X8:
+		return V4L2_CID_MPEG_VIDEO_H264_8X8_TRANSFORM;
 	case MIN_FRAME_QP_H264:
 		return V4L2_CID_MPEG_VIDEO_H264_MIN_QP;
 	case MIN_FRAME_QP_HEVC:
@@ -876,6 +880,31 @@ int iris_set_entropy_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap
 				     &entropy_mode, sizeof(u32));
 }
 
+int iris_set_transform_8x8_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
+{
+	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
+	u32 transform_8x8 = inst->fw_caps[cap_id].value;
+	u32 hfi_id = inst->fw_caps[cap_id].hfi_id;
+	u32 profile;
+
+	if (inst->codec != V4L2_PIX_FMT_H264)
+		return 0;
+
+	profile = inst->fw_caps[PROFILE_H264].value;
+
+	if (profile != V4L2_MPEG_VIDEO_H264_PROFILE_HIGH &&
+	    profile != V4L2_MPEG_VIDEO_H264_PROFILE_CONSTRAINED_HIGH)
+		transform_8x8 = 0;
+
+	inst->fw_caps[cap_id].value = transform_8x8;
+
+	return hfi_ops->session_set_property(inst, hfi_id,
+					 HFI_HOST_FLAGS_NONE,
+				     iris_get_port_info(inst, cap_id),
+				     HFI_PAYLOAD_U32,
+				     &transform_8x8, sizeof(u32));
+}
+
 int iris_set_min_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id)
 {
 	const struct iris_hfi_session_ops *hfi_ops = inst->hfi_session_ops;
diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.h b/drivers/media/platform/qcom/iris/iris_ctrls.h
index 08db80744420..6c81c14153e6 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.h
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.h
@@ -29,6 +29,7 @@ int iris_set_bitrate_mode_gen1(struct iris_inst *inst, enum platform_inst_fw_cap
 int iris_set_bitrate_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_entropy_mode_gen1(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_entropy_mode_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
+int iris_set_transform_8x8_gen2(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_min_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_max_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
 int iris_set_frame_qp(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..a8848ce522ed 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -357,6 +357,16 @@ static const struct platform_inst_fw_cap inst_fw_cap_milos_enc[] = {
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_entropy_mode_gen2,
 	},
+	{
+		.cap_id = TRANSFORM_8X8,
+		.min = 0,
+		.max = 1,
+		.step_or_mask = 1,
+		.value = 1,
+		.hfi_id = HFI_PROP_8X8_TRANSFORM,
+		.flags = CAP_FLAG_OUTPUT_PORT,
+		.set = iris_set_transform_8x8_gen2,
+	},
 	{
 		.cap_id = MIN_FRAME_QP_H264,
 		.min = MIN_QP_8BIT,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
index 2b8b057d35a9..10d4750c036e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
@@ -53,6 +53,7 @@
 #define HFI_PROP_LUMA_CHROMA_BIT_DEPTH		0x0300010f
 #define HFI_PROP_CODED_FRAMES			0x03000120
 #define HFI_PROP_CABAC_SESSION			0x03000121
+#define HFI_PROP_8X8_TRANSFORM			0x03000122
 #define HFI_PROP_BUFFER_HOST_MAX_COUNT		0x03000123
 #define HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT	0x03000124
 #define HFI_PROP_PIC_ORDER_CNT_TYPE		0x03000128
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..8ebd1107df00 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -158,6 +158,7 @@ enum platform_inst_fw_cap_type {
 	FRAME_RC_ENABLE,
 	GOP_SIZE,
 	ENTROPY_MODE,
+	TRANSFORM_8X8,
 	MIN_FRAME_QP_H264,
 	MIN_FRAME_QP_HEVC,
 	MAX_FRAME_QP_H264,

---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-topic-sm8x50-iris-venc-8x8-transform-225d0bbc318f

Best regards,
--  
Neil Armstrong <neil.armstrong@linaro.org>

