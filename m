Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457365;
	b=tz3Ttf+P3F0No2yFHio+AgNNHydUfLp9PNEKNC/YKIH0jwLgR/gqx8+uzOh57t8IdJgA
	 5lz8JjgamQGNw65r50Ga+cX+1QghzYigibJ3PF2bavklYTTqtweTo1aQNDaVD5R1EeJ+M
	 jH4I1sytZd5q8n0UeRO02Mf87qcJjCUIrH83RqK8EJ0kJ/HjN+woxfZ0voYYJ2PAwIFox
	 g4mcIVEtnfEXhOM/OKaInMjicTMxU1KIqd3CuGYLdzukr+I3sF2PnVI4a6bWWIICjWl5G
	 6hTrDDXLERejEOxh6gLjMdisWI25QBTLCNUCV1153tmRxmJUaEiHIIpBsrEU2bRMTlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zNTAkWXQR7clOeaUUnekRxneG2eIxKXw2FJfhbmFYaA=;
	b=q49Wo+xQlpnarFGUwHK+UCrUQ17rswp9HFVwAOgkqElBhClfc21ZcUUe8XeS0C6nI+dO
	 q0vrwLo1nHY0wRCBS8neZTjnecQGUMXVBKNv7nKqnH8Fil/bA+YufK8pFZIN0SEt8wm6n
	 Sv5haAkzBu4Zn/bqR090dIfOqAeercAh20plwy2deRGCE9w//wzCzlXB03xNfl8mCKtEN
	 S1qA8pLvlOH3hZLB5V+RH8OY66UmhD2fkh5TEIz6saEhiVeVBRl5Nm3t/ijm23e254/XS
	 jT4CVPLwSm+B3/ADPrxnaNTXEzhQ6Fn6F+BeGYV24lYAtfd7eNRarY9MeasVwnq809w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cn3xR8qs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bNjCcC/I";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D80B606A681
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D80B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cn3xR8qs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNjCcC/I
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gZg461358
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zNTAkWXQR7c
	lOeaUUnekRxneG2eIxKXw2FJfhbmFYaA=; b=cn3xR8qseD3lFM2Ny9MvRyvsi89
	1LFoQJDUqi4XqWijmQ2Je/3flGFr0dxY86qw90zbZMNfsBV3vuSbR+7BxChh2ySh
	31ytw646YFaycB3YV6c9pRNSvD2M9fUR68HxiwArCQOfEjDQpkKAAFBxOsGoPCPD
	A0hdR/4n+wsNGexkXuajYsH0cKV/Q0UBwbjQcPDYHN7/ROo2BZdIAHecXz1cE9+K
	3v69ThyGTesMUgZ9kdo3BivULDAtQeaLTXrs9KR/MPdeKGOmKDJfXU3W72zz5jOQ
	SCU+4w/UxH5QZawpNg5o44K5eXMFlfQIX8mF94Qx/u1n9ILa+iZoCWUxZGA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbh3fr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:39 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53639e47be2so2106551cf.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457359; x=1798062159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNTAkWXQR7clOeaUUnekRxneG2eIxKXw2FJfhbmFYaA=;
        b=bNjCcC/IGhlB4AQkAuv0hJZR/j9t7mZSa9rxOZawflxhFqARYJQk01sHAoBrIoMVS6
         /WqbhiO7saP0QPbdEXQeENdXPIKgUbT8PEj3bOnaUH51y8oRstcfJEK1ys37TpOBF6s5
         oFzk1ahtbcJh7UBFQ6LydOizXMmqF43iaQOU334FLDJ8wz0RY6G+NscYNZ70z8qQ6tHU
         o6zomFGRfxJqDkkRtqtjSq5r7+9uYxRHTirq/dEEV4SWGfpUtICNC78loJBuk80L5uZZ
         lN80lHRn6H/Jax5t70LY8ZUp/RmQH8DgfQyN8x9xyHVsNUr6nbRSrJ/EVtuPIp3d//3O
         6tLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457359; x=1798062159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zNTAkWXQR7clOeaUUnekRxneG2eIxKXw2FJfhbmFYaA=;
        b=RtPvqGa/lrcNuteXv3zYvm76gkmcfzaJX8je58U58HHZy0hErx2L46+6I5SHWN0mDG
         O7F8+KmBOGMKTlDf/xBxXU13VdUh86fQnq9FTrasPv2YKhndFFKjHC8TeNfX0W0M3ZLm
         1ZGL6adKyE2kyD2RgjQUkHyq2jC2DbHjYidrcgfeP/XMoEzjZC2u0Vr3F/gkwkVDu1/b
         KeCIRKW6GgcnNVNJDAu6bmhgTMxTX7J5HhAswgLFS/Vz6zON1ySkkvJ6y8HTNR0F5Rsw
         pJThd50e6BAi6ymdiR171uI6byGnUWzXcFcwfN5LpUXCYF/RGcZ2aNaYCiy5rWQF0iQh
         7JjA==
