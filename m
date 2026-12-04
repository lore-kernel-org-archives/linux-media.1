Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408723;
	b=U03efylKS9UqWyPVILANs91iL3o9IMD2QdgKXAO5sTdp47kw9USajbzNPUsmonZHUJbs
	 /2RJPRvu+IetVm5tnpaRA7K6oPw4BeXHr+zo6F3kma2EIRZP7z8fVZqSkPBRsMrizX+SU
	 4tH6ftlvaGCIVBv9sZHvJQaqu/gM7CPuAfFCTpL68QR/hrTQ0F17NYv3Y0kp/Pz7hha25
	 j7Rl7t8eUe6u4cdiS93n2f01iHxWLhx6qs+Ufcl2i0euX0rON+94NFhKsVgKCz/Zs1UBt
	 ly5LDBWRW86d3BErJGS71y8Ipz2fvzMCr/luo5ZVUVNWvuXadXdAaEoo2CHdRzeMq4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408723;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y//9Vf8J1fYMOZlmNh1KSJ02xoUP2ClBgMF5sjNGuVs=;
	b=HLXRcwWV0fIvfdB+MsqkBYcu7uCsM0dMiVCvhVG9p3/rSo4241QiuO+ewIO+UdFEt8la
	 mtgS003xwLLfuptZ1M44AWkdMW7N8aFmL0x1EhS4havFCACIwgXfrMjye5qnvaTFMkj0N
	 s1/jTEEkc2TrG/we/dl/zaa2Vz2/BCmk3HKKQepnnxGppu2R97mRxnyvlgUkHIpky+H3d
	 vbDGQ5QTH5n++m9agmk9pfeMLjaULV47miKmK2Jw6Aa2kB3dDwkh0l/KnC2du3tOxmaxj
	 7/rLxTSGPxxq8JSeYBaK5fvdt3thjVD9udV4dubmiUUejCVo8D41gXnlSzUdE3otoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo2M6Mcj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVPmkRrv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AA2E606A33E
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AA2E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo2M6Mcj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KVPmkRrv
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6jM04011876
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y//9Vf8J1fYMOZlmNh1KSJ02xoUP2ClBgMF5sjNGuVs=; b=mo2M6Mcj8Gv/TJ85
	7MzQmnKNZFdA6c4DLQsmJoP3Aq6MBYICvFSQwVAKZMqUUZaeQMAMq782BF52NXNm
	xBk14ZvbzzhQnyD8oYlABqc0op2b2le7uW66Sk1X8OHYVaGZylWfnSnRw6bHXZ04
	6Ke4NozM47pMx0NHkRvb4F2pGbvQBdztVM6lXIzjHIQos5pmQD2Rw844f48K75DD
	GoJhP79B2zzgQRor/owdFKpf5zG2Q1WUtakpeP2raZwBndefwsm/H29vhQKUwUTI
	P8MsLNq7vR92jb1OlPTSYJAosPa1SjXhplHLwQTtgRCFDMLL572uiQ3woxKTKRlx
	mCfmKQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ujese-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495dd0f07eso241442485a.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408721; x=1797013521; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y//9Vf8J1fYMOZlmNh1KSJ02xoUP2ClBgMF5sjNGuVs=;
        b=KVPmkRrvB40NDwvFSd8dDZ39JzFDfd3C21mUxYLXBg3FaP/NBcJnG5TazwrhukcVhC
         WFN6+gouqecszUSft207jJQTsPycF7AS9VGwocbi78/sucMKlf5bzHyZO/SWpUwZlUhU
         lki0sKgJd4/jKXquXQ4ODwW8mJYu47n2eqYr53iy9hB/6zYtXf7A6SUn1xJaKj2ch3vy
         kwbrdEXJJ0wam8FLhhBTYRPh9UoWVHhxG3cUbgJa5bROT18ayIiH6giyBzbvf/mf3nsI
         z4xfALP1eVaSUossvLJxAyr+IEilDr19OgrzbqljBDNiJEB8YBj+eFkFXH4WC1XdrSQ5
         79ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408721; x=1797013521;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y//9Vf8J1fYMOZlmNh1KSJ02xoUP2ClBgMF5sjNGuVs=;
        b=YeJqJYPuS+HTr85KeynlLx42mXztSiU4LlS8C+RJ6Y/3Yl08Ks7kZLft1r21L65MZM
         +tkHGQ2f3F153OYgvC7UkkNYAxGCUUnLZWi4gnw5QWdNwk6HIVyyXi9ZDULbFNx76/kx
         /xm+x69GxKSsaxe5WCSJvvEjtFCLiPeObEgXO/t5ag4eV5fhklay5rLX7J8t2Zm2p29f
         htkukB6KI/X+xGVPbU1CBCqDo6zbcM9IZDkjWq9XkkHR0slC6ZlYekO/2xhK9GiZmSqA
         A9lMfnqJafggVvfP6oBgyEa9JUS/8LWDU+IC/WOvRMHFfxZlUvco9KKp0l9+4XkagkzT
         zfBw==
X-Gm-Message-State: APuU4Z+gVvQ/NB8u9WkwZPozu0qJDRRRf5skzgng+kCjzSa6DGk3Rzqu
	Y04TOOsYV1ECh9Vgq+1q/sa8d62snEhUf9Tvhl5yB167/Bv639MhTj5ruCQJW+Vrlw2akAOPJqU
	R7HcKcSiG2TFHETi/JhSF3RY1I6WQbXsMH4sAQsFcNazw8eyvclNisd7CIHPWR/mRxw==
