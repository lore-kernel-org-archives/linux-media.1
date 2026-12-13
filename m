Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126881;
	b=ZIhdaC39NgMZHKiuRoEHA9rbyyBPUI5mWhvrsIQXXICDNmXICyzCnwbPcSTG0bPmn8/+
	 0IFeKbeBTxKT22vIubApqBnyA1hwu9KshZW7ld1xlpTjwm6SZjRwO3uPSSsdTbPOZ8Jv6
	 uyswIHM8D+HKQ4vz/quQl/BZxoDYbwg2L8ZxMlw1FZLX5U5Lgs3vhCJ6iGWO3L4QwGna5
	 975yu/MRluJkY2Jf37YGrmiscziRMKCB++N+anxXcTWo50es7SMdOlqL7K1X4pe74srkJ
	 MTpK87UDq/S86FGn2MvAZuVCHWgZgva6aGmRMIanErmf1Dxk8117+gna3vkeCI+3D6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126881;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=QHaFVAUFxqCD5yLFsnGt+9YY95iYEfPnJSqt4vgru2A=;
	b=FQT5TrAh1kRkLwTEz2ZejMEsFK4sMnQdi511+jtGlPEMOqd+WvXFuKBNnT0XU/+Jujgn
	 loj7qtuQy1E9sEses0lk5Gv2cnnVNQZEzP/GsiWczi85Uy0HuiT83TmmNkao5BFPLHbzM
	 Hua28wwteNv+xGa4/RM1S1/wxwMfQwBl05d8WzuCBJHlDBj5B9mUbup9e0IVKeqmc0WKy
	 ZK7f+mC7wOhgsgFD6rb/ax5rXx+lG4bq4WIbxo3JQ16yTTr7WwvpeT5rEI/KZaaAZAPUB
	 guivfnUKRGAUvqG4mqaz0A4WNWeJO4eO2cGy2awbJ7KWumG2mkF/0cLtkFGxZQNK1Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e+u7zRNy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQpnT+pX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251B6606A696
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251B6606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e+u7zRNy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YQpnT+pX
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbYks2777538
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QHaFVAUFxqCD5yLFsnGt+9YY95iYEfPnJSqt4vgru2A=; b=e+u7zRNyv03LIAW+
	w319GahKls5W+nDi7kbtoftZVKK52d4uT2Xb43QCwXOtInYdNGsyuuYyvOwBEao6
	SKVdWwrLY+0H8d+LVf2VqQJnIbH9YzY7RvAU4RWOu8UcNO7TSNIfspzr/VOYXFH9
	M6zM4s4i7Lya/fz7oz47wnqxlijoEUPi4avHA3qALUWHczPTXrtT9g3heQXUAMUi
	INk91nSE45/+7m2QORdHoFjwRYpWYMwhtv1L/fNXgLk5rwhtTSd5yssx9Evxktko
	uTxtm2F5swa0q9Brh2EyvOgBQogQxptGEwzD8hNwO4BT91HUftDFk761o0ALRaBw
	Qh5zGQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqst6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37d7so89473285a.2
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126879; x=1797731679; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QHaFVAUFxqCD5yLFsnGt+9YY95iYEfPnJSqt4vgru2A=;
        b=YQpnT+pX79F5Ya4EOq90VOv4SFwfGGg9N3ZGKxPBofhoeSdRXSvQgGa/QiNeleSuLr
         kxc/NG9IR0hnwyU2C08VFh0SlA1bJc4KbDXT/+M5BJmWdkaimh1vQLRQjqNh0+R58ep7
         cN62wUA8Re/jvR97+wIwv+a9vOjvgjeCht/hl3YaXMmRZ0G+94GGQ3HGUl/Y52qvciXf
         SjzYcX3f2azeUBeDgT+94mGyhYfUimmsnGCdO8Vknvt1xD2uWUooy/ElIpxI8qm4BgbL
         f24QmElehNJFA8sqJS/OVH5q2Qo2vpYSnP3q0xCC2Otq4hovdQ/V9VegCdinJs1V/la0
         gl0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126879; x=1797731679;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QHaFVAUFxqCD5yLFsnGt+9YY95iYEfPnJSqt4vgru2A=;
        b=hAgCUwzJE1LgWPBqUioS7oE/NfoHpdTeobf+EUja0wtcoFM4/z04uKm7KYZnechoTT
         yiWanpRruW7Lzp23ZD8IEi3UmNH/Uj0YEX2z8Ylyr9kqLxgSeboU26Vq3Af/GpepwUWh
         zujMLWin2Z8Tm+acu+RVQAhd41tNfNSPLtltQG69PwhSxK3MLGddsQjCMXHc4Y2nzs/M
         cyvhiKitJF2uFaMVrwUrtddmYeuTwCqDY4frNozxaq9vPyfURsSekH/o1EszPeAkIYzc
         LrwBJfgjFJP/oPanm/vXXSJRDq7RG7bOCtD+5Obl71Io1VCqyy05DBxLwBNkOBfSBOy+
         VWdw==
