Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035547;
	b=nEbter8XZkuoD9jqoMf9MHL8SeeBDO1D5Mqpqu9pTEMGco0PF+wnGNb7o8jnQdp0pZFi
	 m1X0JhZ9ckACchuE0xysgph1z5pvAsiEuA5Knb5dygpddN0SGB/PrezNZzhth73miWL/J
	 fz66LbWOAnKmtxzcJy+JXN/aA82ugRGJLAxavKA5+/wLzHt4Aimv8M+N+ax0HC4WafM3h
	 paLiGnYeNU4d4pD9uJd0yO4q+ZHKAeWNkMEdwHwa3sRo/OdZ2p/20kIW2009REXI/qu/g
	 ROTmzlbegKcxKR3NUTWl3sINoZ5QwPOcbqgi+B30vtuFibIDaAztjS/05zXYiYt94DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
	b=kQbnzRPIOQYdzFmLg40k7jOS432sP5gfq70OACJ9f9Td0mS6PMN5tVjRP0zhi6m8JZAB
	 KiTgLTiGR1abXxjaMRkUUkXM+EzwmzPp+AL8KH6sbUoa/kLiFju+l1UObl9G37lBa1IeH
	 Zxhvrod3FVKqWAvTdzkq3kETPP1txyh+JVWCeG+2d9Rv/vloOxOXNF9nzG0w0VQd6GTlG
	 +jqIUP3xPOeb1IpcNqV1e96tpeOO53ihqEZBbrNAVdsefSt6y83gzmWwsC/pxOgKWD+zb
	 z6+ppFJsENxRK1V15PtUJSjskY/0JMRZxCZrR/s2wJJphjJHwPpb7LijBc15++KlIRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="md2G024/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Z/Z+jLT1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291DF606A32A
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291DF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=md2G024/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z/Z+jLT1
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Us391721322
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=nOPwGLCXqX9LRAFPU2+ORy
	7Rz7P+bvzHVnFQMeLUsZI=; b=md2G024/6352vwGzX1IZD3iQzfVKYTtf+TFnbV
	OhqBj8Wfpev+V+VR2huDm2BYXUbYgUDEjxbFVNLHQgZMyeht6OuE79U2gzZD3c3z
	Gph54gHzzsgnap8kMi73AHYV1o+Za/lpddgbYdPD5WX9Wfg8teWOrghuoI89ablT
	eSy8/+SUDCszbwgrLzj7JcKjyPIYiQr+nK4DCGTZ6Tn5aSwOJOu5BOUyc09ggE/I
	2OBHmWgNPnxI5avqlynICrGuzKDrYh/QzweLnNMW8kWFeXL7EtMVnfFv963guCCk
	OkpYir8n4TABGXMD8jCyEyEzUVNx6mQyLvEuBvxmHRBeMjfw==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrs17-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 10:45:46 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8a0619b1fe5so8356274b3a.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 02:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035545; x=1796640345; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
        b=Z/Z+jLT1mTzvjE/ds4rMDyVdvHa0MtRscN1VH83s0FAiA35bkggtuRUgzwEOVcDKzQ
         0fqnew/pnMJkrBaae94NXcD9ovm5yyqfBC4ZFUyE6mUUm3yJ47NXwMEY4XEjTeBh9VpS
         M+QJY8g56KzkFb66QLvT12D1NhCvBH5dJI1XotObfKTbW1UuXIodse7qvra4U3O784gA
         fvPdY9YnuDTnCjd4Jl+tnPJGKdSpZ5tU/Wt6ZQdLh4EyosPDiXxbGDfSFBelYg6Ns9D9
         EKSw6hvZdSgpteiyHfp+k0o6+KSvwVlDu7beWsGZs5FgatxvuVAC5FkwMnCW+DmZ4UVg
         W0ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035545; x=1796640345;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=nOPwGLCXqX9LRAFPU2+ORy7Rz7P+bvzHVnFQMeLUsZI=;
        b=fgWXzJXrhuz7jrz+MwsBnvvya+dFBtOoAlzAvG0HfsmIW70cCSTWrflcAdG7xs+9qw
         S346kcQbjfAwvkjfePfPOWn8RBE3tKRTA5OWKnNN1S+iR0aJy/zmmWqnbCD9rqMj9+UA
         6gsnLUmdYGF+HT8Y6teab8By72f0iZrCd8u4G/40pHVTNLKEXZ3cpdXsbbjjwMK++wXx
         6OLGCxoCQueqIEMi6GEvTmPNhLagCIOpuRLQ8ePFOSfGCo60dvu6p3nocKVvo6Uf7CaN
         D8f9Y/HgFD9ox3W87WKaUkq/oWD74G8s80R/16abK08zc6iSTK6aHbKP8L0VensT31RZ
         9hIg==
