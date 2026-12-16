Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457364;
	b=z9+ePdWdkUqdPcOCbiXmSOmmg9Xmg+9kOFRgWEUNeoqp54cxH8d2Sd/h2s1Jz29XJPD7
	 ayxAoaWguDpEEP4M/X6nnkmUO05XTIBLIE+hkTgNE4/95RGG2bHiadpg7HT10qdSIUr27
	 OyKR2m6HrZbN8yewm0lMjN1ki9aIZa6ypv7A+Sc5QN62+i3VUpS4hKupODLMoJUtF/Tpz
	 kDFZyiCEtoxbWs8sw+2e/LlXyporO79gFhvJfcd/WIZAztfpTqGQNbvK0CbKOilYEcIkd
	 RsKM6UYzswh6C/R6g8/8HEJb6WLen4+BAzc/HsEZMXrZ7r2CgfNfrN+kUNT9+/2RxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457364;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cSys0dyPAq7UQ8Ir53UlOgBZWXmBvoVMIgfNj3qUXZc=;
	b=dOCyvZxN7/W7ZCngu8OWabBfBXEW6SXSYMqpHt5tp3zzxYO9QTUCPr7nkhQwgsYV7azV
	 S5rRJLk2T56wI3AX/xC00cmkQLx/2lcjQUtSGT9KmdNzWvElHZMZebLyvbCYBiArw++r3
	 y8oSGy48H/uvzl4gsd3g1AdO8R+vYU8NC8Cto57OHmvY0KemEkPcPD4HcCTehvtQEEb4X
	 sUas/H6f/nqn6sAwGtvf3StVqlEbWcCNs3+M+OBVveThcsss1Xgmstf+1zUUxXXzR1QgJ
	 1Z8lHzREkveIG1UMM1AWUWjxti7Ws4WmBc3Ehkpkh6dRo2lDiVawfmE9skoh8xH+aMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+leYTo0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm7PTyDM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB899606A685
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB899606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S+leYTo0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lm7PTyDM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6uRW1411377
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=cSys0dyPAq7UQ8Ir53UlOgBZWXmBvoVMIgf
	Nj3qUXZc=; b=S+leYTo0Sr2nh+okntWg8+IlihOOgJGI6N9k1zBkQ6mbCSMD0ql
	S2Q41KaavHoNFKhl/l4obkHFLbD4EKvx5VPsnLYHjqOR/OHLbiPRr79pyP3M898W
	f92b8nHigpryLAYuYns3fQHF2W5X5Sd1SO1YAlAjOpsZbx6aF4xNK/TiiEFr3s9f
	MJyyvGSnfiYqePWh2Caq6Lu77jFhj0SqaAMCEhkpTmDPjxWzy71kh+TWHh2SiJVO
	Pzn61T/E2Z9TTxoOBaIWNmc7WYXQMaFKVKAw8GGlQYw3oZVzdfv36fMkD8XjyQ1f
	oxHqURsaodQx/04WV6+7sJJjSBLotCXoEmg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0k0fw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560471cf7afso1274091cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457356; x=1798062156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cSys0dyPAq7UQ8Ir53UlOgBZWXmBvoVMIgfNj3qUXZc=;
        b=Lm7PTyDM7QHfNvxYiYzn4gJsTU2w2y/A9i3DEo0py08npSug4uHTZAo2Z7YiWtcrD1
         vVKWj7hB3PdXy5X8w0NuvQc0b7Adr/bNxCsfN4pkQy0JGEhoJzUUiBqPpRko5Xx9UE4A
         Cj0TgKhL9AP945Ui2caePzwlNfkzEfNyvLxSXIBIEIlAyF7dMRw3cBXxQ1rqWgL587xE
         Dh5xHZIOc4LNi8iW3BBFZm79LZIs2107sSs8UIHbFM10TU16cn70J1VvpyHN9ATyQZLN
         SyfwX0t06T47jBZePz+CB6Kopb6zPDJ+xYHwqKZ0F+peHD5PFiV0DEyhFWQR4W0PDS7+
         lxJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457356; x=1798062156;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cSys0dyPAq7UQ8Ir53UlOgBZWXmBvoVMIgfNj3qUXZc=;
        b=iZbHNa5Ic1XV8ziMwf7a+T/nl0qcYZvcOgHj4sXhO5v6tGll+vp4/BxHiwsuXstsFX
         fOQncvZPhwMbWL8Up5La3bPVlCocZbzGKWBrByhARGzdsQJDloSgVdsTgmEDmMu6uuvt
         kZ5dpoe65rfGa1kuTlfnEf6qyc5y+C6IvOGUpUMelpTOHfXs6bhhkAVyLZwifhl81kfH
         e71quw8UeKwc6XaD0WuT1j3CFX9OaTh0TbOPpy/MLzRDjOIv/qIUgDhDdKzLS1JwU707
         ZAcV4nEn3T/uxoum6zD8D5LJElpn9x3FlQsaeXlfYrY6qdrBIz8XiizD/aCzIsUDbewM
         FQ4g==
