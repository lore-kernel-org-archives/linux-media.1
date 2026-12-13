Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126850;
	b=SQYsY6tt7r4rCtuhiBcCIRB6xKTKKQ1jCohkb2kxlpWjIa7l8OdViWsaE+plOcYp+qEn
	 zh31KbWTM65aLsyQm5D8BxOdvjaz1GjOB25RDl6Am7TQ7SVCCeNtY6vw1xtIUOEdMQHW9
	 j9Bg6DknMGJp54CTEkXGOKoj7Oww2qeyZIibwzAKOQj4hJjFQa1o44I69bpyxMl8P3Dro
	 6SNuWlZ6aM9ERIRsRwBt98BUz7psijTz1Zrbvt9sV+bytajsg0VBikfMsSM9CoSncZVp5
	 Gjg6SdShIfIeO8DcaQAO2jkboE0Xci5JBU/SUKjn0MkZUL/FfVirCZa+yUv1emK6vQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0VkiuYNTi+WBp8DUnB++VZNN7zYetxIJcu33eg7YP0A=;
	b=A9Cr+6Bd47IKUc+QqE1z0YZzonxXSQnVZzKcZm+lTaAF/NomolPTwOyHNtoHrkDZj2Xp
	 09ih//kGHv3a62N40grwi6av4mEyDWyzNgSEP8zoabZwIyXB+Bevqf9+LW0MgJRql3m8R
	 ugH50iUqzGoHwpMNg9qy9ATiXe2leF0U+9w1eYAJDJCaXFerR/wT/uY1NmvA9SmBRwwd5
	 UMMi+1PWlRnr48DSR8jrSwd1/bpeRt77ESoGs99f9jLv8bm7+asKc0eCwoZYGL2zY3vBo
	 uwiySNG5k2hYLSOATUzP3a9fmigCRCJxwMfi4sEv3b7+BT/PH0iNr4TDNMT1ZlgJKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bRqZe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDRV348e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C848606A327
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C848606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wv2bRqZe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UDRV348e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaRlB3860070
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0VkiuYNTi+WBp8DUnB++VZ
	NN7zYetxIJcu33eg7YP0A=; b=Wv2bRqZefybC60DthexUMNvSoNTlyyJQS02Zln
	l5coqfhwtSRVW0TrUOmj+IIgCmYQX72YHBnt27CnR1bdSGBEiwalUjFIYEIwNQ1I
	cCY081+0+ZQj5tzBNhNkI5EimkRW43aiX+++iRJ9O7nAAq2m9l6kxym0P1iTCpCi
	kG0Z56z38HB/OjIlmezKZL9OGtPimBKo5ST4rEihGtkznv1xAvVybfpXi5ltOcmq
	5qZOQQKSw7bbM2vR54I2fRhSX3LDHkaCXfXaSS0VSHu+MoRXo3fA1Lj8dfHSmdHI
	l9BrPTEUXokR5kOfed13D8oOOg42RxSVkrIulZtJj/6E3rTw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygd9sv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 13 Dec 2026 01:54:07 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923c287b30eso43056506d6.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 17:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126847; x=1797731647; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0VkiuYNTi+WBp8DUnB++VZNN7zYetxIJcu33eg7YP0A=;
        b=UDRV348eRG0oN4/x0cdTrSGGw8Vo5EeVrKzpZRDvuDT5GRsKWk2SrH2tjIW7x4HrkQ
         ZP2DdIJtzXv3QdtrtKS0ntRa4iskos8P1VUXDN5MHdX/pk4COqd1KnLFh0ViRegRkfSu
         syWCNBgDjt5Dz/ZmaAEXjrwZnXJZd36ZXNrw197lX39/RiCkP5JXbnUVoScd0Qfa3tNZ
         0Za+HxHO/2ILhPHgHH9Y0s8BfNYyTI1NDWWitIYvjgZOAdjVQDVygDYp3Xqhk0EYQqDf
         FpGtUSSNKZDtEBLWBb7VNVcfc/9dSkqLey8YvEfrHJnsfBQ2XjmX+3w67fM2xN29CMG/
         VNZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126847; x=1797731647;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0VkiuYNTi+WBp8DUnB++VZNN7zYetxIJcu33eg7YP0A=;
        b=i4NeOuLp9aa0JgubU7h3hqU57z9A/uQDBoXI6YgD7SZjsyRH68K8l4uHbCNKcal2d7
         dDKn9mKDaaqN7OewutejKN1N5c49yaAxX+wc0Fr2qLyPG/WKEjAIKGGyMhWrKzxM0Hs5
         mqwTBGVyO1DTKbameaYwabzZd4mqutBPWt07DQc9FabtjTC/YPs82ykSlA3FnjC5mSKP
         iC3pPIeyd43AaNK48OeokESSGysBmbgn33kg6abX6jJLuULWXzGW/uZChnX5q067zrnD
         soiRPLZ6a0K7zvedzk8lTNXoC2A94IOIUkErXHKoG99Be0zSAVmD+K1zQ9frnblWShfc
         UaTQ==
