Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457370;
	b=kgV+TTZYvPkjjOuGNgpnhap5IMtsS5AMnoRT5AitVUF6rVtwPFArAeF356PTYe/vJ20V
	 4Ulpfq1LqkehOXB976UC171V7UkJRChXGTvyWmZ7SLLiFUxxtWKVgrnHWWBjU952RxJjc
	 PdyDKa4ndi4hDtlWud23e/G6MS5P5/3uDex/BJez2bJNSPNCU/C+ENDetzglALvYkEAFX
	 ZS1wOfcVqD7DhL81jCU9tejdS5Sl4zINjQMx8DwXEbYRoNeVHkvDMzauMYASbv1lbypsf
	 N1SAtQuv2u8KcbqACKfKOGhIj9wlAMamglNZp0iFFFbSp24RiPhjgRI/a8WGSwS+tbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0zzRkRA68sP85sBOd266Ve5dHKxYER/stOcB4TqVYNE=;
	b=Nxr007Qq1TYiUH0xP4LuQe8oXxObZkBGSeDlGtICqfeORG4QS+knYe8JnFX+Jd1VQLjb
	 5PyYK9r52Ai/6DCsLSAgn0n7tFLHnKY6FtPb+vmiRkbpUsBaiEWAuaoV/hKS5czPkdRKM
	 dsfUtNPHb6BgdXDdC+smnoUQgqSp5a478wsi6touS0ZM0/uxZYLFlVr58R5EKmQGML0Cb
	 P86ZgOzNR4b55o6qPxv1SOfdY54BytsKdZ82QazD/TW/+EHvACvPC3gox1BSXupaXSTCB
	 1zMOjb+mZGRmv+jcGZJ8Z8D/A+PzYHOcuLc4WKhA3+9bsRSazzQkb4kNr1LbR+vQieg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKNveWca;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArBESHBI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C2B3606A68E
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C2B3606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jKNveWca;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ArBESHBI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6eKR461349
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=0zzRkRA68sP
	85sBOd266Ve5dHKxYER/stOcB4TqVYNE=; b=jKNveWca7jZhgt7XXwJIG5JEnvH
	m88rA3KhVRCFNZ0hRgXvpvAL/6nugD5w0wwoeDluLji/AMcWzraARGxyPXJ4Srk4
	Fu7klkxPpU+NTt8ZwTqK5IMQKkkoS9MlSEWkR2DXSoYlAyXETDfi4MLprc4s9ISo
	gchOzGm3XDxMOaztlNYT1e5pIIz7wtjSObo2gCooUAMJnK7Et7SwGfH1Srdra60C
	54eT9PRMLGHuM1MkaZDKvHbbkSlF2fs6FjK4f795U5l4BEMDLBo4/EpaFd7B3SLz
	tCmNesWd280VV/ohjiTVubSLt5zYGn+3eiwa6pVGpqAlfNZHy7WCBENveAw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbh3fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:41 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5604a2e01a6so1772881cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457361; x=1798062161; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0zzRkRA68sP85sBOd266Ve5dHKxYER/stOcB4TqVYNE=;
        b=ArBESHBIp4AgicV2GTFoHcNcm2dSZKaF8c3NayObuOJLc0deV6prq84ZZJZMksiOXH
         qvW5nc9WP7aZS5jOQb4OZcwgBpLGGi3wQaknD59TzyDimJDGCQx5jBq4a9C48pqMj27D
         Qtc6kQgPMGNR4rhn9u+/XeGgtiOvPsvSnqrzrE5Qi50c/jtXSB+Q6k5zekn9OaUl7H9w
         q3I/QYKqFHRdezYVGM9OKG7qHzBDrUqJ3SYuBKu0aSWA4FFA02RIhs3cX7jwMdGkY6eF
         458Vpd3YsvbRwwcVYy7b6mNVqZ1hzJ4uYTa9NEe4ETkIks9FSf5L+YHg8GaY2hRm409h
         lJsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457361; x=1798062161;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0zzRkRA68sP85sBOd266Ve5dHKxYER/stOcB4TqVYNE=;
        b=R9PgfZ6+F8IKnd3mqWZaJZJvsKQqDaYLHgsvuM6kL/SILSOyrUMzR9kMQ38UT9+rEL
         P12m9VCM/2wVpIhNG5fUQV6Q6rXlgpcdAu040iuXJAnIzGcXh/kYMhwPtw99MUrO/UGh
         LIC4fzljQceLmiuNpTcM59LWOowfYhtzCWIzDTZsZLF+y4pva/5USUDYcC6xd7oUFfOI
         trVcD5uvwkzX7CZ/d3oWLnQXirki1EEXRSbfyqjsmqE8iLeBTpCRYjFU+N2WQ0jP8bh+
         y2PjGadJZRto8pHj4YArKR1KUGoKSIXqfp5lsovjNC8CepovcG8mupoDfZMcgaf9ai5U
         53+w==