X-Forwarded-Encrypted: i=1; AL+hErGykJ0IH3Wx9Ei7mERP5WJxfGgSbdpgU40tpA81pqTLPCYDhwH5ZGhDVVivFGxu3kP2GLJaXJqxKpgNLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGwjfO2F8hQPic09JnytCudG7E/n3t86VC4zjGdJcv1ChKDZSvn
	EU3sLC4F/xBta0eZENCpJ22MHwD+EV7xoRa6/Mb7WP1e9BYhQYSzGQi4OIXE+j6hhWAO376RSFV
	xJH7SUhopAnYgq4DaFYFDd1T9cQDNjMNgPqWhYcg+LfSys0SI89zCbKuz2jaZjrZMjRvG/0yph7
	u3
X-Gm-Gg: AZFdTZe7/opXv2bt0M1OL1w+FYKAfkGiiCR+gTfmi1/1mfd+2FFM0tiqgp/c1pADV4U
	tBnK2Qapb3A4j+8LdLOQ00+UJu4YvWQpJ6oRh+N1vI7YBJSN9Yf+nFg9mCHOj/yp5ThyPBU2LTi
	iBvmMc6X7fMtd5bLPXEbrsk+ZboQH4on+dbDyptHWdz6F9zP966h4NknvvU5cEThTfRhRMiyWAX
	fhGN6sx2FVIxNSgT7DG6Fd5ZifTjpy7+/RPQr4oA2pGs9dPRdC/750DTvkWPoLC0ZOC33lZu2zg
	DkTyHQnu68EzrcmklpDszgSYFkxoOxIzl4ZXXOr6MvWSKdo72hZDtGR2eXXwjsf4ztbvBOThQ70
	mBFqUsKjmE+f0Dqf683Vi1czLvYbWMaTcUc5p/mrzK9sTh+/DQS3jjF8vk1PgyZ9YH8mly8M4N2
	569uG4HZY1Y3Gj0g/OUX+yPwdybJDUsbZASnOF1DCUZoaMoFAorpKDC+g+ItVhPHbKCA4x0QH1R
	JjzCrNWY55GiH6+spiAtWIz
X-Received: by 2002:a05:622a:500c:b0:549:df10:f62a with SMTP id d75a77b69052e-5603ffb7db8mr54110961cf.73.1797457356551;
        Wed, 16 Dec 2026 13:42:36 -0800 (PST)
X-Received: by 2002:a05:622a:500c:b0:549:df10:f62a with SMTP id d75a77b69052e-5603ffb7db8mr54110601cf.73.1797457356004;
        Wed, 16 Dec 2026 13:42:36 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:34 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 00/14] media: i2c: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:19 +0100
