Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512346;
	b=pnTWptS+SuREykgJgjo9TKz7UePvEphkrmAZIOGmXTOFF9a4oMC8jr/8vqgE3Bv/G79E
	 +42URi0vWYAiYiiKABngxqfbiVJXk1eMGmWIGr+2M64LvXlG/iwCVCKCZm7w/MkVt+hBn
	 MtpFMbmjo7KxBLc63xd5auZUqO6/pfcopvk+a2aaESjooDuq16vDZP3GRKKQLpv00MylN
	 JWGCiA05D5dsalDNPjl507pgPARJvQkrM8/uBi6pH5p2XE1aTf+c5s6Z7StAZpvBBqtkE
	 u2q9NFDgmnKWDUrJqiaw5HrayOrL4AvSXOKTT09qWnCi6AGIyUmJBR6qTWUQhwCgI6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
	b=HRoSoSsECkFPXRc4Tmbtd9NHm7Pw/Hca7EERxAbMrKc8Kmg9a0WgoNo/oCJt+4WvKz/E
	 S4Ni4kcMIfrz+IQ0FvQ5B9PJc3yjYk6b9XAZO+ryyRyAbZ2L6XWy2LcPIZv4wCHx9NRum
	 82AMcQAaaM9aYyTkxmVk6XdtItjaDxelY+OD4pZJTuN4OiNs1B9Hp1MfeaIhOwz6e6A3q
	 6q4FMeTXxh5/IXjHCHEOXDr1djLuQ2hsKsYnbcOtwPxomo9PgVZ4dA/YogRFMs7B9FMwb
	 YONNMw/LXfjbn0ZlFndwMUvPkBQx49LZKQ3Ym7ptiTwPtLswid3bJOp2x8s/uu3y3vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iv50vyCd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1G1pJoq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FCEF606A338
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 23:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FCEF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iv50vyCd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1G1pJoq
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5LCFeH1921935
	for <linux-media@vger.kernel.org>; Sat, 5 Dec 2026 23:12:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=; b=iv50vyCdY4WAKnzv
	SDCAESFs/fzOlUspayFUhM8kWa3QNWqLHnVavfRlSovaCFwF2eChb108YF3WlU7Q
	HgsAvAeVBfeie5CM3DT4aTLtoDUocqxRiXKWhmGZa5Lb8j2/B/9gl+CtjfA2ptBh
	LbcL8fC9T2q0o+tyx4YSKltoNNLyNNTBWal20vwT6DSmHrxFEibCfyi5SxSXXAl8
	dV8gqAWBWCZA4sUzN+wmyrUDwqmdq7Hy3QlPhWe2dXLIpeAcijADU6qGQdHPOoiM
	pVwlDM3GY8iMT2Ejdo5p9P9iGPymcwkQrhwyTm/YDAugrbF9uCF/z8mg6wVAAcPv
	LIluOA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw8aakt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 23:12:25 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844cb60so393687985a.0
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 15:12:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796512345; x=1797117145; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
        b=V1G1pJoqXfo/EBKrb7VbKsmqbmoCtCLq+dpe5WnN+8H4cdKgn5PJdaznUi/5H4FlvL
         eVVQU/2i2FApPPyJnwCfoQ76S/3JnX+jL0mG0BFNUW5ztPwf3Fgvh9D7MQrX6nO1v0z4
         RyptwfXB2BUYJJlTUv/A++mBtW7HFg3VELfjDBo1z7nWqOIYXkxoCM+mDZWw+TYT8WbR
         W1FHDBM9B2vnL+eBJMlCX67/nmGxzEGoi8psMNTYjO+tPqHUYCLthytCwpFXM8V4uUn3
         JpFBuon2QOYMl7lESZrXB8mj5o1qeWq3XkwYahY0naxqva49Fcoy/r9eGRd42Ij0c0XT
         oQzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512345; x=1797117145;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+B7SvaCPPAV9jopnWaUvMsyUYCMXBI1M5xhkW9hGZqY=;
        b=IfUnHYSjmqVsBoP+YhPDBh/KG44+c4Fh1lmYRPh1+RcX+BVVWOGPXjnayPzuEXxQEf
         Qb4Ye8OoWV9IypgYsAj6gLbRCJ65QVRNwaLl13dEq5onYN3Coua6VW/FAXVYRSciN6cU
         xumqKR2eWvZzhgz8ns1sCYjF4pJDw4tyeheT/dVR9ja2+SWb8vNSzTzjHLYPa6WBuLx1
         Y8ul03VpqWic499rW7ML02Uu0JgWWfIb19F+HiPseyzDNp0FyXFmq50cESWra+ljkn46
         IOyzYrO88hlRmj7jif8jPcBh1ox1BJiXrPbKIVu2tmZ5XY8bsBsRrvxxeT/rE7Pm6T+A
         2EKQ==