X-Gm-Gg: AZFdTZcprWyRui3ESprpC5nl5xgUOqBQkv38g9seIX6gMWmxvnFeJbwqH2FgvPKy0ZR
	OfOO2tx0fPuG4ETMwwwFKzNjMehuAEmUfBwJSPVcL0o39IzCZ8iB41dmFN0bhbL5jSKxJ6vrkF1
	aHrnxvfOxa6CFKZxcOZVpg+lLzA13C21okx8uSd/hnqBbOxYpIPTs7KBF/DFTe5qx7v32Msl+lm
	tKmLfN9NIJ2XocS2KOJDdNwkxVJgqloFpUx49/TBp/ffkGhpqUBSie0VjavhRs8YN+uqoAkeGl7
	pNS1Uwx3il7RGMKrydB9o4TEDJPbkuXx3rUP9kBNZd5B9YQMhc06OSDs8li948HWf2NEkufWQhY
	rzeo92L03DA5LYk270rGke1fOirgcjepDgGMwrdZDvbD5nV5h86QAjhBHl7oucQkovNKv5+zqQ0
	Krt+JX51K3IJ2CRSiUvH95Lh1ux8h9z+tyry3tn4gIp4bKIADKdMkycJi4gQHpLA==
X-Received: by 2002:a05:620a:1a18:b0:93e:869c:43e2 with SMTP id af79cd13be357-94a82dee1d4mr456115085a.50.1796408721200;
        Fri, 04 Dec 2026 10:25:21 -0800 (PST)
X-Received: by 2002:a05:620a:1a18:b0:93e:869c:43e2 with SMTP id af79cd13be357-94a82dee1d4mr456109685a.50.1796408720596;
        Fri, 04 Dec 2026 10:25:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:50 +0200
Subject: [PATCH v2 09/13] media: iris: add MPEG1 and MPEG2 decode support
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
Message-Id: <20261204-iris-vp8-v2-9-462f9b48d246@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=11678;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Mj+748l0PCyXeoJe+4G90TDz++UwprAGDTjDeAvVsbM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV2WNnenbzJZW8j8fRTZhiFHwK32grkHGWqf
 aPmlE+jklyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFdgAKCRCLPIo+Aiko
 1XMnCACcaUoDV1e6JzTFfjdiS1T/+KPk4EdJfSfBJu1/UtuyC6MDZ/snm5eN3ESZywswGUV86J0
 jzSfH03v/1NDKj3T9TOSmBoB3U1gbJJSGH57X+OjHPoUcd0Frnk6pl+0CZNMeuWO5Lf4LM47Rq1
 SivmtamueKBG2PZrVmD/5e8+2BaYVmDyyCy+ZLBAyJUzkBofkFbbGRt/JNGWaf5b6QWaVwIrp+R
 WKVVcIlssygS4myE4O6bggsmS7Ah9G8FwGusxnVLg8JmNiJkUodWsmlvm0B/hVK/C6BV6eBJVzQ
 lIHvPm3fJ0Un2oiRThCwtmxrqU3ZukP9d3beOlWqxc/lHIwf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: szBvM8qJ1sp5EDljzUPVXoGoyMbXIdJc
X-Authority-Analysis: v=2.4 cv=fo9J914f c=1 sm=1 tr=0 ts=6b130592 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=A8g4wCOkTbjhUYaNMt8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX9R6M67mBOhfQ
 hxYDSHPsmBV4iTw54BVj7hTBr55EqGrUAtUvByeVfWFn5bPK+ZbD7fNpHPPRDHVzzVjdVJkYPEl
 D9JJ+GRiQwALAZPZ4SzfmejhD66n+Pp/LdOuhBYBIhYnkkhGjipl9sOtNkOTvOb/Jqqc1/+Bl5c
 BIS669DGsdeIw+4l0KlKUdpuO97y785ANjjYrq5hTU4aUKxZx68sg6uFO5o1qQPFBwEXHVVtZvu
 XO/OvcdE3TDln5yuMjMFROqJTHGjvC60cHaP0htKhmn6+JdKps73R612EtScEeCr1GHV8ZNpGmY
 Kq8YgOhvoYL+N6McR3a2EjzS2Y7zm+xeGwh/1LU5UbqDuiEppOITtgAokxY6ilsglw8+uw6ce7h
 jer37zVJ2U8LOuidKvQiSogsanOZAY3Y37ojcc/g1QBy0aEEWp2JDHG2XVD0xUX6ychbdJKZWjc
 WSLgWPQRciN9kgi62UQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX/aND+L8S3C5S
 MlEQPbJ2nZPNPYaYWBSlWkgQSuvseOYGWGZz1fQt3bdNQB0yDs9NJu53r3O8kOcsWrciYtznpkU
 WOxq7qY7hqJZnX7WXvvfl0YbIBkI5yU=
X-Proofpoint-GUID: szBvM8qJ1sp5EDljzUPVXoGoyMbXIdJc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 suspectscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040073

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
index dd1ecf1d90ca..b8414c6da2d0 100644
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