X-Gm-Message-State: APuU4Z8ArkHEqzZmRgAixPeonv404gSClQ95y50UuCi2m8VISXw+V4/3
	nld3ns0HjmYCTOXfudnHgjWislScBawBYzsaFhyhSAE/1w4hmwXO3vTCDss1lcahzI8LtahnMjR
	AR2TL8qmX6ZLNGR4l9eWTYNI4pvw6tzIDGJk5be0mWbwXvhwIbheBfmlrxBerBXSwAA==
X-Gm-Gg: AZFdTZeiMIeSdL8RD8ij9aLJF5NlZfGaF/Tacm7Q0sMsX7Cngww7KUjQ6H0Fobo69PS
	yV4YDSja027ZhsZ3LV3d5NUHYDAYZ2hrwXSCM3PyBKLPpmncoG/o6dHmYdwJPNwqOvIwrylaok+
	siWn+KNY39ME96fug2UfBpJW+Cdt7odxpTgf/Hz+UibC03K/vw38p9Lm5Ah+tr/Akdu/EJ3zpEU
	JQIotWkiFmC10MEO8t0DX6iU0gzowbFG8c0NPsXHxKSl7/Aae3zLRfg5UNaT5J1H3PwRvG9QUHL
	2ryRljMpu72UBHemd/+n91lOeJ9nGp+XLtlQwZjCjO6bptKco2nlMRXXfjW7hbXJzT0kOTUDLE7
	t2s8jxY8Jy0r0uPgXK6qphcen8+Rbfepb1RQdsMgKcCspwkOPd8mxLBT0P+vo6ROesiF9c/y7fV
	kWBhV928fsJT5ra/v1tNNJEbgfLnklkIqmSbGDjc1DAOZTxsMEsYHJubYKtjDd4w==
X-Received: by 2002:a05:620a:4bc5:b0:94b:fe90:86a6 with SMTP id af79cd13be357-94bfe90a0a1mr71171085a.42.1797126879150;
        Sat, 12 Dec 2026 17:54:39 -0800 (PST)
X-Received: by 2002:a05:620a:4bc5:b0:94b:fe90:86a6 with SMTP id af79cd13be357-94bfe90a0a1mr71169185a.42.1797126878674;
        Sat, 12 Dec 2026 17:54:38 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:54:02 +0200
Subject: [PATCH v3 09/15] media: iris: add MPEG1 and MPEG2 decode support
 on Gen1 firmware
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
Message-Id: <20261213-iris-vp8-v3-9-5ad9bb1e08a8@oss.qualcomm.com>
References: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
In-Reply-To: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11737;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HXnmCtkKptV4dnSCSF8Vi2mfcS4wnHpTNnC2PaCDP44=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfq4hpYqz4SOveNklI+EZsLetr7aGUA6WPR2r
 aVvwSqemZ+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36uAAKCRCLPIo+Aiko
 1Yf2B/9SRUWHo0zgcwbw5/9Qsl+AFYElB1qncVg3A8iiqLPH31nXAaxKqADqLcke32taqNzM+fn
 DNS3C52kaDXQfm5/V37+Ls0vjsfLYgrSnDE0vQzred42+NPO2wIWssByp7Jnm60Q67mJSu0t3Pl
 K/TwkUaiYIsvOzVGnKogObzHETR87ApLmvj6qFOgLI0qdRla9Aco3lZiy+6B82WfDDpVmHj4aew
 f8N3J2KAgAwYkRSZqaF5weV9lDmiq8hhdmQbXVidhlNCQ05W1Bt2puqs5gfmI6vkoz9jSyxI39u
 gARe/pr8uhT+ldfauCwArfmKBgRB5rzRG7e2yjIutKFzL3sn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: hs5GuDfc4snoF4nugSb9_xeA0LVs8ISr