X-Gm-Message-State: APuU4Z9hZ3oAjP680hroiAlrxsmTCE5CWkmEpmap1RxiSugtpuLvMHLo
	r22YNR/9Lz2Bv2XCAXBHSlVIzoWGhoZxt34GiO3PvB30xFubpzeTyQFZ0JKRBzkKNCCkJETY9aG
	80qrzRDUkgDnseXmb/k7LYLq8jK3sOe41xloO0LbcZzijhJVkr0Gk4iQ8vlmazS/FTQ==
X-Gm-Gg: AZFdTZfsgqLhFBq9EDw+2mBsK7S1OXBznz2UmymvI8OCAPP95CcwY7eiKyGPhYCc9+P
	gi56CU+ACm0ZfnZ0haqkXETE3CtR9hG/4Z8sBWRK5s4HuGHn7T1/itCoZ9PWRX4MlO9WIKIghkc
	Kt9CCB/rcCP9Fm20p+unwx57Bsk/fiK/Ohx+WVY5jjf5XMMaQdY8kSVAY3Di0SsJyXUhJDCP5OA
	z6kJZPjZAUJV2AuNRJOTkt2T0dplvLRYgc55DpeQpG3kVzZI8ehOBzClJt7jjVRlv99Da5FjXoC
	BtJrbAHmD+bbuOkaGxRVlHkt/iloRF9fRiuB+U8UWzXs4wpQgu1v4DNl1IhelJDBmvTeI5E4LqX
	SfwCaRWPkylNSLZWQ4Gce6KJ9smZdqm4SybtlYZtvivh/3eOJ4XAdFnBBs+eFj7f/9D6mI3gIQ7
	xBWfOOoruKG6JFVOvXUoP5xcjcsW5W6rN6/oCVjiSKCrehsv3khC0rB+VIhd6r3Q==
X-Received: by 2002:a05:622a:58f:b0:535:a5fb:645c with SMTP id d75a77b69052e-55eab5e4e39mr44430301cf.71.1797126847033;
        Sat, 12 Dec 2026 17:54:07 -0800 (PST)
X-Received: by 2002:a05:622a:58f:b0:535:a5fb:645c with SMTP id d75a77b69052e-55eab5e4e39mr44429961cf.71.1797126846438;
        Sat, 12 Dec 2026 17:54:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89fccsm425242e87.17.2026.12.12.17.54.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:54:05 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/15] media: iris: enable VP8, MPEG1/MPEG2 and
 interlaced support
Date: Sun, 13 Dec 2026 03:53:53 +0200
Message-Id: <20261213-iris-vp8-v3-0-5ad9bb1e08a8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIALH6HWsC/22OyW7CMBiEXwX5XCPvCyfeA/Xg5XdxVQjYidUK5
 d3rBAQ99DLSSPPNzA1VKBkq2m1uqEDLNQ/nbvjbBoWjO38AzrF7xAhTRBODc8kVt4vBhnISogN
 rbEQ9fimQ8vdadXi/+zr5Twjjwj8SBa5T3xjvMeRdBRyG0ymPfZNaShRXwkafdCCReK0M0MSVl
 CCCTEFB9BIt7cdcx6H8rL8bXcseF+3rYqOYYOUSd15q43TYD7Vur5P7Wja3Xdauxp48ZUT84Vn
 nhWLJemEiE+offp7nX1PSHzBFAQAA
