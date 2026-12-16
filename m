Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457375;
	b=plEZ9RoT5LNOrDdFs1WMwzSBG3UCt2JpkCc3UXybtezIkTKXFlQEOOh2X0gS7Xoz0aTj
	 /2Hp/yq384bA+JFMc6Wu+TC0slPeq7cceuUBZO3T9yHTExRsvL0pK3P7ImwkSwKAvuVhV
	 z6Xfc2fY08OQyYxI02dNswSBDAsoHIO5cGTRZfsT9fMrL2w1FRLKp7ixEUVUeYs/Tsjr6
	 823GXC3qS9GNhL5szlKcY833nBSwcLMjeJj+U9+hXzyVt9YGBHZui0ZIELT4CfAcP94ln
	 rfxP4qma3tHtl8YQX4y5v+xO9QnF0TakruLiP190cfXAU619HDmpDbe8ejJPKOAN1bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YllvrKtxW7axFH/wWx9s7aEbv7FeCs3mMaRa0cMvJQg=;
	b=hpVUbcm1qCuoE/c5q1EiJ+M9RRHX/e4Vs7+XA7hxAzIVfeh+6/SVKwd8Urox+TwbFSsi
	 4jyPtiZnx/uRumeIML64nNBzhcsBrpmLEUxXkC+BTgFz7e2RTY2u3qwlEjIQNNwlZwOeU
	 0WkXlpr5MH71T8i+wZnDQ/YwE2hEBdT1avOaxn4U/8IlWmPrgWNIr97FNxxxM3zNBHNbh
	 5iRKHn7bfgPWSJDz32DStOeZUfiOwvh8zYbwsT4ak+X1frZmnPw/ZFULWTPDCMnwkPqWq
	 8TZyRfubpVblbatYMrOWLwgdCot0/nxStCNHUgGF8hfsVWrDyjy3gxch8JhGJE/WAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nc59IRLA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="V/HIhZv1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98503606A68D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98503606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nc59IRLA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V/HIhZv1
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6s5r2597175
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YllvrKtxW7a
	xFH/wWx9s7aEbv7FeCs3mMaRa0cMvJQg=; b=nc59IRLAT6KfJIa62pWd5yvEcVU
	yLDA++6V2EHTura+dv4Ck9K/rhCQCNNuG9aOjL13zVVjLHswiar8RIRC5LuPahbe
	hZJ2Uru9ajynkh8zSb8feqLGJMcNi520bHRIdqj3+0gNUr1DteAC+zjmjcVaFllX
	y9evUpJVInXLOD7hmAE6c7GOcK8nr37EfnF6xMpnGPM1zNVFa/fRKSt5y0gY9zJu
	tx2otJ6MS/yz4miQPZOlxdUnGM40S0XNX3sVUtNNQ/gjXuILm/GcoqvtR82gp+oF
	jbRQHyKPD3cdMSw/4k4+8Xui7aR5I6De1FTgu0rQ2eoFTDEL8spwIvUd+xA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72m8y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56022179fdcso1842541cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457371; x=1798062171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YllvrKtxW7axFH/wWx9s7aEbv7FeCs3mMaRa0cMvJQg=;
        b=V/HIhZv1VaDKWwgDec9AK7g01PkD3tCzTcijZdvaTqibBK9zBl4cKJjUCJEWPf3/th
         MHacbEQ++NnHzQm0X15NMnX1KXnfamlbd3muX3cu7qozs61bbiHsXIriWHzVS8MjaTqj
         hXobZgoRTpMjsqSSBsBfxvtqVFF0bSg/dCAiy2v5e0qL7mZcKUPTIU1vzYV0SCL3pv3g
         LVSsRf/RziOpdx5CeU6tE81duTL22vAOJUqY4/6AacwZCNqPeQQBXwCvd11xYXBxSmPF
         trbgfV9+2G6QtoHtbdUKvOA3h1gg6ud/lzf7iHMV5TeXnENUuOF8Rxs2hlktotAgBcYr
         Sd1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457371; x=1798062171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YllvrKtxW7axFH/wWx9s7aEbv7FeCs3mMaRa0cMvJQg=;
        b=a7OIk07QZKPVYSc0tpZCtmfApMdPOAbOnKgwSzKlOT7hCoavAWrDdY6KOhj3is3naa
         MyZIBpyFOxC9CojWLhUqWioZ5eLJ4KkGZ6Tf61gGqyZt6aSQzzA6IxN67B3VUz9pfu5e
         5r8YOlrLgjVKlHOnjEa7psmks+M1CQNJ2BiB75TQxEF+v2YbWfcmBDoa/lJi/wUcS4Gs
         7tjNUfFYelDmnKcWyjMhNsHevSnaTE0xXei5VVEueFRqqIVUcyvMpLvGztnoV6ckrIoC
         h8YKHlRCcNMi7m/W+ABwOiWdzibfGCpTc6nSNJ49AA/BMoz0yU1kHB96WL3Xft7Ha5UH
         DZkQ==