X-Forwarded-Encrypted: i=1; AL+hErG9gYIPa/CQKAdmtZ8vQ/f9oM+6EVYMFXg/DqqkObkhqv7U2psh6QfvMhwfQ7HnQxnAn7M364p6DiIxEg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEql3w5gkXGvuDeH0115fkX4Dm0fjPyVdXrogMVVFw6qvUk3q0M
	EDT0b8UMs2HztDnZTJ2B0sxNWpbZxG0VgG+oZW84Yd1jbFY4wBh4u8UhM01poRSU5AE88NtsfRW
	JzYPUD9hWSVCd9QRhNHaLyln1eOV3uaSIL66bS9qcXMbCvt4p0rpU9K/plyjZdJnrLfJe1sTpgi
	M3
X-Gm-Gg: AZFdTZfu4XOp/1LGozAAb8aI/BQu/TXLEit2CPywhQlQbQNw8YpJ+2h52CYEVEm934V
	wkpohPePaeqQ7e/9Ymhcokb+4DDESFb1llzEferLIygZKo8GlCloV9q08428VUF6PTLVVLlc7H0
	MEiAKu+9vHp93Ol5Wkr/dl+HhmUghcnkobvxxXXlCLt/xbTroZkrdNzDQ2I5ubhRLwT4RhH08ZX
	eDHPSvgA7LIWc2qg9yOG4WXLnmTtKWjVM6YMre/nRGsFabBwQwKsHKM941aRz/3BB1375PwfZw+
	EYe+ssiezGew3mwWG+YxcVPhqR3Heh9Hjc0Q+s8MphXcTaB9kZVO7d9x5Hl1VKUmH1Gb/Ov7mYB
	dw64qqxK59C016ap/oChqMledYAKcNrHp0XPnGGmMc5VkQB8ptjZ6G+hRWaxAXnGIph/4i6xKks
	9wtr5W0KP66q9psw2SJSZ5LO0+hp3VOAr1v7oFIQ/0s1ZIu2AgeDYqPNAhrFY9GRUtInZP/lLEL
	gb7/F2rmckUWjcGxA0D2elj
X-Received: by 2002:a05:622a:4d1:b0:55f:cf8d:7d45 with SMTP id d75a77b69052e-5603fe3cddbmr55980141cf.62.1797457359212;
        Wed, 16 Dec 2026 13:42:39 -0800 (PST)
X-Received: by 2002:a05:622a:4d1:b0:55f:cf8d:7d45 with SMTP id d75a77b69052e-5603fe3cddbmr55979891cf.62.1797457358760;
        Wed, 16 Dec 2026 13:42:38 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:37 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 01/14] media: dw9719: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:20 +0100
Message-ID: <20261216214233.420672-2-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: 7VCyJTwXWqPo5XV2pbGmfGjr-Bwkfwru
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX9hYyq4b2iN/o
 WyJSERdQ8Re0VLV1FDul0sNY5nSsy5fGAOt+gTC/iL9dibtQkv9x+8aRnarRSRspOWrXfq0epTz
 G9dYub5Kut3Q2VONyGpqKAe+us9fQMQ=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b2305cf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 7VCyJTwXWqPo5XV2pbGmfGjr-Bwkfwru
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX2saCWcQ6KjW/
 TDcDVPM1kC3tW+5bGLowWpO81GmfzJzA7HI1dIST+QLbzn0xC7xtmPgjd1x8r3Z212kbdFgGwBO
 BfG1LAcjoYLAaQdX0HJGN81+1iHYQ4I1DQcE1QEMh8j8A8BSBErgcixFg9OGuwN+tCgnixdZR18
 oQt2BnT/76foZ6P+fhoySn2ZqBh+NLxNZX0ET08Wczm+tD5yMRxU/MpimjW1rgQozU1PbfJzPJW
 KegFGEpm4H8taxjADkn894ltqCRg3HrAhUpx/o47GFYdtbWQZgyIEIcjWzEq1awoK2v2eQgaF2p
 4HU/RmlyQgs29JI5V7YOuSa2fb2B+b4D1bgkRBMSk+jXQ/UfXwS1cKzf2PssBPv1Zu89hzYeLDd
 BP4LVFCH4WybZxx0p1ZodSkFcMI9qhrtcON+1Btft0tXl6L9k2vtqOQs053tOL6WjY9Skp1+e5H
 XOM3uvaR6askG4q7zOg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/dw9719.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 3b7ba88fd67c..6bc523488e4c 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -463,7 +463,7 @@ static DEFINE_RUNTIME_DEV_PM_OPS(dw9719_pm_ops, dw9719_suspend, dw9719_resume,
 static struct i2c_driver dw9719_i2c_driver = {
 	.driver = {
 		.name = "dw9719",
-		.pm = pm_sleep_ptr(&dw9719_pm_ops),
+		.pm = pm_ptr(&dw9719_pm_ops),
 		.of_match_table = dw9719_of_table,
 	},
 	.probe = dw9719_probe,
-- 
2.56.1