X-Proofpoint-ORIG-GUID: hs5GuDfc4snoF4nugSb9_xeA0LVs8ISr
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dfae0 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=A8g4wCOkTbjhUYaNMt8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXyVVG2/uSoYu/
 Lx+oPRj8AKLuzJi8Cecz7+ZO2XCeNPd8vIBhhbriKjg8ngSGSpiX1cS4j5T9sP+o6MsNFLUwr59
 kxWR1Gecz0ZQqfbPLUwLzl6p7khRU7k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX2Ix1WlcmMWtc
 o90TBy3LQq/n9+OfrYxoEQo0CU/XVxXuOCQUNS3FLE9IThuQdSpzCJcKzP3NNn5O9tqwbZMXj9a
 607SPgvwDXbKbkP29HkpSF26wgoeWJNLky/SQnT9Pb02AIdcPPNs6kshWK6XX0T8HxdVy7FTHYJ
 l7++KG6JylMnozEXQba6h6QHqJ//H9uAxy8Kp05JlLJOBZc5oljpofwZ+jstUGPZ7f1c1sl2vjt
 molMn6Knjq5Eurrrmumt+H9vIHJElZzFduS1GDMK4Uoq7la/7SiaaM+E2kZSufmtWX/93gcsJhw
 S5SYY6IKyPhxCW1jHr1zpqD78CVYvsxhWG9YDVbBpTxvpydGsiN6iAN+cRbgqbvrIkB8O19+S9h
 QDUHpmnP6Wu4sFWeuv/K9DfzqpPLi8NgqOXWDs93VFYSH+D6us/KmSWpj1TZoJEbcLTXOBt/rcT
 m9EWnVeM55UAXmj8cfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

The Gen1 firmware supports decoding MPEG2, but the iris driver never
advertised or wired up the codec.

Add the MPEG2 HFI codec code, map V4L2_PIX_FMT_MPEG2 to it in the Gen1
session open path, and compute the MPEG2 internal buffer sizes (line
buffer and the quantisation-matrix / QP-dump persist buffer). Advertise
the codec through the new Gen1 decode format list.

Register the MPEG2 profile and level menu controls read-only, limited to
what the hardware decodes (Simple and Main profiles, Low to High levels),
and fill them in from the profile and level the firmware reports with the
sequence change, as the coda driver does. Nothing is sent to the firmware
from them.

Also accept MPEG1 elementary streams. The MPEG2 decoder handles MPEG1
syntax, and the firmware's separate MPEG1 codec produces identical
output, so run MPEG1 through the MPEG2 codec. MPEG1 D-pictures are not
supported by the hardware.

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_ctrls.c      | 13 +++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 22 +++++++++++++
 .../platform/qcom/iris/iris_hfi_gen1_command.c     |  4 +++
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  9 ++++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 37 ++++++++++++++++++++--
 .../platform/qcom/iris/iris_platform_common.h      |  2 ++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c | 10 +++++-
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  3 ++
 8 files changed, 96 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
index 9c787339c710..b8d053687906 100644
--- a/drivers/media/platform/qcom/iris/iris_ctrls.c
+++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
@@ -31,12 +31,16 @@ static enum platform_inst_fw_cap_type iris_get_cap_id(u32 id)
 		return PROFILE_VP9;
 	case V4L2_CID_MPEG_VIDEO_VP8_PROFILE:
 		return PROFILE_VP8;
+	case V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE:
+		return PROFILE_MPEG2;
 	case V4L2_CID_MPEG_VIDEO_H264_LEVEL:
 		return LEVEL_H264;
 	case V4L2_CID_MPEG_VIDEO_HEVC_LEVEL:
 		return LEVEL_HEVC;
 	case V4L2_CID_MPEG_VIDEO_VP9_LEVEL:
 		return LEVEL_VP9;
+	case V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL:
+		return LEVEL_MPEG2;
 	case V4L2_CID_MPEG_VIDEO_HEVC_TIER:
 		return TIER;
 	case V4L2_CID_MPEG_VIDEO_HEADER_MODE:
@@ -184,12 +188,16 @@ static u32 iris_get_v4l2_id(enum platform_inst_fw_cap_type cap_id)
 		return V4L2_CID_MPEG_VIDEO_VP9_PROFILE;
 	case PROFILE_VP8:
 		return V4L2_CID_MPEG_VIDEO_VP8_PROFILE;
+	case PROFILE_MPEG2:
+		return V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE;
 	case LEVEL_H264:
 		return V4L2_CID_MPEG_VIDEO_H264_LEVEL;
 	case LEVEL_HEVC:
 		return V4L2_CID_MPEG_VIDEO_HEVC_LEVEL;
 	case LEVEL_VP9:
 		return V4L2_CID_MPEG_VIDEO_VP9_LEVEL;