X-Change-ID: 20260708-iris-vp8-8130cdae989d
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
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13399;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=K6e2niOv+vR5Y/DjuKccBqJLsMQAM3qKr9XADXM1WzM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfqz7YI85gISeMPYw9UxrmRi+UeKux5Q+jybw
 Fque8f9Kj+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36swAKCRCLPIo+Aiko
 1SAuB/4kriAu1bcx3olXrzGYwIFVQ/DA3roHwhaiMHY+wcjjiEXzFpqtpfCsv4IkQh6vsGNOLrq
 ZjPWSviOKXHqsxarrm02n44WKcuSSIrtJ/pP/mlCQiozgOHBnafs/VwvNW8gQe0FVG/GVYQrc3n
 keagjfdWZAjdkvaQQdVpWKmc5fJ80OdJfbW8gWHsDKWsE1nzlWnwVN289a5YMVp04CPIBkZVFM9
 Z0ZTb+MSkdBoS37TEqYZNVVEPI3v4rBUQEAzVnUKw24IGaWxWV5YSsgEI07Bdi4dE2igvThe7Up
 omqxV/33ERHmWWj0hmJH8pRveeBHWmlC16OAbs2WupbJF82S
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX4rtq5rMuYDsq
 1CMFQcBXTmwp/1iCTLWlYxq50Ofw6qEpoyr/Hp/lDy6N2TJ6HO/oFOOF2Pf8nyoZhcWns4Sd+Zu
 6t3uLk27J3+1ZfgbVNIl/RdvtbbVUER5M6DuPwYr8n9dHjPfkP5CWD/pReSpNKW3qZISWaDBPhL
 WIMPFPNfm1jOiZ/zxdUVhXvYjC7YIgFEH2HOWueFbNplA4jwl7u6RmeXREjT2TIunEB18nScLRv
 1AS65HmG1/r2ulf4kxlxPljLbkqHMUDnVT4AtR799WyUnq8GxtBd+843gZxK9ryQHm5OVozWzms
 LSGe1MygInxtDzkECUDtPNwrbdzyacDa6ncTFV8ourtVOad8Sw94y3kYNjjaO6EOVChDFgzxDNB
 EGQDknx5tKHQkexIHXGd05uMBxQKwHrgKFIY1z9yLjPrOTllT1JyXBix0KtuwldI83izesX0R/Z
 itEDA9dqdYC9fN9vIdg==
X-Proofpoint-ORIG-GUID: XamdJBYlhy6IHaMejPGH2n7cyZK3ewy5
X-Proofpoint-GUID: XamdJBYlhy6IHaMejPGH2n7cyZK3ewy5
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1dfabf cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=RMdCU-b4EN2aROgGFyoA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX8gnMILwcYutW
 KSAmvm6xiEhCP74LUeljzsa9N/mQcLGl/VcZQJry/p4pw1i2AukpGxnS5+GOW0/A06eQcigqDQl
 jLL+xSMW4OyFawM27122pTKxwChbp3o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Bring back features supported by the Venus driver, but not supported by
the Iris driver: VP8 (encoding, decoding), MPEG1 and MPEG2 (decoding
only) video support and also support for interlaced MPEG2 streams. The
Gen1 decoder also gets H.264, HEVC and VP9 profile and level controls,
and AR50LT gets interlaced H.264.

Interlaced H.264 stays disabled on SM8250 and SC7280. Streams that mix
frame and field coding (MBAFF and PAFF, e.g. the CAMA*, CVMA*, CVPA*,
CAPA* and HCAFF/HPCAFL conformance vectors) make the firmware fail
fatally in its H.264 hardware interface (vfw_h264_hw_if.c) on both
SM8250 and SC7280, and the Gen2 firmware fails on them as well. This
persists with the reconstruction buffers sized as downstream does (fixed
here, it was a real overrun), with every internal buffer doubled, with a
single pipe, and with the buffer counts declared as downstream does.
Field-only streams decode correctly, but the firmware only reports
progressive_only, so the driver cannot tell them apart and keeps
rejecting interlaced H.264 there. Venus has the same vectors on its skip
lists. The AR50LT firmware on QCM2290 and SM6115 doesn't have this
problem: RB1 and RB2 decode all 48 interlaced vectors bit-exactly
through FFmpeg, so the last patch enables interlaced H.264 there.

