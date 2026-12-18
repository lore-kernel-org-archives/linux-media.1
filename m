Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552211;
	b=eaIr4XWuEFiITsVr99LWvdLeNpQg0kdMnkKWLJuT4P7tQQwY0UedCe4xSx3CF6+JoNuC
	 tiU5j8mBzGka8dnnMInbQ9c1RdrZ7N4vMC2VqJQc605VOeEbmxkmBGM4KhYwEC6zpy1zE
	 G9ucj/F8WpN9//+5+aAeNo/WLLsqBqbKtL2gu3osWadBY79RBMM6pwOctsXys3wzyTbAo
	 6dmnD90KKlyRDU2ixKjoq5SpRxs9NjWKKEDSrIN5YUqv5xF6qbW7G8950bwNDDSl5vkU/
	 bUaPeTx9Z5E1zOVkyxuHz8OEJM70g0qjks0jeHAv4JrpNR9S8ExrJif2DlSRFH8LMfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LljeZ3lx5FXtQN1+mN0SSexYpMJylnGkxUVeRw9xfDg=;
	b=QXjSZgXxcEJ4sLvI9bE+qvdrqv39D28U+eUDaH24DXFt2t2NHYDA5jKd/bz0iusSwllR
	 GVGgnPmffBp142OBwkMmpMZhDJoy3PvgMECmwnWlcif4JPkJHMYPauhwj2knDFB9u9FHU
	 sjcem9eBDZ5tNDFDTqQuHu9QX6hxzoVN4/4yI9IvRB60CKs9CDxRKQi0civrGsWbDQike
	 0ERrXU1ucdXzhZ0UyUYbtmZDm2VQbuRYQHw2a/B/zNiMIMoZIJd+hg3/zcPVLuyabHAj0
	 vN7VDZviZyG/gQDRa0j9oTMg8KjdIV0e1PLcreyaX3y/4qKzrgvJ9MHsnSjEsqsuWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MV5VOjn2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaNk3BWK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93640606A323
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93640606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MV5VOjn2;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DaNk3BWK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu95N1603671
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:03:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LljeZ3lx5FXtQN1+mN0SSe
	xYpMJylnGkxUVeRw9xfDg=; b=MV5VOjn2n9TJ12UHM+345UiEPVUIqSQFbk0wus
	+EhRX6brNOUShwBkJLiE0AZF54eXX21XLWxWqRKI51csqWPnZGOOBoZ/f12EWlwd
	IHBDVvhYVT1EK6dJMdbSlm5kSa6ELjuh+5tTQLOesbnHRDKEWFOkpQmBmYpGrdWs
	GTg/tRxysqX4Cr2zAgdf+OUHEx4daLpcvxIqpO/RO5Dt+mNVn1jI9tiywF0DtYe2
	h30B06yZG+jwKqgJ5ORzvd2u4qJTKWMSyaQucwG91/VzsRuckjkH5YcDcnGEPhOb
	aC9nt1gu15MIoVhsDgczNwYSDNP5tam86uGZU8UaQh3Fitlw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp880xtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:03:28 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a189df53acso832360241.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797552207; x=1798157007; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LljeZ3lx5FXtQN1+mN0SSexYpMJylnGkxUVeRw9xfDg=;
        b=DaNk3BWKlp96XszQ/HZgI/Smnf7fSY7iJ3eCVs549myuzXVZH/loXvNaJHDEpZZXQX
         dNgnsEjamwCjokfhbi8My1ayw8a1PAv+0DznzpXr7WBchL9EoVkGLWLaPx7AhIYAuS3L
         wOJpiWk0zR3cBKpR4sqKHhdumBj4golt02MqvUF/3Ga8MFG2Vr2PHo8KtTcIyOFFYzqs
         o9iPVzSFHzzDvBMd64eZdmbQ6rkjWgt8Yh/2QEV8GV0U60b76VynTrRslswXO1nG/5ZQ
         kIN+cENKcEClbn6G8E5tM220irzUATcXHEFZGdnBIO2e3jxrdnOuD8GXfu0VLtpe6Y+x
         kB1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552207; x=1798157007;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LljeZ3lx5FXtQN1+mN0SSexYpMJylnGkxUVeRw9xfDg=;
        b=h5umIiEtqxIRdg6mG0ZHlhAWukH0GJm89m4+jqBaykQPPR0HwYe4ORDMar9HnY/kk2
         KZJ+DYPEEA7Of7WrCdaH/SERUI/z3zYVgyNPWI2M06NfUOjpQhlNnIvlLdcLKgYMVxuh
         I7hG4FZoNwMFEcOUhp63IuoY77Im6tKqcuwjQIUlZjAWEYux58eHj3vd1MOrW9926XqB
         QiK1LkBB5crNe+1gvRDAiajUKKPsU5vgVUNO3YmHwUeqR056EK+r6QQA+fXz6pP/Mh54
         IklCmTCtlxwFgZ6MHOQ3QlU6Azl4aUFumM631EJTV4+dVlhcHEeTVUNQ3W5EurcLYTgM
         01Qw==
X-Forwarded-Encrypted: i=1; AL+hErE60b1YyAWTeA6+w6w+pt+WDDbW0sDZBbU4UqTr6bopXP+hOrvYmDYKs1mPZOy9cd2TWhDUjMbKGgCsAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGF4jeX0oQ9FqUH0vjQcmsFUlpIEWxxLq3VdQ0JRbIBKJr/HIxR
	qMqlu/N8k8kmC0djPj9bkH6jt8h/kXYm57ipl5ooW8ypJSceAOYCVa3JOnr+JjvinYqBaDn75Ed
	dAOzXjKM5TiWC8ZwysDCJtkBhbZu4ybhfbf5D1LxKxeZohoJYbdMikGR1AlYEjsywzg==
X-Gm-Gg: AZFdTZeRfzBsroNNDfUniQt8hxToiT5de/e3tNPTvyMnD3NLIaZTHiR55+vhKYqE35U
	Q6wCAHCGV/YnEDKt1LBw/dmpgH2qJEOhh9+QjqQyafFYimM13hyX+yGTbO2eJ+hDfhpdBPg5rsk
	myL1hPOPmZRQ+JGWT5f2GtVteCv2tRjc7j8D1++Q5r8XMPqzRvtRiBlFRMNcIKmK6PsbDZhDine
	3W972gnhqcZFH4Jhr8DFaidMob1RViZo2V8ehmLFvpyRsNyDwAQxZpmrehyMGxoRZbGspKf17y/
	4GRRSVargBr8u8GDg9lJ1C0J/Oq1wiPtArhlScGmFfxwPR8odFgPhqrYngweD/OQA1XKA7fK6S4
	4RJegXICN1870+OfiwlQv9uNw7/f0w0y4GgjH8EIs6KXoruei8qFIc/CpFMWQhCPSknTVsaisw2
	JwZls9vi6K96YtkCXs13PQnJqD3NeEO8yaLuWd6bO9R34M2IxbfYeBFn68nGPBkY1+9gETuIe+
X-Received: by 2002:a05:6102:26c7:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7dd6c007a77mr2050787137.1.1797552205860;
        Thu, 17 Dec 2026 16:03:25 -0800 (PST)
X-Received: by 2002:a05:6102:26c7:b0:7b2:f3ff:6b34 with SMTP id ada2fe7eead31-7dd6c007a77mr2050640137.1.1797552204427;
        Thu, 17 Dec 2026 16:03:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9df37627bsm15802831fa.40.2026.12.17.16.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 16:03:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 02:03:16 +0200
Subject: [PATCH] media: venus: drop platforms handled by the iris driver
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
Message-Id: <20261218-iris-drop-venus-v1-1-539945572c50@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEN4JGsC/y2NQQ6CMBBFr0Jm7URohAVXMSygHXRM2uJMS0gId
 7eKy5e8//4OSsKk0Fc7CK2sHEOB5lKBfY7hQciuMJjadHXXGGRhRSdxwZVCVrzNjrq2dcbWLZT
 VIjTz9iveh5M1Ty+y6Zv5G0LvXK7SqcE0KqGN3nPqq0BbuvpREwkMx/EB6voeEaIAAAA=
X-Change-ID: 20260612-iris-drop-venus-4fde655d2c05
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=133142;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xrQnQk4hfp304PNLdk0mcgm5BkPDHZ5dqNTY5xED0Pc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJHhFSdB9C1N5/X5WnZ/Ye8BD2oiFOacvj6R2o
 MSS63cSsxCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayR4RQAKCRCLPIo+Aiko
 1d2PB/4pHWi/YuJxni5OHFaMju2QmGPTeHvh0/w7c2AZRo+wzJ8LXEqY76dtUNwj2fKXcQCTT8j
 QKgNp6SEMUlUP7jHYd/SaasL3Bsa4LyvsMOsTabXktJzkDJNql4sq1SKXf4aG9g9l+T+EJAkQT8
 mclGeUAi53CSyajmPxw8Ywdk65BIIan/d+1B3kKfmtmtF2UoSwS0bmQETRU9X9hRUekAmbMwwNS
 XnEcs/oP7vHcUCt+2EvGsvavde1q68dqFcNvGFWCNyrLXJSV3S87jzER6cKLs1t4XpV3PG5z1Wf
 MC7i6M5zsPb4eD/w/MGQ1KA+aYON5PqYg5yXS3niZ3WOLtyy
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: dH6mjRlxDGF_wKhNsp7Ro3H3HWVQRdC4
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b247850 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=UkWZOmrvPYEfmMW9_nAA:9 a=oaNWcbdCUX4u9B4L:21 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA5NSBTYWx0ZWRfXx/RlUe6nkN2Y
 bVzIk1APQ8GCwTt+uDuJ3bSQVFkxIxKlgINEh8fg5RDradvF27jI8ISeQa4CC0jTwAeWfMyLt35
 nO8fzMgEFgquoNsppi899telA+UNztGXXKZ+CHXazvGT2BqPyv77h2cGns424gCpsPXfrWBu+SI
 0pbhWmdScE8tEC6Kmt7UaQ6vSLW416NoW0DGDIiFNDtfqfm/M+k6Mqp6KLk8pa5yuHsFi2EmZU1
 YbpYMmIXCzPJ1dSxCqErsrwm0r+XFwvt7VTvxOThO6mS0vECVMdsvv1h/9HN3ynlH6NQS46ZnWB
 pd7F3L8aNmj5vMXpi+RCJL8LMK7CSDN3MaeIQWbCVNVfpu0hEQx/jHJ5ck4vb7mBrsmSeN/DLB2
 g/kL273JaZd+VHCH/9azBp7eI7hjvulgNRPCxmTJmVif041NZfvM0sJES9ElBgmnQmotDyQ8wN0
 XgK3LJ3FoZmQrPwOCXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA5NSBTYWx0ZWRfX/8iFk4DBNil4
 9kLF5ujYjSDNOlvwSFbYeIoFwTTmojvbg/jxKFGPnI2CKk0bCZvbvy/eXpnKw3BN7x4N1XP2mLz
 jrlFeSED+Zy32fbnJlJmut8Id5fbWRw=
X-Proofpoint-GUID: dH6mjRlxDGF_wKhNsp7Ro3H3HWVQRdC4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170095

SM8250 and SC7280 (Iris 2.x, HFI 6xx) and QCM2290 (AR50_LITE) are
supported by the iris driver, the venus driver binds to them only if
iris is disabled. Keeping them in venus means keeping a large set of
special cases for the HFI 6xx and AR50_LITE cores, which are not used
by any other platform: separate register layouts and reset sequences,
platform buffer size calculations, UBWC configuration and the minimum
firmware version check.

Complete the migration and drop support for these platforms from the
venus driver together with the code that only they used.

The constant quality bitrate mode goes away too. The quality value was
passed using the HEIC frame quality property, which only HFI 6xx knew
about. On other HFI versions selecting CQ with a non-zero quality made
the encoder fail to start with -EINVAL.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/venus/Makefile         |    3 +-
 drivers/media/platform/qcom/venus/core.c           |  220 +---
 drivers/media/platform/qcom/venus/core.h           |   49 -
 drivers/media/platform/qcom/venus/firmware.c       |   74 +-
 drivers/media/platform/qcom/venus/firmware.h       |    2 -
 drivers/media/platform/qcom/venus/helpers.c        |  104 +-
 drivers/media/platform/qcom/venus/helpers.h        |    1 -
 drivers/media/platform/qcom/venus/hfi.h            |    1 -
 drivers/media/platform/qcom/venus/hfi_cmds.c       |   67 +-
 drivers/media/platform/qcom/venus/hfi_cmds.h       |    1 -
 drivers/media/platform/qcom/venus/hfi_helper.h     |   50 +-
 drivers/media/platform/qcom/venus/hfi_msgs.c       |   18 +-
 drivers/media/platform/qcom/venus/hfi_plat_bufs.h  |   41 -
 .../media/platform/qcom/venus/hfi_plat_bufs_v6.c   | 1334 --------------------
 drivers/media/platform/qcom/venus/hfi_platform.c   |    2 -
 drivers/media/platform/qcom/venus/hfi_platform.h   |    4 -
 .../media/platform/qcom/venus/hfi_platform_v4.c    |  140 +-
 .../media/platform/qcom/venus/hfi_platform_v6.c    |  347 -----
 drivers/media/platform/qcom/venus/hfi_venus.c      |  123 +-
 drivers/media/platform/qcom/venus/hfi_venus_io.h   |   40 -
 drivers/media/platform/qcom/venus/pm_helpers.c     |   25 -
 drivers/media/platform/qcom/venus/vdec.c           |   70 +-
 drivers/media/platform/qcom/venus/venc.c           |   15 +-
 drivers/media/platform/qcom/venus/venc_ctrls.c     |   11 +-
 24 files changed, 61 insertions(+), 2681 deletions(-)

diff --git a/drivers/media/platform/qcom/venus/Makefile b/drivers/media/platform/qcom/venus/Makefile
index 91ee6be10292..ea532fbd7db5 100644
--- a/drivers/media/platform/qcom/venus/Makefile
+++ b/drivers/media/platform/qcom/venus/Makefile
@@ -4,8 +4,7 @@
 venus-core-objs += core.o helpers.o firmware.o \
 		   hfi_venus.o hfi_msgs.o hfi_cmds.o hfi.o \
 		   hfi_parser.o pm_helpers.o dbgfs.o \
-		   hfi_platform.o hfi_platform_v4.o \
-		   hfi_platform_v6.o hfi_plat_bufs_v6.o \
+		   hfi_platform.o hfi_platform_v4.o
 
 venus-dec-objs += vdec.o vdec_ctrls.o
 venus-enc-objs += venc.o venc_ctrls.o
diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
index ffd77236e367..fda51e421bae 100644
--- a/drivers/media/platform/qcom/venus/core.c
+++ b/drivers/media/platform/qcom/venus/core.c
@@ -257,28 +257,11 @@ static int venus_enumerate_codecs(struct venus_core *core, u32 type)
 
 static void venus_assign_register_offsets(struct venus_core *core)
 {
-	if (IS_IRIS2(core) || IS_IRIS2_1(core) || IS_AR50_LITE(core)) {
-		core->cpu_base = core->base + CPU_BASE_V6;
-		core->cpu_cs_base = core->base + CPU_CS_BASE_V6;
-		core->cpu_ic_base = core->base + CPU_IC_BASE_V6;
-		core->wrapper_base = core->base + WRAPPER_BASE_V6;
-		core->wrapper_tz_base = core->base + WRAPPER_TZ_BASE_V6;
-		if (IS_AR50_LITE(core)) {
-			core->vbif_base = NULL;
-			core->aon_base = NULL;
-		} else {
-			core->vbif_base = core->base + VBIF_BASE;
-			core->aon_base = core->base + AON_BASE_V6;
-		}
-	} else {
-		core->vbif_base = core->base + VBIF_BASE;
-		core->cpu_base = core->base + CPU_BASE;
-		core->cpu_cs_base = core->base + CPU_CS_BASE;
-		core->cpu_ic_base = core->base + CPU_IC_BASE;
-		core->wrapper_base = core->base + WRAPPER_BASE;
-		core->wrapper_tz_base = NULL;
-		core->aon_base = NULL;
-	}
+	core->vbif_base = core->base + VBIF_BASE;
+	core->cpu_base = core->base + CPU_BASE;
+	core->cpu_cs_base = core->base + CPU_CS_BASE;
+	core->cpu_ic_base = core->base + CPU_IC_BASE;
+	core->wrapper_base = core->base + WRAPPER_BASE;
 }
 
 static irqreturn_t venus_isr_thread(int irq, void *dev_id)
@@ -520,10 +503,6 @@ static int venus_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_firmware_deinit;
 
-	ret = venus_firmware_cfg(core);
-	if (ret)
-		goto err_venus_shutdown;
-
 	ret = hfi_core_resume(core, true);
 	if (ret)
 		goto err_venus_shutdown;
@@ -532,10 +511,6 @@ static int venus_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_venus_shutdown;
 
