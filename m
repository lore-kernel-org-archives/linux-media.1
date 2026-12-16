Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457383;
	b=uCPjEhdZtQdbN0cli0uiWimtoZDPyWz7+5znyuXOmx5lcCyordHUqDRD5i09G+znUaon
	 M8XQQE94XtY2Gwsi9YmAOZH/a5emutNmqyAymWh1SBTZ+dnOvjn2QqyEyqGOUjUnHiLFc
	 qSoJ1hAaf7vqSBIDv1ne3T0xSfjkkMbV+WuNCzC+dsGnCM4IItBQrhu6yHyahhxVdhc+t
	 PSxjnXJb2sX9fE8sGdw6Jp5wzCdh6FKxKeDgpGJabW3bY4IijRqsRI0Dtb4ORrHzDGK+0
	 oHJCXokBVYy4PTntzBKTswJDSjsG9DbcWL1+l7I4MNSBZ+s+d+PfSnC1oTWFlBZPPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457383;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xaUMtbPC6riblp2+QIc/KCOEN6AVFvO734rwnIe3U7g=;
	b=vaIXN6n95TbrlHCD/wnjRU5AN898lAyBF7ggmk8ZYLnfLNOR9SCKIRpmIGGX8Q10z3V1
	 tj41oPc4jaONTuKyeC+ySeR23KICC15b4cm5ye+neMFmZGFJK2jDiUh43UOxufTvjVh/E
	 fCI5DEdAgAdPrJvGeb6riFi2i3TZY3NPlCHwCgzRgcoSgOWqZKUy/eS1Com5wZClLwrJz
	 8cmEN137YxuZFhtJGy9/nd4xHkIvSgjrTLwvifQq5IdONPWN4kDZkevYQzvsmelfMndQL
	 EWqldIY3lcAW/Al1ckPsFHfTut7nzcRcu0XqzhNcXem7fLmw1yggZwQl7NK8A/6zDjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kqPfi8V7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c0xApvBB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0DF606A33B
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0DF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kqPfi8V7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c0xApvBB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6YAT1242303
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xaUMtbPC6ri
	blp2+QIc/KCOEN6AVFvO734rwnIe3U7g=; b=kqPfi8V7WrpEz/5SoiLQe+vQsGw
	EwzPagDKuIvgKuE0WSHDCEgwdNJPa2Mnshu0N0tmN93BVn+Q0E8Cdf+0XqTBVfJd
	MGKxGg3xnswkArsK0PYdDKcDoVd8y91ThwNwW9PsER5QALgGbW3Pi8TG1/LELLj9
	K/BPDUGMln7L0NECFwLaMHG9JLBMBua7TJjyJQcAOxcKZisYzKg0rpqBZryXZRx/
	RAoIEpIKHLuWlBNEeTXR0ZFQH2wAnk6pevcK/Galgkbqy5adeAPRXJPKPg0iSElQ
	Ppqd71NSjLRtUYnxyTUPEDzbGZUy1Rukh+mpVWAxUV7KzNSXfvJKS3vnTyA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscstndh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5604a2e01a6so1776311cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457382; x=1798062182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xaUMtbPC6riblp2+QIc/KCOEN6AVFvO734rwnIe3U7g=;
        b=c0xApvBB9hzx6gXUtMFBzkk/qZ7wZsa/wfO12WFiBSOGoG3uG6plprEYP2oAWQbpCd
         BSaew1rolVXeJRad0O8fK15/ZFtH5CBN0CRWse5QzgCx8hOEJgJwNtkEfV1YVsNO9Usn
         03blfCQbBzqsG4W0a6+/MLwj7ZpBzjG4dBMsjXw8hSNjksNDaxRStnn8g+76C1tHlQPa
         FaPvKOngy+CBfltJDnjQ/0pue89/wFZi+77x3LIbFHgMASe4mmIK28bKgXQMluJJCrhT
         0lAFwVNH/qs1euUGadavJ7emrX6uRcdxA4jiAdAtA+GjaMxlHvHr3Xg/5vqKJATbnIsK
         DvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457382; x=1798062182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xaUMtbPC6riblp2+QIc/KCOEN6AVFvO734rwnIe3U7g=;
        b=mi7BaHUOOvVV0vyOsT2nBUsG7jtf5F76GHmn9CYIQf3bCM1CDd+i5woZLK8TS7JTAO
         vdPmOiTIFIyalU/KPXYoFlHLiQ8WbZFLS+buj07Lg+UzTRbjNZxf2npD7Frj4qMq25EA
         cpcTo2HaKJobIkqQKRnRut1wXTvJ3ZjkjAayyajzNfrmNJ9h23wFWYZabq+lX+Qhm3Gw
         b32uIRxs9Y9YaRXLJ2xWIteA2Sk3yovvacYIAtRaMHX9CntRgNlqoPbk6KhkY/7VQWfV
         L0IEJy6Ih4/oCXyDfjL6a28MRTo9zYsH0z3d/G2lVMoKLLqShT1E8+C68HWRwrV04HLQ
         rzEQ==
