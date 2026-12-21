Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867721;
	b=EjPfhYq0vIqE68Y9vSerBRVfZjvIkA0rzP7QxjOT9fgMn7hVIaBYKfqjH4UDkEaUuaZX
	 s4YqDedSDtTDZyQa44ht7jg7jYZ7zVNxUWrJKWf+JB67gfU1GWDKmlZ1bItuWBWKo8QFJ
	 B/vQN8guCQZWqYVizbPnuTuuAzBA8OraOOTdwtClV2ZQ0RiIBsJiLi6L/O90la3t4S8wR
	 ydjX2Tc+oHZcYiJ2oRZHTXP+BxgRbP3bDk1Zd1Sg2l1svUTF78fnlRt6QPA+6I+mFPjTg
	 WsuwZEcoKO20SVUdD8OfqbaFLpcGzyUx3+qSK3dEAdu0vcIDD4aDw8JM3hQMyVbHf5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867721;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bgIvwFt3pbJauqAeKtRgU+OHBrV7mt/29INfws6u0EQ=;
	b=SOrYgsSlkowqF8GVoNCD+MaNuDURu1OlLwh72FRVcAaSVoSqpR8fUraW/pomK/mDFciI
	 2NsEP0WX/pW4rGmSLnHpiPykgsIfn32lz/UlwxxI+lkeOdHPPXBmCq6zm6lxkBNkzXpfJ
	 ChK8lDRkOwIndyTmxXBQLE2WY2Z0T0QbcbuJcq69iiOrS/JEkkb/4Uo70EALEtvKePrAu
	 wsWYtv177t5C5F0c0x9RD44F0jUybQxWzHf1aU/TmjZrHUInEfJFM/tFoMVXZ3/Ic9f7p
	 QYrwUaDJ1h/RVZ57G88PH90G6riDc1rOhX1qj8rxqzMMPp4/CBV7P6RtZj0cGwMlJWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPBvu4LX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RMUw7T8A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7DF606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 15:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPBvu4LX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RMUw7T8A
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQbrS625891
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 15:42:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bgIvwFt3pbJauqAeKtRgU+
	OHBrV7mt/29INfws6u0EQ=; b=fPBvu4LX/ByJ2UGth9oLLtETz+tOaSwaJF7n3F
	unJn9Tgpn/mmaPHVpaeVgpzv69rYvlnHzoRdO1ZrcHprcgNm8IfvVhNJ3RkkgC7I
	Dld2bQuf5CEJbHJVmccurZrwzJiHoO+Lo+n5dA9gaNVq0FpWE/z0Hiahc/0YwdMD
	sKRGV2q4HZt+uJy5dSgpSFal6s91wbYCvgc3OTWYSp2ez7Z1wF69IrbaiW96Ccax
	HxNfgMiCZQ5qBbzfYtuCfQQCco+hJ/4ZUR3EgbjvbbhCYzN7OuwlabIoYDvPweSc
	ZAbAd4FxxUCcw9g07bA+aQPQ3xv/VrnpFs3sqcLUTsEv52JA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ahte2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 15:41:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9531089004bso59713685a.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 07:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797867719; x=1798472519; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bgIvwFt3pbJauqAeKtRgU+OHBrV7mt/29INfws6u0EQ=;
        b=RMUw7T8AWDmg0YBeu8og0YtmsUMCrAwDgcn09BjC2wVsI8iXq5HORdAyrJy4TAqtJ0
         ZA2V6VaSQkmv997cNhQCsxQAsPrxukAOsrPXvIPwE0hTr2qvje8gKWSvYdGQp/EwLQ9u
         lLHlUtbFm55cMc/E19pOjrPdj55/MwwFWfC2sUm1u7OizaTj1DMZaibWvI/3pTILNULp
         VmsBzqZuelOoP6t1jveai312LVQmoIc+HFPJcS1WtJyIoZLm71Wz1P/8MY/ykx5X3/Kk
         uvy1DkEozBIodBYTmcuH/LAI5wGzDPBw0gGQTwjz16dp372FLpSDO+8AUOkgHM/phgBk
         jdIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867719; x=1798472519;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=bgIvwFt3pbJauqAeKtRgU+OHBrV7mt/29INfws6u0EQ=;
        b=LMZuAokiYe+1J8EFKFeBv6nuBwbYJtRdYbIu8sJB1PWdK+XVqFYHuQjgD4SGaTcG7M
         EJr4HWJzA/2E9rihaxpBo7tKW9QG444YZ1g7w7V3RFRs32z0mBdlZV5miURB/7OVNLfw
         gtKGVRVlVxH1VCOUdxNcOa/7Vis7on/IdBEq9zMhW4mdLQIfLukpqSW959433eL8EljB
         ZXce0BsLFEknKuEtrGDCl0Zz/+RGY6w7k6zaUtDmRCzaw4n3Pb3MToeuUnrXk1diFtBh
         wOwfyECT/wpQ+mBU8MG8RNnpHpvMdW7rg7dIsH8GN0rQNs68vdvMFDBO8vEE/tr9UV3G
         Fm5Q==