With the H.264, HEVC and VP9 profile and level menus GStreamer refuses
streams the Gen1 firmware can't decode at negotiation instead of handing
them to it. The price is that it also refuses some streams the firmware
does decode but whose profile or level isn't listed: H.264 labelled
Extended, 4:2:0 HEVC labelled Main Intra and, on QCM2290, 14 of the 147
JCT-VC-HEVC_V1 vectors that signal levels above 4.1.

On the SM8250 (RB5):

debian@debian:~$ v4l2-compliance -d /dev/video0
v4l2-compliance 1.30.1, 64 bits, 64-bit time_t

Compliance test for iris_driver device /dev/video0:

Driver Info:
	Driver name      : iris_driver
	Card type        : Iris Decoder
	Bus info         : platform:aa00000.video-codec:de
	Driver version   : 7.4.0
	Capabilities     : 0x84204000
		Video Memory-to-Memory Multiplanar
		Streaming
		Extended Pix Format
		Device Capabilities
	Device Caps      : 0x04204000
		Video Memory-to-Memory Multiplanar
		Streaming
		Extended Pix Format
	Detected Stateful Decoder

Required ioctls:
	test VIDIOC_QUERYCAP: OK
	test invalid ioctls: OK

Allow for multiple opens:
	test second /dev/video0 open: OK
	test VIDIOC_QUERYCAP: OK
	test VIDIOC_G/S_PRIORITY: OK
		fail: v4l2-compliance.cpp(771): !ok
	test for unlimited opens: FAIL

Debug ioctls:
	test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
	test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
	test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
	test VIDIOC_ENUMAUDIO: OK (Not Supported)
	test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDIO: OK (Not Supported)
	Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
	test VIDIOC_G/S_MODULATOR: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_ENUMAUDOUT: OK (Not Supported)
	test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDOUT: OK (Not Supported)
	Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
	test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
	test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
	test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
	test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
	test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
	test VIDIOC_QUERYCTRL: OK
	test VIDIOC_G/S_CTRL: OK
	test VIDIOC_G/S/TRY_EXT_CTRLS: OK
	test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
	test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
	Standard Controls: 6 Private Controls: 0

Format ioctls:
	test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
	test VIDIOC_G/S_PARM: OK (Not Supported)
	test VIDIOC_G_FBUF: OK (Not Supported)
	test VIDIOC_G_FMT: OK
	test VIDIOC_TRY_FMT: OK
	test VIDIOC_S_FMT: OK
	test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
	test Cropping: OK
	test Composing: OK
	test Scaling: OK (Not Supported)

Codec ioctls:
	test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
	test VIDIOC_G_ENC_INDEX: OK (Not Supported)
	test VIDIOC_(TRY_)DECODER_CMD: OK

Buffer ioctls:
	test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
	test CREATE_BUFS maximum buffers: OK
	test VIDIOC_REMOVE_BUFS: OK
	test VIDIOC_EXPBUF: OK
	test Requests: OK (Not Supported)
	test blocking wait: OK

Total for iris_driver device /dev/video0: 48, Succeeded: 47, Failed: 1, Warnings: 0

debian@debian:~$ v4l2-compliance -d /dev/video1
v4l2-compliance 1.30.1, 64 bits, 64-bit time_t

Compliance test for iris_driver device /dev/video1:

Driver Info:
	Driver name      : iris_driver
	Card type        : Iris Encoder
	Bus info         : platform:aa00000.video-codec:en
	Driver version   : 7.4.0
	Capabilities     : 0x84204000
		Video Memory-to-Memory Multiplanar
		Streaming
		Extended Pix Format
		Device Capabilities
	Device Caps      : 0x04204000
		Video Memory-to-Memory Multiplanar
		Streaming
		Extended Pix Format
	Detected Stateful Encoder