-	ret = venus_firmware_check(core);
-	if (ret)
-		goto err_core_deinit;
-
 	if (core->res->dec_nodename || core->res->enc_nodename) {
 		ret = venus_add_dynamic_nodes(core);
 		if (ret)
@@ -963,7 +938,6 @@ static const struct venus_resources sdm845_res = {
 	.vcodec_clks_num = 2,
 	.max_load = 3110400,	/* 4096x2160@90 */
 	.hfi_version = HFI_VERSION_4XX,
-	.vpu_version = VPU_VERSION_AR50,
 	.vmem_id = VIDC_RESOURCE_NONE,
 	.vmem_size = 0,
 	.vmem_addr = 0,
@@ -990,7 +964,6 @@ static const struct venus_resources sdm845_res_v2 = {
 	.vcodec_num = 2,
 	.max_load = 3110400,	/* 4096x2160@90 */
 	.hfi_version = HFI_VERSION_4XX,
-	.vpu_version = VPU_VERSION_AR50,
 	.vmem_id = VIDC_RESOURCE_NONE,
 	.vmem_size = 0,
 	.vmem_addr = 0,
@@ -1041,7 +1014,6 @@ static const struct venus_resources sc7180_res = {
 	.opp_pmdomain_num = 1,
 	.vcodec_num = 1,
 	.hfi_version = HFI_VERSION_4XX,
-	.vpu_version = VPU_VERSION_AR50,
 	.vmem_id = VIDC_RESOURCE_NONE,
 	.vmem_size = 0,
 	.vmem_addr = 0,
@@ -1055,197 +1027,15 @@ static const struct venus_resources sc7180_res = {
 	.enc_nodename = "video-encoder",
 };
 
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
-static const struct freq_tbl sm8250_freq_table[] = {
-	{ 0, 444000000 },
-	{ 0, 366000000 },
-	{ 0, 338000000 },
-	{ 0, 240000000 },
-};
-
-static const struct bw_tbl sm8250_bw_table_enc[] = {
-	{ 1944000, 1954000, 0, 3711000, 0 },	/* 3840x2160@60 */
-	{  972000,  996000, 0, 1905000, 0 },	/* 3840x2160@30 */
-	{  489600,  645000, 0,  977000, 0 },	/* 1920x1080@60 */
-	{  244800,  332000, 0,	498000, 0 },	/* 1920x1080@30 */
-};
-
-static const struct bw_tbl sm8250_bw_table_dec[] = {
-	{ 2073600, 2403000, 0, 4113000, 0 },	/* 4096x2160@60 */
-	{ 1036800, 1224000, 0, 2079000, 0 },	/* 4096x2160@30 */
-	{  489600,  812000, 0,  998000, 0 },	/* 1920x1080@60 */
-	{  244800,  416000, 0,  509000, 0 },	/* 1920x1080@30 */
-};
-
-static const struct reg_val sm8250_reg_preset[] = {
-	{ 0xb0088, 0 },
-};
-
-static const struct venus_resources sm8250_res = {
-	.freq_tbl = sm8250_freq_table,
-	.freq_tbl_size = ARRAY_SIZE(sm8250_freq_table),
-	.reg_tbl = sm8250_reg_preset,
-	.reg_tbl_size = ARRAY_SIZE(sm8250_reg_preset),
-	.bw_tbl_enc = sm8250_bw_table_enc,
-	.bw_tbl_enc_size = ARRAY_SIZE(sm8250_bw_table_enc),
-	.bw_tbl_dec = sm8250_bw_table_dec,
-	.bw_tbl_dec_size = ARRAY_SIZE(sm8250_bw_table_dec),
-	.clks = {"core", "iface"},
-	.clks_num = 2,
-	.resets = { "bus", "core" },
-	.resets_num = 2,
-	.vcodec0_clks = { "vcodec0_core" },
-	.vcodec_clks_num = 1,
-	.vcodec_pmdomains = (const char *[]) { "venus", "vcodec0" },
-	.vcodec_pmdomains_num = 2,
-	.opp_pmdomain = (const char *[]) { "mx", "mmcx" },
-	.opp_pmdomain_num = 2,
-	.vcodec_num = 1,
-	.max_load = 7833600,
-	.hfi_version = HFI_VERSION_6XX,
-	.vpu_version = VPU_VERSION_IRIS2,
-	.num_vpp_pipes = 4,
-	.vmem_id = VIDC_RESOURCE_NONE,
-	.vmem_size = 0,
-	.vmem_addr = 0,
-	.dma_mask = 0xe0000000 - 1,
-	.fwname = "qcom/vpu-1.0/venus.mbn",
-	.dec_nodename = "video-decoder",
-	.enc_nodename = "video-encoder",
-};
-
-static const struct freq_tbl sc7280_freq_table[] = {
-	{ 0, 460000000 },
-	{ 0, 424000000 },
-	{ 0, 335000000 },
-	{ 0, 240000000 },
-	{ 0, 133333333 },
-};
-
-static const struct bw_tbl sc7280_bw_table_enc[] = {
-	{ 1944000, 1896000, 0, 3657000, 0 },	/* 3840x2160@60 */
-	{  972000,  968000, 0, 1848000, 0 },	/* 3840x2160@30 */
-	{  489600,  618000, 0,  941000, 0 },	/* 1920x1080@60 */
-	{  244800,  318000, 0,	480000, 0 },	/* 1920x1080@30 */
-};
-
-static const struct bw_tbl sc7280_bw_table_dec[] = {
-	{ 2073600, 2128000, 0, 3831000, 0 },	/* 4096x2160@60 */
-	{ 1036800, 1085000, 0, 1937000, 0 },	/* 4096x2160@30 */
-	{  489600,  779000, 0,  998000, 0 },	/* 1920x1080@60 */
-	{  244800,  400000, 0,  509000, 0 },	/* 1920x1080@30 */
-};
-
-static const struct reg_val sm7280_reg_preset[] = {
-	{ 0xb0088, 0 },
-};
-
-static const struct hfi_ubwc_config sc7280_ubwc_config = {
-	0, 0, {1, 1, 1, 0, 0, 0}, 8, 32, 14, 0, 0, {0, 0}
-};
-
-static const struct venus_resources sc7280_res = {
-	.freq_tbl = sc7280_freq_table,
-	.freq_tbl_size = ARRAY_SIZE(sc7280_freq_table),
-	.reg_tbl = sm7280_reg_preset,
-	.reg_tbl_size = ARRAY_SIZE(sm7280_reg_preset),
-	.bw_tbl_enc = sc7280_bw_table_enc,
-	.bw_tbl_enc_size = ARRAY_SIZE(sc7280_bw_table_enc),
-	.bw_tbl_dec = sc7280_bw_table_dec,
-	.bw_tbl_dec_size = ARRAY_SIZE(sc7280_bw_table_dec),
-	.ubwc_conf = &sc7280_ubwc_config,
-	.clks = {"core", "bus", "iface"},
-	.clks_num = 3,
-	.vcodec0_clks = {"vcodec_core", "vcodec_bus"},
-	.vcodec_clks_num = 2,
-	.vcodec_pmdomains = (const char *[]) { "venus", "vcodec0" },
-	.vcodec_pmdomains_num = 2,
-	.opp_pmdomain = (const char *[]) { "cx" },
-	.opp_pmdomain_num = 1,
-	.vcodec_num = 1,
-	.hfi_version = HFI_VERSION_6XX,
-	.vpu_version = VPU_VERSION_IRIS2_1,
-	.num_vpp_pipes = 1,
-	.vmem_id = VIDC_RESOURCE_NONE,
-	.vmem_size = 0,
-	.vmem_addr = 0,
-	.dma_mask = 0xe0000000 - 1,
-	.cp_start = 0,
-	.cp_size = 0x25800000,
-	.cp_nonpixel_start = 0x1000000,
-	.cp_nonpixel_size = 0x24800000,
-	.fwname = "qcom/vpu-2.0/venus.mbn",
-	.dec_nodename = "video-decoder",
-	.enc_nodename = "video-encoder",
-};
-
-static const struct bw_tbl qcm2290_bw_table_dec[] = {
-	{ 352800, 597000, 0, 746000, 0 }, /* 1080p@30 + 720p@30 */
-	{ 244800, 413000, 0, 516000, 0 }, /* 1080p@30 */
-	{ 216000, 364000, 0, 454000, 0 }, /* 720p@60  */
-	{ 108000, 182000, 0, 227000, 0 }, /* 720p@30  */
-};
-
-static const struct bw_tbl qcm2290_bw_table_enc[] = {
-	{ 352800, 396000, 0, 0, 0 }, /* 1080p@30 + 720p@30 */
-	{ 244800, 275000, 0, 0, 0 }, /* 1080p@30 */
-	{ 216000, 242000, 0, 0, 0 }, /* 720p@60  */
-	{ 108000, 121000, 0, 0, 0 }, /* 720p@30  */
-};
-
-static const struct firmware_version min_fw = {
-	.major = 6, .minor = 0, .rev = 55,
-};
-
-static const struct venus_resources qcm2290_res = {
-	.bw_tbl_dec = qcm2290_bw_table_dec,
-	.bw_tbl_dec_size = ARRAY_SIZE(qcm2290_bw_table_dec),
-	.bw_tbl_enc = qcm2290_bw_table_enc,
-	.bw_tbl_enc_size = ARRAY_SIZE(qcm2290_bw_table_enc),
-	.clks = { "core", "iface", "bus", "throttle" },
-	.clks_num = 4,
-	.vcodec0_clks = { "vcodec0_core", "vcodec0_bus" },
-	.vcodec_clks_num = 2,
-	.vcodec_pmdomains = (const char *[]) { "venus", "vcodec0" },
-	.vcodec_pmdomains_num = 2,
-	.opp_pmdomain = (const char *[]) { "cx" },
-	.opp_pmdomain_num = 1,
-	.vcodec_num = 1,
-	.hfi_version = HFI_VERSION_4XX,
-	.vpu_version = VPU_VERSION_AR50_LITE,
-	.max_load = 352800,
-	.num_vpp_pipes = 1,
-	.vmem_id = VIDC_RESOURCE_NONE,
-	.vmem_size = 0,
-	.vmem_addr = 0,
-	.cp_start = 0,
-	.cp_size = 0x70800000,
-	.cp_nonpixel_start = 0x1000000,
-	.cp_nonpixel_size = 0x24800000,
-	.dma_mask = 0xe0000000 - 1,
-	.fwname = "qcom/venus-6.0/venus.mbn",
-	.dec_nodename = "video-decoder",
-	.enc_nodename = "video-encoder",
-	.min_fw = &min_fw,
-};
-#endif
-
 static const struct of_device_id venus_dt_match[] = {
 	{ .compatible = "qcom,msm8916-venus", .data = &msm8916_res, },
 	{ .compatible = "qcom,msm8939-venus", .data = &msm8939_res, },
 	{ .compatible = "qcom,msm8996-venus", .data = &msm8996_res, },
 	{ .compatible = "qcom,msm8998-venus", .data = &msm8998_res, },
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
-	{ .compatible = "qcom,qcm2290-venus", .data = &qcm2290_res, },
-#endif
 	{ .compatible = "qcom,sc7180-venus", .data = &sc7180_res, },
 	{ .compatible = "qcom,sdm660-venus", .data = &sdm660_res, },
 	{ .compatible = "qcom,sdm845-venus", .data = &sdm845_res, },
 	{ .compatible = "qcom,sdm845-venus-v2", .data = &sdm845_res_v2, },
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
-	{ .compatible = "qcom,sc7280-venus", .data = &sc7280_res, },
-	{ .compatible = "qcom,sm8250-venus", .data = &sm8250_res, },
-#endif
 	{ }
 };
 MODULE_DEVICE_TABLE(of, venus_dt_match);
diff --git a/drivers/media/platform/qcom/venus/core.h b/drivers/media/platform/qcom/venus/core.h
index 56a12d7ccff1..296ba4bda34f 100644
--- a/drivers/media/platform/qcom/venus/core.h
+++ b/drivers/media/platform/qcom/venus/core.h
@@ -54,16 +54,6 @@ struct bw_tbl {
 	u32 peak_10bit;
 };
 
-enum vpu_version {
-	VPU_VERSION_AR50,
-	VPU_VERSION_AR50_LITE,
-	VPU_VERSION_IRIS1,
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
-	VPU_VERSION_IRIS2,
-	VPU_VERSION_IRIS2_1,
-#endif
-};
-
 struct firmware_version {
 	u32 major;
 	u32 minor;
@@ -80,7 +70,6 @@ struct venus_resources {
 	unsigned int bw_tbl_dec_size;
 	const struct reg_val *reg_tbl;
 	unsigned int reg_tbl_size;
-	const struct hfi_ubwc_config *ubwc_conf;
 	const char * const clks[VIDC_CLKS_NUM_MAX];
 	unsigned int clks_num;
 	const char * const vcodec_clks[VIDC_VCODEC_CLKS_NUM_MAX];
@@ -97,8 +86,6 @@ struct venus_resources {
 	const char * const resets[VIDC_RESETS_NUM_MAX];
 	unsigned int resets_num;
 	enum hfi_version hfi_version;
-	enum vpu_version vpu_version;
-	u8 num_vpp_pipes;
 	u32 max_load;
 	unsigned int vmem_id;
 	u32 vmem_size;
@@ -110,7 +97,6 @@ struct venus_resources {
 	const char *fwname;
 	const char *enc_nodename;
 	const char *dec_nodename;
-	const struct firmware_version *min_fw;
 };
 
 enum venus_fmt {
@@ -146,8 +132,6 @@ struct venus_format {
  * @cpu_cs_base:	IO memory cpu_cs base address
  * @cpu_ic_base:	IO memory cpu_ic base address
  * @wrapper_base:	IO memory wrapper base address
- * @wrapper_tz_base:	IO memory wrapper TZ base address
- * @aon_base:	AON base address
  * @irq:		Venus irq
  * @clks:	an array of struct clk pointers
  * @vcodec_clks: an array of vcodec struct clk pointers
@@ -202,8 +186,6 @@ struct venus_core {
 	void __iomem *cpu_cs_base;
 	void __iomem *cpu_ic_base;
 	void __iomem *wrapper_base;
-	void __iomem *wrapper_tz_base;
-	void __iomem *aon_base;
 	int irq;
 	struct clk *clks[VIDC_CLKS_NUM_MAX];
 	struct clk *vcodec_clks[VIDC_VCODEC_CLKS_NUM_MAX];
@@ -275,7 +257,6 @@ struct venc_controls {
 	u32 bitrate;
 	u32 bitrate_peak;
 	u32 rc_enable;
-	u32 const_quality;
 	u32 frame_skip_mode;
 	u32 layer_bitrate;
 
@@ -415,7 +396,6 @@ enum venus_inst_modes {
  * @width:	current capture width
  * @height:	current capture height
  * @crop:	current crop rectangle
- * @fw_min_cnt:	 firmware minimum buffer count
  * @out_width:	current output width
  * @out_height:	current output height
  * @colorspace:	current color space
@@ -488,7 +468,6 @@ struct venus_inst {
 	u32 width;
 	u32 height;
 	struct v4l2_rect crop;
-	u32 fw_min_cnt;
 	u32 out_width;
 	u32 out_height;
 	u32 colorspace;
@@ -543,27 +522,7 @@ struct venus_inst {
 #define IS_V1(core)	((core)->res->hfi_version == HFI_VERSION_1XX)
 #define IS_V3(core)	((core)->res->hfi_version == HFI_VERSION_3XX)
 #define IS_V4(core)	((core)->res->hfi_version == HFI_VERSION_4XX)
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
-#define IS_V6(core)	((core)->res->hfi_version == HFI_VERSION_6XX)
-#else
-#define IS_V6(core)	(((void)(core), 0))
-#endif
 
-#define IS_AR50(core)		((core)->res->vpu_version == VPU_VERSION_AR50)
-#define IS_AR50_LITE(core)	((core)->res->vpu_version == VPU_VERSION_AR50_LITE)
-#define IS_IRIS1(core)		((core)->res->vpu_version == VPU_VERSION_IRIS1)
-#if (!IS_ENABLED(CONFIG_VIDEO_QCOM_IRIS))
-#define IS_IRIS2(core)		((core)->res->vpu_version == VPU_VERSION_IRIS2)
-#define IS_IRIS2_1(core)	((core)->res->vpu_version == VPU_VERSION_IRIS2_1)
-#else
-#define IS_IRIS2(core)		(((void)(core), 0))
-#define IS_IRIS2_1(core)	(((void)(core), 0))
-#endif
-
-static inline bool is_lite(struct venus_core *core)
-{
-	return IS_AR50_LITE(core);
-}
 
 #define ctrl_to_inst(ctrl)	\
 	container_of((ctrl)->handler, struct venus_inst, ctrl_handler)
@@ -600,13 +559,5 @@ is_fw_rev_or_newer(struct venus_core *core, u32 vmajor, u32 vminor, u32 vrev)
 		(core)->venus_ver.rev >= vrev);
 }
 
-static inline bool
-is_fw_rev_or_older(struct venus_core *core, u32 vmajor, u32 vminor, u32 vrev)
-{
-	return ((core)->venus_ver.major == vmajor &&
-		(core)->venus_ver.minor == vminor &&
-		(core)->venus_ver.rev <= vrev);
-}
-
 void venus_close_common(struct venus_inst *inst, struct file *filp);
 #endif
diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media/platform/qcom/venus/firmware.c
index bf830d7d06cf..1c22fe2cbb47 100644
--- a/drivers/media/platform/qcom/venus/firmware.c
+++ b/drivers/media/platform/qcom/venus/firmware.c
@@ -27,12 +27,7 @@
 static void venus_reset_cpu(struct venus_core *core)
 {
 	u32 fw_size = core->fw.mapped_mem_size;
-	void __iomem *wrapper_base;
-
-	if (IS_IRIS2(core) || IS_IRIS2_1(core))
-		wrapper_base = core->wrapper_tz_base;
-	else
-		wrapper_base = core->wrapper_base;
+	void __iomem *wrapper_base = core->wrapper_base;
 
 	writel(0, wrapper_base + WRAPPER_FW_START_ADDR);
 	writel(fw_size, wrapper_base + WRAPPER_FW_END_ADDR);
@@ -41,16 +36,11 @@ static void venus_reset_cpu(struct venus_core *core)
 	writel(fw_size, wrapper_base + WRAPPER_NONPIX_START_ADDR);
 	writel(fw_size, wrapper_base + WRAPPER_NONPIX_END_ADDR);
 
-	if (IS_IRIS2(core) || IS_IRIS2_1(core)) {
-		/* Bring XTSS out of reset */
-		writel(0, wrapper_base + WRAPPER_TZ_XTSS_SW_RESET);
-	} else {
-		writel(0x0, wrapper_base + WRAPPER_CPU_CGC_DIS);
-		writel(0x0, wrapper_base + WRAPPER_CPU_CLOCK_CONFIG);
+	writel(0x0, wrapper_base + WRAPPER_CPU_CGC_DIS);
+	writel(0x0, wrapper_base + WRAPPER_CPU_CLOCK_CONFIG);
 
-		/* Bring ARM9 out of reset */
-		writel(0, wrapper_base + WRAPPER_A9SS_SW_RESET);
-	}
+	/* Bring ARM9 out of reset */
+	writel(0, wrapper_base + WRAPPER_A9SS_SW_RESET);
 }
 
 int venus_set_hw_state(struct venus_core *core, bool resume)
@@ -67,12 +57,8 @@ int venus_set_hw_state(struct venus_core *core, bool resume)
 	if (resume) {
 		venus_reset_cpu(core);
 	} else {
-		if (IS_IRIS2(core) || IS_IRIS2_1(core))
-			writel(WRAPPER_XTSS_SW_RESET_BIT,
-			       core->wrapper_tz_base + WRAPPER_TZ_XTSS_SW_RESET);
-		else
-			writel(WRAPPER_A9SS_SW_RESET_BIT,
-			       core->wrapper_base + WRAPPER_A9SS_SW_RESET);
+		writel(WRAPPER_A9SS_SW_RESET_BIT,
+		       core->wrapper_base + WRAPPER_A9SS_SW_RESET);
 	}
 
 	return 0;
@@ -170,19 +156,11 @@ static int venus_shutdown_no_tz(struct venus_core *core)
 	u32 reg;
 	struct device *dev = core->fw.dev;
 	void __iomem *wrapper_base = core->wrapper_base;
-	void __iomem *wrapper_tz_base = core->wrapper_tz_base;
 
-	if (IS_IRIS2(core) || IS_IRIS2_1(core)) {
-		/* Assert the reset to XTSS */
-		reg = readl(wrapper_tz_base + WRAPPER_TZ_XTSS_SW_RESET);
-		reg |= WRAPPER_XTSS_SW_RESET_BIT;
-		writel(reg, wrapper_tz_base + WRAPPER_TZ_XTSS_SW_RESET);
-	} else {
-		/* Assert the reset to ARM9 */
-		reg = readl(wrapper_base + WRAPPER_A9SS_SW_RESET);
-		reg |= WRAPPER_A9SS_SW_RESET_BIT;
-		writel(reg, wrapper_base + WRAPPER_A9SS_SW_RESET);
-	}
+	/* Assert the reset to ARM9 */
+	reg = readl(wrapper_base + WRAPPER_A9SS_SW_RESET);
+	reg |= WRAPPER_A9SS_SW_RESET_BIT;
+	writel(reg, wrapper_base + WRAPPER_A9SS_SW_RESET);
 
 	iommu = core->fw.iommu_domain;
 
@@ -198,16 +176,6 @@ static int venus_shutdown_no_tz(struct venus_core *core)
 	return 0;
 }
 
-int venus_firmware_cfg(struct venus_core *core)
-{
-	void __iomem *cpu_cs_base = core->cpu_cs_base;
-
-	if (IS_AR50_LITE(core))
-		writel(CPU_CS_VCICMD_ARP_OFF, cpu_cs_base + CPU_CS_VCICMD);
-
-	return 0;
-}
-
 int venus_boot(struct venus_core *core)
 {
 	struct device *dev = core->dev;
@@ -281,26 +249,6 @@ int venus_shutdown(struct venus_core *core)
 	return ret;
 }
 
-int venus_firmware_check(struct venus_core *core)
-{
-	const struct firmware_version *req = core->res->min_fw;
-	const struct firmware_version *run = &core->venus_ver;
-
-	if (!req)
-		return 0;
-
-	if (!is_fw_rev_or_newer(core, req->major, req->minor, req->rev))
-		goto error;
-
-	return 0;
-error:
-	dev_err(core->dev, "Firmware v%d.%d.%d < v%d.%d.%d\n",
-		run->major, run->minor, run->rev,
-		req->major, req->minor, req->rev);
-
-	return -EINVAL;
-}
-
 int venus_firmware_init(struct venus_core *core)
 {
 	struct platform_device_info info;
diff --git a/drivers/media/platform/qcom/venus/firmware.h b/drivers/media/platform/qcom/venus/firmware.h
index 87e1d922b369..aaccd847fa30 100644
--- a/drivers/media/platform/qcom/venus/firmware.h
+++ b/drivers/media/platform/qcom/venus/firmware.h
@@ -9,8 +9,6 @@ struct device;
 
 int venus_firmware_init(struct venus_core *core);
 void venus_firmware_deinit(struct venus_core *core);
-int venus_firmware_check(struct venus_core *core);
-int venus_firmware_cfg(struct venus_core *core);
 int venus_boot(struct venus_core *core);
 int venus_shutdown(struct venus_core *core);
 int venus_set_hw_state(struct venus_core *core, bool suspend);
diff --git a/drivers/media/platform/qcom/venus/helpers.c b/drivers/media/platform/qcom/venus/helpers.c
index 59eee3dd9e06..d57d4a00f1fd 100644
--- a/drivers/media/platform/qcom/venus/helpers.c
+++ b/drivers/media/platform/qcom/venus/helpers.c
@@ -329,24 +329,13 @@ static const unsigned int intbuf_types_4xx[] = {
 	HFI_BUFFER_INTERNAL_PERSIST_1,
 };
 
-static const unsigned int intbuf_types_6xx[] = {
-	HFI_BUFFER_INTERNAL_SCRATCH(HFI_VERSION_6XX),
-	HFI_BUFFER_INTERNAL_SCRATCH_1(HFI_VERSION_6XX),
-	HFI_BUFFER_INTERNAL_SCRATCH_2(HFI_VERSION_6XX),
-	HFI_BUFFER_INTERNAL_PERSIST,
-	HFI_BUFFER_INTERNAL_PERSIST_1,
-};
-
 int venus_helper_intbufs_alloc(struct venus_inst *inst)
 {
 	const unsigned int *intbuf;
 	size_t arr_sz, i;
 	int ret;
 
-	if (IS_V6(inst->core)) {
-		arr_sz = ARRAY_SIZE(intbuf_types_6xx);
-		intbuf = intbuf_types_6xx;
-	} else if (IS_V4(inst->core)) {
+	if (IS_V4(inst->core)) {
 		arr_sz = ARRAY_SIZE(intbuf_types_4xx);
 		intbuf = intbuf_types_4xx;
 	} else {
@@ -544,7 +533,7 @@ static bool is_dynamic_bufmode(struct venus_inst *inst)
 	 * v4 doesn't send BUFFER_ALLOC_MODE_SUPPORTED property and supports
 	 * dynamic buffer mode by default for HFI_BUFFER_OUTPUT/OUTPUT2.
 	 */
-	if (IS_V4(core) || IS_V6(core))
+	if (IS_V4(core))
 		return true;
 
 	caps = venus_caps_by_codec(core, inst->hfi_codec, inst->session_type);
@@ -616,75 +605,16 @@ static u32 to_hfi_raw_fmt(u32 v4l2_fmt)
 	return 0;
 }
 
-static int platform_get_bufreq(struct venus_inst *inst, u32 buftype,
-			       struct hfi_buffer_requirements *req)
-{
-	enum hfi_version version = inst->core->res->hfi_version;
-	const struct hfi_platform *hfi_plat;
-	struct hfi_plat_buffers_params params;
-	bool is_dec = inst->session_type == VIDC_SESSION_TYPE_DEC;
-	struct venc_controls *enc_ctr = &inst->controls.enc;
-
-	hfi_plat = hfi_platform_get(version);
-
-	if (!hfi_plat || !hfi_plat->bufreq)
-		return -EINVAL;
-
-	params.version = version;
-	params.num_vpp_pipes = inst->core->res->num_vpp_pipes;
-
-	if (is_dec) {
-		params.width = inst->width;
-		params.height = inst->height;
-		params.out_width = inst->out_width;
-		params.out_height = inst->out_height;
-		params.codec = inst->fmt_out->pixfmt;
-		params.hfi_color_fmt = to_hfi_raw_fmt(inst->fmt_cap->pixfmt);
-		params.dec.max_mbs_per_frame = mbs_per_frame_max(inst);
-		params.dec.buffer_size_limit = 0;
-		params.dec.is_secondary_output =
-			inst->opb_buftype == HFI_BUFFER_OUTPUT2;
-		if (params.dec.is_secondary_output)
-			params.hfi_dpb_color_fmt = inst->dpb_fmt;
-		params.dec.is_interlaced =
-			inst->pic_struct != HFI_INTERLACE_FRAME_PROGRESSIVE;
-	} else {
-		params.width = inst->out_width;
-		params.height = inst->out_height;
-		params.codec = inst->fmt_cap->pixfmt;
-		params.hfi_color_fmt = to_hfi_raw_fmt(inst->fmt_out->pixfmt);
-		params.enc.work_mode = VIDC_WORK_MODE_2;
-		params.enc.rc_type = HFI_RATE_CONTROL_OFF;
-		if (enc_ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
-			params.enc.rc_type = HFI_RATE_CONTROL_CQ;
-		params.enc.num_b_frames = enc_ctr->num_b_frames;
-		params.enc.is_tenbit = inst->bit_depth == VIDC_BITDEPTH_10;
-	}
-
-	return hfi_plat->bufreq(&params, inst->session_type, buftype, req);
-}
-
 int venus_helper_get_bufreq(struct venus_inst *inst, u32 type,
 			    struct hfi_buffer_requirements *req)
 {
 	u32 ptype = HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS;
-	enum hfi_version ver = inst->core->res->hfi_version;
 	union hfi_get_property hprop;
 	unsigned int i;
 	int ret;
 
 	memset(req, 0, sizeof(*req));
 
-	if (type == HFI_BUFFER_OUTPUT || type == HFI_BUFFER_OUTPUT2)
-		hfi_bufreq_set_count_min(req, ver, inst->fw_min_cnt);
-
-	ret = platform_get_bufreq(inst, type, req);
-	if (!ret) {
-		if (type == HFI_BUFFER_OUTPUT || type == HFI_BUFFER_OUTPUT2)
-			inst->fw_min_cnt = hfi_bufreq_get_count_min(req, ver);
-		return 0;
-	}
-
 	ret = hfi_session_get_property(inst, ptype, &hprop);
 	if (ret)
 		return ret;
@@ -1177,7 +1107,7 @@ int venus_helper_set_work_mode(struct venus_inst *inst)
 	struct hfi_video_work_mode wm;
 	u32 mode;
 
-	if (!IS_V4(inst->core) && !IS_V6(inst->core))
+	if (!IS_V4(inst->core))
 		return 0;
 
 	mode = venus_helper_get_work_mode(inst);
@@ -1186,34 +1116,6 @@ int venus_helper_set_work_mode(struct venus_inst *inst)
 }
 EXPORT_SYMBOL_GPL(venus_helper_set_work_mode);
 
-int venus_helper_set_format_constraints(struct venus_inst *inst)
-{
-	const u32 ptype = HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO;
-	struct hfi_uncompressed_plane_actual_constraints_info pconstraint;
-
-	if (!IS_V6(inst->core))
-		return 0;
-
-	if (inst->opb_fmt == HFI_COLOR_FORMAT_NV12_UBWC ||
-	    inst->opb_fmt == HFI_COLOR_FORMAT_YUV420_TP10_UBWC)
-		return 0;
-
-	pconstraint.buffer_type = HFI_BUFFER_OUTPUT2;
-	pconstraint.num_planes = 2;
-	pconstraint.plane_format[0].stride_multiples = 128;
-	pconstraint.plane_format[0].max_stride = 8192;
-	pconstraint.plane_format[0].min_plane_buffer_height_multiple = 32;
-	pconstraint.plane_format[0].buffer_alignment = 256;
-
-	pconstraint.plane_format[1].stride_multiples = 128;
-	pconstraint.plane_format[1].max_stride = 8192;
-	pconstraint.plane_format[1].min_plane_buffer_height_multiple = 16;
-	pconstraint.plane_format[1].buffer_alignment = 256;
-
-	return hfi_session_set_property(inst, ptype, &pconstraint);
-}
-EXPORT_SYMBOL_GPL(venus_helper_set_format_constraints);
-
 int venus_helper_set_num_bufs(struct venus_inst *inst, unsigned int input_bufs,
 			      unsigned int output_bufs,
 			      unsigned int output2_bufs)
diff --git a/drivers/media/platform/qcom/venus/helpers.h b/drivers/media/platform/qcom/venus/helpers.h
index 358e4f39c9c0..0e8ea5d6aa7c 100644
--- a/drivers/media/platform/qcom/venus/helpers.h
+++ b/drivers/media/platform/qcom/venus/helpers.h
@@ -37,7 +37,6 @@ int venus_helper_set_output_resolution(struct venus_inst *inst,
 				       unsigned int width, unsigned int height,
 				       u32 buftype);
 int venus_helper_set_work_mode(struct venus_inst *inst);
-int venus_helper_set_format_constraints(struct venus_inst *inst);
 int venus_helper_set_num_bufs(struct venus_inst *inst, unsigned int input_bufs,
 			      unsigned int output_bufs,
 			      unsigned int output2_bufs);
diff --git a/drivers/media/platform/qcom/venus/hfi.h b/drivers/media/platform/qcom/venus/hfi.h
index 0338841d5992..0daa8d145f77 100644
--- a/drivers/media/platform/qcom/venus/hfi.h
+++ b/drivers/media/platform/qcom/venus/hfi.h
@@ -70,7 +70,6 @@ struct hfi_event_data {
 	u32 pic_struct;
 	u32 colour_space;
 	u32 entropy_mode;
-	u32 buf_count;
 	struct {
 		u32 left, top;
 		u32 width, height;
diff --git a/drivers/media/platform/qcom/venus/hfi_cmds.c b/drivers/media/platform/qcom/venus/hfi_cmds.c
index 3ae063094e3e..0e4a32c86fdd 100644
--- a/drivers/media/platform/qcom/venus/hfi_cmds.c
+++ b/drivers/media/platform/qcom/venus/hfi_cmds.c
@@ -58,15 +58,6 @@ void pkt_sys_coverage_config(struct hfi_sys_set_property_pkt *pkt, u32 mode)
 	pkt->data[1] = mode;
 }
 
-void pkt_sys_ubwc_config(struct hfi_sys_set_property_pkt *pkt, const struct hfi_ubwc_config *hfi)
-{
-	pkt->hdr.size = struct_size(pkt, data, 1) + sizeof(*hfi);
-	pkt->hdr.pkt_type = HFI_CMD_SYS_SET_PROPERTY;
-	pkt->num_properties = 1;
-	pkt->data[0] = HFI_PROPERTY_SYS_UBWC_CONFIG;
-	memcpy(&pkt->data[1], hfi, sizeof(*hfi));
-}
-
 int pkt_sys_set_resource(struct hfi_sys_set_resource_pkt *pkt, u32 id, u32 size,
 			 u32 addr, void *cookie)
 {
@@ -651,7 +642,6 @@ static int pkt_session_set_property_1x(struct hfi_session_set_property_pkt *pkt,
 		case HFI_RATE_CONTROL_CBR_VFR:
 		case HFI_RATE_CONTROL_VBR_CFR:
 		case HFI_RATE_CONTROL_VBR_VFR:
-		case HFI_RATE_CONTROL_CQ:
 			break;
 		default:
 			ret = -EINVAL;
@@ -1296,58 +1286,6 @@ pkt_session_set_property_4xx(struct hfi_session_set_property_pkt *pkt,
 	return 0;
 }
 
-static int
-pkt_session_set_property_6xx(struct hfi_session_set_property_pkt *pkt,
-			     void *cookie, u32 ptype, void *pdata)
-{
-	void *prop_data;
-
-	if (!pkt || !cookie || !pdata)
-		return -EINVAL;
-
-	prop_data = &pkt->data[1];
-
-	pkt->shdr.hdr.size = sizeof(*pkt);
-	pkt->shdr.hdr.pkt_type = HFI_CMD_SESSION_SET_PROPERTY;
-	pkt->shdr.session_id = hash32_ptr(cookie);
-	pkt->num_properties = 1;
-	pkt->data[0] = ptype;
-
-	switch (ptype) {
-	case HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO: {
-		struct hfi_uncompressed_plane_actual_constraints_info *in = pdata;
-		struct hfi_uncompressed_plane_actual_constraints_info *info = prop_data;
-
-		info->buffer_type = in->buffer_type;
-		info->num_planes = in->num_planes;
-		info->plane_format[0] = in->plane_format[0];
-		if (in->num_planes > 1)
-			info->plane_format[1] = in->plane_format[1];
-
-		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*info);
-		break;
-	}
-	case HFI_PROPERTY_CONFIG_HEIC_FRAME_QUALITY: {
-		struct hfi_heic_frame_quality *in = pdata, *cq = prop_data;
-
-		cq->frame_quality = in->frame_quality;
-		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*cq);
-		break;
-	}
-	case HFI_PROPERTY_PARAM_WORK_ROUTE: {
-		struct hfi_video_work_route *in = pdata, *wr = prop_data;
-
-		wr->video_work_route = in->video_work_route;
-		pkt->shdr.hdr.size += sizeof(u32) + sizeof(*wr);
-		break;
-	}
-	default:
-		return pkt_session_set_property_4xx(pkt, cookie, ptype, pdata);
-	}
-
-	return 0;
-}
-
 int pkt_session_get_property(struct hfi_session_get_property_pkt *pkt,
 			     void *cookie, u32 ptype)
 {
@@ -1366,10 +1304,7 @@ int pkt_session_set_property(struct hfi_session_set_property_pkt *pkt,
 	if (hfi_ver == HFI_VERSION_3XX)
 		return pkt_session_set_property_3xx(pkt, cookie, ptype, pdata);
 
-	if (hfi_ver == HFI_VERSION_4XX)
-		return pkt_session_set_property_4xx(pkt, cookie, ptype, pdata);
-
-	return pkt_session_set_property_6xx(pkt, cookie, ptype, pdata);
+	return pkt_session_set_property_4xx(pkt, cookie, ptype, pdata);
 }
 
 void pkt_set_version(enum hfi_version version)
diff --git a/drivers/media/platform/qcom/venus/hfi_cmds.h b/drivers/media/platform/qcom/venus/hfi_cmds.h
index a83125bc17aa..346614d7255d 100644
--- a/drivers/media/platform/qcom/venus/hfi_cmds.h
+++ b/drivers/media/platform/qcom/venus/hfi_cmds.h
@@ -256,7 +256,6 @@ void pkt_sys_init(struct hfi_sys_init_pkt *pkt, u32 arch_type);
 void pkt_sys_pc_prep(struct hfi_sys_pc_prep_pkt *pkt);
 void pkt_sys_idle_indicator(struct hfi_sys_set_property_pkt *pkt, u32 enable);
 void pkt_sys_power_control(struct hfi_sys_set_property_pkt *pkt, u32 enable);
-void pkt_sys_ubwc_config(struct hfi_sys_set_property_pkt *pkt, const struct hfi_ubwc_config *hfi);
 int pkt_sys_set_resource(struct hfi_sys_set_resource_pkt *pkt, u32 id, u32 size,
 			 u32 addr, void *cookie);
 int pkt_sys_unset_resource(struct hfi_sys_release_resource_pkt *pkt, u32 id,
diff --git a/drivers/media/platform/qcom/venus/hfi_helper.h b/drivers/media/platform/qcom/venus/hfi_helper.h
index e96d458c52fa..7b5c2d5af78d 100644
--- a/drivers/media/platform/qcom/venus/hfi_helper.h
+++ b/drivers/media/platform/qcom/venus/hfi_helper.h
@@ -127,7 +127,6 @@
  * HFI_DOMAIN_BASE_COMMON + HFI_ARCH_OX_OFFSET + 0x1000
  */
 #define HFI_PROPERTY_PARAM_BUFFER_COUNT_ACTUAL				0x201001
-#define HFI_PROPERTY_PARAM_UNCOMPRESSED_PLANE_ACTUAL_CONSTRAINTS_INFO	0x201002
 #define HFI_PROPERTY_PARAM_INTERLACE_FORMAT_SUPPORTED			0x201003
 #define HFI_PROPERTY_PARAM_CHROMA_SITE					0x201004
 #define HFI_PROPERTY_PARAM_EXTRA_DATA_HEADER_CONFIG			0x201005
@@ -232,7 +231,6 @@
 #define HFI_RATE_CONTROL_VBR_CFR		0x1000003
 #define HFI_RATE_CONTROL_CBR_VFR		0x1000004
 #define HFI_RATE_CONTROL_CBR_CFR		0x1000005
-#define HFI_RATE_CONTROL_CQ			0x1000008
 
 #define HFI_VIDEO_CODEC_H264			0x00000002
 #define HFI_VIDEO_CODEC_H263			0x00000004
@@ -396,14 +394,11 @@
 #define HFI_BUFFER_INTERNAL_PERSIST		0x4
 #define HFI_BUFFER_INTERNAL_PERSIST_1		0x5
 #define HFI_BUFFER_INTERNAL_SCRATCH(ver)	\
-	(((ver) == HFI_VERSION_4XX ||		\
-	(ver) == HFI_VERSION_6XX) ? 0x6 : 0x1000001)
+	(((ver) == HFI_VERSION_4XX) ? 0x6 : 0x1000001)
 #define HFI_BUFFER_INTERNAL_SCRATCH_1(ver)	\
-	(((ver) == HFI_VERSION_4XX ||		\
-	(ver) == HFI_VERSION_6XX) ? 0x7 : 0x1000005)
+	(((ver) == HFI_VERSION_4XX) ? 0x7 : 0x1000005)
 #define HFI_BUFFER_INTERNAL_SCRATCH_2(ver)	\
-	(((ver) == HFI_VERSION_4XX ||		\
-	(ver) == HFI_VERSION_6XX) ? 0x8 : 0x1000006)
+	(((ver) == HFI_VERSION_4XX) ? 0x8 : 0x1000006)
 #define HFI_BUFFER_EXTRADATA_INPUT(ver)		\
 	(((ver) == HFI_VERSION_4XX) ? 0xc : 0x1000002)
 #define HFI_BUFFER_EXTRADATA_OUTPUT(ver)	\
@@ -450,7 +445,6 @@
 #define HFI_PROPERTY_PARAM_MVC_BUFFER_LAYOUT			0x100f
 #define HFI_PROPERTY_PARAM_MAX_SESSIONS_SUPPORTED		0x1010
 #define HFI_PROPERTY_PARAM_WORK_MODE				0x1015
-#define HFI_PROPERTY_PARAM_WORK_ROUTE				0x1017
 
 /*
  * HFI_PROPERTY_CONFIG_COMMON_START
@@ -491,7 +485,7 @@
 #define HFI_PROPERTY_PARAM_VENC_SESSION_QP_RANGE		0x2005008
 /*
  * Note: HFI_PROPERTY_PARAM_VENC_SESSION_QP_RANGE_V2 is
- * specific to HFI_VERSION_6XX and HFI_VERSION_4XX only
+ * specific to HFI_VERSION_4XX only
  */
 #define HFI_PROPERTY_PARAM_VENC_SESSION_QP_RANGE_V2		0x2005009
 #define HFI_PROPERTY_PARAM_VENC_MPEG4_TIME_RESOLUTION		0x2005009
@@ -542,7 +536,6 @@
 #define HFI_PROPERTY_CONFIG_VENC_HIER_P_ENH_LAYER		0x200600b
 #define HFI_PROPERTY_CONFIG_VENC_LTRPERIOD			0x200600c
 #define HFI_PROPERTY_CONFIG_VENC_PERF_MODE			0x200600e
-#define HFI_PROPERTY_CONFIG_HEIC_FRAME_QUALITY			0x2006014
 
 /*
  * HFI_PROPERTY_PARAM_VPE_COMMON_START
@@ -560,7 +553,6 @@ enum hfi_version {
 	HFI_VERSION_1XX,
 	HFI_VERSION_3XX,
 	HFI_VERSION_4XX,
-	HFI_VERSION_6XX,
 };
 
 struct hfi_buffer_info {
@@ -634,25 +626,6 @@ struct hfi_debug_config {
 	u32 mode;
 };
 
-struct hfi_ubwc_config {
-	u32 size;
-	u32 packet_type;
-	struct {
-		u32 max_channel_override : 1;
-		u32 mal_length_override : 1;
-		u32 hb_override : 1;
-		u32 bank_swzl_level_override : 1;
-		u32 bank_spreading_override : 1;
-		u32 reserved : 27;
-		} override_bit_info;
-	u32 max_channels;
-	u32 mal_length;
-	u32 highest_bank_bit;
-	u32 bank_swzl_level;
-	u32 bank_spreading;
-	u32 reserved[2];
-};
-
 struct hfi_enable {
 	u32 enable;
 };
@@ -809,11 +782,6 @@ struct hfi_quality_vs_speed {
 	u32 quality_vs_speed;
 };
 
-struct hfi_heic_frame_quality {
-	u32 frame_quality;
-	u32 reserved[3];
-};
-
 struct hfi_quantization {
 	u32 qp_i;
 	u32 qp_p;
@@ -915,10 +883,6 @@ struct hfi_video_work_mode {
 	u32 video_work_mode;
 };
 
-struct hfi_video_work_route {
-	u32 video_work_route;
-};
-
 struct hfi_h264_vui_timing_info {
 	u32 enable;
 	u32 fixed_framerate;
@@ -1025,12 +989,6 @@ struct hfi_uncompressed_plane_actual_info {
 	struct hfi_uncompressed_plane_actual plane_format[2];
 };
 
-struct hfi_uncompressed_plane_actual_constraints_info {
-	u32 buffer_type;
-	u32 num_planes;
-	struct hfi_uncompressed_plane_constraints plane_format[2];
-};
-
 struct hfi_codec_supported {
 	u32 dec_codecs;
 	u32 enc_codecs;
diff --git a/drivers/media/platform/qcom/venus/hfi_msgs.c b/drivers/media/platform/qcom/venus/hfi_msgs.c
index 55bfd0821c9e..ed9e87c1948a 100644
--- a/drivers/media/platform/qcom/venus/hfi_msgs.c
+++ b/drivers/media/platform/qcom/venus/hfi_msgs.c
@@ -22,7 +22,6 @@
 static void event_seq_changed(struct venus_core *core, struct venus_inst *inst,
 			      struct hfi_msg_event_notify_pkt *pkt)
 {
-	enum hfi_version ver = core->res->hfi_version;
 	struct hfi_event_data event = {0};
 	int num_properties_changed;
 	struct hfi_framesize *frame_sz;
@@ -30,9 +29,7 @@ static void event_seq_changed(struct venus_core *core, struct venus_inst *inst,
 	struct hfi_bit_depth *pixel_depth;
 	struct hfi_pic_struct *pic_struct;
 	struct hfi_colour_space *colour_info;
-	struct hfi_buffer_requirements *bufreq;
 	struct hfi_extradata_input_crop *crop;
-	struct hfi_dpb_counts *dpb_count;
 	u32 ptype, rem_bytes;
 	u32 size_read = 0;
 	u8 *data_ptr;
@@ -123,8 +120,6 @@ static void event_seq_changed(struct venus_core *core, struct venus_inst *inst,
 			if (rem_bytes < sizeof(struct hfi_buffer_requirements))
 				goto error;
 
-			bufreq = (struct hfi_buffer_requirements *)data_ptr;
-			event.buf_count = hfi_bufreq_get_count_min(bufreq, ver);
 			size_read = sizeof(struct hfi_buffer_requirements);
 			break;
 		case HFI_INDEX_EXTRADATA_INPUT_CROP:
@@ -142,8 +137,6 @@ static void event_seq_changed(struct venus_core *core, struct venus_inst *inst,
 			if (rem_bytes < sizeof(struct hfi_dpb_counts))
 				goto error;
 
-			dpb_count = (struct hfi_dpb_counts *)data_ptr;
-			event.buf_count = dpb_count->fw_min_cnt;
 			size_read = sizeof(struct hfi_dpb_counts);
 			break;
 		default:
@@ -283,12 +276,7 @@ static void hfi_sys_init_done(struct venus_core *core, struct venus_inst *inst,
 
 done:
 	core->error = error;
-	/*
-	 * Since core_init could ask for the firmware version to be validated,
-	 * completion might have to wait until the version is retrieved.
-	 */
-	if (!core->res->min_fw)
-		complete(&core->done);
+	complete(&core->done);
 }
 
 static void
@@ -339,10 +327,6 @@ sys_get_prop_image_version(struct venus_core *core,
 	if (!IS_ERR(smem_tbl_ptr) && smem_blk_sz >= SMEM_IMG_OFFSET_VENUS + VER_STR_SZ)
 		memcpy(smem_tbl_ptr + SMEM_IMG_OFFSET_VENUS,
 		       img_ver, VER_STR_SZ);
-
-	/* core_init could have had to wait for a version check */
-	if (core->res->min_fw)
-		complete(&core->done);
 }
 
 static void hfi_sys_property_info(struct venus_core *core,
diff --git a/drivers/media/platform/qcom/venus/hfi_plat_bufs.h b/drivers/media/platform/qcom/venus/hfi_plat_bufs.h
deleted file mode 100644
index 25e607452096..000000000000
--- a/drivers/media/platform/qcom/venus/hfi_plat_bufs.h
+++ /dev/null
@@ -1,41 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0-only */
-/*
- * Copyright (c) 2020, The Linux Foundation. All rights reserved.
- */
-
-#ifndef __HFI_PLATFORM_BUFFERS_H__
-#define __HFI_PLATFORM_BUFFERS_H__
-
-#include <linux/types.h>
-#include "hfi_helper.h"
-
-struct hfi_plat_buffers_params {
-	u32 width;
-	u32 height;
-	u32 out_width;
-	u32 out_height;
-	u32 codec;
-	u32 hfi_color_fmt;
-	u32 hfi_dpb_color_fmt;
-	enum hfi_version version;
-	u32 num_vpp_pipes;
-	union {
-		struct {
-			u32 max_mbs_per_frame;
-			u32 buffer_size_limit;
-			bool is_secondary_output;
-			bool is_interlaced;
-		} dec;
-		struct {
-			u32 work_mode;
-			u32 rc_type;
-			u32 num_b_frames;
-			bool is_tenbit;
-		} enc;
-	};
-};
-
-int hfi_plat_bufreq_v6(struct hfi_plat_buffers_params *params, u32 session_type,
-		       u32 buftype, struct hfi_buffer_requirements *bufreq);
-
-#endif
diff --git a/drivers/media/platform/qcom/venus/hfi_plat_bufs_v6.c b/drivers/media/platform/qcom/venus/hfi_plat_bufs_v6.c
deleted file mode 100644
index 6289166786ec..000000000000
--- a/drivers/media/platform/qcom/venus/hfi_plat_bufs_v6.c
+++ /dev/null
@@ -1,1334 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (c) 2020, The Linux Foundation. All rights reserved.
- */
-#include <linux/kernel.h>
-#include <linux/sizes.h>
-#include <linux/videodev2.h>
-
-#include "hfi.h"
-#include "hfi_plat_bufs.h"
-#include "helpers.h"
-
-#define MIN_INPUT_BUFFERS				4
-#define MIN_ENC_OUTPUT_BUFFERS				4
-
-#define NV12_UBWC_Y_TILE_WIDTH				32
-#define NV12_UBWC_Y_TILE_HEIGHT				8
-#define NV12_UBWC_UV_TILE_WIDTH				16
-#define NV12_UBWC_UV_TILE_HEIGHT			8
-#define TP10_UBWC_Y_TILE_WIDTH				48
-#define TP10_UBWC_Y_TILE_HEIGHT				4
-#define METADATA_STRIDE_MULTIPLE			64
-#define METADATA_HEIGHT_MULTIPLE			16
-#define HFI_DMA_ALIGNMENT				256
-
-#define MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE		64
-#define MAX_FE_NBR_CTRL_LCU32_LINE_BUFFER_SIZE		64
-#define MAX_FE_NBR_CTRL_LCU16_LINE_BUFFER_SIZE		64
-#define MAX_FE_NBR_DATA_LUMA_LINE_BUFFER_SIZE		640
-#define MAX_FE_NBR_DATA_CB_LINE_BUFFER_SIZE		320
-#define MAX_FE_NBR_DATA_CR_LINE_BUFFER_SIZE		320
-
-#define MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE		(128 / 8)
-#define MAX_SE_NBR_CTRL_LCU32_LINE_BUFFER_SIZE		(128 / 8)
-#define MAX_SE_NBR_CTRL_LCU16_LINE_BUFFER_SIZE		(128 / 8)
-
-#define MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE		(64 * 2 * 3)
-#define MAX_PE_NBR_DATA_LCU32_LINE_BUFFER_SIZE		(32 * 2 * 3)
-#define MAX_PE_NBR_DATA_LCU16_LINE_BUFFER_SIZE		(16 * 2 * 3)
-
-#define MAX_TILE_COLUMNS				32 /* 8K/256 */
-
-#define VPP_CMD_MAX_SIZE				BIT(20)
-#define NUM_HW_PIC_BUF					32
-#define BIN_BUFFER_THRESHOLD				(1280 * 736)
-#define H264D_MAX_SLICE					1800
-/* sizeof(h264d_buftab_t) aligned to 256 */
-#define SIZE_H264D_BUFTAB_T				256
-/* sizeof(h264d_hw_pic_t) aligned to 32 */
-#define SIZE_H264D_HW_PIC_T				BIT(11)
-#define SIZE_H264D_BSE_CMD_PER_BUF			(32 * 4)
-#define SIZE_H264D_VPP_CMD_PER_BUF			512
-
-/* Line Buffer definitions, One for Luma and 1/2 for each Chroma */
-#define SIZE_H264D_LB_FE_TOP_DATA(width, height)	\
-	(MAX_FE_NBR_DATA_LUMA_LINE_BUFFER_SIZE * ALIGN((width), 16) * 3)
-
-#define SIZE_H264D_LB_FE_TOP_CTRL(width, height)	\
-	(MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE * (((width) + 15) >> 4))
-
-#define SIZE_H264D_LB_FE_LEFT_CTRL(width, height)	\
-	(MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE * (((height) + 15) >> 4))
-
-#define SIZE_H264D_LB_SE_TOP_CTRL(width, height)	\
-	(MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE * (((width) + 15) >> 4))
-
-#define SIZE_H264D_LB_SE_LEFT_CTRL(width, height)	\
-	(MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE * (((height) + 15) >> 4))
-
-#define SIZE_H264D_LB_PE_TOP_DATA(width, height)	\
-	(MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE * (((width) + 15) >> 4))
-
-#define SIZE_H264D_LB_VSP_TOP(width, height)	(((((width) + 15) >> 4) << 7))
-
-#define SIZE_H264D_LB_RECON_DMA_METADATA_WR(width, height)	\
-	(ALIGN((height), 16) * 32)
-
-#define SIZE_H264D_QP(width, height)	\
-	((((width) + 63) >> 6) * (((height) + 63) >> 6) * 128)
-
-#define SIZE_HW_PIC(size_per_buf)	(NUM_HW_PIC_BUF * (size_per_buf))
-
-#define H264_CABAC_HDR_RATIO_HD_TOT	1
-#define H264_CABAC_RES_RATIO_HD_TOT	3
-
-/*
- * Some content need more bin buffer, but limit buffer
- * size for high resolution
- */
-#define NUM_SLIST_BUF_H264		(256 + 32)
-#define SIZE_SLIST_BUF_H264		512
-#define LCU_MAX_SIZE_PELS		64
-#define LCU_MIN_SIZE_PELS		16
-#define SIZE_SEI_USERDATA		4096
-
-#define H265D_MAX_SLICE			3600
-#define SIZE_H265D_HW_PIC_T		SIZE_H264D_HW_PIC_T
-#define SIZE_H265D_BSE_CMD_PER_BUF	(16 * sizeof(u32))
-#define SIZE_H265D_VPP_CMD_PER_BUF	256
-
-#define SIZE_H265D_LB_FE_TOP_DATA(width, height)	\
-	(MAX_FE_NBR_DATA_LUMA_LINE_BUFFER_SIZE * (ALIGN(width, 64) + 8) * 2)
-
-#define SIZE_H265D_LB_FE_TOP_CTRL(width, height)	\
-	(MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE *	\
-	(ALIGN(width, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS))
-
-#define SIZE_H265D_LB_FE_LEFT_CTRL(width, height)	\
-	(MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE *	\
-	(ALIGN(height, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS))
-
-#define SIZE_H265D_LB_SE_TOP_CTRL(width, height)	\
-	((LCU_MAX_SIZE_PELS / 8 * (128 / 8)) * (((width) + 15) >> 4))
-
-static inline u32 size_h265d_lb_se_left_ctrl(u32 width, u32 height)
-{
-	u32 x, y, z;
-
-	x = ((height + 16 - 1) / 8) * MAX_SE_NBR_CTRL_LCU16_LINE_BUFFER_SIZE;
-	y = ((height + 32 - 1) / 8) * MAX_SE_NBR_CTRL_LCU32_LINE_BUFFER_SIZE;
-	z = ((height + 64 - 1) / 8) * MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE;
-
-	return max3(x, y, z);
-}
-
-#define SIZE_H265D_LB_PE_TOP_DATA(width, height)	\
-	(MAX_PE_NBR_DATA_LCU64_LINE_BUFFER_SIZE *	\
-	(ALIGN(width, LCU_MIN_SIZE_PELS) / LCU_MIN_SIZE_PELS))
-
-#define SIZE_H265D_LB_VSP_TOP(width, height)	((((width) + 63) >> 6) * 128)
-
-#define SIZE_H265D_LB_VSP_LEFT(width, height)	((((height) + 63) >> 6) * 128)
-
-#define SIZE_H265D_LB_RECON_DMA_METADATA_WR(width, height)	\
-	SIZE_H264D_LB_RECON_DMA_METADATA_WR(width, height)
-
-#define SIZE_H265D_QP(width, height)	SIZE_H264D_QP(width, height)
-
-#define H265_CABAC_HDR_RATIO_HD_TOT	2
-#define H265_CABAC_RES_RATIO_HD_TOT	2
-
-/*
- * Some content need more bin buffer, but limit buffer size
- * for high resolution
- */
-#define SIZE_SLIST_BUF_H265	BIT(10)
-#define NUM_SLIST_BUF_H265	(80 + 20)
-#define H265_NUM_TILE_COL	32
-#define H265_NUM_TILE_ROW	128
-#define H265_NUM_TILE		(H265_NUM_TILE_ROW * H265_NUM_TILE_COL + 1)
-
-static inline u32 size_vpxd_lb_fe_left_ctrl(u32 width, u32 height)
-{
-	u32 x, y, z;
-
-	x = ((height + 15) >> 4) * MAX_FE_NBR_CTRL_LCU16_LINE_BUFFER_SIZE;
-	y = ((height + 31) >> 5) * MAX_FE_NBR_CTRL_LCU32_LINE_BUFFER_SIZE;
-	z = ((height + 63) >> 6) * MAX_FE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE;
-
-	return max3(x, y, z);
-}
-
-#define SIZE_VPXD_LB_FE_TOP_CTRL(width, height)		\
-	(((ALIGN(width, 64) + 8) * 10 * 2)) /* small line */
-#define SIZE_VPXD_LB_SE_TOP_CTRL(width, height) \
-	((((width) + 15) >> 4) * MAX_FE_NBR_CTRL_LCU16_LINE_BUFFER_SIZE)
-
-static inline u32 size_vpxd_lb_se_left_ctrl(u32 width, u32 height)
-{
-	u32 x, y, z;
-
-	x = ((height + 15) >> 4) * MAX_SE_NBR_CTRL_LCU16_LINE_BUFFER_SIZE;
-	y = ((height + 31) >> 5) * MAX_SE_NBR_CTRL_LCU32_LINE_BUFFER_SIZE;
-	z = ((height + 63) >> 6) * MAX_SE_NBR_CTRL_LCU64_LINE_BUFFER_SIZE;
-
-	return max3(x, y, z);
-}
-
-#define SIZE_VPXD_LB_RECON_DMA_METADATA_WR(width, height)	\
-	ALIGN((ALIGN(height, 16) / (4 / 2)) * 64, 32)
-#define SIZE_VP8D_LB_FE_TOP_DATA(width, height)			\
-	((ALIGN(width, 16) + 8) * 10 * 2)
-#define SIZE_VP9D_LB_FE_TOP_DATA(width, height)			\
-	((ALIGN(ALIGN(width, 16), 64) + 8) * 10 * 2)
-#define SIZE_VP8D_LB_PE_TOP_DATA(width, height)			\
-	((ALIGN(width, 16) >> 4) * 64)
-#define SIZE_VP9D_LB_PE_TOP_DATA(width, height)			\
-	((ALIGN(ALIGN(width, 16), 64) >> 6) * 176)
-#define SIZE_VP8D_LB_VSP_TOP(width, height)			\
-	(((ALIGN(width, 16) >> 4) * 64 / 2) + 256)
-#define SIZE_VP9D_LB_VSP_TOP(width, height)			\
-	(((ALIGN(ALIGN(width, 16), 64) >> 6) * 64 * 8) + 256)
-
-#define HFI_IRIS2_VP9D_COMV_SIZE				\
-	((((8192 + 63) >> 6) * ((4320 + 63) >> 6) * 8 * 8 * 2 * 8))
-
-#define VPX_DECODER_FRAME_CONCURENCY_LVL		2
-#define VPX_DECODER_FRAME_BIN_HDR_BUDGET_RATIO_NUM	1
-#define VPX_DECODER_FRAME_BIN_HDR_BUDGET_RATIO_DEN	2
-#define VPX_DECODER_FRAME_BIN_RES_BUDGET_RATIO_NUM	3
-#define VPX_DECODER_FRAME_BIN_RES_BUDGET_RATIO_DEN	2
-
-#define VP8_NUM_FRAME_INFO_BUF			(5 + 1)
-#define VP9_NUM_FRAME_INFO_BUF			32
-#define VP8_NUM_PROBABILITY_TABLE_BUF		VP8_NUM_FRAME_INFO_BUF
-#define VP9_NUM_PROBABILITY_TABLE_BUF		(VP9_NUM_FRAME_INFO_BUF + 4)
-#define VP8_PROB_TABLE_SIZE			3840
-#define VP9_PROB_TABLE_SIZE			3840
-
-#define VP9_UDC_HEADER_BUF_SIZE			(3 * 128)
-#define MAX_SUPERFRAME_HEADER_LEN		34
-#define CCE_TILE_OFFSET_SIZE			ALIGN(32 * 4 * 4, 32)
-
-#define QMATRIX_SIZE				(sizeof(u32) * 128 + 256)
-#define MP2D_QPDUMP_SIZE			115200
-#define HFI_IRIS2_ENC_PERSIST_SIZE		204800
-#define HFI_MAX_COL_FRAME			6
-#define HFI_VENUS_VENC_TRE_WB_BUFF_SIZE		(65 << 4) /* in Bytes */
-#define HFI_VENUS_VENC_DB_LINE_BUFF_PER_MB	512
-#define HFI_VENUS_VPPSG_MAX_REGISTERS		2048
-#define HFI_VENUS_WIDTH_ALIGNMENT		128
-#define HFI_VENUS_WIDTH_TEN_BIT_ALIGNMENT	192
-#define HFI_VENUS_HEIGHT_ALIGNMENT		32
-
-#define SYSTEM_LAL_TILE10	192
-#define NUM_MBS_720P		(((1280 + 15) >> 4) * ((720 + 15) >> 4))
-#define NUM_MBS_4K		(((4096 + 15) >> 4) * ((2304 + 15) >> 4))
-#define MB_SIZE_IN_PIXEL	(16 * 16)
-#define HDR10PLUS_PAYLOAD_SIZE		1024
-#define HDR10_HIST_EXTRADATA_SIZE	4096
-
-static u32 size_vpss_lb(u32 width, u32 height, u32 num_vpp_pipes)
-{
-	u32 vpss_4tap_top_buffer_size, vpss_div2_top_buffer_size;
-	u32 vpss_4tap_left_buffer_size, vpss_div2_left_buffer_size;
-	u32 opb_wr_top_line_luma_buf_size, opb_wr_top_line_chroma_buf_size;
-	u32 opb_lb_wr_llb_y_buffer_size, opb_lb_wr_llb_uv_buffer_size;
-	u32 macrotiling_size;
-	u32 size = 0;
-
-	vpss_4tap_top_buffer_size = 0;
-	vpss_div2_top_buffer_size = 0;
-	vpss_4tap_left_buffer_size = 0;
-	vpss_div2_left_buffer_size = 0;
-
-	macrotiling_size = 32;
-	opb_wr_top_line_luma_buf_size =
-		ALIGN(width, macrotiling_size) / macrotiling_size * 256;
-	opb_wr_top_line_luma_buf_size =
-		ALIGN(opb_wr_top_line_luma_buf_size, HFI_DMA_ALIGNMENT) +
-		(MAX_TILE_COLUMNS - 1) * 256;
-	opb_wr_top_line_luma_buf_size =
-		max(opb_wr_top_line_luma_buf_size, (32 * ALIGN(height, 16)));
-	opb_wr_top_line_chroma_buf_size = opb_wr_top_line_luma_buf_size;
-	opb_lb_wr_llb_y_buffer_size = ALIGN((ALIGN(height, 16) / 2) * 64, 32);
-	opb_lb_wr_llb_uv_buffer_size = opb_lb_wr_llb_y_buffer_size;
-	size = num_vpp_pipes *
-		2 * (vpss_4tap_top_buffer_size + vpss_div2_top_buffer_size) +
-		2 * (vpss_4tap_left_buffer_size + vpss_div2_left_buffer_size) +
-		opb_wr_top_line_luma_buf_size +
-		opb_wr_top_line_chroma_buf_size +
-		opb_lb_wr_llb_uv_buffer_size +
-		opb_lb_wr_llb_y_buffer_size;
-
-	return size;
-}
-
-static u32 size_h264d_hw_bin_buffer(u32 width, u32 height)
-{
-	u32 size_yuv, size_bin_hdr, size_bin_res;
-	u32 size = 0;
-	u32 product;
-
-	product = width * height;
-	size_yuv = (product <= BIN_BUFFER_THRESHOLD) ?
-		((BIN_BUFFER_THRESHOLD * 3) >> 1) : ((product * 3) >> 1);
-
-	size_bin_hdr = size_yuv * H264_CABAC_HDR_RATIO_HD_TOT;
-	size_bin_res = size_yuv * H264_CABAC_RES_RATIO_HD_TOT;
-	size_bin_hdr = ALIGN(size_bin_hdr, HFI_DMA_ALIGNMENT);
-	size_bin_res = ALIGN(size_bin_res, HFI_DMA_ALIGNMENT);
-	size = size_bin_hdr + size_bin_res;
-
-	return size;
-}
-
-static u32 h264d_scratch_size(u32 width, u32 height, bool is_interlaced)
-{
-	u32 aligned_width = ALIGN(width, 16);
-	u32 aligned_height = ALIGN(height, 16);
-	u32 size = 0;
-
-	if (!is_interlaced)
-		size = size_h264d_hw_bin_buffer(aligned_width, aligned_height);
-
-	return size;
-}
-
-static u32 size_h265d_hw_bin_buffer(u32 width, u32 height)
-{
-	u32 size_yuv, size_bin_hdr, size_bin_res;
-	u32 size = 0;
-	u32 product;
-
-	product = width * height;
-	size_yuv = (product <= BIN_BUFFER_THRESHOLD) ?
-		((BIN_BUFFER_THRESHOLD * 3) >> 1) : ((product * 3) >> 1);
-	size_bin_hdr = size_yuv * H265_CABAC_HDR_RATIO_HD_TOT;
-	size_bin_res = size_yuv * H265_CABAC_RES_RATIO_HD_TOT;
-	size_bin_hdr = ALIGN(size_bin_hdr, HFI_DMA_ALIGNMENT);
-	size_bin_res = ALIGN(size_bin_res, HFI_DMA_ALIGNMENT);
-	size = size_bin_hdr + size_bin_res;
-
-	return size;
-}
-
-static u32 h265d_scratch_size(u32 width, u32 height, bool is_interlaced)
-{
-	u32 aligned_width = ALIGN(width, 16);
-	u32 aligned_height = ALIGN(height, 16);
-	u32 size = 0;
-
-	if (!is_interlaced)
-		size = size_h265d_hw_bin_buffer(aligned_width, aligned_height);
-
-	return size;
-}
-
-static u32 vpxd_scratch_size(u32 width, u32 height, bool is_interlaced)
-{
-	u32 aligned_width = ALIGN(width, 16);
-	u32 aligned_height = ALIGN(height, 16);
-	u32 size_yuv = aligned_width * aligned_height * 3 / 2;
-	u32 size = 0;
-
-	if (!is_interlaced) {
-		u32 binbuffer1_size, binbufer2_size;
-
-		binbuffer1_size = max_t(u32, size_yuv,
-					((BIN_BUFFER_THRESHOLD * 3) >> 1));
-		binbuffer1_size *= VPX_DECODER_FRAME_CONCURENCY_LVL *
-				   VPX_DECODER_FRAME_BIN_HDR_BUDGET_RATIO_NUM /
-				   VPX_DECODER_FRAME_BIN_HDR_BUDGET_RATIO_DEN;
-		binbufer2_size = max_t(u32, size_yuv,
-				       ((BIN_BUFFER_THRESHOLD * 3) >> 1));
-		binbufer2_size *= VPX_DECODER_FRAME_CONCURENCY_LVL *
-				  VPX_DECODER_FRAME_BIN_RES_BUDGET_RATIO_NUM /
-				  VPX_DECODER_FRAME_BIN_RES_BUDGET_RATIO_DEN;
-		size = ALIGN(binbuffer1_size + binbufer2_size,
-			     HFI_DMA_ALIGNMENT);
-	}
-
-	return size;
-}
-
-static u32 mpeg2d_scratch_size(u32 width, u32 height, bool is_interlaced)
-{
-	return 0;
-}
-
-static u32 calculate_enc_output_frame_size(u32 width, u32 height, u32 rc_type)
-{
-	u32 aligned_width, aligned_height;
-	u32 mbs_per_frame;
-	u32 frame_size;
-
-	/*
-	 * Encoder output size calculation: 32 Align width/height
-	 * For resolution < 720p : YUVsize * 4
-	 * For resolution > 720p & <= 4K : YUVsize / 2
-	 * For resolution > 4k : YUVsize / 4
-	 * Initially frame_size = YUVsize * 2;
-	 */
-	aligned_width = ALIGN(width, 32);
-	aligned_height = ALIGN(height, 32);
-	mbs_per_frame = (ALIGN(aligned_height, 16) *
-			 ALIGN(aligned_width, 16)) / 256;
-	frame_size = width * height * 3;
-
-	if (mbs_per_frame < NUM_MBS_720P)
-		frame_size = frame_size << 1;
-	else if (mbs_per_frame <= NUM_MBS_4K)
-		frame_size = frame_size >> 2;
-	else
-		frame_size = frame_size >> 3;
-
-	if (rc_type == HFI_RATE_CONTROL_OFF || rc_type == HFI_RATE_CONTROL_CQ)
-		frame_size = frame_size << 1;
-
-	/*
-	 * In case of opaque color format bitdepth will be known
-	 * with first ETB, buffers allocated already with 8 bit
-	 * won't be sufficient for 10 bit
-	 * calculate size considering 10-bit by default
-	 * For 10-bit cases size = size * 1.25
-	 */
-	frame_size *= 5;
-	frame_size /= 4;
-
-	return ALIGN(frame_size, SZ_4K);
-}
-
-static u32 calculate_enc_scratch_size(u32 width, u32 height, u32 work_mode,
-				      u32 lcu_size, u32 num_vpp_pipes,
-				      u32 rc_type)
-{
-	u32 aligned_width, aligned_height, bitstream_size;
-	u32 total_bitbin_buffers, size_single_pipe, bitbin_size;
-	u32 sao_bin_buffer_size, padded_bin_size, size;
-
-	aligned_width = ALIGN(width, lcu_size);
-	aligned_height = ALIGN(height, lcu_size);
-	bitstream_size =
-		calculate_enc_output_frame_size(width, height, rc_type);
-
-	bitstream_size = ALIGN(bitstream_size, HFI_DMA_ALIGNMENT);
-
-	if (work_mode == VIDC_WORK_MODE_2) {
-		total_bitbin_buffers = 3;
-		bitbin_size = bitstream_size * 17 / 10;
-		bitbin_size = ALIGN(bitbin_size, HFI_DMA_ALIGNMENT);
-	} else {
-		total_bitbin_buffers = 1;
-		bitstream_size = aligned_width * aligned_height * 3;
-		bitbin_size = ALIGN(bitstream_size, HFI_DMA_ALIGNMENT);
-	}
-
-	if (num_vpp_pipes > 2)
-		size_single_pipe = bitbin_size / 2;
-	else
-		size_single_pipe = bitbin_size;
-
-	size_single_pipe = ALIGN(size_single_pipe, HFI_DMA_ALIGNMENT);
-	sao_bin_buffer_size =
-		(64 * (((width + 32) * (height + 32)) >> 10)) + 384;
-	padded_bin_size = ALIGN(size_single_pipe, HFI_DMA_ALIGNMENT);
-	size_single_pipe = sao_bin_buffer_size + padded_bin_size;
-	size_single_pipe = ALIGN(size_single_pipe, HFI_DMA_ALIGNMENT);
-	bitbin_size = size_single_pipe * num_vpp_pipes;
-	size = ALIGN(bitbin_size, HFI_DMA_ALIGNMENT) *
-		total_bitbin_buffers + 512;
-
-	return size;
-}
-
-static u32 h264e_scratch_size(u32 width, u32 height, u32 work_mode,
-			      u32 num_vpp_pipes, u32 rc_type)
-{
-	return calculate_enc_scratch_size(width, height, work_mode, 16,
-					  num_vpp_pipes, rc_type);
-}
-
-static u32 h265e_scratch_size(u32 width, u32 height, u32 work_mode,
-			      u32 num_vpp_pipes, u32 rc_type)
-{
-	return calculate_enc_scratch_size(width, height, work_mode, 32,
-					  num_vpp_pipes, rc_type);
-}
-
-static u32 vp8e_scratch_size(u32 width, u32 height, u32 work_mode,
-			     u32 num_vpp_pipes, u32 rc_type)
-{
-	return calculate_enc_scratch_size(width, height, work_mode, 16,
-					  num_vpp_pipes, rc_type);
-}
-
-static u32 hfi_iris2_h264d_comv_size(u32 width, u32 height,
-				     u32 yuv_buf_min_count)
-{
-	u32 frame_width_in_mbs = ((width + 15) >> 4);
-	u32 frame_height_in_mbs = ((height + 15) >> 4);
-	u32 col_mv_aligned_width = (frame_width_in_mbs << 7);
-	u32 col_zero_aligned_width = (frame_width_in_mbs << 2);
-	u32 col_zero_size = 0, size_colloc = 0, comv_size = 0;
-
-	col_mv_aligned_width = ALIGN(col_mv_aligned_width, 16);
-	col_zero_aligned_width = ALIGN(col_zero_aligned_width, 16);
-	col_zero_size =
-		col_zero_aligned_width * ((frame_height_in_mbs + 1) >> 1);
-	col_zero_size = ALIGN(col_zero_size, 64);
-	col_zero_size <<= 1;
-	col_zero_size = ALIGN(col_zero_size, 512);
-	size_colloc = col_mv_aligned_width * ((frame_height_in_mbs + 1) >> 1);
-	size_colloc = ALIGN(size_colloc, 64);
-	size_colloc <<= 1;
-	size_colloc = ALIGN(size_colloc, 512);
-	size_colloc += (col_zero_size + SIZE_H264D_BUFTAB_T * 2);
-	comv_size = size_colloc * yuv_buf_min_count;
-	comv_size += 512;
-
-	return comv_size;
-}
-
-static u32 size_h264d_bse_cmd_buf(u32 height)
-{
-	u32 aligned_height = ALIGN(height, 32);
-
-	return min_t(u32, (((aligned_height + 15) >> 4) * 3 * 4),
-		     H264D_MAX_SLICE) * SIZE_H264D_BSE_CMD_PER_BUF;
-}
-
-static u32 size_h264d_vpp_cmd_buf(u32 height)
-{
-	u32 aligned_height = ALIGN(height, 32);
-	u32 size;
-
-	size = min_t(u32, (((aligned_height + 15) >> 4) * 3 * 4),
-		     H264D_MAX_SLICE) * SIZE_H264D_VPP_CMD_PER_BUF;
-	if (size > VPP_CMD_MAX_SIZE)
-		size = VPP_CMD_MAX_SIZE;
-
-	return size;
-}
-
-static u32 hfi_iris2_h264d_non_comv_size(u32 width, u32 height,
-					 u32 num_vpp_pipes)
-{
-	u32 size_bse, size_vpp, size;
-
-	size_bse = size_h264d_bse_cmd_buf(height);
-	size_vpp = size_h264d_vpp_cmd_buf(height);
-	size =
-		ALIGN(size_bse, HFI_DMA_ALIGNMENT) +
-		ALIGN(size_vpp, HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_HW_PIC(SIZE_H264D_HW_PIC_T), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H264D_LB_FE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H264D_LB_FE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H264D_LB_FE_LEFT_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_H264D_LB_SE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H264D_LB_SE_LEFT_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_H264D_LB_PE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H264D_LB_VSP_TOP(width, height), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H264D_LB_RECON_DMA_METADATA_WR(width, height),
-		      HFI_DMA_ALIGNMENT) * 2 +
-		ALIGN(SIZE_H264D_QP(width, height), HFI_DMA_ALIGNMENT);
-
-	return ALIGN(size, HFI_DMA_ALIGNMENT);
-}
-
-static u32 size_h265d_bse_cmd_buf(u32 width, u32 height)
-{
-	u32 size;
-
-	size = (ALIGN(width, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS) *
-	       (ALIGN(height, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS) *
-	       NUM_HW_PIC_BUF;
-	size = min_t(u32, size, H265D_MAX_SLICE + 1);
-	size = 2 * size * SIZE_H265D_BSE_CMD_PER_BUF;
-
-	return ALIGN(size, HFI_DMA_ALIGNMENT);
-}
-
-static u32 size_h265d_vpp_cmd_buf(u32 width, u32 height)
-{
-	u32 size;
-
-	size = (ALIGN(width, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS) *
-	       (ALIGN(height, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS) *
-	       NUM_HW_PIC_BUF;
-	size = min_t(u32, size, H265D_MAX_SLICE + 1);
-	size = ALIGN(size, 4);
-	size = 2 * size * SIZE_H265D_VPP_CMD_PER_BUF;
-	size = ALIGN(size, HFI_DMA_ALIGNMENT);
-	if (size > VPP_CMD_MAX_SIZE)
-		size = VPP_CMD_MAX_SIZE;
-
-	return size;
-}
-
-static u32 hfi_iris2_h265d_comv_size(u32 width, u32 height,
-				     u32 yuv_buf_count_min)
-{
-	u32 size;
-
-	size = ALIGN(((((width + 15) >> 4) * ((height + 15) >> 4)) << 8), 512);
-	size *= yuv_buf_count_min;
-	size += 512;
-
-	return size;
-}
-
-static u32 hfi_iris2_h265d_non_comv_size(u32 width, u32 height,
-					 u32 num_vpp_pipes)
-{
-	u32 size_bse, size_vpp, size;
-
-	size_bse = size_h265d_bse_cmd_buf(width, height);
-	size_vpp = size_h265d_vpp_cmd_buf(width, height);
-	size =
-		ALIGN(size_bse, HFI_DMA_ALIGNMENT) +
-		ALIGN(size_vpp, HFI_DMA_ALIGNMENT) +
-		ALIGN(NUM_HW_PIC_BUF * 20 * 22 * 4, HFI_DMA_ALIGNMENT) +
-		ALIGN(2 * sizeof(u16) *
-		(ALIGN(width, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS) *
-		(ALIGN(height, LCU_MAX_SIZE_PELS) / LCU_MIN_SIZE_PELS),
-		       HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_HW_PIC(SIZE_H265D_HW_PIC_T), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H265D_LB_FE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H265D_LB_FE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H265D_LB_FE_LEFT_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(size_h265d_lb_se_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_H265D_LB_SE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H265D_LB_PE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H265D_LB_VSP_TOP(width, height), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_H265D_LB_VSP_LEFT(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_H265D_LB_RECON_DMA_METADATA_WR(width, height),
-		      HFI_DMA_ALIGNMENT)
-			* 4 +
-		ALIGN(SIZE_H265D_QP(width, height), HFI_DMA_ALIGNMENT);
-
-	return ALIGN(size, HFI_DMA_ALIGNMENT);
-}
-
-static u32 hfi_iris2_vp8d_comv_size(u32 width, u32 height,
-				    u32 yuv_min_buf_count)
-{
-	return (((width + 15) >> 4) * ((height + 15) >> 4) * 8 * 2);
-}
-
-static u32 h264d_scratch1_size(u32 width, u32 height, u32 min_buf_count,
-			       bool split_mode_enabled, u32 num_vpp_pipes)
-{
-	u32 co_mv_size, nonco_mv_size, vpss_lb_size = 0;
-
-	co_mv_size = hfi_iris2_h264d_comv_size(width, height, min_buf_count);
-	nonco_mv_size = hfi_iris2_h264d_non_comv_size(width, height,
-						      num_vpp_pipes);
-	if (split_mode_enabled)
-		vpss_lb_size = size_vpss_lb(width, height, num_vpp_pipes);
-
-	return co_mv_size + nonco_mv_size + vpss_lb_size;
-}
-
-static u32 h265d_scratch1_size(u32 width, u32 height, u32 min_buf_count,
-			       bool split_mode_enabled, u32 num_vpp_pipes)
-{
-	u32 co_mv_size, nonco_mv_size, vpss_lb_size = 0;
-
-	co_mv_size = hfi_iris2_h265d_comv_size(width, height, min_buf_count);
-	nonco_mv_size = hfi_iris2_h265d_non_comv_size(width, height,
-						      num_vpp_pipes);
-	if (split_mode_enabled)
-		vpss_lb_size = size_vpss_lb(width, height, num_vpp_pipes);
-
-	return co_mv_size + nonco_mv_size + vpss_lb_size +
-		HDR10_HIST_EXTRADATA_SIZE;
-}
-
-static u32 vp8d_scratch1_size(u32 width, u32 height, u32 min_buf_count,
-			      bool split_mode_enabled, u32 num_vpp_pipes)
-{
-	u32 vpss_lb_size = 0, size;
-
-	size = hfi_iris2_vp8d_comv_size(width, height, 0);
-	size += ALIGN(size_vpxd_lb_fe_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(size_vpxd_lb_se_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_VP8D_LB_VSP_TOP(width, height), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VPXD_LB_FE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		2 * ALIGN(SIZE_VPXD_LB_RECON_DMA_METADATA_WR(width, height),
-			  HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VPXD_LB_SE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VP8D_LB_PE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VP8D_LB_FE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT);
-	if (split_mode_enabled)
-		vpss_lb_size = size_vpss_lb(width, height, num_vpp_pipes);
-
-	size += vpss_lb_size;
-
-	return size;
-}
-
-static u32 vp9d_scratch1_size(u32 width, u32 height, u32 min_buf_count,
-			      bool split_mode_enabled, u32 num_vpp_pipes)
-{
-	u32 vpss_lb_size = 0;
-	u32 size;
-
-	size =
-		ALIGN(size_vpxd_lb_fe_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(size_vpxd_lb_se_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_VP9D_LB_VSP_TOP(width, height), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VPXD_LB_FE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		2 * ALIGN(SIZE_VPXD_LB_RECON_DMA_METADATA_WR(width, height),
-			  HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VPXD_LB_SE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VP9D_LB_PE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VP9D_LB_FE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT);
-
-	if (split_mode_enabled)
-		vpss_lb_size = size_vpss_lb(width, height, num_vpp_pipes);
-
-	size += vpss_lb_size + HDR10_HIST_EXTRADATA_SIZE;
-
-	return size;
-}
-
-static u32 mpeg2d_scratch1_size(u32 width, u32 height, u32 min_buf_count,
-				bool split_mode_enabled, u32 num_vpp_pipes)
-{
-	u32 vpss_lb_size = 0;
-	u32 size;
-
-	size =
-		ALIGN(size_vpxd_lb_fe_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(size_vpxd_lb_se_left_ctrl(width, height),
-		      HFI_DMA_ALIGNMENT) * num_vpp_pipes +
-		ALIGN(SIZE_VP8D_LB_VSP_TOP(width, height), HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VPXD_LB_FE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		2 * ALIGN(SIZE_VPXD_LB_RECON_DMA_METADATA_WR(width, height),
-			  HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VPXD_LB_SE_TOP_CTRL(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VP8D_LB_PE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(SIZE_VP8D_LB_FE_TOP_DATA(width, height),
-		      HFI_DMA_ALIGNMENT);
-
-	if (split_mode_enabled)
-		vpss_lb_size = size_vpss_lb(width, height, num_vpp_pipes);
-
-	size += vpss_lb_size;
-
-	return size;
-}
-
-static u32
-calculate_enc_scratch1_size(u32 width, u32 height, u32 lcu_size, u32 num_ref,
-			    bool ten_bit, u32 num_vpp_pipes, bool is_h265)
-{
-	u32 line_buf_ctrl_size, line_buf_data_size, leftline_buf_ctrl_size;
-	u32 line_buf_sde_size, sps_pps_slice_hdr, topline_buf_ctrl_size_FE;
-	u32 leftline_buf_ctrl_size_FE, line_buf_recon_pix_size;
-	u32 leftline_buf_recon_pix_size, lambda_lut_size, override_buffer_size;
-	u32 col_mv_buf_size, vpp_reg_buffer_size, ir_buffer_size;
-	u32 vpss_line_buf, leftline_buf_meta_recony, h265e_colrcbuf_size;
-	u32 h265e_framerc_bufsize, h265e_lcubitcnt_bufsize;
-	u32 h265e_lcubitmap_bufsize, se_stats_bufsize;
-	u32 bse_reg_buffer_size, bse_slice_cmd_buffer_size, slice_info_bufsize;
-	u32 line_buf_ctrl_size_buffid2, slice_cmd_buffer_size;
-	u32 width_lcu_num, height_lcu_num, width_coded, height_coded;
-	u32 frame_num_lcu, linebuf_meta_recon_uv, topline_bufsize_fe_1stg_sao;
-	u32 size, bit_depth, num_lcu_mb;
-	u32 vpss_line_buffer_size_1;
-
-	width_lcu_num = (width + lcu_size - 1) / lcu_size;
-	height_lcu_num = (height + lcu_size - 1) / lcu_size;
-	frame_num_lcu = width_lcu_num * height_lcu_num;
-	width_coded = width_lcu_num * lcu_size;
-	height_coded = height_lcu_num * lcu_size;
-	num_lcu_mb = (height_coded / lcu_size) *
-		     ((width_coded + lcu_size * 8) / lcu_size);
-	slice_info_bufsize = 256 + (frame_num_lcu << 4);
-	slice_info_bufsize = ALIGN(slice_info_bufsize, HFI_DMA_ALIGNMENT);
-	line_buf_ctrl_size = ALIGN(width_coded, HFI_DMA_ALIGNMENT);
-	line_buf_ctrl_size_buffid2 = ALIGN(width_coded, HFI_DMA_ALIGNMENT);
-
-	bit_depth = ten_bit ? 10 : 8;
-	line_buf_data_size =
-		(((((bit_depth * width_coded + 1024) +
-		(HFI_DMA_ALIGNMENT - 1)) & (~(HFI_DMA_ALIGNMENT - 1))) * 1) +
-		(((((bit_depth * width_coded + 1024) >> 1) +
-		(HFI_DMA_ALIGNMENT - 1)) & (~(HFI_DMA_ALIGNMENT - 1))) * 2));
-
-	leftline_buf_ctrl_size = is_h265 ?
-		((height_coded + 32) / 32 * 4 * 16) :
-		((height_coded + 15) / 16 * 5 * 16);
-
-	if (num_vpp_pipes > 1) {
-		leftline_buf_ctrl_size += 512;
-		leftline_buf_ctrl_size =
-			ALIGN(leftline_buf_ctrl_size, 512) * num_vpp_pipes;
-	}
-
-	leftline_buf_ctrl_size =
-		ALIGN(leftline_buf_ctrl_size, HFI_DMA_ALIGNMENT);
-	leftline_buf_recon_pix_size = (((ten_bit + 1) * 2 *
-		(height_coded) + HFI_DMA_ALIGNMENT) +
-		(HFI_DMA_ALIGNMENT << (num_vpp_pipes - 1)) - 1) &
-		(~((HFI_DMA_ALIGNMENT << (num_vpp_pipes - 1)) - 1)) * 1;
-
-	topline_buf_ctrl_size_FE = is_h265 ? (64 * (width_coded >> 5)) :
-		(HFI_DMA_ALIGNMENT + 16 * (width_coded >> 4));
-	topline_buf_ctrl_size_FE =
-		ALIGN(topline_buf_ctrl_size_FE, HFI_DMA_ALIGNMENT);
-	leftline_buf_ctrl_size_FE =
-		(((HFI_DMA_ALIGNMENT + 64 * (height_coded >> 4)) +
-		(HFI_DMA_ALIGNMENT << (num_vpp_pipes - 1)) - 1) &
-		(~((HFI_DMA_ALIGNMENT << (num_vpp_pipes - 1)) - 1)) * 1) *
-		num_vpp_pipes;
-	leftline_buf_meta_recony = (HFI_DMA_ALIGNMENT + 64 *
-		((height_coded) / (8 * (ten_bit ? 4 : 8))));
-	leftline_buf_meta_recony =
-		ALIGN(leftline_buf_meta_recony, HFI_DMA_ALIGNMENT);
-	leftline_buf_meta_recony = leftline_buf_meta_recony * num_vpp_pipes;
-	linebuf_meta_recon_uv = (HFI_DMA_ALIGNMENT + 64 *
-		((height_coded) / (4 * (ten_bit ? 4 : 8))));
-	linebuf_meta_recon_uv = ALIGN(linebuf_meta_recon_uv, HFI_DMA_ALIGNMENT);
-	linebuf_meta_recon_uv = linebuf_meta_recon_uv * num_vpp_pipes;
-	line_buf_recon_pix_size = ((ten_bit ? 3 : 2) * width_coded);
-	line_buf_recon_pix_size =
-		ALIGN(line_buf_recon_pix_size, HFI_DMA_ALIGNMENT);
-	slice_cmd_buffer_size = ALIGN(20480, HFI_DMA_ALIGNMENT);
-	sps_pps_slice_hdr = 2048 + 4096;
-	col_mv_buf_size = is_h265 ? (16 * ((frame_num_lcu << 2) + 32)) :
-		(3 * 16 * (width_lcu_num * height_lcu_num + 32));
-	col_mv_buf_size =
-		ALIGN(col_mv_buf_size, HFI_DMA_ALIGNMENT) * (num_ref + 1);
-	h265e_colrcbuf_size =
-		(((width_lcu_num + 7) >> 3) * 16 * 2 * height_lcu_num);
-	if (num_vpp_pipes > 1)
-		h265e_colrcbuf_size =
-			ALIGN(h265e_colrcbuf_size, HFI_DMA_ALIGNMENT) *
-			num_vpp_pipes;
-
-	h265e_colrcbuf_size = ALIGN(h265e_colrcbuf_size, HFI_DMA_ALIGNMENT) *
-				HFI_MAX_COL_FRAME;
-	h265e_framerc_bufsize = (is_h265) ? (256 + 16 *
-		(14 + (((height_coded >> 5) + 7) >> 3))) :
-		(256 + 16 * (14 + (((height_coded >> 4) + 7) >> 3)));
-	h265e_framerc_bufsize *= 6;   /* multiply by max numtilescol */
-	if (num_vpp_pipes > 1)
-		h265e_framerc_bufsize =
-			ALIGN(h265e_framerc_bufsize, HFI_DMA_ALIGNMENT) *
-			num_vpp_pipes;
-
-	h265e_framerc_bufsize = ALIGN(h265e_framerc_bufsize, 512) *
-				HFI_MAX_COL_FRAME;
-	h265e_lcubitcnt_bufsize = 256 + 4 * frame_num_lcu;
-	h265e_lcubitcnt_bufsize =
-		ALIGN(h265e_lcubitcnt_bufsize, HFI_DMA_ALIGNMENT);
-	h265e_lcubitmap_bufsize = 256 + (frame_num_lcu >> 3);
-	h265e_lcubitmap_bufsize =
-		ALIGN(h265e_lcubitmap_bufsize, HFI_DMA_ALIGNMENT);
-	line_buf_sde_size = 256 + 16 * (width_coded >> 4);
-	line_buf_sde_size = ALIGN(line_buf_sde_size, HFI_DMA_ALIGNMENT);
-	if ((width_coded * height_coded) > (4096 * 2160))
-		se_stats_bufsize = 0;
-	else if ((width_coded * height_coded) > (1920 * 1088))
-		se_stats_bufsize = (40 * 4 * frame_num_lcu + 256 + 256);
-	else
-		se_stats_bufsize = (1024 * frame_num_lcu + 256 + 256);
-
-	se_stats_bufsize = ALIGN(se_stats_bufsize, HFI_DMA_ALIGNMENT) * 2;
-	bse_slice_cmd_buffer_size = (((8192 << 2) + 7) & (~7)) * 6;
-	bse_reg_buffer_size = (((512 << 3) + 7) & (~7)) * 4;
-	vpp_reg_buffer_size =
-		(((HFI_VENUS_VPPSG_MAX_REGISTERS << 3) + 31) & (~31)) * 10;
-	lambda_lut_size = 256 * 11;
-	override_buffer_size = 16 * ((num_lcu_mb + 7) >> 3);
-	override_buffer_size =
-		ALIGN(override_buffer_size, HFI_DMA_ALIGNMENT) * 2;
-	ir_buffer_size = (((frame_num_lcu << 1) + 7) & (~7)) * 3;
-	vpss_line_buffer_size_1 = (((8192 >> 2) << 5) * num_vpp_pipes) + 64;
-	vpss_line_buf =
-		(((((max(width_coded, height_coded) + 3) >> 2) << 5) + 256) *
-		16) + vpss_line_buffer_size_1;
-	topline_bufsize_fe_1stg_sao = 16 * (width_coded >> 5);
-	topline_bufsize_fe_1stg_sao =
-		ALIGN(topline_bufsize_fe_1stg_sao, HFI_DMA_ALIGNMENT);
-
-	size =
-		line_buf_ctrl_size + line_buf_data_size +
-		line_buf_ctrl_size_buffid2 + leftline_buf_ctrl_size +
-		vpss_line_buf + col_mv_buf_size + topline_buf_ctrl_size_FE +
-		leftline_buf_ctrl_size_FE + line_buf_recon_pix_size +
-		leftline_buf_recon_pix_size +
-		leftline_buf_meta_recony + linebuf_meta_recon_uv +
-		h265e_colrcbuf_size + h265e_framerc_bufsize +
-		h265e_lcubitcnt_bufsize + h265e_lcubitmap_bufsize +
-		line_buf_sde_size +
-		topline_bufsize_fe_1stg_sao + override_buffer_size +
-		bse_reg_buffer_size + vpp_reg_buffer_size + sps_pps_slice_hdr +
-		slice_cmd_buffer_size + bse_slice_cmd_buffer_size +
-		ir_buffer_size + slice_info_bufsize + lambda_lut_size +
-		se_stats_bufsize + 1024;
-
-	return size;
-}
-
-static u32 h264e_scratch1_size(u32 width, u32 height, u32 num_ref, bool ten_bit,
-			       u32 num_vpp_pipes)
-{
-	return calculate_enc_scratch1_size(width, height, 16, num_ref, ten_bit,
-					   num_vpp_pipes, false);
-}
-
-static u32 h265e_scratch1_size(u32 width, u32 height, u32 num_ref, bool ten_bit,
-			       u32 num_vpp_pipes)
-{
-	return calculate_enc_scratch1_size(width, height, 32, num_ref, ten_bit,
-					   num_vpp_pipes, true);
-}
-
-static u32 vp8e_scratch1_size(u32 width, u32 height, u32 num_ref, bool ten_bit,
-			      u32 num_vpp_pipes)
-{
-	return calculate_enc_scratch1_size(width, height, 16, num_ref, ten_bit,
-					   1, false);
-}
-
-static u32 ubwc_metadata_plane_stride(u32 width, u32 metadata_stride_multi,
-				      u32 tile_width_pels)
-{
-	return ALIGN(((width + (tile_width_pels - 1)) / tile_width_pels),
-			metadata_stride_multi);
-}
-
-static u32 ubwc_metadata_plane_bufheight(u32 height, u32 metadata_height_multi,
-					 u32 tile_height_pels)
-{
-	return ALIGN(((height + (tile_height_pels - 1)) / tile_height_pels),
-			metadata_height_multi);
-}
-
-static u32 ubwc_metadata_plane_buffer_size(u32 metadata_stride,
-					   u32 metadata_buf_height)
-{
-	return ALIGN(metadata_stride * metadata_buf_height, SZ_4K);
-}
-
-static u32 enc_scratch2_size(u32 width, u32 height, u32 num_ref, bool ten_bit)
-{
-	u32 aligned_width, aligned_height, chroma_height, ref_buf_height;
-	u32 luma_size, chroma_size;
-	u32 metadata_stride, meta_buf_height, meta_size_y, meta_size_c;
-	u32 ref_luma_stride_bytes, ref_chroma_height_bytes;
-	u32 ref_buf_size, ref_stride;
-	u32 size;
-
-	if (!ten_bit) {
-		aligned_height = ALIGN(height, HFI_VENUS_HEIGHT_ALIGNMENT);
-		chroma_height = height >> 1;
-		chroma_height = ALIGN(chroma_height,
-				      HFI_VENUS_HEIGHT_ALIGNMENT);
-		aligned_width = ALIGN(width, HFI_VENUS_WIDTH_ALIGNMENT);
-		metadata_stride =
-			ubwc_metadata_plane_stride(width, 64,
-						   NV12_UBWC_Y_TILE_WIDTH);
-		meta_buf_height =
-			ubwc_metadata_plane_bufheight(height, 16,
-						      NV12_UBWC_Y_TILE_HEIGHT);
-		meta_size_y = ubwc_metadata_plane_buffer_size(metadata_stride,
-							      meta_buf_height);
-		meta_size_c = ubwc_metadata_plane_buffer_size(metadata_stride,
-							      meta_buf_height);
-		size = (aligned_height + chroma_height) * aligned_width +
-			meta_size_y + meta_size_c;
-		size = (size * (num_ref + 3)) + 4096;
-	} else {
-		ref_buf_height = (height + (HFI_VENUS_HEIGHT_ALIGNMENT - 1))
-					& (~(HFI_VENUS_HEIGHT_ALIGNMENT - 1));
-		ref_luma_stride_bytes =
-			((width + SYSTEM_LAL_TILE10 - 1) / SYSTEM_LAL_TILE10) *
-			SYSTEM_LAL_TILE10;
-		ref_stride = 4 * (ref_luma_stride_bytes / 3);
-		ref_stride = (ref_stride + (128 - 1)) & (~(128 - 1));
-		luma_size = ref_buf_height * ref_stride;
-		ref_chroma_height_bytes = (((height + 1) >> 1) +
-			(32 - 1)) & (~(32 - 1));
-		chroma_size = ref_stride * ref_chroma_height_bytes;
-		luma_size = (luma_size + (SZ_4K - 1)) & (~(SZ_4K - 1));
-		chroma_size = (chroma_size + (SZ_4K - 1)) & (~(SZ_4K - 1));
-		ref_buf_size = luma_size + chroma_size;
-		metadata_stride =
-			ubwc_metadata_plane_stride(width,
-						   METADATA_STRIDE_MULTIPLE,
-						   TP10_UBWC_Y_TILE_WIDTH);
-		meta_buf_height =
-			ubwc_metadata_plane_bufheight(height,
-						      METADATA_HEIGHT_MULTIPLE,
-						      TP10_UBWC_Y_TILE_HEIGHT);
-		meta_size_y = ubwc_metadata_plane_buffer_size(metadata_stride,
-							      meta_buf_height);
-		meta_size_c = ubwc_metadata_plane_buffer_size(metadata_stride,
-							      meta_buf_height);
-		size = ref_buf_size + meta_size_y + meta_size_c;
-		size = (size * (num_ref + 3)) + 4096;
-	}
-
-	return size;
-}
-
-static u32 enc_persist_size(void)
-{
-	return HFI_IRIS2_ENC_PERSIST_SIZE;
-}
-
-static u32 h264d_persist1_size(void)
-{
-	return ALIGN((SIZE_SLIST_BUF_H264 * NUM_SLIST_BUF_H264
-		     + NUM_HW_PIC_BUF * SIZE_SEI_USERDATA), HFI_DMA_ALIGNMENT);
-}
-
-static u32 h265d_persist1_size(void)
-{
-	return ALIGN((SIZE_SLIST_BUF_H265 * NUM_SLIST_BUF_H265 + H265_NUM_TILE
-			* sizeof(u32) + NUM_HW_PIC_BUF * SIZE_SEI_USERDATA), HFI_DMA_ALIGNMENT);
-}
-
-static u32 vp8d_persist1_size(void)
-{
-	return ALIGN(VP8_NUM_PROBABILITY_TABLE_BUF * VP8_PROB_TABLE_SIZE,
-			HFI_DMA_ALIGNMENT);
-}
-
-static u32 vp9d_persist1_size(void)
-{
-	return
-		ALIGN(VP9_NUM_PROBABILITY_TABLE_BUF * VP9_PROB_TABLE_SIZE,
-		      HFI_DMA_ALIGNMENT) +
-		ALIGN(HFI_IRIS2_VP9D_COMV_SIZE, HFI_DMA_ALIGNMENT) +
-		ALIGN(MAX_SUPERFRAME_HEADER_LEN, HFI_DMA_ALIGNMENT) +
-		ALIGN(VP9_UDC_HEADER_BUF_SIZE, HFI_DMA_ALIGNMENT) +
-		ALIGN(VP9_NUM_FRAME_INFO_BUF * CCE_TILE_OFFSET_SIZE,
-		      HFI_DMA_ALIGNMENT);
-}
-
-static u32 mpeg2d_persist1_size(void)
-{
-	return QMATRIX_SIZE + MP2D_QPDUMP_SIZE;
-}
-
-struct dec_bufsize_ops {
-	u32 (*scratch)(u32 width, u32 height, bool is_interlaced);
-	u32 (*scratch1)(u32 width, u32 height, u32 min_buf_count,
-			bool split_mode_enabled, u32 num_vpp_pipes);
-	u32 (*persist1)(void);
-};
-
-struct enc_bufsize_ops {
-	u32 (*scratch)(u32 width, u32 height, u32 work_mode, u32 num_vpp_pipes,
-		       u32 rc_type);
-	u32 (*scratch1)(u32 width, u32 height, u32 num_ref, bool ten_bit,
-			u32 num_vpp_pipes);
-	u32 (*scratch2)(u32 width, u32 height, u32 num_ref, bool ten_bit);
-	u32 (*persist)(void);
-};
-
-static const struct dec_bufsize_ops dec_h264_ops = {
-	.scratch = h264d_scratch_size,
-	.scratch1 = h264d_scratch1_size,
-	.persist1 = h264d_persist1_size,
-};
-
-static const struct dec_bufsize_ops dec_h265_ops = {
-	.scratch = h265d_scratch_size,
-	.scratch1 = h265d_scratch1_size,
-	.persist1 = h265d_persist1_size,
-};
-
-static const struct dec_bufsize_ops dec_vp8_ops = {
-	.scratch = vpxd_scratch_size,
-	.scratch1 = vp8d_scratch1_size,
-	.persist1 = vp8d_persist1_size,
-};
-
-static const struct dec_bufsize_ops dec_vp9_ops = {
-	.scratch = vpxd_scratch_size,
-	.scratch1 = vp9d_scratch1_size,
-	.persist1 = vp9d_persist1_size,
-};
-
-static const struct dec_bufsize_ops dec_mpeg2_ops = {
-	.scratch = mpeg2d_scratch_size,
-	.scratch1 = mpeg2d_scratch1_size,
-	.persist1 = mpeg2d_persist1_size,
-};
-
-static const struct enc_bufsize_ops enc_h264_ops = {
-	.scratch = h264e_scratch_size,
-	.scratch1 = h264e_scratch1_size,
-	.scratch2 = enc_scratch2_size,
-	.persist = enc_persist_size,
-};
-
-static const struct enc_bufsize_ops enc_h265_ops = {
-	.scratch = h265e_scratch_size,
-	.scratch1 = h265e_scratch1_size,
-	.scratch2 = enc_scratch2_size,
-	.persist = enc_persist_size,
-};
-
-static const struct enc_bufsize_ops enc_vp8_ops = {
-	.scratch = vp8e_scratch_size,
-	.scratch1 = vp8e_scratch1_size,
-	.scratch2 = enc_scratch2_size,
-	.persist = enc_persist_size,
-};
-
-static u32
-calculate_dec_input_frame_size(u32 width, u32 height, u32 codec,
-			       u32 max_mbs_per_frame, u32 buffer_size_limit)
-{
-	u32 frame_size, num_mbs;
-	u32 div_factor = 1;
-	u32 base_res_mbs = NUM_MBS_4K;
-
-	/*
-	 * Decoder input size calculation:
-	 * If clip is 8k buffer size is calculated for 8k : 8k mbs/4
-	 * For 8k cases we expect width/height to be set always.
-	 * In all other cases size is calculated for 4k:
-	 * 4k mbs for VP8/VP9 and 4k/2 for remaining codecs
-	 */
-	num_mbs = (ALIGN(height, 16) * ALIGN(width, 16)) / 256;
-	if (num_mbs > NUM_MBS_4K) {
-		div_factor = 4;
-		base_res_mbs = max_mbs_per_frame;
-	} else {
-		base_res_mbs = NUM_MBS_4K;
-		if (codec == V4L2_PIX_FMT_VP9)
-			div_factor = 1;
-		else
-			div_factor = 2;
-	}
-
-	frame_size = base_res_mbs * MB_SIZE_IN_PIXEL * 3 / 2 / div_factor;
-
-	/* multiply by 10/8 (1.25) to get size for 10 bit case */
-	if (codec == V4L2_PIX_FMT_VP9 || codec == V4L2_PIX_FMT_HEVC)
-		frame_size = frame_size + (frame_size >> 2);
-
-	if (buffer_size_limit && buffer_size_limit < frame_size)
-		frame_size = buffer_size_limit;
-
-	return ALIGN(frame_size, SZ_4K);
-}
-
-static int output_buffer_count(u32 session_type, u32 codec)
-{
-	u32 output_min_count;
-
-	if (session_type == VIDC_SESSION_TYPE_DEC) {
-		switch (codec) {
-		case V4L2_PIX_FMT_MPEG2:
-		case V4L2_PIX_FMT_VP8:
-			output_min_count = 6;
-			break;
-		case V4L2_PIX_FMT_VP9:
-			output_min_count = 11;
-			break;
-		case V4L2_PIX_FMT_H264:
-		case V4L2_PIX_FMT_HEVC:
-		default:
-			output_min_count = 18;
-			break;
-		}
-	} else {
-		output_min_count = MIN_ENC_OUTPUT_BUFFERS;
-	}
-
-	return output_min_count;
-}
-
-static int bufreq_dec(struct hfi_plat_buffers_params *params, u32 buftype,
-		      struct hfi_buffer_requirements *bufreq)
-{
-	enum hfi_version version = params->version;
-	u32 codec = params->codec;
-	u32 width = params->width, height = params->height, out_min_count;
-	u32 out_width = params->out_width, out_height = params->out_height;
-	const struct dec_bufsize_ops *dec_ops;
-	bool is_secondary_output = params->dec.is_secondary_output;
-	bool is_interlaced = params->dec.is_interlaced;
-	u32 max_mbs_per_frame = params->dec.max_mbs_per_frame;
-	u32 buffer_size_limit = params->dec.buffer_size_limit;
-	u32 num_vpp_pipes = params->num_vpp_pipes;
-
-	switch (codec) {
-	case V4L2_PIX_FMT_H264:
-		dec_ops = &dec_h264_ops;
-		break;
-	case V4L2_PIX_FMT_HEVC:
-		dec_ops = &dec_h265_ops;
-		break;
-	case V4L2_PIX_FMT_VP8:
-		dec_ops = &dec_vp8_ops;
-		break;
-	case V4L2_PIX_FMT_VP9:
-		dec_ops = &dec_vp9_ops;
-		break;
-	case V4L2_PIX_FMT_MPEG2:
-		dec_ops = &dec_mpeg2_ops;
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	out_min_count = output_buffer_count(VIDC_SESSION_TYPE_DEC, codec);
-	/* Max of driver and FW count */
-	out_min_count = max(out_min_count, hfi_bufreq_get_count_min(bufreq, version));
-
-	bufreq->type = buftype;
-	bufreq->region_size = 0;
-	bufreq->count_actual = 1;
-	hfi_bufreq_set_count_min(bufreq, version, 1);
-	hfi_bufreq_set_hold_count(bufreq, version, 1);
-	bufreq->contiguous = 1;
-	bufreq->alignment = 256;
-
-	if (buftype == HFI_BUFFER_INPUT) {
-		hfi_bufreq_set_count_min(bufreq, version, MIN_INPUT_BUFFERS);
-		bufreq->size =
-			calculate_dec_input_frame_size(width, height, codec,
-						       max_mbs_per_frame,
-						       buffer_size_limit);
-	} else if (buftype == HFI_BUFFER_OUTPUT || buftype == HFI_BUFFER_OUTPUT2) {
-		hfi_bufreq_set_count_min(bufreq, version, out_min_count);
-		bufreq->size =
-			venus_helper_get_framesz_raw(params->hfi_color_fmt,
-						     out_width, out_height);
-		if (buftype == HFI_BUFFER_OUTPUT &&
-		    params->dec.is_secondary_output)
-			bufreq->size =
-				venus_helper_get_framesz_raw(params->hfi_dpb_color_fmt,
-							     out_width, out_height);
-	} else if (buftype == HFI_BUFFER_INTERNAL_SCRATCH(version)) {
-		bufreq->size = dec_ops->scratch(width, height, is_interlaced);
-	} else if (buftype == HFI_BUFFER_INTERNAL_SCRATCH_1(version)) {
-		bufreq->size = dec_ops->scratch1(width, height, VB2_MAX_FRAME,
-						 is_secondary_output,
-						 num_vpp_pipes);
-	} else if (buftype == HFI_BUFFER_INTERNAL_PERSIST_1) {
-		bufreq->size = dec_ops->persist1();
-	} else {
-		bufreq->size = 0;
-	}
-
-	return 0;
-}
-
-static int bufreq_enc(struct hfi_plat_buffers_params *params, u32 buftype,
-		      struct hfi_buffer_requirements *bufreq)
-{
-	enum hfi_version version = params->version;
-	const struct enc_bufsize_ops *enc_ops;
-	u32 width = params->width;
-	u32 height = params->height;
-	bool is_tenbit = params->enc.is_tenbit;
-	u32 num_bframes = params->enc.num_b_frames;
-	u32 codec = params->codec;
-	u32 work_mode = params->enc.work_mode;
-	u32 rc_type = params->enc.rc_type;
-	u32 num_vpp_pipes = params->num_vpp_pipes;
-	u32 num_ref, count_min;
-
-	switch (codec) {
-	case V4L2_PIX_FMT_H264:
-		enc_ops = &enc_h264_ops;
-		break;
-	case V4L2_PIX_FMT_HEVC:
-		enc_ops = &enc_h265_ops;
-		break;
-	case V4L2_PIX_FMT_VP8:
-		enc_ops = &enc_vp8_ops;
-		break;
-	default:
-		return -EINVAL;
-	}
-
-	num_ref = num_bframes > 0 ? num_bframes + 1 : 1;
-
-	bufreq->type = buftype;
-	bufreq->region_size = 0;
-	bufreq->count_actual = 1;
-	hfi_bufreq_set_count_min(bufreq, version, 1);
-	hfi_bufreq_set_hold_count(bufreq, version, 1);
-	bufreq->contiguous = 1;
-	bufreq->alignment = 256;
-
-	if (buftype == HFI_BUFFER_INPUT) {
-		hfi_bufreq_set_count_min(bufreq, version, MIN_INPUT_BUFFERS);
-		bufreq->size =
-			venus_helper_get_framesz_raw(params->hfi_color_fmt,
-						     width, height);
-	} else if (buftype == HFI_BUFFER_OUTPUT ||
-		   buftype == HFI_BUFFER_OUTPUT2) {
-		count_min = output_buffer_count(VIDC_SESSION_TYPE_ENC, codec);
-		hfi_bufreq_set_count_min(bufreq, version, count_min);
-		bufreq->size = calculate_enc_output_frame_size(width, height,
-							       rc_type);
-	} else if (buftype == HFI_BUFFER_INTERNAL_SCRATCH(version)) {
-		bufreq->size = enc_ops->scratch(width, height, work_mode,
-						num_vpp_pipes, rc_type);
-	} else if (buftype == HFI_BUFFER_INTERNAL_SCRATCH_1(version)) {
-		bufreq->size = enc_ops->scratch1(width, height, num_ref,
-						 is_tenbit, num_vpp_pipes);
-	} else if (buftype == HFI_BUFFER_INTERNAL_SCRATCH_2(version)) {
-		bufreq->size = enc_ops->scratch2(width, height, num_ref,
-						 is_tenbit);
-	} else if (buftype == HFI_BUFFER_INTERNAL_PERSIST) {
-		bufreq->size = enc_ops->persist();
-	} else {
-		bufreq->size = 0;
-	}
-
-	return 0;
-}
-
-int hfi_plat_bufreq_v6(struct hfi_plat_buffers_params *params, u32 session_type,
-		       u32 buftype, struct hfi_buffer_requirements *bufreq)
-{
-	if (session_type == VIDC_SESSION_TYPE_DEC)
-		return bufreq_dec(params, buftype, bufreq);
-	else
-		return bufreq_enc(params, buftype, bufreq);
-}
diff --git a/drivers/media/platform/qcom/venus/hfi_platform.c b/drivers/media/platform/qcom/venus/hfi_platform.c
index f19572ab1d16..d557755a0eb5 100644
--- a/drivers/media/platform/qcom/venus/hfi_platform.c
+++ b/drivers/media/platform/qcom/venus/hfi_platform.c
@@ -9,8 +9,6 @@ const struct hfi_platform *hfi_platform_get(enum hfi_version version)
 	switch (version) {
 	case HFI_VERSION_4XX:
 		return &hfi_plat_v4;
-	case HFI_VERSION_6XX:
-		return &hfi_plat_v6;
 	default:
 		break;
 	}
diff --git a/drivers/media/platform/qcom/venus/hfi_platform.h b/drivers/media/platform/qcom/venus/hfi_platform.h
index a0b6d19f3e1a..91f95bc895af 100644
--- a/drivers/media/platform/qcom/venus/hfi_platform.h
+++ b/drivers/media/platform/qcom/venus/hfi_platform.h
@@ -10,7 +10,6 @@
 #include <linux/videodev2.h>
 
 #include "hfi.h"
-#include "hfi_plat_bufs.h"
 #include "hfi_helper.h"
 
 #define MAX_PLANES		4
@@ -57,12 +56,9 @@ struct hfi_platform {
 		       u32 *dec_codecs, u32 *count);
 	const struct hfi_plat_caps *(*capabilities)(struct venus_core *core,
 						    unsigned int *entries);
-	int (*bufreq)(struct hfi_plat_buffers_params *params, u32 session_type,
-		      u32 buftype, struct hfi_buffer_requirements *bufreq);
 };
 
 extern const struct hfi_platform hfi_plat_v4;
-extern const struct hfi_platform hfi_plat_v6;
 
 const struct hfi_platform *hfi_platform_get(enum hfi_version version);
 unsigned long hfi_platform_get_codec_vpp_freq(struct venus_core *core,
diff --git a/drivers/media/platform/qcom/venus/hfi_platform_v4.c b/drivers/media/platform/qcom/venus/hfi_platform_v4.c
index e0b3652bb440..d5264e32f863 100644
--- a/drivers/media/platform/qcom/venus/hfi_platform_v4.c
+++ b/drivers/media/platform/qcom/venus/hfi_platform_v4.c
@@ -246,128 +246,12 @@ static const struct hfi_plat_caps caps[] = {
 	.num_fmts = 4,
 } };
 
-static const struct hfi_plat_caps caps_lite[] = {
-{
-	.codec = HFI_VIDEO_CODEC_H264,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 1920, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 1920, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 8160, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 60000000, 1 },
-	.caps[4] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 244800, 1},
-	.caps[5] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[6] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.num_caps = 7,
-	.pl[0] = { HFI_H264_PROFILE_BASELINE, HFI_H264_LEVEL_5},
-	.pl[1] = {HFI_H264_PROFILE_MAIN, HFI_H264_LEVEL_5},
-	.pl[2] = {HFI_H264_PROFILE_HIGH, HFI_H264_LEVEL_5},
-	.pl[3] = {HFI_H264_PROFILE_CONSTRAINED_BASE, HFI_H264_LEVEL_5},
-	.pl[4] = {HFI_H264_PROFILE_CONSTRAINED_HIGH, HFI_H264_LEVEL_5},
-	.num_pl = 5,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_HEVC,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 1920, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 1920, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 8160, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 60000000, 1 },
-	.caps[4] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 244800, 1},
-	.caps[5] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[6] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.num_caps = 7,
-	.pl[0] = {HFI_HEVC_PROFILE_MAIN, HFI_HEVC_LEVEL_5 | HFI_HEVC_TIER_HIGH0 << 28 },
-	.pl[1] = {HFI_HEVC_PROFILE_MAIN10, HFI_HEVC_LEVEL_5 | HFI_HEVC_TIER_HIGH0 << 28 },
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_VP9,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 1920, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 1920, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 8160, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 60000000, 1 },
-	.caps[4] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 244800, 1},
-	.caps[5] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[6] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.num_caps = 7,
-	.pl[0] = {HFI_VP9_PROFILE_P0, 200},
-	.pl[1] = {HFI_VP9_PROFILE_P2_10B, 200},
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_H264,
-	.domain = VIDC_SESSION_TYPE_ENC,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 1920, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 1920, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 8160, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 60000000, 1 },
-	.caps[4] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 244800, 1},
-	.caps[5] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[6] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[7] = {HFI_CAPABILITY_HIER_P_NUM_ENH_LAYERS, 0, 6, 1},
-	.caps[8] = {HFI_CAPABILITY_ENC_LTR_COUNT, 0, 4, 1},
-	.caps[9] = {HFI_CAPABILITY_MBS_PER_SECOND_POWERSAVE, 0, 244800, 1},
-	.caps[10] = {HFI_CAPABILITY_I_FRAME_QP, 0, 51, 1},
-	.caps[11] = {HFI_CAPABILITY_P_FRAME_QP, 0, 51, 1},
-	.caps[12] = {HFI_CAPABILITY_B_FRAME_QP, 0, 51, 1},
-	.caps[13] = {HFI_CAPABILITY_SLICE_BYTE, 1, 10, 1},
-	.caps[14] = {HFI_CAPABILITY_SLICE_MB, 1, 10, 1},
-	.num_caps = 15,
-	.pl[0] = {HFI_H264_PROFILE_BASELINE, HFI_H264_LEVEL_5},
-	.pl[1] = {HFI_H264_PROFILE_MAIN, HFI_H264_LEVEL_5},
-	.pl[2] = {HFI_H264_PROFILE_HIGH, HFI_H264_LEVEL_5},
-	.pl[3] = {HFI_H264_PROFILE_CONSTRAINED_BASE, HFI_H264_LEVEL_5},
-	.pl[4] = {HFI_H264_PROFILE_CONSTRAINED_HIGH, HFI_H264_LEVEL_5},
-	.num_pl = 5,
-	.fmts[0] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12},
-	.fmts[1] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.num_fmts = 2,
-}, {
-	.codec = HFI_VIDEO_CODEC_HEVC,
-	.domain = VIDC_SESSION_TYPE_ENC,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 1920, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 1920, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 8160, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 60000000, 1 },
-	.caps[4] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 244800, 1},
-	.caps[5] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[6] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[7] = {HFI_CAPABILITY_HIER_P_NUM_ENH_LAYERS, 0, 6, 1},
-	.caps[8] = {HFI_CAPABILITY_ENC_LTR_COUNT, 0, 4, 1},
-	.caps[9] = {HFI_CAPABILITY_MBS_PER_SECOND_POWERSAVE, 0, 244800, 1},
-	.caps[10] = {HFI_CAPABILITY_I_FRAME_QP, 0, 51, 1},
-	.caps[11] = {HFI_CAPABILITY_P_FRAME_QP, 0, 51, 1},
-	.caps[12] = {HFI_CAPABILITY_B_FRAME_QP, 0, 51, 1},
-	.caps[13] = {HFI_CAPABILITY_SLICE_BYTE, 1, 10, 1},
-	.caps[14] = {HFI_CAPABILITY_SLICE_MB, 1, 10, 1},
-	.num_caps = 15,
-	.pl[0] = {HFI_HEVC_PROFILE_MAIN, HFI_HEVC_LEVEL_5 | HFI_HEVC_TIER_HIGH0},
-	.pl[1] = {HFI_HEVC_PROFILE_MAIN10, HFI_HEVC_LEVEL_5 | HFI_HEVC_TIER_HIGH0},
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12},
-	.fmts[1] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.num_fmts = 2,
-} };
-
 static const struct hfi_plat_caps *get_capabilities(struct venus_core *core,
 						    unsigned int *entries)
 {
-	*entries = is_lite(core) ? ARRAY_SIZE(caps_lite) : ARRAY_SIZE(caps);
+	*entries = ARRAY_SIZE(caps);
 
-	return is_lite(core) ? caps_lite : caps;
+	return caps;
 }
 
 static void get_codecs(struct venus_core *core,
@@ -403,29 +287,13 @@ static const struct hfi_platform_codec_freq_data codec_freq_data[] =  {
 	{ V4L2_PIX_FMT_VP9, VIDC_SESSION_TYPE_DEC, 200, 10, 200 },
 };
 
-static const struct hfi_platform_codec_freq_data codec_freq_data_lite[] = {
-	{ V4L2_PIX_FMT_H264, VIDC_SESSION_TYPE_DEC, 440, 0, 440 },
-	{ V4L2_PIX_FMT_HEVC, VIDC_SESSION_TYPE_DEC, 440, 0, 440 },
-	{ V4L2_PIX_FMT_VP9, VIDC_SESSION_TYPE_DEC, 440, 0, 440 },
-	{ V4L2_PIX_FMT_H264, VIDC_SESSION_TYPE_ENC, 675, 0, 675 },
-	{ V4L2_PIX_FMT_HEVC, VIDC_SESSION_TYPE_ENC, 675, 0, 675 },
-};
-
 static const struct hfi_platform_codec_freq_data *
 get_codec_freq_data(struct venus_core *core, u32 session_type, u32 pixfmt)
 {
-	const struct hfi_platform_codec_freq_data *data;
-	unsigned int i, data_size;
+	const struct hfi_platform_codec_freq_data *data = codec_freq_data;
+	unsigned int i, data_size = ARRAY_SIZE(codec_freq_data);
 	const struct hfi_platform_codec_freq_data *found = NULL;
 
-	if (is_lite(core)) {
-		data = codec_freq_data_lite;
-		data_size = ARRAY_SIZE(codec_freq_data_lite);
-	} else {
-		data = codec_freq_data;
-		data_size = ARRAY_SIZE(codec_freq_data);
-	}
-
 	for (i = 0; i < data_size; i++) {
 		if (data[i].pixfmt == pixfmt && data[i].session_type == session_type) {
 			found = &data[i];
diff --git a/drivers/media/platform/qcom/venus/hfi_platform_v6.c b/drivers/media/platform/qcom/venus/hfi_platform_v6.c
deleted file mode 100644
index fb8d10ab3404..000000000000
--- a/drivers/media/platform/qcom/venus/hfi_platform_v6.c
+++ /dev/null
@@ -1,347 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (c) 2020, The Linux Foundation. All rights reserved.
- */
-#include "core.h"
-#include "hfi_platform.h"
-
-static const struct hfi_plat_caps caps[] = {
-{
-	.codec = HFI_VIDEO_CODEC_H264,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 8192, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 8192, 1},
-	/* ((5760 * 2880) / 256) */
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 138240, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 220000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 65536, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 65536, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 7833600, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 960, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.num_caps = 9,
-	.pl[0] = {HFI_H264_PROFILE_BASELINE, HFI_H264_LEVEL_52},
-	.pl[1] = {HFI_H264_PROFILE_MAIN, HFI_H264_LEVEL_52},
-	.pl[2] = {HFI_H264_PROFILE_HIGH, HFI_H264_LEVEL_52},
-	.pl[3] = {HFI_H264_PROFILE_CONSTRAINED_BASE, HFI_H264_LEVEL_52},
-	.pl[4] = {HFI_H264_PROFILE_CONSTRAINED_HIGH, HFI_H264_LEVEL_52},
-	.num_pl = 5,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_HEVC,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 8192, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 8192, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 138240, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 220000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 65536, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 65536, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 7833600, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 960, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 3, 1},
-	.num_caps = 10,
-	.pl[0] = {HFI_HEVC_PROFILE_MAIN, HFI_HEVC_LEVEL_6 | HFI_HEVC_TIER_HIGH0},
-	.pl[1] = {HFI_HEVC_PROFILE_MAIN10, HFI_HEVC_LEVEL_6 | HFI_HEVC_TIER_HIGH0},
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[4] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.fmts[5] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_P010},
-	.fmts[6] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.num_fmts = 7,
-}, {
-	.codec = HFI_VIDEO_CODEC_VP8,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 4096, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 4096, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 36864, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 100000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 65536, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 65536, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 4423680, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 3, 1},
-	.num_caps = 10,
-	.pl[0] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_0},
-	.pl[1] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_1},
-	.pl[2] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_2},
-	.pl[3] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_3},
-	.num_pl = 4,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_VP9,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 8192, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 8192, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 138240, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 220000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 65536, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 65536, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 7833600, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 960, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 3, 1},
-	.num_caps = 10,
-	.pl[0] = {HFI_VP9_PROFILE_P0, 200},
-	.pl[1] = {HFI_VP9_PROFILE_P2_10B, 200},
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[4] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.fmts[5] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_P010},
-	.fmts[6] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.num_fmts = 7,
-}, {
-	.codec = HFI_VIDEO_CODEC_MPEG2,
-	.domain = VIDC_SESSION_TYPE_DEC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 1920, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 1920, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 8160, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 40000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 65536, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 65536, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 7833600, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 30, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 1, 1},
-	.num_caps = 10,
-	.pl[0] = {HFI_MPEG2_PROFILE_SIMPLE, HFI_MPEG2_LEVEL_H14},
-	.pl[1] = {HFI_MPEG2_PROFILE_MAIN, HFI_MPEG2_LEVEL_H14},
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_OUTPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[1] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV12},
-	.fmts[3] = {HFI_BUFFER_OUTPUT2, HFI_COLOR_FORMAT_NV21},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_H264,
-	.domain = VIDC_SESSION_TYPE_ENC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 8192, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 8192, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 138240, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 220000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 8192, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 8192, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 7833600, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 960, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_PEAKBITRATE, 32000, 160000000, 1},
-	.caps[10] = {HFI_CAPABILITY_HIER_P_NUM_ENH_LAYERS, 0, 6, 1},
-	.caps[11] = {HFI_CAPABILITY_ENC_LTR_COUNT, 0, 2, 1},
-	.caps[12] = {HFI_CAPABILITY_LCU_SIZE, 16, 16, 1},
-	.caps[13] = {HFI_CAPABILITY_BFRAME, 0, 1, 1},
-	.caps[14] = {HFI_CAPABILITY_HIER_P_HYBRID_NUM_ENH_LAYERS, 0, 6, 1},
-	.caps[15] = {HFI_CAPABILITY_I_FRAME_QP, 0, 51, 1},
-	.caps[16] = {HFI_CAPABILITY_P_FRAME_QP, 0, 51, 1},
-	.caps[17] = {HFI_CAPABILITY_B_FRAME_QP, 0, 51, 1},
-	.caps[18] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 2, 1},
-	.caps[19] = {HFI_CAPABILITY_RATE_CONTROL_MODES, 0x1000001, 0x1000005, 1},
-	.caps[20] = {HFI_CAPABILITY_COLOR_SPACE_CONVERSION, 0, 2, 1},
-	.num_caps = 21,
-	.pl[0] = {HFI_H264_PROFILE_BASELINE, HFI_H264_LEVEL_52},
-	.pl[1] = {HFI_H264_PROFILE_MAIN, HFI_H264_LEVEL_52},
-	.pl[2] = {HFI_H264_PROFILE_HIGH, HFI_H264_LEVEL_52},
-	.pl[3] = {HFI_H264_PROFILE_CONSTRAINED_BASE, HFI_H264_LEVEL_52},
-	.pl[4] = {HFI_H264_PROFILE_CONSTRAINED_HIGH, HFI_H264_LEVEL_52},
-	.num_pl = 5,
-	.fmts[0] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12},
-	.fmts[1] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.fmts[3] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_P010},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_HEVC,
-	.domain = VIDC_SESSION_TYPE_ENC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 8192, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 8192, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 138240, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 160000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 8192, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 8192, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 7833600, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 960, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_PEAKBITRATE, 32000, 160000000, 1},
-	.caps[10] = {HFI_CAPABILITY_HIER_P_NUM_ENH_LAYERS, 0, 5, 1},
-	.caps[11] = {HFI_CAPABILITY_ENC_LTR_COUNT, 0, 2, 1},
-	.caps[12] = {HFI_CAPABILITY_LCU_SIZE, 32, 32, 1},
-	.caps[13] = {HFI_CAPABILITY_BFRAME, 0, 1, 1},
-	.caps[14] = {HFI_CAPABILITY_HIER_P_HYBRID_NUM_ENH_LAYERS, 0, 5, 1},
-	.caps[15] = {HFI_CAPABILITY_I_FRAME_QP, 0, 51, 1},
-	.caps[16] = {HFI_CAPABILITY_P_FRAME_QP, 0, 51, 1},
-	.caps[17] = {HFI_CAPABILITY_B_FRAME_QP, 0, 51, 1},
-	.caps[18] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 2, 1},
-	.caps[19] = {HFI_CAPABILITY_RATE_CONTROL_MODES, 0x1000001, 0x1000005, 1},
-	.caps[20] = {HFI_CAPABILITY_COLOR_SPACE_CONVERSION, 0, 2, 1},
-	.caps[21] = {HFI_CAPABILITY_ROTATION, 1, 4, 90},
-	.caps[22] = {HFI_CAPABILITY_BLUR_WIDTH, 96, 4096, 1},
-	.caps[23] = {HFI_CAPABILITY_BLUR_HEIGHT, 96, 4096, 1},
-	.num_caps = 24,
-	.pl[0] = {HFI_HEVC_PROFILE_MAIN, HFI_HEVC_LEVEL_6 | HFI_HEVC_TIER_HIGH0},
-	.pl[1] = {HFI_HEVC_PROFILE_MAIN10, HFI_HEVC_LEVEL_6 | HFI_HEVC_TIER_HIGH0},
-	.num_pl = 2,
-	.fmts[0] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12},
-	.fmts[1] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.fmts[3] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_P010},
-	.num_fmts = 4,
-}, {
-	.codec = HFI_VIDEO_CODEC_VP8,
-	.domain = VIDC_SESSION_TYPE_ENC,
-	.cap_bufs_mode_dynamic = true,
-	.caps[0] = {HFI_CAPABILITY_FRAME_WIDTH, 128, 4096, 1},
-	.caps[1] = {HFI_CAPABILITY_FRAME_HEIGHT, 128, 4096, 1},
-	.caps[2] = {HFI_CAPABILITY_MBS_PER_FRAME, 64, 36864, 1},
-	.caps[3] = {HFI_CAPABILITY_BITRATE, 1, 74000000, 1},
-	.caps[4] = {HFI_CAPABILITY_SCALE_X, 8192, 65536, 1},
-	.caps[5] = {HFI_CAPABILITY_SCALE_Y, 8192, 65536, 1},
-	.caps[6] = {HFI_CAPABILITY_MBS_PER_SECOND, 64, 4423680, 1},
-	.caps[7] = {HFI_CAPABILITY_FRAMERATE, 1, 120, 1},
-	.caps[8] = {HFI_CAPABILITY_MAX_VIDEOCORES, 0, 1, 1},
-	.caps[9] = {HFI_CAPABILITY_PEAKBITRATE, 32000, 160000000, 1},
-	.caps[10] = {HFI_CAPABILITY_HIER_P_NUM_ENH_LAYERS, 0, 3, 1},
-	.caps[11] = {HFI_CAPABILITY_ENC_LTR_COUNT, 0, 2, 1},
-	.caps[12] = {HFI_CAPABILITY_LCU_SIZE, 16, 16, 1},
-	.caps[13] = {HFI_CAPABILITY_BFRAME, 0, 0, 1},
-	.caps[14] = {HFI_CAPABILITY_HIER_P_HYBRID_NUM_ENH_LAYERS, 0, 5, 1},
-	.caps[15] = {HFI_CAPABILITY_I_FRAME_QP, 0, 127, 1},
-	.caps[16] = {HFI_CAPABILITY_P_FRAME_QP, 0, 127, 1},
-	.caps[17] = {HFI_CAPABILITY_MAX_WORKMODES, 1, 2, 1},
-	.caps[18] = {HFI_CAPABILITY_RATE_CONTROL_MODES, 0x1000001, 0x1000005, 1},
-	.caps[19] = {HFI_CAPABILITY_BLUR_WIDTH, 96, 4096, 1},
-	.caps[20] = {HFI_CAPABILITY_BLUR_HEIGHT, 96, 4096, 1},
-	.caps[21] = {HFI_CAPABILITY_COLOR_SPACE_CONVERSION, 0, 2, 1},
-	.caps[22] = {HFI_CAPABILITY_ROTATION, 1, 4, 90},
-	.num_caps = 23,
-	.pl[0] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_0},
-	.pl[1] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_1},
-	.pl[2] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_2},
-	.pl[3] = {HFI_VPX_PROFILE_MAIN, HFI_VPX_LEVEL_VERSION_3},
-	.num_pl = 4,
-	.fmts[0] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12},
-	.fmts[1] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_NV12_UBWC},
-	.fmts[2] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_YUV420_TP10_UBWC},
-	.fmts[3] = {HFI_BUFFER_INPUT, HFI_COLOR_FORMAT_P010},
-	.num_fmts = 4,
-} };
-
-static const struct hfi_plat_caps *get_capabilities(struct venus_core *core,
-						    unsigned int *entries)
-{
-	if (is_lite(core))
-		return NULL;
-
-	*entries = ARRAY_SIZE(caps);
-	return caps;
-}
-
-static void get_codecs(struct venus_core *core, u32 *enc_codecs,
-		       u32 *dec_codecs, u32 *count)
-{
-	if (is_lite(core))
-		return;
-
-	*enc_codecs = HFI_VIDEO_CODEC_H264 | HFI_VIDEO_CODEC_HEVC |
-		      HFI_VIDEO_CODEC_VP8;
-	*dec_codecs = HFI_VIDEO_CODEC_H264 | HFI_VIDEO_CODEC_HEVC |
-		      HFI_VIDEO_CODEC_VP8 | HFI_VIDEO_CODEC_VP9 |
-		      HFI_VIDEO_CODEC_MPEG2;
-	*count = 8;
-}
-
-static const struct hfi_platform_codec_freq_data codec_freq_data[] = {
-	{ V4L2_PIX_FMT_H264, VIDC_SESSION_TYPE_ENC, 675, 25, 320 },
-	{ V4L2_PIX_FMT_HEVC, VIDC_SESSION_TYPE_ENC, 675, 25, 320 },
-	{ V4L2_PIX_FMT_VP8, VIDC_SESSION_TYPE_ENC, 675, 60, 320 },
-	{ V4L2_PIX_FMT_MPEG2, VIDC_SESSION_TYPE_DEC, 200, 25, 200 },
-	{ V4L2_PIX_FMT_H264, VIDC_SESSION_TYPE_DEC, 200, 25, 200 },
-	{ V4L2_PIX_FMT_HEVC, VIDC_SESSION_TYPE_DEC, 200, 25, 200 },
-	{ V4L2_PIX_FMT_VP8, VIDC_SESSION_TYPE_DEC, 200, 60, 200 },
-	{ V4L2_PIX_FMT_VP9, VIDC_SESSION_TYPE_DEC, 200, 60, 200 },
-};
-
-static const struct hfi_platform_codec_freq_data *
-get_codec_freq_data(struct venus_core *core, u32 session_type, u32 pixfmt)
-{
-	const struct hfi_platform_codec_freq_data *data = codec_freq_data;
-	unsigned int i, data_size = ARRAY_SIZE(codec_freq_data);
-	const struct hfi_platform_codec_freq_data *found = NULL;
-
-	if (is_lite(core))
-		return NULL;
-
-	for (i = 0; i < data_size; i++) {
-		if (data[i].pixfmt == pixfmt && data[i].session_type == session_type) {
-			found = &data[i];
-			break;
-		}
-	}
-
-	return found;
-}
-
-static unsigned long codec_vpp_freq(struct venus_core *core, u32 session_type,
-				    u32 codec)
-{
-	const struct hfi_platform_codec_freq_data *data;
-
-	data = get_codec_freq_data(core, session_type, codec);
-	if (data)
-		return data->vpp_freq;
-
-	return 0;
-}
-
-static unsigned long codec_vsp_freq(struct venus_core *core, u32 session_type,
-				    u32 codec)
-{
-	const struct hfi_platform_codec_freq_data *data;
-
-	data = get_codec_freq_data(core, session_type, codec);
-	if (data)
-		return data->vsp_freq;
-
-	return 0;
-}
-
-static unsigned long codec_lp_freq(struct venus_core *core, u32 session_type,
-				   u32 codec)
-{
-	const struct hfi_platform_codec_freq_data *data;
-
-	data = get_codec_freq_data(core, session_type, codec);
-	if (data)
-		return data->low_power_freq;
-
-	return 0;
-}
-
-const struct hfi_platform hfi_plat_v6 = {
-	.codec_vpp_freq = codec_vpp_freq,
-	.codec_vsp_freq = codec_vsp_freq,
-	.codec_lp_freq = codec_lp_freq,
-	.codecs = get_codecs,
-	.capabilities = get_capabilities,
-	.bufreq = hfi_plat_bufreq_v6,
-};
diff --git a/drivers/media/platform/qcom/venus/hfi_venus.c b/drivers/media/platform/qcom/venus/hfi_venus.c
index e7e4e78a186a..6310aa83e5eb 100644
--- a/drivers/media/platform/qcom/venus/hfi_venus.c
+++ b/drivers/media/platform/qcom/venus/hfi_venus.c
@@ -380,10 +380,7 @@ static void venus_soft_int(struct venus_hfi_device *hdev)
 	void __iomem *cpu_ic_base = hdev->core->cpu_ic_base;
 	u32 clear_bit;
 
-	if (IS_V6(hdev->core) || (IS_V4(hdev->core) && is_lite(hdev->core)))
-		clear_bit = BIT(CPU_IC_SOFTINT_H2A_SHIFT_V6);
-	else
-		clear_bit = BIT(CPU_IC_SOFTINT_H2A_SHIFT);
+	clear_bit = BIT(CPU_IC_SOFTINT_H2A_SHIFT);
 
 	writel(clear_bit, cpu_ic_base + CPU_IC_SOFTINT);
 }