X-Forwarded-Encrypted: i=1; AL+hErE4V121YFTjXZVZgC4JQeu+X9MmCe62TVsTp1U7S4SecQQ6XbByh8RpG8biYZjfXSFM9XldfeysTL9UIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHEM3qXCmKB3ehV+/eERor8+Fqjz6AwYXfl/24xNjg4a63tObdf
	00FNb/khZ1L9KWhCU3nJAKgEpy3/U2OVnSLfQiaZ6hY0mP2MaDOKgVkjqokRC6/4l3Hp6hjrYoK
	6LeEyb/GVftUyIPOrx8RGRmHLpHBEKv5cBxykD+Afii+S1vs+DZKQgrtDb/P2gG3mOw==
X-Gm-Gg: AZFdTZeKITolHp1jcJ0scf1bW9/JvSRy9y0jSzjitKjRMkf+GANMdZdOKHM7DZ1szRP
	6TdrnfaLYEXeI1Dt6rK5SaImwOUftf7BTxVCSoScqto8hxYAh8zaHjj2oENbnLRlNWzqgs2j0b+
	0zpiq2zUGbhPpTOPrGJXCEcOfejI91H84BD0Leo0GSIsdqLUzg//lDaOYirLzmPWhZfFD6+oOY6
	fB+VgHXqQEIuQ6nguIPaykKJzgLdM0lzm3E8J1wgWkL9Havg2FYxiAIb+K+Fim4pwlrwZzKFtiq
	DtDq0LIVUAwVlhioKCb7T/5BmbycKDYQxFmdTVNTEfcE0p4LEZnigCaukrBc6J2RvR5Qfeo763C
	rwvRX+LgAvwxfa/fBQOPWmirl4/l9m8RBUf49j7n7UsNBJjxARUAagoEDZb1uPUOTzipT6NmMw1
	8gvygulfv2giatWzSuE60/OhxpxYgfymg2MM+LtHJPhK5TM8gYtvPgf0ZVsOH4BrLf7TShDChwE
	gb9Ice7wai6Bd586/OHSvjv
X-Received: by 2002:ac8:5985:0:b0:560:29f8:d8ac with SMTP id d75a77b69052e-5603fdd5a6bmr63473961cf.19.1797457361181;
        Wed, 16 Dec 2026 13:42:41 -0800 (PST)
X-Received: by 2002:ac8:5985:0:b0:560:29f8:d8ac with SMTP id d75a77b69052e-5603fdd5a6bmr63473561cf.19.1797457360597;
        Wed, 16 Dec 2026 13:42:40 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:39 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 02/14] media: gc0310: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:21 +0100
Message-ID: <20261216214233.420672-3-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: yXMN971OKIPiMI7TGGm9__kbYSKErKhV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX3jYT+vZEm1Sm
 VWdAMjpDAx6Nk3isICsZC3nlmY6N9WvDKg+dhorHo2MScgH1RRmW2M1k5dZyjo3gxKG70mO3/DC
 Y5cIK1VK/jrflS8nig9xtTavJIx/2t0=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b2305d1 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: yXMN971OKIPiMI7TGGm9__kbYSKErKhV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXyvD15DqiW0JE
 jibV9qZVS9bJz8eSNlX5479GA6MzyO29OzkzYzhwPfrznYJ+Wr/gs1cHYFepq/bRsXQ3Jq2ZJ1R
 FLB4nRguV6sG4I7nZPrm3oDkcXNQ/GCER2KYSu2c3eqLO3QVoudAL5pqaWonC4MXhJg7z+JFYWB
 oHY1aGrW822mD+5/O3r1sg39IOVjVyWb+XxU+dWpCHB6BwzI/uFlSwpJ6JJLG+LY2w5gZOjsEFE
 c5ydfjssVycGIuq5LGVWoKuSwrxavOcjT5KY0LarLn82puqJ+eRY48WHXnuqsccBFpnJCXcUmWS
 QjVgaSwS5T/UEVp2m5DZCDCZuEdynIEja70T7x3tOM0jU6hLyB5ZjFtUhw20FrippDk1U0toMDE
 tK0narYZI69UPKGCGNE0/IOAf57KLAmDywlVTL6pr1wVUIvwjbfX74661xePxKpHMg+yJvu9Sc3
 WRzL6z+5I2lz6BcAi5w==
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
 drivers/media/i2c/gc0310.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/gc0310.c b/drivers/media/i2c/gc0310.c
index f822fe3fe200..51a6a477c3a6 100644
--- a/drivers/media/i2c/gc0310.c
+++ b/drivers/media/i2c/gc0310.c
@@ -767,7 +767,7 @@ MODULE_DEVICE_TABLE(acpi, gc0310_acpi_match);
 static struct i2c_driver gc0310_driver = {
 	.driver = {
 		.name = "gc0310",
-		.pm = pm_sleep_ptr(&gc0310_pm_ops),
+		.pm = pm_ptr(&gc0310_pm_ops),
 		.acpi_match_table = gc0310_acpi_match,
 	},
 	.probe = gc0310_probe,
-- 
2.56.1