X-Gm-Message-State: APuU4Z9YS5iOijIupCmhV6xRH2bbIwJwdbXrvwkmMnG9VZ03tDkEkMMC
	hrn4uFmvEfDmuGuofj7f1DMxwO+9QHeq5JBO/TMlEZYFZJW1PCosDv8ufIq3FuC2I3PhSMCqsJt
	hIQDg7X3SSBEZyzFEWImdkBb+PlMJnmua70h+fNmST8d+cF9xOU4QT8olydg9/RjJtg==
X-Gm-Gg: AZFdTZdWhhx4JKySAwa9aD/tuIKLqGRBEnsM90OrJ1os6C+7h3e+QMECcged0MV2zFm
	7bXMa8dJEcpRqpYQQBubESEPwmEfrHKFDgME9oUkZGsH68Wj8rNZ95kISHHNs/F6OXvZaUCLR74
	G8jujRkpJyGR/dHHYAT5xZebL8IsLh48lKvUnhTd2NoldITSxwcttPNap04/VgFGxTfN15+rlyw
	6nPMELRK6X/o2tfV+KA5uyV5zD6p3dFgpk4hndvnrfWexuS0O6fZp8OwwIFTuK67SwRzwoYnJwr
	EOp9OAyyFjtN+XbDt+5aDdKjDt0FucGxoMMlRqMFFsBSx5NffTTQzCCXOf+ZcO+IF7X4WOutLKx
	/csim2kkELsGl+0SFSdLRYagh2DEeTGDpQ78pMSzlbEUfMX66RDX2HAHlHke9Bsz25PvqLOrSpO
	LyNAL4WYvZLefTRRUq9i6M08DdVkM12rOvDoosr8mVsat5Ycs0pfZNhJ7SsWsX7w==
X-Received: by 2002:a05:620a:198d:b0:945:fd9c:b26f with SMTP id af79cd13be357-94a72180a4bmr1540329485a.2.1796512344567;
        Sat, 05 Dec 2026 15:12:24 -0800 (PST)
X-Received: by 2002:a05:620a:198d:b0:945:fd9c:b26f with SMTP id af79cd13be357-94a72180a4bmr1540326385a.2.1796512344122;
        Sat, 05 Dec 2026 15:12:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c393ac6e14sm528447e87.77.2026.12.05.15.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 01:09:47 +0200
Subject: [PATCH 1/5] media: iris: give the gen1 encoder the visible frame
 size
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
Message-Id: <20261206-b4-iris-gen1-10bit-v1-1-a01a8b901ce1@oss.qualcomm.com>
References: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
In-Reply-To: <20261206-b4-iris-gen1-10bit-v1-0-a01a8b901ce1@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4316;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bSIAl5OYoeK+j0ilqlj9G/wRaQVx/k5bTccspThrOI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrFJpQAAdybPvZ9+fsYX1t6ctw53ApgogoNn8lh
 6YQQnCTpTSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxSaUAAKCRCLPIo+Aiko
 1QbZCACZ5cNI/feqOSDVzSqIo9YjfuycZkziuzB231P4wz9gTDuGa3HnlY4ujtmZGNbt2VHDxY8
 pVnSLrVedzAXucBLiRVNM4+34s7RX5H/UAcGF1y7mSAGgt1au5P7kjnp04hGwvLARkqMhOwq+L9
 NGLZWT5gTXRr0DT91ebyihY7skkUD4DAXbySJV/1/noQtPDzecotR+1aeT+/4v0xwaYUrsSSjWz
 Kdjn+Dv/rGYpdyzpyT/H/dujtfjDsk7RqzrCajUbSufULBekDWP4NuXicVmI1tmIZY73S5En4Ri
 KhEbuzMKdCccmQEpybNHSYnsgqkOmx0DrlcOFRE/VTf1zkln
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX2KLCkr7fP8YS
 ykksnL+MiK1CIDrHmBf5gRceMZz7ZNO3m7gl0b1yA/NvOOxyBAbM4hFfyy+4Am8tpiUv7hF6Fx1
 et+zNzwsdsZDTtzlk4m/bOW/y+4f4Ck=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA5MiBTYWx0ZWRfX5ZJI7PlGVBCA
 QNXi0/en92aGG2/SseHh8negtJIYJLJo5fZLmIj/+h1YjPcbuEgBr2kXuNqY9tnud0CuNh41EaE
 KAwKQf47hg4tGGiMD3LhfM4ckXDw+1o6B0GXTdQm5yHJFeSzescZehC2qdOSY7ZFdI5XylVZ6ps
 ZnX5x3RMKLs3YqZTyJJzeUNUI+fvjth/owt3D8Ps8LIElVQDYEndh30lVexCvGguv9l5jU2+SUg
 yNHy7W8RZtEGrphv4O8WfODSjQGSvGQD6R2YlUbAsv/jhZsajFqTLt3+J48+IH3qYniMB3p3q/r
 tqRb4Fp92MYmqoJSVuVX9J0cvpiJDGkLBuPKYfQ49Q7bQbWRSHwIh7kNYMskp/oQiSJblZZAGfv
 WuZ9joPOiFHU3v+DiS2mjOJ6ykTpU9UYDaDyUF0zJdfsyE5o6Uw792Ibl0/Eupo+Qe2QDXHz01C
 JA37pZb0+6xkiWhizFQ==