@@ -473,13 +470,7 @@ static int venus_boot_core(struct venus_hfi_device *hdev)
 	void __iomem *wrapper_base = hdev->core->wrapper_base;
 	int ret = 0;
 
-	if (IS_IRIS2(hdev->core) || IS_IRIS2_1(hdev->core)) {
-		mask_val = readl(wrapper_base + WRAPPER_INTR_MASK);
-		mask_val &= ~(WRAPPER_INTR_MASK_A2HWD_BASK_V6 |
-			      WRAPPER_INTR_MASK_A2HCPU_MASK);
-	} else {
-		mask_val = WRAPPER_INTR_MASK_A2HVCODEC_MASK;
-	}
+	mask_val = WRAPPER_INTR_MASK_A2HVCODEC_MASK;
 
 	writel(mask_val, wrapper_base + WRAPPER_INTR_MASK);
 	if (IS_V1(hdev->core))
@@ -501,13 +492,6 @@ static int venus_boot_core(struct venus_hfi_device *hdev)
 	if (count >= max_tries)
 		ret = -ETIMEDOUT;
 
-	if (IS_IRIS2(hdev->core) || IS_IRIS2_1(hdev->core) || IS_AR50_LITE(hdev->core)) {
-		writel(0x1, cpu_cs_base + CPU_CS_H2XSOFTINTEN_V6);
-
-		if (!IS_AR50_LITE(hdev->core))
-			writel(0x0, cpu_cs_base + CPU_CS_X2RPMH_V6);
-	}
-
 	return ret;
 }
 
