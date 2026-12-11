Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975348;
	b=c+ug/ZgwqBH8jynYzFQusECBvVoqfgFqeI9IiFmNkoLX/90fbCj62L74pnJ4/27acGeB
	 awkfP/u1JADN+HcljynUse3HSkIauVf9WlLY2IMIjtTD8WGu3DzeUSodou+7uiO8C03Rm
	 cUygU/4MhMa7+H4o9SqqvpxPhIF83Pz4hJ6D2dhvNTDU+YSJukZOU/4cA+AOyGTbKgdX8
	 Sjude9C/e8F1jTrKet4Fpmu7458NdC+5OZNhN38S+Rv91DxtH0Yg4hosX94h3buh1beBa
	 y9nfsPDwGccoZlcgwhQo08ZT5c4qRl+ROU1eR+FPyKKGF6cs67lyJOKXeUoKj7km2TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975348;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=L4YjNk/NQS1MdHDn5+qeYcURNhwsWFOiSQ1itbAf3UE=;
	b=o3ub56WJpHDSfSx0n7NRhPXhomKDOJGXKIpOIJggsC6Nd2jPwFZwJCctKH1936e8VbTN
	 yDN/08Q+BTECc+FgsnfZBLfNGT0+UGgKTQcRjY+Ng3EaewBlasUZrQt/sYiDKBktqHYRH
	 PkfCuJWxIxJU1OVdFOTODYz3mTboePlY9z3W4E11My1ECrBV0Msgx2kYh4Nr9PxcAO5rc
	 aqN7RcGd/3UQepoSsyu9HhjGqYDWTfsC0/jI1RlsoGjA3UK2tmcd2v9+gxwK8eEaMOqye
	 imC39gSbDo3SJ8cvHg1OuHN40U8h58nyXUYDdRpUcLocZ6MrwVpIvbqGbF+zgwP9HvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.92
Received: from smtpbgsg1.qq.com (smtpbgsg1.qq.com [54.254.200.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8DE5606A329;
	Fri, 11 Dec 2026 07:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8DE5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796975319t6e76de1e
X-QQ-Originating-IP: nnkjntcx+yQJy2Iyi7iO25KbFkWN1mWSV/x4v33ZtXM=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 15:48:37 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 970763710888401829
EX-QQ-RecipientCnt: 18
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 15:48:23 +0800
Subject: [PATCH v3 1/5] media: iris: support decode-order output on HFI
 gen2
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
Message-Id: <20261211-iris-va-fixes-v3-1-41b1b1b554d4@radxa.com>
References: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
In-Reply-To: <20261211-iris-va-fixes-v3-0-41b1b1b554d4@radxa.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 dragon@radxa.com, Chris Obbard <chris.obbard@oss.qualcomm.com>, 
 Deepak Sikri <sikrid@qti.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Loic Minier <loic.minier@oss.qualcomm.com>, 
 Jason Pettit <jason.pettit@oss.qualcomm.com>, Xilin Wu <sophon@radxa.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=5021; i=sophon@radxa.com;
 h=from:subject:message-id; bh=nfO0ZvEIONJEMMBGxZD0hEH9nLkGxebD7bLyt35Ui90=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnSqy6Glkn3MrPcjlbTv/opw+61VeyfeKGI/saghsdz1
 oXJXnnUUcrCIMbFICumyKIQzzCXvTL32lOxUj2YOaxMIEMYuDgFYCLy3gz/vRRNT/PZ6z5kOPbr
 Mm/e1Ut3/mbt7v8dPKHz+XejZx6LzzMyvNq2UmiCPXPpBj6Vsgw29v/yLOot7c92f5FsYuGr+iH
 JDgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Nt+z/y60tPnU/dCR/95tzZBdAYu8FimGkZWzBQCRqgP+Iy9udKib7xJa
	5pBw+X2Py3XXHCV3jPLhrVsjCRMTy2S7Yg/ZL2TnsiF9UJgmON52Sdhb0nZHRcZv65aX8Kt
	s4lyXhbGb6TMmqIF4+E2Pih6Jg0UzGn35XlEVxlV1shW4UlGxwU4IG8FGYA4U4pKvMmXqtH
	2OtW5eEnJ+2Mp1tu37+NRe80w0X7BVEcVeF1MrJQt81jCHJM4qnEs4TFvNB5B9CzZ2plsBv
	FYpJaHbK3Y/X8cHyHxFnJ2qwa7OTvjQDE4Dz/faubI/lbKuSJh+bzms8KNvB0RYVbQBIYKs
	zuQw4WrZgnMTfYy+SAecI7gIO8o8DXg3j59Y4q9gQtPrRnrjp0uErlUpYCRXyaR3yyhQc5r
	NT7PUcMNWDQLIgul46ZNT6amlTZ5YScpJ9D2v564XQ5TExJcRFJNZNmi23b5UHxKxOA71tx
	lTDpPZk3w9vYtfc1iiXS6fFjjSifWnWSaFzzORPLzgXP5x3QgyoQvb1ifUawp58625hDZ/c
	S7uBjL2qeASpbPE1UpU4cRxjRSGXgmTgmph0B8DpP6vIye6BQ8KNhdB0TvQvynlffxdBota
	EaOogHLdGgJviJdHIaNh0Eqh3FOXGP5dNWUT0ppZBiA+xSem6Mzzobi1nZx49tctGNc/AMk
	T1SP3hn2Cb/5DoLebGynKpCZSDgcJPs+fJeXYfjT5Dwt2tn9dDanZYfn8AtEfluoiMSv7zi
	jkNiofo+a0VFbB1daW7uHUGEoLaqyxPbHgzzKO/z2Il2wejGWlFVfob5hVxhDHh/GTShKvc
	bHgNQDjCjPkxnAfUs2Fqq5EzDm4+f3NBstZvGJCOrikvkYtqG0GE7XTYxfnCyVW7VGCNQ9h
	CDAn0l+uKl4OXm/tJWl1W5XRZl4NNX3LxdhtbyRYGBFNBBK3AurYSDlboH0biY6Hw49w0vW
	dnIg48zQ24lfI6If/BF/LQ51OCpegWoNPkfWYXyC3Eh2pWjAMBo85Y7ND06wZA3XhXNSGDF
	EOMVj7W1YMKx/P7SeJa599PJWHmV4=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

Venus implements V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE and
V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY, which let a client ask for
decoded pictures in decode order instead of waiting for display
reordering. Iris does not expose them on HFI gen2.

Add both controls for HFI gen2 decoders. Enabling the display delay
with a delay of zero, the only supported value, selects decode-order
output through HFI_PROP_DECODE_ORDER_OUTPUT. Display-order output
stays the default.

Acked-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  8 ++++
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 51 ++++++++++++++++++++++
 .../platform/qcom/iris/iris_hfi_gen2_defines.h     |  1 +
 .../platform/qcom/iris/iris_platform_common.h      |  2 +
 4 files changed, 62 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 4f2633bbb49f..0b59fc79971c 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -163,6 +163,10 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return SLICE_MAX_BYTES;
 	case V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB:
 		return SLICE_MAX_MB;
+	case V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE:
+		return DISPLAY_DELAY_ENABLE;
+	case V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY:
+		return DISPLAY_DELAY;
 	default:
 		return INST_FW_CAP_MAX;
 	}
@@ -314,6 +318,10 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_BYTES;
 	case SLICE_MAX_MB:
 		return V4L2_CID_MPEG_VIDEO_MULTI_SLICE_MAX_MB;
+	case DISPLAY_DELAY_ENABLE:
+		return V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY_ENABLE;
+	case DISPLAY_DELAY:
+		return V4L2_CID_MPEG_VIDEO_DEC_DISPLAY_DELAY;
 	default:
 		return 0;
 	}
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 79bbd06ef8d2..4d73e3be7a5e 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -187,6 +187,23 @@ static const struct platform_inst_fw_cap inst_fw_cap_milos_dec[] = {
 		.flags = CAP_FLAG_INPUT_PORT,
 		.set = iris_set_u32,
 	},