Required ioctls:
	test VIDIOC_QUERYCAP: OK
	test invalid ioctls: OK

Allow for multiple opens:
	test second /dev/video1 open: OK
	test VIDIOC_QUERYCAP: OK
	test VIDIOC_G/S_PRIORITY: OK
		fail: v4l2-compliance.cpp(771): !ok
	test for unlimited opens: FAIL

Debug ioctls:
	test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
	test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
	test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
	test VIDIOC_ENUMAUDIO: OK (Not Supported)
	test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDIO: OK (Not Supported)
	Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
	test VIDIOC_G/S_MODULATOR: OK (Not Supported)
	test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
	test VIDIOC_ENUMAUDOUT: OK (Not Supported)
	test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
	test VIDIOC_G/S_AUDOUT: OK (Not Supported)
	Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
	test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
	test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
	test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
	test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
	test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
	test VIDIOC_QUERYCTRL: OK
	test VIDIOC_G/S_CTRL: OK
	test VIDIOC_G/S/TRY_EXT_CTRLS: OK
	test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
	test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
	Standard Controls: 35 Private Controls: 0

Format ioctls:
	test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
	test VIDIOC_G/S_PARM: OK
	test VIDIOC_G_FBUF: OK (Not Supported)
	test VIDIOC_G_FMT: OK
	test VIDIOC_TRY_FMT: OK
	test VIDIOC_S_FMT: OK
	test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
	test Cropping: OK
	test Composing: OK (Not Supported)
	test Scaling: OK (Not Supported)

Codec ioctls:
	test VIDIOC_(TRY_)ENCODER_CMD: OK
	test VIDIOC_G_ENC_INDEX: OK (Not Supported)
	test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
	test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
	test CREATE_BUFS maximum buffers: OK
	test VIDIOC_REMOVE_BUFS: OK
	test VIDIOC_EXPBUF: OK
	test Requests: OK (Not Supported)
	test blocking wait: OK

Total for iris_driver device /dev/video1: 48, Succeeded: 47, Failed: 1, Warnings: 0

