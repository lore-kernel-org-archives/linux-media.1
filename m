Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314921;
	b=Yd3xyjId8zR211z61xHpG9ueMmIvJgH3Ae0tOn88nLMDPYwoaBY8VlpT+n9Co+NMcD/S
	 HSZ8Cm7awz4ip+m6FopfJytfmFxSnQAWRA60d3yBljRV42Z7Co4GZRU/sDEwjwqnPQkeb
	 ANX5BmLTneqzRTAVMcmXPqjn58ShjPSC3oD7HjgK9WQp4Btr8MSgbjCi0mRBqiYpm8LGF
	 ffQTvc/JbTGh44WaloXXpI6fvG80lZtZ+U5IQpRTcEHjDlqK83xalQr/An/v7Bppa3AYE
	 t1bKhb538oaWFhq0leBVCyYKB+tz/puqzGXW4s2pI8cpQy2wA50FQ5VtVeoI9UMjIVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
	b=JM5777XKxiMMrycardX29iNvKKnXR4nFQYH2/k6ZurrHzS9e0KtXfEVU6i3nMfOwPsUZ
	 dyFnhx7328QK28Npa75O4fM0mSj48WukUvQX+GOS4TAbDibK6jCIElPXZKAXeiSZ4vYwF
	 fjryUkdpOnjhz/LZhAj815wSrBjJVFeSFjw1QOcUdd4xUC/fA9MJNK8TWaCCnYqwwfk7a
	 bnpLKLS1QZFnAhtB2NSlq0CMH6I7zOGks8vuf4/FarOyaPmH1/8SqhoUc6Z0Cly/a3MWM
	 GPUBIKfKJt5EULfvSG0W0cKaYiJB/XuKDPWYVxPl51rra43McliEpwyl8wAbgLhrjAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7eoHWcA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UjRPI+ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E110606A686
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E110606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y7eoHWcA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UjRPI+ab
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmMOY531622
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:21:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=vhUhg6PL9HSEFJknnCQS2c
	hwzhmuVxiVm6FmwKPSb40=; b=Y7eoHWcATU1k9HK/dxQgqZo4ci558V6AkOHRjC
	cEGSYlwV//BEYt3A9TjRIT4xGTo3xVAOwXc6j00z+gd6Bb7o4c1vtPDEDgG+mQIM
	Y7diZwv4d/9VcO+e8AIQHP2YzVGerpM+KrcP1juhcginIOtWVE0VCXzT98QO2JW/
	ndM9v7j4ogNOF/YtRRWtb+6YoXlyVCXjikC2X6D9VXSK1KSGIG/gjJgOelGk7W4Z
	/Y9tzJVDlFcdX3qrZgNXdbDuszmu4fExiHcmwiX0/bv8N4TZY2bg6jJg1dY7wKHF
	CnswCFul93Fv4eivcB29EXya+coLT9y6vi1z4aHYpcuKIYjg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395jhaw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:21:57 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-89fb6a45c48so11432765b3a.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314917; x=1796919717; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
        b=UjRPI+ab8PgXAVr09QExr4S/BqqUfgLYmq2Q8PfVAb/CpSyxQwh+7Q3Jcttq8jU9cc
         0dCWOBNhTXaDTwOqj/NP7GtsJpyI/s9w9mNXD/oZF7gAZybJzFhQilgVrIBGGFmb7hR/
         gHz+sQA02sxgxyVOJAi+ZVOjKpnFgENSJwzRu2d5FsAi1VEm/CYJO40yDF++fJoUeSFr
         b1gqVgA7NoC5Q5/ZNBBawG06L9Fgoa+XlVqVhoGbxOeWGImmoc6BLGEPX8Upg5w8HI2o
         PRm/YDrCNndKBhLLvMidfu1oQWYmKNjNBk3dAXApouUCNCyedS/YXBL33lkVwgqVMIAM
         sRRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314917; x=1796919717;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vhUhg6PL9HSEFJknnCQS2chwzhmuVxiVm6FmwKPSb40=;
        b=jUmIakjblMD0ekyBeLdzBgB8nnHUq3kIGTzAF5luamUOCMvGOU8yQjaCd4ixu9CRp4
         joBZRTO3wK8Hfhl6230HaNjEL2IiHpYtJasr90evEPf7Hue+599f8ixrzS2afjLJ4H9x
         iQ9uJ9t1RLAHcEIUE2KXl0Fo/PWKzj5POAU1vOExRWfa9nh3vdnl+qBZuT9KeI0MOT5I
         MdB/74HtlrO1ilgmfbQbP5iuq3AWIpcY1bv1sMbHpXfCq1r3ypQavzvlTCRaI2SjnFNX
         cvMWyXb8Ktf/ZY868NzZuBYEgh4hjFf6EQIq0Vf6bab4uAbMT0lRHDWi8JEYqlDmKtCh
         ouYg==