X-Gm-Message-State: AB4q+uFObWzDDlfH6RLLyBm0/T2yrTtFO7FDg9y7bzuNzH2EutnfifB4
	AZWqg/DUlfceCwft2PXoTvwOKtLg44XzPY6Puw3uk1VTbiI7aeUgWWOgsXxpi1j5QJqVq6AMYS3
	A9ANE35a9R5AffbgAuRkHrAzWXOLRbVF8v4FuwUto40QMRzcfComRyq/82UE7ONGZAM8sK8W1Lg
	==
X-Gm-Gg: AZFdTZcXmDHI5V3TqFo0sGexD48JJTcacukT1xVUd7HMZiLNXJ1DdVHkGXqKuC2U/Lt
	1y1vqPK17omjS9VQ8P/WCZ5IN94v4UcKWRwAvq0YUTJZgDRq28xmATKXlmRH4hFSbz0t2sgDuyF
	NMGqj0pOW/h+odz9RWf/d56w0rGifpbvinycYayY+7QbfcQa2hNeLpMzIpwvhEA6jyxIWhuTuCn
	WU+MV/Ge0sJ3esSNfBQxYf6tRWOMHWcZnVuXUF52EwCoIDDdBRRW1W9KJDxjnFqF45boMETysG+
	Tk6Sum5RlUdNnGOR9LZzT7nfSFW3OQ9LltQkWEzVH3bt1aa6LrUFHRTbf/9kOsEPvMO70kQu27b
	yJRL5Nq2POpk10yTNAI86xLKRzmOtxZvuBVUFRfCkQJE4tYjnOPQzULzLNNwEvWzEVa5Tpz/bGF
	ZpSQVrvOqD/PQnjNkBKc3dI8QaQrPX86ExbCN7IweEbZoGoMB4VhaCGPLLt8DMZB0TS4PLDmfCJ
	JuVGWJIFhldPA==
X-Received: by 2002:a05:620a:2812:b0:93f:4a02:ed99 with SMTP id af79cd13be357-955a1c82813mr85509185a.20.1797867718965;
        Mon, 21 Dec 2026 07:41:58 -0800 (PST)
X-Received: by 2002:a05:620a:2812:b0:93f:4a02:ed99 with SMTP id af79cd13be357-955a1c82813mr85504585a.20.1797867718473;
        Mon, 21 Dec 2026 07:41:58 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm129439895e9.1.2026.12.21.07.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:41:57 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 16:41:57 +0100
Subject: [PATCH] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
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
Message-Id: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBCF4auUWTtgQnHhVaSL6WSSTGnTkqkil
 N7dqMsP3vsPMKkqBvfugCovNV1Lg7t0wJlKEtTQDP7qb857h1HfyLSYYRZNeUeeadm0JOyjCxS
 Ixz4KtP9WpY1/7cfwtz3HSXj/BuE8P8LneUZ9AAAA