+	{
+		.cap_id = DISPLAY_DELAY_ENABLE,
+		.min = 0,
+		.max = 1,
+		.step_or_mask = 1,
+		.value = 0,
+		.hfi_id = HFI_PROP_DECODE_ORDER_OUTPUT,
+		.flags = CAP_FLAG_INPUT_PORT,
+		.set = iris_set_u32,
+	},
+	{
+		.cap_id = DISPLAY_DELAY,
+		.min = 0,
+		.max = 0,
+		.step_or_mask = 1,
+		.value = 0,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_milos_enc[] = {
@@ -1106,6 +1123,23 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
 		.flags = CAP_FLAG_INPUT_PORT,
 		.set = iris_set_u32,
 	},
+	{
+		.cap_id = DISPLAY_DELAY_ENABLE,
+		.min = 0,
+		.max = 1,
+		.step_or_mask = 1,
+		.value = 0,
+		.hfi_id = HFI_PROP_DECODE_ORDER_OUTPUT,
+		.flags = CAP_FLAG_INPUT_PORT,
+		.set = iris_set_u32,
+	},
+	{
+		.cap_id = DISPLAY_DELAY,
+		.min = 0,
+		.max = 0,
+		.step_or_mask = 1,
+		.value = 0,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_sm8550_enc[] = {
@@ -2211,6 +2245,23 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_dec[] = {
 		.flags = CAP_FLAG_INPUT_PORT,
 		.set = iris_set_u32,
 	},
+	{
+		.cap_id = DISPLAY_DELAY_ENABLE,
+		.min = 0,
+		.max = 1,
+		.step_or_mask = 1,
+		.value = 0,
+		.hfi_id = HFI_PROP_DECODE_ORDER_OUTPUT,
+		.flags = CAP_FLAG_INPUT_PORT,
+		.set = iris_set_u32,
+	},
+	{
+		.cap_id = DISPLAY_DELAY,
+		.min = 0,
+		.max = 0,
+		.step_or_mask = 1,
+		.value = 0,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_gen2_ar50lt_enc[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
index 2b8b057d35a9..e89ed4075526 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_defines.h
@@ -130,6 +130,7 @@ enum hfi_flip {
 
 #define HFI_PROP_FLIP				0x0300014c
 #define HFI_PROP_SIGNAL_COLOR_INFO		0x03000155
+#define HFI_PROP_DECODE_ORDER_OUTPUT		0x0300015b
 #define HFI_PROP_PICTURE_TYPE			0x03000162
 #define HFI_PROP_DEC_DEFAULT_HEADER		0x03000168
 #define HFI_PROP_DEC_START_FROM_RAP_FRAME	0x03000169
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index cddab9a9c375..aa8cd2e1b3f1 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -211,6 +211,8 @@ enum platform_inst_fw_cap_type {
 	SLICE_MODE,
 	SLICE_MAX_BYTES,
 	SLICE_MAX_MB,
+	DISPLAY_DELAY_ENABLE,
+	DISPLAY_DELAY,
 	INST_FW_CAP_MAX,
 };
 

-- 
2.56.1