X-Forwarded-Encrypted: i=1; AL+hErGehzYt5aKaKbwRfO9hMsJJSgaWwi1fjWpfXpF63FgzY2BEburDEX214Slqh7hVQB28O9WMnQs+Pz8Xww==@vger.kernel.org
X-Gm-Message-State: APuU4Z9tQqonwt4/eIJp2EPaQtxqMed2AFdIwBMKp/UTpfDpNzE8MENU
	W0PWJU/SWnqSjwGQn4UqrSN5R6VlS6UTSHwv9vLQuZ/bMIC6An22o5xb70BZJnvQYxDAh2JyLwA
	nAXv6dqH4hS1WPjpx6nOzQ/o7SDrWKwSllR3lpEponDiW/R7xiei0piqi+FZulVbcJDkEw6c1sA
	==
X-Gm-Gg: AZFdTZe5qqJi0rLniUpcDuvtwo1ZFdHW+Mx4q/a489JTZwRqL6OponVBCB4DtbB08Ye
	csvD5x4ZdrD1wbMPMTMDTQkV+y6N3vj/Cz18LcWWBCjb7GTa5nYWje+h1MFpuJmJseckUg6dAx+
	zeRdfWrw1P6bA23k/md9gsNkz3zzdjDx23TFV5JvWcHv6HDXZg/unq7/4FSTBKvxow6EPI53+LQ
	vTrT6ipXGdEnaBzxDTk2pv7yJt2vaDkxMj+Cz75GhAHf3uODUMokPG4mKDLllvhAaVCBVTXCByl
	kTKqqh7iNzSmLACAAwFPe2IbAz7CpJAHpxikfCyYnR14r/qM0z1Ax1Bd8s8fosGIHUk1raNnieb
	Ko/teMHu2ld4tZlXbmOxzSH8P/bzyl/VhZ3NAucE28CUSEQ8S4pxcmpXQTODubao/8RSzTujrFZ
	cRgNNW
X-Received: by 2002:aa7:9067:0:b0:8dc:f1e8:5c43 with SMTP id d2e1a72fcca58-8dcf1e86a94mr2357397b3a.35.1796314916614;
        Thu, 03 Dec 2026 08:21:56 -0800 (PST)
X-Received: by 2002:aa7:9067:0:b0:8dc:f1e8:5c43 with SMTP id d2e1a72fcca58-8dcf1e86a94mr2357325b3a.35.1796314915699;
        Thu, 03 Dec 2026 08:21:55 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077a058sm24180362b3a.8.2026.12.03.08.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:21:55 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Subject: [PATCH v5 0/2] media: qcom: camss: Fix Glymur CSIPHY topology
Date: Thu, 03 Dec 2026 21:51:48 +0530
Message-Id: <20261203-glymur_camss-v5-0-960a6030ca6b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAByXEWsC/3XOwYrCMBAG4FeRnI10kmliPPkeyyLJNNGAtZrYo
 kjffaN72FK2l4F/YL75Xyz7FH1mu9WLJT/EHLtLCfV6xehkL0fPY1MyE5VQAJXgx/Oz7dOBbJs
 zBwpbGdAi6sDKyTX5EB8f7uv7Nyd/64t6/1ueYr536fl5OcB7u6APwCseyCkwgbQEs+9y3tx6e
 6aubTdlsLc3iIkBcmaIYjhwWtWVIY24YMipYWaGLIYG64xShEBLPXBiiHkPLEajG6cx1MYL8Y8
 xjuMPTUvb+pABAAA=