X-Gm-Message-State: APuU4Z+jlRXSnVbUOYB6xNbnxiYyHSoXqXIH/TISnaBtIPpT/DDuWkpW
	JCO8hDst0810IWh3x2dQjxp8CGjIPSzgSh5vd6tzDpb8cj5Rdx6/Ze0fR5ZmlaBo7LFE0+xlF9D
	x0bJidzpgG3SyTt3wsN6D7wgHInApM3RJDA4KfEhOuDJYA5CIWoyAafCY5JnjiO4K7WKCD9EoWA
	==
X-Gm-Gg: AZFdTZc11r1XOHz2wQc7vfL8syTarPjUC87gXSYMbH63LojfA9BZx2qH/wpq/qt2VXQ
	IFTrlxy4ez/y3UtXS3++WyIqCUsWKlp5PT3tAR6StEyAwcXqxRgiodVpDbVw1e9DW6Tg224Ze73
	BDTv/pSHFpV8WStpGX8mi7NVOf+7JMOb6MU4Ke21T90FLXwb45dY+MRcTIF6NWa1mbX6iS8CD8o
	Kzm3MwVjJGQBPmI6y8vZ0zNl7hv3+8kCkdOEhGtnDUaeyUwWeIB2NMkUffE24M0tYjRaitQYQ5n
	X5YW5R9o5vne40fOFLA8TPNNG9IT1+Lpl/4fyPS8HogCG/c43Geg28d1EHuQOA41at8bbdPRcAB
	26uczhNKst9umhknnCFEkU9VUlxPXZBUp+vnkTrYK0N4Whm5jD5YQW0wdY+rR7UyjVAalhICbvp
	IsxxkyKcM=
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id d2e1a72fcca58-8c87c09e5edmr27980582b3a.26.1796035544645;
        Mon, 30 Nov 2026 02:45:44 -0800 (PST)
X-Received: by 2002:a05:6a00:bb8b:b0:886:281c:98dd with SMTP id d2e1a72fcca58-8c87c09e5edmr27980562b3a.26.1796035544152;
        Mon, 30 Nov 2026 02:45:44 -0800 (PST)
Received: from hu-bvisredd-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4af1fsm17707924b3a.28.2026.11.30.02.45.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:45:43 -0800 (PST)
From: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:15:29 +0530
Subject: [PATCH v3] media: iris: Retain firmware confirmed video_format
 across GOP restarts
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
Message-Id: <20261130-read_video_format_from_firmware-v3-1-338b8067b54d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMhTDWsC/yXNQQrCMBBA0auUWRsIqS3oVUTCJJnREdLIpFah9
 O6Nunyb/1eopEIVzt0KSotUKVNDf+gg3nG6kZHUDM660Z7sYJQw+UUSFc9FM86etWTPovmNSoZ
 iCL1zOHI6Qqs8lVg+v8Pl+nd9hQfF+ZuFbdsBrgsR84MAAAA=
X-Change-ID: 20260905-read_video_format_from_firmware-ecbb322a6fd4
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796035540; l=4697;
 i=busanna.reddy@oss.qualcomm.com; s=20260216; h=from:subject:message-id;
 bh=vpCFXqXXLWw5w4kKqPDi9gk6ThCV2yrFkxO4mEYs1P4=;
 b=Zgqsz9Sgiwggn6rO8Mq4vcTV0P19gJUUnjMrcuzYTlswFXT2ov+r2lXyXwec2ANAt3Fr8aCg6
 u7OKkfVOB8lDd2aCZJDQAmk52ZR3HkME0QXJ5jEA6pJB2wZMEJ43YCX
X-Developer-Key: i=busanna.reddy@oss.qualcomm.com; a=ed25519;
 pk=9vmy9HahBKVAa+GBFj1yHVbz0ey/ucIs1hrlfx+qtok=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXzsvuYYgn4VEW
 wHUNsraUdHz8+rtLCF/VnYHm9TBoKGNZJc7BGS6EBrhbc67M00o8oftLhG5XGNlnuF9oNnRV2f0
 tv8d9E+SMsXtKdHF7qtyPq7A1tFsxnY=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d53da cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=UrH_bzIhgnSsKCIZztAA:9
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: kpD4zk3bqTCNUR6RnDUhn2_iPFM0264g
X-Proofpoint-GUID: kpD4zk3bqTCNUR6RnDUhn2_iPFM0264g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX3wwx65BGkSQ6
 bRvYueaIkoMY/0Z/ZIBPw6wlKYdP0c/zhxuxzNGQ0edNxgGWplpmc10Vol6crIgHJm0UNBpLZGd
 WplT3AxjEFkm1mNPALPMAWyyQpiH0jC7xEJ6NdU4g7E3ZqaSojc4zAoaJnKoFh9cXYUhkjhQzpK
 IPww6wAG1qIggJwrpiLXAMZjbUiZolRdGQDVjjtXvI6w+vDiQI9Ezw8u/vWTiTgCOpT3bpACqWS
 v7byUkkIGQKX0NaIgVKn5ZcwOpHCqxd1sIjfawTkICgau9CYMOFXgjFkx0LAzy2x1ovioVgp2AO
 6A25kHG894129/vPH3a0BeOLrcVZHXNDwRA70MhkdkY/ZIMEHwt7Kr/aVSl+5wAWIufmCeck5/1
 5jwhNDLEgrOBNW7PzchWMgcjWQAQci/dkWgVdPSh8GYc+YfySjrMSUdCM9a/D/Crvp986hnSkBU
 CwH7JO1rKFLGGEd8Ngg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