+	case LEVEL_MPEG2:
+		return V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL;
 	case TIER:
 		return V4L2_CID_MPEG_VIDEO_HEVC_TIER;
 	case HEADER_MODE:
@@ -546,7 +554,10 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
 	u32 work_mode = STAGE_2;
 
 	if (inst->domain == DECODER) {
-		if (iris_res_is_less_than(width, height, 1280, 720))
+		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
+		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
+		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
+		    iris_res_is_less_than(width, height, 1280, 720))
 			work_mode = STAGE_1;
 	} else if (inst->domain == ENCODER) {
 		if (inst->fw_caps[BITRATE_MODE].value == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 178de720246b..613ca0497716 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -41,6 +41,26 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_dec[] = {
 		.value = V4L2_MPEG_VIDEO_VP8_PROFILE_0,
 		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
 	},
+	{
+		.cap_id = PROFILE_MPEG2,
+		.min = V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE,
+		.max = V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE) |
+				BIT(V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN),
+		.value = V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
+	{
+		.cap_id = LEVEL_MPEG2,
+		.min = V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW,
+		.max = V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH,
+		.step_or_mask = BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW) |
+				BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN) |
+				BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH_1440) |
+				BIT(V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH),
+		.value = V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN,
+		.flags = CAP_FLAG_MENU | CAP_FLAG_READ_ONLY,
+	},
 };
 
 static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
@@ -437,6 +457,8 @@ static const u32 iris_hfi_gen1_dec_fmts[] = {
 	V4L2_PIX_FMT_HEVC,
 	V4L2_PIX_FMT_VP9,
 	V4L2_PIX_FMT_VP8,
+	V4L2_PIX_FMT_MPEG1,
+	V4L2_PIX_FMT_MPEG2,
 };
 
 static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
index 1f210a9a9a99..eebed65e95c7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_command.c
@@ -111,6 +111,10 @@ static int iris_hfi_gen1_session_open(struct iris_inst *inst)
 	case V4L2_PIX_FMT_VP9:
 		codec = HFI_VIDEO_CODEC_VP9;
 		break;
+	case V4L2_PIX_FMT_MPEG1:
+	case V4L2_PIX_FMT_MPEG2:
+		codec = HFI_VIDEO_CODEC_MPEG2;
+		break;
 	}
 
 	packet.shdr.hdr.size = sizeof(struct hfi_session_open_pkt);
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
index 07d128fe96ee..a834135954d9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_defines.h
@@ -14,6 +14,7 @@
 #define HFI_SESSION_TYPE_DEC				2
 
 #define HFI_VIDEO_CODEC_H264				0x00000002
+#define HFI_VIDEO_CODEC_MPEG2				0x00000010
 #define HFI_VIDEO_CODEC_VP8				0x00001000
 #define HFI_VIDEO_CODEC_HEVC				0x00002000
 #define HFI_VIDEO_CODEC_VP9				0x00004000
@@ -67,6 +68,14 @@
 #define HFI_VPX_LEVEL_VERSION_2				0x00000004
 #define HFI_VPX_LEVEL_VERSION_3				0x00000008
 
+#define HFI_MPEG2_PROFILE_SIMPLE			0x00000001
+#define HFI_MPEG2_PROFILE_MAIN				0x00000002
+
+#define HFI_MPEG2_LEVEL_LL				0x00000001
+#define HFI_MPEG2_LEVEL_ML				0x00000002
+#define HFI_MPEG2_LEVEL_H14				0x00000004
+#define HFI_MPEG2_LEVEL_HL				0x00000008
+
 #define HFI_ERR_NONE					0x0
 
 #define HFI_CMD_SYS_INIT				0x10001
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
index 88d625589eab..3195cf0ffda7 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
@@ -15,9 +15,9 @@
 static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
 					       u32 hfi_profile, u32 hfi_level)
 {
+	u32 profile_id = 0, level_id = 0;
+	int profile = -1, level = -1;
 	struct v4l2_ctrl *ctrl;
-	u32 profile_id = 0;
-	int profile = -1;
 
 	switch (inst->codec) {
 	case V4L2_PIX_FMT_VP8:
@@ -38,6 +38,32 @@ static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
 			break;
 		}
 		break;
+	case V4L2_PIX_FMT_MPEG2:
+		profile_id = V4L2_CID_MPEG_VIDEO_MPEG2_PROFILE;
+		switch (hfi_profile) {
+		case HFI_MPEG2_PROFILE_SIMPLE:
+			profile = V4L2_MPEG_VIDEO_MPEG2_PROFILE_SIMPLE;
+			break;
+		case HFI_MPEG2_PROFILE_MAIN:
+			profile = V4L2_MPEG_VIDEO_MPEG2_PROFILE_MAIN;
+			break;
+		}
+		level_id = V4L2_CID_MPEG_VIDEO_MPEG2_LEVEL;
+		switch (hfi_level) {
+		case HFI_MPEG2_LEVEL_LL:
+			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_LOW;
+			break;
+		case HFI_MPEG2_LEVEL_ML:
+			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_MAIN;
+			break;
+		case HFI_MPEG2_LEVEL_H14:
+			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH_1440;
+			break;
+		case HFI_MPEG2_LEVEL_HL:
+			level = V4L2_MPEG_VIDEO_MPEG2_LEVEL_HIGH;
+			break;
+		}
+		break;
 	default:
 		return;
 	}