X-Forwarded-Encrypted: i=1; AL+hErGNGYoraXgvOIfPNG6GSlZXkt0QwbuiC/uaNo+yokeIATKCmvGPr86EqD9w8SjbZKujRJYmqwUGsxCmLA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXJ+xh9kcs30dXV1+XLEUpJg721sN5lRj4H3l7gYUKQfsoeGaJ
	SDL6omzWO+dQ/Ku9hD9JadkCdyt5yEHzjsw67AIX0ZkQzcPOEXe7ShcxLrooqsEmN8xd4e7xhxS
	HyZ2btIDDHzIpmuyQoh7KC8u16LjsVA0Qs81+XvNhIMVxdoHjUJo4lDXkxUQxs99vuA==
X-Gm-Gg: AZFdTZeBHxbNr0l9vYTa4ZKjGzieovFew2YJYkRgb3yw8Lkm1KDtZzStzj/d8w43P2D
	SaVStuaTE8+ZaF3W3uop4oT56mFrcTWGZai0Kl414q6lp4SK2ILucqqLz0bdf/s2wZtMdt4DvT3
	y79ZXxE9Wp/aEUWy4bAkpU5bxM5QirSHU/xLIib5L+DqNqsWAQQ7wiVBRPA1+okNEhehX6WOtpx
	hMpNWcn99SQ3ufRWoZ2vYD/QgHQUyJwzu2IUNBjVzgd7+KSN3imKjPiYxVPxmX+r7apzP9dFW9G
	oG9WxVN+nyNpZBarlB9BQFeIdRX4v+BgzxK5htUU/TZ1nBDQaL9rfIOsBZKTRN3lahqCkFTG2rj
	iRd70/Uoka3LZ5WUUk5Hxi38a3q1SbVWDO50x6CdDRGMlp22yHXTt0NeqwLLldE+YeCsM2UFDKC
	o28apsXOq1XABM/qUQYIZu8tjYnbCPdRDmIxmDv/OdtBnjPIpWWEkRPD3aZ9+SdCTQoMfnDPw77
	w4QGhYKRNM5YMGB/B/PP1/N
X-Received: by 2002:ac8:5dd3:0:b0:560:260d:cb5 with SMTP id d75a77b69052e-5603fdef9f4mr59783781cf.34.1797457381807;
        Wed, 16 Dec 2026 13:43:01 -0800 (PST)
X-Received: by 2002:ac8:5dd3:0:b0:560:260d:cb5 with SMTP id d75a77b69052e-5603fdef9f4mr59783441cf.34.1797457381382;
        Wed, 16 Dec 2026 13:43:01 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:59 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 11/14] media: ov2680: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:30 +0100
Message-ID: <20261216214233.420672-12-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
References: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b2305e6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 4IGjqCPedkFRJ9rj_KlLHUHqFrtFyPx0
X-Proofpoint-ORIG-GUID: 4IGjqCPedkFRJ9rj_KlLHUHqFrtFyPx0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX6BNkhkgh7/6B
 dIFyK3ZZ8IWjNZ8vUu0mKqmweqYpo4f8ogtY4BkVWSD5QKB4nZPnHCR3Xb7JHExBNSUOAegLyRa
 1qHp9Hp8TJ3w1VDb0KXqOF/6cMoJJtayr53UX5z17E2dxAxxM5GmqZ/CsNSiZkxOBP9T1Q94kFD
 77Aca9RNJIrVZYQM+6EU6D32hhqiLRdzgb2vN5vVT6k4Ab0FwZL0tXEbryrBPDa1IcC6iqxWTfl
 nRySE3lEgnet5/JanSVbXvpgUwhAJsnk1e31BIsCf4FCysalu5jW8MRkbBVfXoP4OfSiIEOHI6r
 XfmiNeXm8B5qmybi/UJ1eRwQ6LN/zH7UYhDMqmucX34mWZpRdYJZHuYm8d60I43wGOSe0oSXluC
 BiosMcOhAtQ/mVs+ukKF+Yf7YFFGC9eJqDE+97ayVsGNtK+Hwnz8Q8x/VCB+TbCt4otWWFn5DLy
 FlpEdbvZt7g7GaHmFGA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXxiVXAQIkIcVd
 jm4PYcz++Y0ldVGgbSBqZK5q6kB8vntX1ZMzNikvnj5t7ABx60F2M3PPkLbBxse1em9P0icZFLB
 izQbI/ELkre0TNiO8EM0ylEA6e7D1ko=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov2680.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov2680.c b/drivers/media/i2c/ov2680.c
index 8bfcd8bd3ae4..894aaa435537 100644
--- a/drivers/media/i2c/ov2680.c
+++ b/drivers/media/i2c/ov2680.c
@@ -1312,7 +1312,7 @@ MODULE_DEVICE_TABLE(acpi, ov2680_acpi_ids);
 static struct i2c_driver ov2680_i2c_driver = {
 	.driver = {
 		.name  = "ov2680",
-		.pm = pm_sleep_ptr(&ov2680_pm_ops),
+		.pm = pm_ptr(&ov2680_pm_ops),
 		.of_match_table	= ov2680_dt_ids,
 		.acpi_match_table = ov2680_acpi_ids,
 	},
-- 
2.56.1