X-Proofpoint-GUID: 1kqN5KY2Cdcd6GYySH8_IGk-MltaJZ4j
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b149a59 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=7Aew2NCHUXjXK3PxP3sA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 1kqN5KY2Cdcd6GYySH8_IGk-MltaJZ4j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050092

On HFI gen1 the encoder input and output resolutions are set to the
aligned format sizes, so a 1280x720 stream comes out as 1280x736 even
after userspace crops it to 720 lines with S_SELECTION: the firmware
encodes the whole aligned buffer, padding included. Formats whose
aligned height differs from the output alignment break completely: the
firmware does not scale up, and with a 720-line QC10C input against a
736-line output it returns empty bitstream buffers.

Pass the cropped frame size, limited to the raw size, as the input
resolution, and the same size as the output resolution unless scaling
was requested, as the venus driver does for the same firmware
interface. The padded layout is already described to the firmware by
the plane stride and scanlines.

Fixes: 92e007ca5ab6 ("media: iris: Add V4L2 streaming support for encoder video device")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 38 +++++++++++++++++-----
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 862ce20e2c5d..bed0e0adb524 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -896,7 +896,32 @@ static int iris_hfi_gen1_session_set_property(struct iris_inst *inst, u32 packet
 	return hfi_gen1_set_property(inst, packet_type, payload, payload_size);
 }
 
-static int iris_hfi_gen1_set_resolution(struct iris_inst *inst, u32 plane)
+static int iris_hfi_gen1_set_enc_resolution(struct iris_inst *inst, u32 plane)
+{
+	u32 ptype = HFI_PROPERTY_PARAM_FRAME_SIZE;
+	u32 width = min(inst->crop.width, inst->enc_raw_width);
+	u32 height = min(inst->crop.height, inst->enc_raw_height);
+	struct hfi_framesize fs;
+	int ret;
+
+	fs.buffer_type = HFI_BUFFER_INPUT;
+	fs.width = width;
+	fs.height = height;
+	ret = hfi_gen1_set_property(inst, ptype, &fs, sizeof(fs));
+	if (ret)
+		return ret;
+
+	fs.buffer_type = HFI_BUFFER_OUTPUT;
+	if (inst->enc_scale_width != inst->enc_raw_width ||
+	    inst->enc_scale_height != inst->enc_raw_height) {
+		fs.width = inst->enc_scale_width;
+		fs.height = inst->enc_scale_height;
+	}
+
+	return hfi_gen1_set_property(inst, ptype, &fs, sizeof(fs));
+}
+
+static int iris_hfi_gen1_set_dec_resolution(struct iris_inst *inst, u32 plane)
 {
 	u32 ptype = HFI_PROPERTY_PARAM_FRAME_SIZE;
 	struct hfi_framesize fs;
@@ -911,11 +936,8 @@ static int iris_hfi_gen1_set_resolution(struct iris_inst *inst, u32 plane)
 		if (ret)
 			return ret;
 	}
-	if (inst->domain == DECODER)
-		fs.buffer_type = HFI_BUFFER_OUTPUT2;
-	else
-		fs.buffer_type = HFI_BUFFER_OUTPUT;
 
+	fs.buffer_type = HFI_BUFFER_OUTPUT2;
 	fs.width = inst->fmt_dst->fmt.pix_mp.width;
 	fs.height = inst->fmt_dst->fmt.pix_mp.height;
 
@@ -1163,7 +1185,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_inp_arr[] = {
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_dec_resolution},
 		{HFI_PROPERTY_CONFIG_VIDEOCORES_USAGE,
 			iris_hfi_gen1_decide_core},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
@@ -1180,7 +1202,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 
 	static const struct iris_hfi_prop_type_handle vdec_prop_type_handle_out_arr[] = {
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_dec_resolution},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
 			iris_hfi_gen1_set_raw_format},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO,
@@ -1199,7 +1221,7 @@ static int iris_hfi_gen1_session_set_config_params(struct iris_inst *inst, u32 p
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_INFO,
 			iris_hfi_gen1_set_stride},
 		{HFI_PROPERTY_PARAM_FRAME_SIZE,
-			iris_hfi_gen1_set_resolution},
+			iris_hfi_gen1_set_enc_resolution},
 		{HFI_PROPERTY_PARAM_UNCOMPRESSED_FORMAT_SELECT,
 			iris_hfi_gen1_set_raw_format},
 		{HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL,

-- 
2.47.3