X-Change-ID: 20261102-glymur_camss-1cf83f4a447f
To: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Jesse Casco <jesse.casco@gmail.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314910; l=2306;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=6jpRQypWpKUlnSoKT620WKUGQ58B5RE9Axi1kmMxpW8=;
 b=GlrvGAG4Ug5ZPkJXpaY9+cH0nna6gwalnHpFn/OkIyIdwetO66UEk214/SWtdBBgreNmLOXr6
 sg2Xkkk/uNqCZJbiqF7zzrLV6nnRnK2WYyO1JJegWDm0X96QyMzImvK
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b119725 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pK6S4gnYQHT-astzFysA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXwrpAK5K+brTE
 aGVEgJ3Zyau4ZKX2qtJEZtpkIWEJmCJTGQPqUqT+3LOhDE6unm9NGKUxyrlHEf/K/ipGfusys55
 hgKGLdyHbOJNcgOG4wNgpSh2KJYd16doc1LZAQbHCUgbhgxpj7z6uKYuSQLBcs5zXG3qm+ma+ef
 aPCm/BGkyO7V1C/qOOb4JkxBqsHXaPZHdOCev8YEWn5XRh0kH2VXMfsKPCrJrTjaxo1LAsGa9Dh
 smU0pFPnytOlLy9+0Leh1+EXJJJrffa9oxK6CwNRmQF85T6UiMLpz4OfNHeya9AAOmmPJQVnWlP
 dZIyypxB8cF9WIbxuprI1mPD4O148UYnIntSpT5mBQFQ9DUz4ui1W/4o4bdSuoMvf4PaUrz6jVU
 jTUh+tal2+NBHMvkKloSoYM1ZJsGL0yJ8eQVSnTdMGmZ8fElECyrmphnsSxfVTpd9uwqZ14w06e
 x9nbFXJ1e+59BgbIU5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfX4HpP39GE4EzS
 1RFnfehlv6RmCo1Pkyo55aNzCndnpgda4dsidzrllsyq2lXYf+w/WWAjtAJd4gUV6myJMc0yRrH
 CI93OUg/wQ2WU1prnpKeVgmpL2StX30=
X-Proofpoint-ORIG-GUID: 6f0aX60QRBqE8YCmYx6MFrYb5olrihGc
X-Proofpoint-GUID: 6f0aX60QRBqE8YCmYx6MFrYb5olrihGc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030065

Glymur reuses the X1E80100 CAMSS block resources, but has only three
CSI2 PHYs instead of four.

Update the binding to describe three logical CAMSS input ports, and add
Glymur-specific CSIPHY resources for the PHYs present on Glymur while
continuing to reuse the common X1E80100 CAMSS resources.

This fixes the Glymur CAMSS binding added for v7.4-rc before the old
port@3 ABI appears in a final release.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
Changes in v5:
- Rebased on next-20261202 and resolved driver file conflict.
- Collected Reviewed-by tags from Krzysztof, Vladimir and Loic.
- Collected Tested-by tag from Jesse.
- Reuse Glymur CSIPHY resources to CAMSS_CSIPHY_RES_PHY_API(); no functional change.
- Link to v4: https://lore.kernel.org/r/20261123-glymur_camss-v4-0-d7db74f59e22@oss.qualcomm.com

Changes in v4:
- Rebase on next-20261120
- Add Fixes tags and clarify that this targets the current v7.4-rc cycle - Krzysztof, Bryan
- Rework commit logs to describe the ABI fix and Glymur CSIPHY resources 
- Link to v3: https://lore.kernel.org/r/20261119-glymur_camss-v3-0-71ab966c41c9@oss.qualcomm.com

Changes in v3:
- Clarify the binding ABI change and why the old port@3 ABI worked - Krzysztof
- Explain in commit dropping port@3 does not affect in-tree users because
  Glymur DTS support is still under review - Loic
- Link to v2: https://lore.kernel.org/r/20261113-glymur_camss-v2-0-b1b76509c744@oss.qualcomm.com

Changes in v2:
- Rebase on next-20261112
- Use logical CAMSS ports 0-2 in the Glymur binding example - Krzysztof
- Add Glymur-specific CSIPHY resources for the three available PHYs.
- Link to v1: https://lore.kernel.org/r/20261102-glymur_camss-v1-0-fcb619fc7319@oss.qualcomm.com

---
Nihal Kumar Gupta (2):
      dt-bindings: media: qcom,glymur-camss: Use linear CSI ports
      media: qcom: camss: Add Glymur-specific resources

 .../bindings/media/qcom,glymur-camss.yaml          |  6 +++---
 drivers/media/platform/qcom/camss/camss.c          | 25 +++++++++++++++++++++-
 2 files changed, 27 insertions(+), 4 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261102-glymur_camss-1cf83f4a447f

Best regards,
-- 
Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