The "unlimited opens" failure comes from commit 397ebadcbc21 ("media:
iris: reject open() when the session limit is reached") in linux-next and
is not related to this series.

|Test|FFmpeg-VP8-v4l2m2m|GStreamer-VP8-V4L2|
|-|-|-|
|PASSED|53/61|57/61|
|FAILED\ERROR|8/61|4/61|
|TOTAL TIME|11.220s|8.579s|

Failing with both GStreamer and FFmpeg:
 - vp80-01-intra-1411
 - vp80-02-inter-1412
 - vp80-03-segmentation-1413
 - vp80-05-sharpness-1443

Failing only with FFmpeg:
 - vp80-00-comprehensive-018
 - vp80-03-segmentation-1425
 - vp80-03-segmentation-1436 (intermittent, fails the same way with v1)
 - vp80-05-sharpness-1439

|Test|FFmpeg-MPEG2_VIDEO-v4l2m2m|GStreamer-MPEG2_VIDEO-V4L2|
|-|-|-|
|PASSED|35/43|30/43|
|FAILED\ERROR|8/43|13/43|
|TOTAL TIME|69.772s|60.073s|

Failing with both GStreamer and FFmpeg:
 - att, ccm1: frame size below the 128x128 minimum
 - tcela-18: D-pictures only, not supported by the hardware
 - sony-ct1, teracom_vlc4, ntr_skipped_v3: small mismatches against the
   reference decoder

Failing with GStreamer only:
 - MEI, MEI.stream16, tcela-16, tcela-19: MPEG-1 streams, v4l2videodec
   puts MPEG-2 profile/level fields into the MPEG-1 caps (fix to be sent
   to GStreamer)
 - sony-ct2, sony-ct3, sony-ct4: the parser reports the display size from
   the sequence display extension, which is below the 128x128 minimum

Failing with FFmpeg only:
 - test
 - tcela-6: timed out in this run, passes on reruns

4:2:2 streams (MPEG2_VIDEO-422) are not supported by the hardware.

Test results for Kodiak (RB3 Gen2) mostly follow results on SM8250.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- New patch: H.264, HEVC and VP9 decoder profile and level menus on Gen1.
- New patch: interlaced H.264 on AR50LT.
- VP8 encode: version in the level field (Gourav).
- Dropped the unused VP8 case from iris_set_profile() (Gourav).
- Capture field follows the stream, also in buffers; bitstream field
  limited to progressive/interleaved (Gourav).
- Reset the capture data_offset when a buffer is queued (Gourav).
- Fixed the base-commit (v2 listed next-20261202).
- Picked up Reviewed-by tags.
- Link to v2: https://patch.msgid.link/20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261123, dropped the merged AR50LT prerequisite.
- New fix: apply the capture buffer minimum in queue_setup instead of
  racing with REQBUFS (made FFmpeg fail on small VP8 streams).
- Gave the new Milos firmware data its decode and encode format lists.
- Mapped HFI_H264_LEVEL_52 to V4L2 level 5.2 (Vishnu).
- Replaced the QC08C extradata padding with the two-field layout used
  downstream, which is what interlaced content actually needs (this
  supersedes the extradata naming comment, Vishnu).
- Limited interlaced support to MPEG2 and moved it after the MPEG2 patch,
  see above for H.264.
- Picked up Reviewed-by tags.
- Accept MPEG1 streams through the MPEG2 codec (dropped the MPEG2 R-b, the
  patch changed).
- New patch adding read-only controls; the VP8 and MPEG2 decoder
  profile/level controls are now read-only, report the stream's values and
  only list what the hardware decodes.
- Link to v1: https://patch.msgid.link/20260709-iris-vp8-v1-0-6af3ab578a7c@oss.qualcomm.com

---
Dmitry Baryshkov (15):
      media: iris: apply the capture buffer minimum in queue_setup
      media: iris: translate Gen1 profile/level to HFI enumerants
      media: iris: default the Gen1 encoder level to a usable value
      media: iris: size QC08C buffers to fit field-coded pictures
      media: iris: split Gen2 firmware data for vpu2-generation SoCs
      media: iris: move the decode format list into the firmware data
      media: iris: support read-only controls
      media: iris: add VP8 decode support on Gen1 firmware
      media: iris: add MPEG1 and MPEG2 decode support on Gen1 firmware
      media: iris: support interlaced MPEG2 content
      media: iris: move the encode format list into the firmware data
      media: iris: accept gen1 encoder output at a non-zero offset
      media: iris: add VP8 encode support on Gen1 firmware
      media: iris: report H.264, HEVC and VP9 decoder profiles and levels on Gen1
      media: iris: decode interlaced H.264 on AR50LT

 drivers/media/platform/qcom/iris/iris_buffer.c     |  58 +++--
 drivers/media/platform/qcom/iris/iris_ctrls.c      |  29 ++-
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c   | 263 ++++++++++++++++++-
 .../platform/qcom/iris/iris_hfi_gen1_command.c     | 128 +++++++++-
 .../platform/qcom/iris/iris_hfi_gen1_defines.h     |  67 +++++
 .../platform/qcom/iris/iris_hfi_gen1_response.c    | 144 ++++++++++-
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c   | 284 +++++++++++++++++++++
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |   3 -
 drivers/media/platform/qcom/iris/iris_instance.h   |   2 +
 .../platform/qcom/iris/iris_platform_common.h      |  22 +-
 .../media/platform/qcom/iris/iris_platform_vpu2.c  |  14 +-
 .../media/platform/qcom/iris/iris_platform_vpu3x.c |  17 --
 .../platform/qcom/iris/iris_platform_vpu_ar50lt.c  |   8 -
 drivers/media/platform/qcom/iris/iris_vb2.c        |   9 +-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  15 +-
 drivers/media/platform/qcom/iris/iris_venc.c       |  13 +-
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |  86 +++++++
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |   6 +
 18 files changed, 1069 insertions(+), 99 deletions(-)
---
base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
change-id: 20260708-iris-vp8-8130cdae989d

Best regards,
--  
With best wishes
Dmitry