X-Change-ID: 20261221-fix-camss-height-clamping-4f1dadacb4fe
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfX5SsYpnQvEqGr
 LJt1y4h+nyBj2AQNR+xNLFWzmh4NzJ81d+ihI0FrGKb4XJdwAAUxdjg37S5Rcv5LLkZktmtrP8I
 QfhbFRCJArf/G7+EYSwxgaYHJz4t3RU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzOCBTYWx0ZWRfXyLdRvcrMHrhs
 HaUDrQjgKnOyQ7MVbRU9tqDlwR+SkVI5zSbUxwz6ZHSHRvMWWH7pKBXo38zy0ZfnAJtmGnnsfk4
 7mUfF71s5l+VpDQu+GwxWGSH48uN2bSeD+vSQZs4ERu4r+kQbDsPs4Q+jBLOl0bvRDFTgNl/Yev
 c0IfdMiE37asHkHvAh+YVA/fU78RdaNuDwXoG4wqmo+Y5S7AKnGYlmH0PHnGfJLTcqB6LuedD9a
 IUmeLwKtjObYv7hY57T93CGXr151G5wwmV95+/Vz4GKSWfFQS1CAFYoDdXzZXkMIP8Qg35vZUtl
 Y2ABUGTXEQNywe9YIBZ4opQp6sXq8dIdelrpqy4+llVwVzPpAfqQz2pPqGV8sjpZhKSKBlMauia
 lTXZlN+5Nyi4D4ta1M+toaY7tz0OdkgXY6FRqWUzVKy5MistS0BXekOzgmESGeb7gxTLeFd+sCX
 EzTLZV4D1rkPvjbHm5w==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b2948c7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=GDvpT2jtYqnhNENhHWIA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: 03gW4GjT4m_tgK0kqDM8tUHmBNZHarb-
X-Proofpoint-ORIG-GUID: 03gW4GjT4m_tgK0kqDM8tUHmBNZHarb-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210038

__video_try_fmt() unconditionally clamps the requested frame height to
CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
lines.

A line-based node can therefore accept a height of up to 8191 lines
with buffers only sized for 4096 lines. As pix_mp->height is later used
to program the VFE write master, the hardware can DMA past the end of
the buffer and corrupt memory.

Compute the maximum height once, based on the node type, and use it for
both the height and the sizeimage clamping.

Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 678d1cae8dae..02f339ace4a3 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh, struct v4l2_format *f)
 static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 {
 	unsigned int alignment = video->bpl_alignment;
+	u32 max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
+					     CAMSS_FRAME_MAX_HEIGHT_RDI;
 	struct v4l2_pix_format_mplane *pix_mp;
 	const struct camss_format_info *fi;
 	struct v4l2_plane_pix_format *p;
@@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			sizeimage[i] = clamp_t(u32, p->sizeimage,
 					       bytesperline[i],
-					       bytesperline[i] * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       bytesperline[i] * max_height);
 		}
 
 	for (j = 0; j < video->nformats; j++)
@@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 
 	pix_mp->pixelformat = fi->pixelformat;
 	pix_mp->width = clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
-	pix_mp->height = clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT_RDI);
+	pix_mp->height = clamp_t(u32, height, 1, max_height);
 	pix_mp->num_planes = fi->planes;
 	for (i = 0; i < pix_mp->num_planes; i++) {
 		bpl = pix_mp->width / fi->hsub[i].numerator *
@@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
 						  1, 65528);
 			p->sizeimage = clamp_t(u32, p->sizeimage,
 					       p->bytesperline,
-					       p->bytesperline * CAMSS_FRAME_MAX_HEIGHT_PIX);
+					       p->bytesperline * max_height);
 			lines = p->sizeimage / p->bytesperline;
 
 			if (p->bytesperline < bytesperline[i])

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