During speed-based rewind, the client restarts the decoder queues once per
group of pictures (GOP). This is because playing a GOP-based stream in
reverse requires decoding each group forward first and then showing its
frames in reverse order. Each restart makes the driver resend the colour
info property on the bitstream port, which firmware always treats as a
sign that the stream's properties may have changed. The driver never
stored the video_format value that firmware had last confirmed, so it
resent colour info with a fixed unspecified value instead of the real one,
and the value firmware received kept differing from what it already had.

On every restart during rewind, this looked to firmware like a real change
on the bitstream port, so firmware sent a settings-change notification,
and the driver treated it as a dynamic resolution change and paused the
port. The client then removed its buffers and built new ones for a
resolution that had not actually changed, stalling playback once per GOP.

Store and send back the same video_format value firmware already confirmed
so both sides stay in agreement across every restart, avoiding the false
settings-change notification.

Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
Cc: stable@vger.kernel.org
Tested-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
---
Changes in v3:
- Added fixes in commit description (Bryan)
- Link to v2: https://patch.msgid.link/20260905-read_video_format_from_firmware-v2-1-21a606cdd288@oss.qualcomm.com

Changes in v2:
- Updated the commit description (Konrad)
- Link to v1: https://patch.msgid.link/20260901-read_video_format_from_firmware-v1-1-499edea4d200@oss.qualcomm.com
---
 drivers/media/platform/qcom/iris/iris_hfi_common.h        | 1 +
 drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c  | 3 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 2 ++
 3 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_common.h b/drivers/media/platform/qcom/iris/iris_hfi_common.h
index 16099f9a25b65..9bc5221bd0a97 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_common.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_common.h
@@ -142,6 +142,7 @@ struct hfi_subscription_params {
 	u32	fw_min_count;
 	u32	pic_order_cnt;
 	u32	color_info;
+	u32	video_format;
 	u32	profile;
 	u32	level;
 	u32	tier;
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
index 388a36ff2b07b..a43a9d7687ad7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
@@ -358,7 +358,7 @@ static int iris_hfi_gen2_set_colorspace(struct iris_inst *inst, u32 plane)
 	struct v4l2_pix_format_mplane *pixmp = &inst->fmt_src->fmt.pix_mp;
 	u32 video_signal_type_present_flag = 0, color_info;
 	u32 matrix_coeff = HFI_MATRIX_COEFF_RESERVED;
-	u32 video_format = UNSPECIFIED_COLOR_FORMAT;
+	u32 video_format = inst_hfi_gen2->src_subcr_params.video_format;
 	u32 full_range = V4L2_QUANTIZATION_DEFAULT;
 	u32 transfer_char = HFI_TRANSFER_RESERVED;
 	u32 port = iris_hfi_gen2_get_port(inst, plane);
@@ -806,6 +806,7 @@ static int iris_hfi_gen2_session_open(struct iris_inst *inst)
 
 	inst_hfi_gen2->ipsc_properties_set = false;
 	inst_hfi_gen2->opsc_properties_set = false;
+	inst_hfi_gen2->src_subcr_params.video_format = UNSPECIFIED_COLOR_FORMAT;
 
 	inst_hfi_gen2->packet = kzalloc(4096, GFP_KERNEL);
 	if (!inst_hfi_gen2->packet)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
index f0782c4b1e6e8..0c4ee6361e403 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
@@ -581,6 +581,8 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
 	full_range = (subsc_params.color_info & 0x2000000) >> 25;
 	video_signal_type_present_flag =
 		(subsc_params.color_info & 0x20000000) >> 29;
+	inst_hfi_gen2->src_subcr_params.video_format =
+		(subsc_params.color_info & 0x1C000000) >> 26;
 
 	pixmp_op->colorspace = V4L2_COLORSPACE_DEFAULT;
 	pixmp_op->xfer_func = V4L2_XFER_FUNC_DEFAULT;

---
base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
change-id: 20260905-read_video_format_from_firmware-ecbb322a6fd4

Best regards,
--  
Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