@@ -45,6 +71,13 @@ static void iris_hfi_gen1_update_profile_level(struct iris_inst *inst,
 	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, profile_id);
 	if (ctrl && profile >= 0)
 		v4l2_ctrl_s_ctrl(ctrl, profile);
+
+	if (!level_id)
+		return;
+
+	ctrl = v4l2_ctrl_find(&inst->ctrl_handler, level_id);
+	if (ctrl && level >= 0)
+		v4l2_ctrl_s_ctrl(ctrl, level);
 }
 
 static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 13f94af2a9d9..5709f6dc2996 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -132,9 +132,11 @@ enum platform_inst_fw_cap_type {
 	PROFILE_HEVC,
 	PROFILE_VP9,
 	PROFILE_VP8,
+	PROFILE_MPEG2,
 	LEVEL_H264,
 	LEVEL_HEVC,
 	LEVEL_VP9,
+	LEVEL_MPEG2,
 	PROFILE_AV1,
 	LEVEL_AV1,
 	TIER_AV1,
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
index 8d5692c82afb..e4add2bd05e2 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
@@ -298,6 +298,11 @@ static u32 hfi_buffer_persist_vp8d(void)
 	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE, DMA_ALIGNMENT);
 }
 
+static u32 hfi_buffer_persist_mpeg2d(void)
+{
+	return QMATRIX_SIZE + MP2D_QPDUMP_SIZE;
+}
+
 static u32 hfi_buffer_persist_vp9d_ar50lt(void)
 {
 	return ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE, DMA_ALIGNMENT) +
@@ -1079,6 +1084,8 @@ static u32 iris_vpu_dec_persist_size(struct iris_inst *inst)
 		return hfi_buffer_persist_vp9d();
 	else if (inst->codec == V4L2_PIX_FMT_VP8)
 		return hfi_buffer_persist_vp8d();
+	else if (inst->codec == V4L2_PIX_FMT_MPEG1 || inst->codec == V4L2_PIX_FMT_MPEG2)
+		return hfi_buffer_persist_mpeg2d();
 	else if (inst->codec == V4L2_PIX_FMT_AV1) {
 		caps = inst->core->iris_platform_data->inst_caps;
 		if (inst->fw_caps[DRAP].value)
@@ -1159,7 +1166,8 @@ static u32 iris_vpu_dec_line_size(struct iris_inst *inst)
 	else if (inst->codec == V4L2_PIX_FMT_VP9)
 		return hfi_buffer_line_vp9d(width, height, out_min_count, is_opb,
 			num_vpp_pipes);
-	else if (inst->codec == V4L2_PIX_FMT_VP8)
+	else if (inst->codec == V4L2_PIX_FMT_VP8 || inst->codec == V4L2_PIX_FMT_MPEG1 ||
+		 inst->codec == V4L2_PIX_FMT_MPEG2)
 		return hfi_buffer_line_vp8d(width, height, is_opb, num_vpp_pipes);
 	else if (inst->codec == V4L2_PIX_FMT_AV1)
 		return hfi_buffer_line_av1d(width, height, is_opb, num_vpp_pipes);
diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
index 684b459c0cad..4694467677f6 100644
--- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
+++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.h
@@ -69,6 +69,9 @@ struct iris_inst;
 #define VP8_NUM_PROBABILITY_TABLE_BUF (5 + 1)
 #define VP8_PROB_TABLE_SIZE (3840)
 
+#define QMATRIX_SIZE (sizeof(u32) * 128 + 256)
+#define MP2D_QPDUMP_SIZE (115200)
+
 #define SIZE_SEI_USERDATA			4096
 #define SIZE_DOLBY_RPU_METADATA (41 * 1024)
 #define H264_CABAC_HDR_RATIO_HD_TOT	1

-- 
2.47.3