X-Forwarded-Encrypted: i=1; AL+hErHHp6Z1rRexQwlrz3d2dVf1PLLYKecTjkjChJ9kKyj9OINQkPOI7uCUPPneVgTAelDNJaLFpqeDiyG/dQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGw/cJZA7cHHkJmVdWAINbbF9J0IFI+D755KagYeiBOc2lxtRQ5
	wOXQb35hDT+ojKq8aRp2sPr6GFbCcg4lIH2bloloth6V/WbIzEjg4H8ewOXu+xSn/1yUZMu4LAX
	wWKPYzDD+nlzt95uFQdWN1nXJ29U3wYl6oxjZ5wk6OVJtqIwgiWNbSUU49lRimcl77w==
X-Gm-Gg: AZFdTZfBgpaRCgVOulDm25U0red+meSkyr/7C7+g4smkvjy+VKHFINEn3Nm8IM6sLMB
	aU6h58EhA/U4VEe+L0MA7vo1/kACBSO3ivC8eRXzXm/RoMhI6PCloDW4PJgJ+Ef4Mx+lYy10Lwx
	ICTqTRrPwUqRnQ7VGwUyuuZTW3fu3kmvXRC7JcOVM+ES5FHNnSvask07wXHCuFg/4oGH/D6+rjV
	iUB4JR/XOTix0U5Ehd4LICh7XA+SWCvvwAxixRXmtbVKblHDiPfGFgFJpHYZLOWNiUbxgDEu9VM
	FHZpVg8+/RIvIys6SWLBBlvi3/utcKfTdIxiA03WKfGGB4qu0ga4k590kRbOn/7BZk6HjGdaZWM
	t9A3vZlQnzrQRZggRZ9PAY/ae5yfkA8zjRfk8QYgnXxtDbvmU0U3lwhwKEeGzix9LSB/sD9gRQw
	Bs45+LEnVLXsNvYM4ygvW09Ya8U1qRoeRbeZ5NqGLNSgDe7E1JQ7jimIq6JLPlc8Ib7fHPjPwjp
	Us7jZTtnaI9B3FgfVH69CnB
X-Received: by 2002:ac8:574b:0:b0:560:357c:e2fe with SMTP id d75a77b69052e-5603db20963mr76632071cf.10.1797457370977;
        Wed, 16 Dec 2026 13:42:50 -0800 (PST)
X-Received: by 2002:ac8:574b:0:b0:560:357c:e2fe with SMTP id d75a77b69052e-5603db20963mr76631681cf.10.1797457370537;
        Wed, 16 Dec 2026 13:42:50 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:48 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 06/14] media: imx576: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:25 +0100
Message-ID: <20261216214233.420672-7-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXytpoQJrxs+Op
 AzhZC3oQI+dtuE9GElUwNVKsoHmvEDcpsN3obYfNlkgKnDrlKzNrs6CpjCbYoDoiC4T6k+b1LxF
 A7rp8It7TkcGWGHD9hd+QfuLTfHd7zI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX9oADGPG7LezL
 quiBDnsAPNu3Layk/MJ6f2QIMimIQ/0o5NbCJdTdq2fqnHnTOMJUPFBBxv6uCt2JWCBcvsWqFjI
 gNZo1ieUb0sm2gfvj1Xyhp8FHYUYVPT+4vWduT0P2lOEJFY7+B47/IxYjcs0jbxG3qwmopowufG
 pOr0RILwhgLqNbL51cYSqnUXKWbWTSRBCbxdXn7HCo1NPBPLmI8ymnUxUm1P4QTS0MUm9sxD7Ai
 2NkS4fYIYbO/aew3wQKZWIwNZyO0SxMffydf0HjGBE7fDZtiLOUPUYv6sTZunGpfcEPbGmj28q5
 6ki59+HcgN3d28JZW9QTYDYDweETIY+WTZ98O8EgUFI2hHU1hgjH9OvAbV+I4JVsNVMMRPzRHUX
 8WyIAtZjmvXqhW5csibzcXFwoeTdZ+8DvBGfxkaPtjaX5iDtf+vqxWSHMLjUHTN7NuZ4j82qKeV
 fgMLVwmBclow/FOMiDg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2305db cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=TTgUw1EQlz8L7zVSC28A:9
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: -MYQS5Ja2bkoW0SoG552xRdr8-WQO1Ie
X-Proofpoint-GUID: -MYQS5Ja2bkoW0SoG552xRdr8-WQO1Ie
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Use pm_ptr() when setting driver.pm to make the compiler optimize out
the pm_ops struct when CONFIG_PM is not set.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/imx576.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/imx576.c b/drivers/media/i2c/imx576.c
index 6243683302c7..ba6d116c30c7 100644
--- a/drivers/media/i2c/imx576.c
+++ b/drivers/media/i2c/imx576.c
@@ -1091,7 +1091,7 @@ MODULE_DEVICE_TABLE(of, imx576_of_match);
 static struct i2c_driver imx576_driver = {
 	.driver = {
 		.name = "imx576",
-		.pm = &imx576_pm_ops,
+		.pm = pm_ptr(&imx576_pm_ops),
 		.of_match_table = imx576_of_match,
 	},
 	.probe = imx576_probe,
-- 
2.56.1