Message-ID: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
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
X-Proofpoint-ORIG-GUID: IVAvVXWkUpR9He1Na1oIR5Mok8jRU7wK
X-Proofpoint-GUID: IVAvVXWkUpR9He1Na1oIR5Mok8jRU7wK
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b2305cd cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=G_HH3jcfzujjSZp_mjAA:9 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX/vjDtQGc9ahA
 dwHl6hpg7byhqa9AZDyExkxan1UjB5JJBrZBgStihHgGu7enIqJcfBqX+9+9OQeZADLw0Pe+BfV
 bkMEgEift1GGph95nPBE7izlCkdBsmM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX4cOPhI8Bx/6S
 LwI5NTxY7GELfw2bzNXXl0E+vhorSMHiEei/lWbyo0RU7vAs1gsF2FBraVhf4BIIkUYBHmAJJi/
 FWgiLSkpUx258mdAGsd4nkEF/aQcNKcWWZ+n5jW+aFv2Xn9PD/S9l6Hhg9rGwX6kSYeBgvTU6cg
 menqKY1qIIzNXr3/SXPnYCrnMETkt72bR2LKXCaKFs4ckuSReMHSLh9MAVuucI2B+H5j5yFpZIp
 OZCxxZ97atJRqpe6T/91GUkJlEhHQhgJGgB7YUd54wmslfdIpQMxY2v2Gj053AJGyje5bPCth/A
 iFTdEs4fq9z0hlBJ0jBTyE9io9jZU5jvqQ0LFAT1n+0RakgRr1RbOc7KXxVM6g7vWbWLID4eW4R
 r5xAJccLin5vuQBz0tmyQjgTO8vZtD4aMYd9ZeBvvXUv/spdEqj3Ul8z/I6M56791DF0Ud+JAiD
 WEoEmaatkGjIS/8HPgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Hi All,

Various drivers use DEFINE_RUNTIME_DEV_PM_OPS() this should always be
paired together with using pm_ptr() to assign driver.pm so that
the compiler can optimize out the pm_ops struct and the suspend / resume
handlers (if not used elsewhere) when CONFIG_PM is not set.

Some drivers get this wrong using either pm_sleep_ptr() or directly
assigning the ops to driver.pm.

This series fixes this for all drivers/media/i2c drivers using
DEFINE_RUNTIME_DEV_PM_OPS().

Regards,

Hans


Hans de Goede (14):
  media: dw9719: Use pm_ptr() to set driver.pm
  media: gc0310: Use pm_ptr() to set driver.pm
  media: hi556: Use pm_ptr() to set driver.pm
  media: imx355: Use pm_ptr() to set driver.pm
  media: imx471: Use pm_ptr() to set driver.pm
  media: imx576: Use pm_ptr() to set driver.pm
  media: ov01a10: Use pm_ptr() to set driver.pm
  media: ov02c10: Use pm_ptr() to set driver.pm
  media: ov02e10: Use pm_ptr() to set driver.pm
  media: ov08x40: Use pm_ptr() to set driver.pm
  media: ov2680: Use pm_ptr() to set driver.pm
  media: ov2732: Use pm_ptr() to set driver.pm
  media: ov2740: Use pm_ptr() to set driver.pm
  media: t4ka3: Use pm_ptr() to set driver.pm

 drivers/media/i2c/dw9719.c  | 2 +-
 drivers/media/i2c/gc0310.c  | 2 +-
 drivers/media/i2c/hi556.c   | 2 +-
 drivers/media/i2c/imx355.c  | 2 +-
 drivers/media/i2c/imx471.c  | 2 +-
 drivers/media/i2c/imx576.c  | 2 +-
 drivers/media/i2c/ov01a10.c | 2 +-
 drivers/media/i2c/ov02c10.c | 2 +-
 drivers/media/i2c/ov02e10.c | 2 +-
 drivers/media/i2c/ov08x40.c | 2 +-
 drivers/media/i2c/ov2680.c  | 2 +-
 drivers/media/i2c/ov2732.c  | 2 +-
 drivers/media/i2c/ov2740.c  | 2 +-
 drivers/media/i2c/t4ka3.c   | 2 +-
 14 files changed, 14 insertions(+), 14 deletions(-)


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