@@ -564,49 +548,10 @@ static int venus_halt_axi(struct venus_hfi_device *hdev)
 {
 	void __iomem *wrapper_base = hdev->core->wrapper_base;
 	void __iomem *vbif_base = hdev->core->vbif_base;
-	void __iomem *cpu_cs_base = hdev->core->cpu_cs_base;
-	void __iomem *aon_base = hdev->core->aon_base;
 	struct device *dev = hdev->core->dev;
 	u32 val;
-	u32 mask_val;
 	int ret;
 
-	if (IS_AR50_LITE(hdev->core))
-		return 0;
-
-	if (IS_IRIS2(hdev->core) || IS_IRIS2_1(hdev->core)) {
-		writel(0x3, cpu_cs_base + CPU_CS_X2RPMH_V6);
-
-		if (IS_IRIS2_1(hdev->core))
-			goto skip_aon_mvp_noc;
-
-		writel(0x1, aon_base + AON_WRAPPER_MVP_NOC_LPI_CONTROL);
-		ret = readl_poll_timeout(aon_base + AON_WRAPPER_MVP_NOC_LPI_STATUS,
-					 val,
-					 val & BIT(0),
-					 POLL_INTERVAL_US,
-					 VBIF_AXI_HALT_ACK_TIMEOUT_US);
-		if (ret)
-			return -ETIMEDOUT;
-
-skip_aon_mvp_noc:
-		mask_val = (BIT(2) | BIT(1) | BIT(0));
-		writel(mask_val, wrapper_base + WRAPPER_DEBUG_BRIDGE_LPI_CONTROL_V6);
-
-		writel(0x00, wrapper_base + WRAPPER_DEBUG_BRIDGE_LPI_CONTROL_V6);
-		ret = readl_poll_timeout(wrapper_base + WRAPPER_DEBUG_BRIDGE_LPI_STATUS_V6,
-					 val,
-					 val == 0,
-					 POLL_INTERVAL_US,
-					 VBIF_AXI_HALT_ACK_TIMEOUT_US);
-
-		if (ret) {
-			dev_err(dev, "DBLP Release: lpi_status %x\n", val);
-			return -ETIMEDOUT;
-		}
-		return 0;
-	}
-
 	if (IS_V4(hdev->core)) {
 		val = readl(wrapper_base + WRAPPER_CPU_AXI_HALT);
 		val |= WRAPPER_CPU_AXI_HALT_HALT;
@@ -910,24 +855,6 @@ static int venus_sys_set_power_control(struct venus_hfi_device *hdev,
 	return venus_iface_cmdq_write(hdev, pkt, false);
 }
 
-static int venus_sys_set_ubwc_config(struct venus_hfi_device *hdev)
-{
-	struct hfi_sys_set_property_pkt *pkt;
-	u8 packet[IFACEQ_VAR_SMALL_PKT_SIZE];
-	const struct venus_resources *res = hdev->core->res;
-	int ret;
-
-	pkt = (struct hfi_sys_set_property_pkt *)packet;
-
-	pkt_sys_ubwc_config(pkt, res->ubwc_conf);
-
-	ret = venus_iface_cmdq_write(hdev, pkt, false);
-	if (ret)
-		return ret;
-
-	return 0;
-}
-
 static int venus_get_queue_size(struct venus_hfi_device *hdev,
 				unsigned int index)
 {
@@ -946,7 +873,6 @@ static int venus_get_queue_size(struct venus_hfi_device *hdev,
 static int venus_sys_set_default_properties(struct venus_hfi_device *hdev)
 {
 	struct device *dev = hdev->core->dev;
-	const struct venus_resources *res = hdev->core->res;
 	int ret;
 
 	ret = venus_sys_set_debug(hdev, venus_fw_debug);
@@ -965,13 +891,6 @@ static int venus_sys_set_default_properties(struct venus_hfi_device *hdev)
 		dev_warn(dev, "setting hw power collapse ON failed (%d)\n",
 			 ret);
 
-	/* For specific venus core, it is mandatory to set the UBWC configuration */
-	if (res->ubwc_conf) {
-		ret = venus_sys_set_ubwc_config(hdev);
-		if (ret)
-			dev_warn(dev, "setting ubwc config failed (%d)\n", ret);
-	}
-
 	return ret;
 }
 
@@ -1144,25 +1063,13 @@ static irqreturn_t venus_isr(struct venus_core *core)
 
 	status = readl(wrapper_base + WRAPPER_INTR_STATUS);
 
-	if (IS_AR50_LITE(core)) {
-		if (status & WRAPPER_INTR_STATUS_A2H_MASK ||
-		    status & WRAPPER_INTR_STATUS_A2HWD_MASK_V4_LITE ||
-		    status & CPU_CS_SCIACMDARG0_INIT_IDLE_MSG_MASK)
-			hdev->irq_status = status;
-	} else if (IS_IRIS2(core) || IS_IRIS2_1(core)) {
-		if (status & WRAPPER_INTR_STATUS_A2H_MASK ||
-		    status & WRAPPER_INTR_STATUS_A2HWD_MASK_V6 ||
-		    status & CPU_CS_SCIACMDARG0_INIT_IDLE_MSG_MASK)
-			hdev->irq_status = status;
-	} else {
-		if (status & WRAPPER_INTR_STATUS_A2H_MASK ||
-		    status & WRAPPER_INTR_STATUS_A2HWD_MASK ||
-		    status & CPU_CS_SCIACMDARG0_INIT_IDLE_MSG_MASK)
-			hdev->irq_status = status;
-	}
+	if (status & WRAPPER_INTR_STATUS_A2H_MASK ||
+	    status & WRAPPER_INTR_STATUS_A2HWD_MASK ||
+	    status & CPU_CS_SCIACMDARG0_INIT_IDLE_MSG_MASK)
+		hdev->irq_status = status;
+
 	writel(1, cpu_cs_base + CPU_CS_A2HSOFTINTCLR);
-	if (!(IS_IRIS2(core) || IS_IRIS2_1(core) || IS_AR50_LITE(core)))
-		writel(status, wrapper_base + WRAPPER_INTR_CLEAR);
+	writel(status, wrapper_base + WRAPPER_INTR_CLEAR);
 
 	return IRQ_WAKE_THREAD;
 }
@@ -1542,14 +1449,10 @@ static int venus_suspend_1xx(struct venus_core *core)
 static bool venus_cpu_and_video_core_idle(struct venus_hfi_device *hdev)
 {
 	void __iomem *wrapper_base = hdev->core->wrapper_base;
-	void __iomem *wrapper_tz_base = hdev->core->wrapper_tz_base;
 	void __iomem *cpu_cs_base = hdev->core->cpu_cs_base;
 	u32 ctrl_status, cpu_status;
 
-	if (IS_IRIS2(hdev->core) || IS_IRIS2_1(hdev->core) || IS_AR50_LITE(hdev->core))
-		cpu_status = readl(wrapper_tz_base + WRAPPER_TZ_CPU_STATUS_V6);
-	else
-		cpu_status = readl(wrapper_base + WRAPPER_CPU_STATUS);
+	cpu_status = readl(wrapper_base + WRAPPER_CPU_STATUS);
 	ctrl_status = readl(cpu_cs_base + CPU_CS_SCIACMDARG0);
 
 	if (cpu_status & WRAPPER_CPU_STATUS_WFI &&
@@ -1562,14 +1465,10 @@ static bool venus_cpu_and_video_core_idle(struct venus_hfi_device *hdev)
 static bool venus_cpu_idle_and_pc_ready(struct venus_hfi_device *hdev)
 {
 	void __iomem *wrapper_base = hdev->core->wrapper_base;
-	void __iomem *wrapper_tz_base = hdev->core->wrapper_tz_base;
 	void __iomem *cpu_cs_base = hdev->core->cpu_cs_base;
 	u32 ctrl_status, cpu_status;
 
-	if (IS_IRIS2(hdev->core) || IS_IRIS2_1(hdev->core) || IS_AR50_LITE(hdev->core))
-		cpu_status = readl(wrapper_tz_base + WRAPPER_TZ_CPU_STATUS_V6);
-	else
-		cpu_status = readl(wrapper_base + WRAPPER_CPU_STATUS);
+	cpu_status = readl(wrapper_base + WRAPPER_CPU_STATUS);
 	ctrl_status = readl(cpu_cs_base + CPU_CS_SCIACMDARG0);
 
 	if (cpu_status & WRAPPER_CPU_STATUS_WFI &&
@@ -1649,7 +1548,7 @@ static int venus_suspend_3xx(struct venus_core *core)
 
 static int venus_suspend(struct venus_core *core)
 {
-	if (IS_V3(core) || IS_V4(core) || IS_V6(core))
+	if (IS_V3(core) || IS_V4(core))
 		return venus_suspend_3xx(core);
 
 	return venus_suspend_1xx(core);
diff --git a/drivers/media/platform/qcom/venus/hfi_venus_io.h b/drivers/media/platform/qcom/venus/hfi_venus_io.h
index f2c3064c44ae..4c392b67252c 100644
--- a/drivers/media/platform/qcom/venus/hfi_venus_io.h
+++ b/drivers/media/platform/qcom/venus/hfi_venus_io.h
@@ -19,9 +19,6 @@
 
 #define CPU_CS_BASE				(CPU_BASE + 0x12000)
 #define CPU_IC_BASE				(CPU_BASE + 0x1f000)
-#define CPU_BASE_V6				0xa0000
-#define CPU_CS_BASE_V6				CPU_BASE_V6
-#define CPU_IC_BASE_V6				(CPU_BASE_V6 + 0x138)
 
 #define CPU_CS_A2HSOFTINTCLR			0x1c
 
@@ -51,33 +48,17 @@
 /* Venus cpu */
 #define CPU_CS_SCIACMDARG3			0x58
 
-#define CPU_CS_VCICMD				0x20
-#define CPU_CS_VCICMD_ARP_OFF			BIT(0)
-
 #define SFR_ADDR				0x5c
 #define MMAP_ADDR				0x60
 #define UC_REGION_ADDR				0x64
 #define UC_REGION_SIZE				0x68
 
-#define CPU_CS_H2XSOFTINTEN_V6			0x148
-
-#define CPU_CS_X2RPMH_V6			0x168
-#define CPU_CS_X2RPMH_MASK0_BMSK_V6		0x1
-#define CPU_CS_X2RPMH_MASK0_SHFT_V6		0x0
-#define CPU_CS_X2RPMH_MASK1_BMSK_V6		0x2
-#define CPU_CS_X2RPMH_MASK1_SHFT_V6		0x1
-#define CPU_CS_X2RPMH_SWOVERRIDE_BMSK_V6	0x4
-#define CPU_CS_X2RPMH_SWOVERRIDE_SHFT_V6	0x3
-
 /* Relative to CPU_IC_BASE */
 #define CPU_IC_SOFTINT				0x18
-#define CPU_IC_SOFTINT_V6			0x150
 #define CPU_IC_SOFTINT_H2A_MASK			0x8000
 #define CPU_IC_SOFTINT_H2A_SHIFT		0xf
-#define CPU_IC_SOFTINT_H2A_SHIFT_V6		0x0
 
 /* Venus wrapper */
-#define WRAPPER_BASE_V6				0x000b0000
 #define WRAPPER_BASE				0x000e0000
 
 #define WRAPPER_HW_VERSION			0x00
@@ -103,10 +84,6 @@
 #define WRAPPER_INTR_MASK_A2HCPU_MASK		0x4
 #define WRAPPER_INTR_MASK_A2HCPU_SHIFT		0x2
 
-#define WRAPPER_INTR_STATUS_A2HWD_MASK_V4_LITE	0x10
-#define WRAPPER_INTR_STATUS_A2HWD_MASK_V6	0x8
-#define WRAPPER_INTR_MASK_A2HWD_BASK_V6		0x8
-
 #define WRAPPER_INTR_CLEAR			0x14
 #define WRAPPER_INTR_CLEAR_A2HWD_MASK		0x10
 #define WRAPPER_INTR_CLEAR_A2HWD_SHIFT		0x4
@@ -116,8 +93,6 @@
 #define WRAPPER_POWER_STATUS			0x44
 #define WRAPPER_VDEC_VCODEC_POWER_CONTROL	0x48
 #define WRAPPER_VENC_VCODEC_POWER_CONTROL	0x4c
-#define WRAPPER_DEBUG_BRIDGE_LPI_CONTROL_V6	0x54
-#define WRAPPER_DEBUG_BRIDGE_LPI_STATUS_V6	0x58
 #define WRAPPER_VDEC_VENC_AHB_BRIDGE_SYNC_RESET	0x64
 
 #define WRAPPER_CPU_CLOCK_CONFIG		0x2000
@@ -146,19 +121,4 @@
 #define WRAPPER_VCODEC1_MMCC_POWER_STATUS	0x110
 #define WRAPPER_VCODEC1_MMCC_POWER_CONTROL	0x114
 
-/* Venus 6xx */
-#define WRAPPER_CORE_POWER_STATUS_V6		0x80
-#define WRAPPER_CORE_POWER_CONTROL_V6		0x84
-
-/* Wrapper TZ 6xx */
-#define WRAPPER_TZ_BASE_V6			0x000c0000
-#define WRAPPER_TZ_CPU_STATUS_V6		0x10
-#define WRAPPER_TZ_XTSS_SW_RESET		0x1000
-#define WRAPPER_XTSS_SW_RESET_BIT		BIT(0)
-
-/* Venus AON */
-#define AON_BASE_V6				0x000e0000
-#define AON_WRAPPER_MVP_NOC_LPI_CONTROL		0x00
-#define AON_WRAPPER_MVP_NOC_LPI_STATUS		0x04
-
 #endif
diff --git a/drivers/media/platform/qcom/venus/pm_helpers.c b/drivers/media/platform/qcom/venus/pm_helpers.c
index e88e66be4f6d..f89b664d0f01 100644
--- a/drivers/media/platform/qcom/venus/pm_helpers.c
+++ b/drivers/media/platform/qcom/venus/pm_helpers.c
@@ -40,31 +40,11 @@ static int core_clks_get(struct venus_core *core)
 
 static int core_clks_enable(struct venus_core *core)
 {
-	const struct freq_tbl *freq_tbl = core->res->freq_tbl;
-	unsigned int freq_tbl_size = core->res->freq_tbl_size;
 	const struct venus_resources *res = core->res;
-	struct device *dev = core->dev;
-	unsigned long freq = 0;
-	struct dev_pm_opp *opp;
 	unsigned int i;
 	int ret;
 
-	opp = dev_pm_opp_find_freq_ceil(dev, &freq);
-	if (IS_ERR(opp)) {
-		if (!freq_tbl)
-			return -ENODEV;
-		freq = freq_tbl[freq_tbl_size - 1].freq;
-	} else {
-		dev_pm_opp_put(opp);
-	}
-
 	for (i = 0; i < res->clks_num; i++) {
-		if (IS_V6(core) || (IS_V4(core) && is_lite(core))) {
-			ret = clk_set_rate(core->clks[i], freq);
-			if (ret)
-				goto err;
-		}
-
 		ret = clk_prepare_enable(core->clks[i]);
 		if (ret)
 			goto err;
@@ -678,7 +658,6 @@ static int poweron_coreid(struct venus_core *core, unsigned int coreid_mask)
 static inline int power_save_mode_enable(struct venus_inst *inst,
 					 bool enable)
 {
-	struct venc_controls *enc_ctr = &inst->controls.enc;
 	const u32 ptype = HFI_PROPERTY_CONFIG_VENC_PERF_MODE;
 	u32 venc_mode;
 	int ret = 0;
@@ -686,9 +665,6 @@ static inline int power_save_mode_enable(struct venus_inst *inst,
 	if (inst->session_type != VIDC_SESSION_TYPE_ENC)
 		return 0;
 
-	if (enc_ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
-		enable = false;
-
 	venc_mode = enable ? HFI_VENC_PERFMODE_POWER_SAVE :
 		HFI_VENC_PERFMODE_MAX_QUALITY;
 
@@ -1325,7 +1301,6 @@ const struct venus_pm_ops *venus_pm_get(enum hfi_version version)
 	case HFI_VERSION_3XX:
 		return &pm_ops_v3;
 	case HFI_VERSION_4XX:
-	case HFI_VERSION_6XX:
 		return &pm_ops_v4;
 	}
 
diff --git a/drivers/media/platform/qcom/venus/vdec.c b/drivers/media/platform/qcom/venus/vdec.c
index 4b8bd5cda2db..b0fde0bf0018 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -573,34 +573,25 @@ vdec_decoder_cmd(struct file *file, void *fh, struct v4l2_decoder_cmd *cmd)
 		fdata.buffer_type = HFI_BUFFER_INPUT;
 		fdata.flags |= HFI_BUFFERFLAG_EOS;
 
-		/* Send NULL EOS addr for only IRIS2 (SM8250),for firmware <= 1.0.87.
-		 * SC7280 also reports "1.0.<hash>" parsed as 1.0.0; restricting to IRIS2
-		 * avoids misapplying this quirk and breaking VP9 decode on SC7280.
+		/*
+		 * Firmware may validate the address of the EOS buffer,
+		 * so hand it a real one rather than a made-up address.
 		 */
-
-		if (IS_IRIS2(inst->core) && is_fw_rev_or_older(inst->core, 1, 0, 87)) {
-			fdata.device_addr = 0;
-		} else {
-			/*
-			 * Firmware may validate the address of the EOS buffer,
-			 * so hand it a real one rather than a made-up address.
-			 */
+		if (!inst->eos_va) {
+			inst->eos_va = dma_alloc_attrs(inst->core->dev,
+						       VDEC_EOS_BUF_SIZE,
+						       &inst->eos_da,
+						       GFP_KERNEL,
+						       DMA_ATTR_NO_KERNEL_MAPPING);
 			if (!inst->eos_va) {
-				inst->eos_va = dma_alloc_attrs(inst->core->dev,
-							       VDEC_EOS_BUF_SIZE,
-							       &inst->eos_da,
-							       GFP_KERNEL,
-							       DMA_ATTR_NO_KERNEL_MAPPING);
-				if (!inst->eos_va) {
-					ret = -ENOMEM;
-					goto unlock;
-				}
+				ret = -ENOMEM;
+				goto unlock;
 			}
-
-			fdata.device_addr = inst->eos_da;
-			fdata.alloc_len = VDEC_EOS_BUF_SIZE;
 		}
 
+		fdata.device_addr = inst->eos_da;
+		fdata.alloc_len = VDEC_EOS_BUF_SIZE;
+
 		ret = hfi_session_process_buf(inst, &fdata);
 
 		if (!ret && inst->codec_state == VENUS_DEC_STATE_DECODING) {
@@ -749,19 +740,6 @@ static int vdec_set_properties(struct venus_inst *inst)
 	return 0;
 }
 
-static int vdec_set_work_route(struct venus_inst *inst)
-{
-	u32 ptype = HFI_PROPERTY_PARAM_WORK_ROUTE;
-	struct hfi_video_work_route wr;
-
-	if (!(IS_IRIS2(inst->core) || IS_IRIS2_1(inst->core)))
-		return 0;
-
-	wr.video_work_route = inst->core->res->num_vpp_pipes;
-
-	return hfi_session_set_property(inst, ptype, &wr);
-}
-
 #define is_ubwc_fmt(fmt) (!!((fmt) & HFI_COLOR_FORMAT_UBWC_BASE))
 #define is_10bit_ubwc_fmt(fmt) (!!((fmt) & HFI_COLOR_FORMAT_10_BIT_BASE & \
 				 HFI_COLOR_FORMAT_UBWC_BASE))
@@ -794,8 +772,8 @@ static int vdec_output_conf(struct venus_inst *inst)
 	if (width > 1920 && height > ALIGN(1080, 32))
 		ubwc = true;
 
-	/* For Venus v4/v6 UBWC format is mandatory */
-	if (IS_V4(core) || IS_V6(core))
+	/* For Venus v4 UBWC format is mandatory */
+	if (IS_V4(core))
 		ubwc = true;
 
 	ret = venus_helper_get_out_fmts(inst, inst->fmt_cap->pixfmt, &out_fmt,
@@ -830,10 +808,6 @@ static int vdec_output_conf(struct venus_inst *inst)
 	if (ret)
 		return ret;
 
-	ret = venus_helper_set_format_constraints(inst);
-	if (ret)
-		return ret;
-
 	if (inst->dpb_fmt) {
 		ret = venus_helper_set_multistream(inst, false, true);
 		if (ret)
@@ -850,7 +824,7 @@ static int vdec_output_conf(struct venus_inst *inst)
 			return ret;
 	}
 
-	if (IS_V3(core) || IS_V4(core) || IS_V6(core)) {
+	if (IS_V3(core) || IS_V4(core)) {
 		ret = venus_helper_get_bufreq(inst, HFI_BUFFER_OUTPUT, &bufreq);
 		if (ret)
 			return ret;
@@ -1190,10 +1164,6 @@ static int vdec_start_output(struct venus_inst *inst)
 	if (ret)
 		return ret;
 
-	ret = vdec_set_work_route(inst);
-	if (ret)
-		return ret;
-
 	ret = vdec_output_conf(inst);
 	if (ret)
 		return ret;
@@ -1551,11 +1521,6 @@ static void vdec_event_change(struct venus_inst *inst,
 		inst->crop.height = ev_data->height;
 	}
 
-	inst->fw_min_cnt = ev_data->buf_count;
-	/* overwriting this to 11 for vp9 due to fw bug */
-	if (inst->hfi_codec == HFI_VIDEO_CODEC_VP9)
-		inst->fw_min_cnt = 11;
-
 	inst->out_width = ev_data->width;
 	inst->out_height = ev_data->height;
 
@@ -1665,7 +1630,6 @@ static void vdec_inst_init(struct venus_inst *inst)
 	inst->crop.top = 0;
 	inst->crop.width = inst->width;
 	inst->crop.height = inst->height;
-	inst->fw_min_cnt = 8;
 	inst->out_width = frame_width_min(inst);
 	inst->out_height = frame_height_min(inst);
 	inst->fps = 30;
diff --git a/drivers/media/platform/qcom/venus/venc.c b/drivers/media/platform/qcom/venus/venc.c
index 3c7c24dd7159..506866627f7b 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -827,24 +827,12 @@ static int venc_set_properties(struct venus_inst *inst)
 	else if (ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)
 		rate_control = ctr->frame_skip_mode ? HFI_RATE_CONTROL_CBR_VFR :
 						      HFI_RATE_CONTROL_CBR_CFR;
-	else if (ctr->bitrate_mode == V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)
-		rate_control = HFI_RATE_CONTROL_CQ;
 
 	ptype = HFI_PROPERTY_PARAM_VENC_RATE_CONTROL;
 	ret = hfi_session_set_property(inst, ptype, &rate_control);
 	if (ret)
 		return ret;
 
-	if (rate_control == HFI_RATE_CONTROL_CQ && ctr->const_quality) {
-		struct hfi_heic_frame_quality quality = {};
-
-		ptype = HFI_PROPERTY_CONFIG_HEIC_FRAME_QUALITY;
-		quality.frame_quality = ctr->const_quality;
-		ret = hfi_session_set_property(inst, ptype, &quality);
-		if (ret)
-			return ret;
-	}
-
 	if (!ctr->layer_bitrate) {
 		if (!ctr->bitrate)
 			bitrate = 64000;
@@ -901,8 +889,7 @@ static int venc_set_properties(struct venus_inst *inst)
 	if (ret)
 		return ret;
 
-	if (inst->core->res->hfi_version == HFI_VERSION_4XX ||
-	    inst->core->res->hfi_version == HFI_VERSION_6XX) {
+	if (inst->core->res->hfi_version == HFI_VERSION_4XX) {
 		ptype = HFI_PROPERTY_PARAM_VENC_SESSION_QP_RANGE_V2;
 
 		if (inst->fmt_cap->pixfmt == V4L2_PIX_FMT_HEVC) {
diff --git a/drivers/media/platform/qcom/venus/venc_ctrls.c b/drivers/media/platform/qcom/venus/venc_ctrls.c
index 14ab8059b02b..6f28ce007203 100644
--- a/drivers/media/platform/qcom/venus/venc_ctrls.c
+++ b/drivers/media/platform/qcom/venus/venc_ctrls.c
@@ -274,9 +274,6 @@ static int venc_op_s_ctrl(struct v4l2_ctrl *ctrl)
 	case V4L2_CID_MPEG_VIDEO_FRAME_RC_ENABLE:
 		ctr->rc_enable = ctrl->val;
 		break;
-	case V4L2_CID_MPEG_VIDEO_CONSTANT_QUALITY:
-		ctr->const_quality = ctrl->val;
-		break;
 	case V4L2_CID_MPEG_VIDEO_FRAME_SKIP_MODE:
 		ctr->frame_skip_mode = ctrl->val;
 		break;
@@ -444,8 +441,7 @@ int venc_ctrl_init(struct venus_inst *inst)
 		V4L2_CID_MPEG_VIDEO_BITRATE_MODE,
 		V4L2_MPEG_VIDEO_BITRATE_MODE_CBR,
 		~((1 << V4L2_MPEG_VIDEO_BITRATE_MODE_VBR) |
-		  (1 << V4L2_MPEG_VIDEO_BITRATE_MODE_CBR) |
-		  (1 << V4L2_MPEG_VIDEO_BITRATE_MODE_CQ)),
+		  (1 << V4L2_MPEG_VIDEO_BITRATE_MODE_CBR)),
 		V4L2_MPEG_VIDEO_BITRATE_MODE_VBR);
 
 	v4l2_ctrl_new_std_menu(&inst->ctrl_handler, &venc_ctrl_ops,
@@ -631,9 +627,6 @@ int venc_ctrl_init(struct venus_inst *inst)
 	v4l2_ctrl_new_std(&inst->ctrl_handler, &venc_ctrl_ops,
 			  V4L2_CID_MPEG_VIDEO_FRAME_RC_ENABLE, 0, 1, 1, 1);
 
-	v4l2_ctrl_new_std(&inst->ctrl_handler, &venc_ctrl_ops,
-			  V4L2_CID_MPEG_VIDEO_CONSTANT_QUALITY, 0, 100, 1, 0);
-
 	v4l2_ctrl_new_std_menu(&inst->ctrl_handler, &venc_ctrl_ops,
 			       V4L2_CID_MPEG_VIDEO_FRAME_SKIP_MODE,
 			       V4L2_MPEG_VIDEO_FRAME_SKIP_MODE_BUF_LIMIT,
@@ -682,7 +675,7 @@ int venc_ctrl_init(struct venus_inst *inst)
 			  V4L2_CID_MPEG_VIDEO_INTRA_REFRESH_PERIOD, 0,
 			  ((4096 * 2304) >> 8), 1, 0);
 
-	if (IS_V4(inst->core) || IS_V6(inst->core)) {
+	if (IS_V4(inst->core)) {
 		v4l2_ctrl_new_std_menu(&inst->ctrl_handler, &venc_ctrl_ops,
 				       V4L2_CID_MPEG_VIDEO_H264_HIERARCHICAL_CODING_TYPE,
 				       V4L2_MPEG_VIDEO_H264_HIERARCHICAL_CODING_P,

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20260612-iris-drop-venus-4fde655d2c05

Best regards,
--  
With best wishes
Dmitry

