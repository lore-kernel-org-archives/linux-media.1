Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457389;
	b=YnMMvt9ns0/mO5YzmLHxpTGJMR8p/xsVEZD5/47PLjGvY1bbjp0+Pt/HM51vUq7Lqky3
	 uz7e++A+VMGjjL/Et//tGXUb8PHJEaPk58WUU9ugo19XOIWxNDPce6pAa7qEZ5r9i6S2z
	 TVarciOPgYgbrYs1q2IkhpcEE7yC9WshFNH0e+igUGPrrp37QDCtj+n1cfhhY4o+p0Twy
	 8dR1VQFHdqi/1Ol+M9ASVg5uRnxzt0qxmsklvY9ED5O4HC9jRGrKP1jPpWvE6ujwmWPox
	 wVrHJm1Aw6KiyhmPw0a+b15ke2Un50mLDARerdSlFhw8SUtVzyQaGWLbrn5Z/2M3kHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1weQZkJH30LJpbdS6MO279WImtULwRpCAicCNC7Qg3M=;
	b=EQjg8VBDHfG3P7QJ52Q7EX14z8cODs/MS05tcImPKQ/RoDx5SCZyTK5akJarTUT1dw/V
	 z8Sn/5AkKi0K2mhpIoc4YqXCMUybVYfGns+/kf3R04kn8LGgCV5IFw1bJEZUJN9x6DvFP
	 JmtLXG8p2aU3ObIDUbiFZiB8gDDT0+lDWieQ1+tQTb8TQ8/LvzodHDJ9R5uYJZLI3Cw95
	 TOj9IT5a8wF2MVrQ+vvB8BMj+h04P00Fs51YdQOBDAX5q9CA2mJBRFeHOL9dLbITyi2GW
	 u8xiBJKVjaITny4zKLmdO3yi58919TZsdtuZdiB6dLfCnXQKseCyvFccKnRWtR8ieNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OrB2q9QK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hr5U8WAs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9DB606A681
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9DB606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OrB2q9QK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hr5U8WAs
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6gR2325225
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1weQZkJH30L
	JpbdS6MO279WImtULwRpCAicCNC7Qg3M=; b=OrB2q9QKnAaKeurqP+vS/kIHLuD
	bp0bEa5FtHRV1uyF37bRDOgv4wmAEoak5JNYDThG/xe4Y7FCEZWWGQaUoidX/WL2
	bqfw/f46wH6cbUwz+1BY4pkiENPX5mzsiUXJqigDdtC2f472D/SgixkYYcDqYbhp
	zqWyMXHkRByLRj7GCt2PgatkiR5N5kRl52zVh/P2ZvyBCMyrBG8lR7SqyIB+OAc7
	sXi5nNRcM+XbOzi5iIfP5cyIw6j2kLasLYnUBYAFCGZZkAyfUXnqTt6oYwmlrIWj
	mLWuv7zPxz1TQOplNuHGt3wsyE1OeYFUW8T3UuJh3Llm3l4yaO1usVCrVWw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abbqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:07 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55eaf4e4f92so1781641cf.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457387; x=1798062187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1weQZkJH30LJpbdS6MO279WImtULwRpCAicCNC7Qg3M=;
        b=hr5U8WAsm5cR/WfUUeiypnpkEM08hYB3kPq/oFmhnUhpbzugsVl8002aoSbHHoLR/V
         4BG6mVOe1aQJmrggLKwkF3fss1NjVyDJ9ssXit/pKmHyJG6QBUKNqCChZRPNcWtVCuDr
         Vzg2czPllJ+nfIICbNWOGhfvmdmR38wkCOLD3z7r/+CZgbqP66UCY+ZLlIsdtR7HrN+l
         gRJTLAS/DpfebpEJkIFwhyNv9/OQlTj4wf5wokzPnTE3bt2tnyPnKVUZetEPVL8C06Hp
         1kiT/ANQvMAHw8gJK2w4z7r6MVX6D3CquyuQuQERIWDZJKK/wXE065y6wMJBvEvNomaK
         DNwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457387; x=1798062187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1weQZkJH30LJpbdS6MO279WImtULwRpCAicCNC7Qg3M=;
        b=BXu8gT+wcZt7efFm7zVdEGinq3VLnh2oiL1ODIlZ24WLK6zNK5a6MjOwPafvGiUaYT
         gcRwQ/bRMKq5UaRBmJipUFdNjk+V170HR6aznN63gUeqHIg7sMmFgtR1xfDGHSQQUcE8
         JZvdaDQs/BTYj27fTyqrTjzyS+rjbLebZm2Po9mBtRK3ZARX/wlpfHtMAav75hWxYF4D
         G3tEysIpfww3zBOC+qKuqi70bIcKAPpRTBq0p4RMTjGytOpv0hBKIuSVf96Vimcur9lY
         tKhlrLddusnXD2qFaKIEN23S6J8NKD+nkrAbLngzVV7/v/Fsj96il9MDM5VoUyQSuaeH
         AyDg==
X-Forwarded-Encrypted: i=1; AL+hErFmV2HUh4HiP+lof+rMd6Q748W0r7M+DmnLSLLs790DWInonO12NZ/djoSL8g7qD2+4uBt8cQ5w3/x+mA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFi+Z7QsVPRbglHqtucnii9VWl25EXZ/urKguFe7MIqXFVf4cWO
	RFvhek/UONKqfjXh31gk/sG53xdIs43JT3ME+NuJbKYyQ9vdFLA1bA8b7ERZptDgwJFPVVYmD74
	prCKpYR2gYkPKybBPOfNp3i+diiR5GKCpuFqBmJ/0F3Xbdg6QwtAOY0gQxS8TTnlxSA==
X-Gm-Gg: AZFdTZeb3Fenb94QnBuhbZNmpjTG7F/99ggxThZik5+T5UT8KMsf4ADmAx0J58H00Y6
	qX0putTOlJEd4gNw+6hGMUkHPazHKz6mu+4PSY2ugn5FluiqqiTvId9eitXfoECzd4FNMYh7rDO
	yuwthIJ9qp2vHM8xcgQmMfESrhE5DpKVWe1MDNLQRZEpe//6YdLyNp/lvytKuWVABOZDgyzokjo
	VNTT3K5ArMjjLeJp8fzUCabcv7/agl0rGBPdCSbBMGWJLMvcMVsFkvOBLOMoL00D8qgsIUwL2jq
	X/clDOmzVkEizgVI/XmscNeLnOBzLWR/Po/S4OL2pfrZ8jvInN6J6MoRgUQA/aqifN6WQaTAh9O
	aKUerCxU7IZ1XhS8KxBAnFhuk+cUqCs5qHGjhVCc1CV2zE14RSkiPUA2aCRQY05GiuDOwm8gYHL
	sdzGw4rxPZEq6akhcuFq6bJsNOFPCPN+OcZ7FeWHSxmeBqPU7MgCJRn3HphsFTVetR7uG4ea7PH
	iZ6d+3hMdUBeci0igl1FRSM
X-Received: by 2002:ac8:5741:0:b0:535:175c:523f with SMTP id d75a77b69052e-5603dcd7971mr69863821cf.53.1797457386707;
        Wed, 16 Dec 2026 13:43:06 -0800 (PST)
X-Received: by 2002:ac8:5741:0:b0:535:175c:523f with SMTP id d75a77b69052e-5603dcd7971mr69863561cf.53.1797457386248;
        Wed, 16 Dec 2026 13:43:06 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:43:04 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 14/14] media: t4ka3: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:33 +0100
Message-ID: <20261216214233.420672-15-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2305eb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Vt1QGBbC-pQOqnJWjmw0omNqziFp0M3a
X-Proofpoint-GUID: Vt1QGBbC-pQOqnJWjmw0omNqziFp0M3a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXxWHB4wT//vUL
 13RAgbTrlbQKno0PHJu3ZnfxHPfmyUCL0tJM1UeIvjcfGpRNlgxO76mTTT5Rc9NF5GGCWT6V0Gh
 amJ0fULJYONAvS7lBsq3/dWtufIFuuI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX/m/5z3pyjpqy
 b7jNLJJNyWhA25KznelT00frcyXaEY5QwbAjNEK7Jne9gIDIxPztGpVe+zgnA0BPmwcESWr+aSV
 nCsxUh2puw8xIAJvxPK2P0GFTwYWWs0rk7Rl1lF6/paPYzuaGzOWN6QhrUonFhHzd5hNxmHmBd7
 PAB0J0/JNWDAy62PwJpl1/VQLQILCUbl/Qepcb+JAS4z/MNTpaqvXTIkjSCYqQOHQsmrnX75sm4
 nxHy/+4w9HW/JhBkBao/wuqQauhZN+3U+zk66nF8T32YFZVZb8miGKxov11uuG37y3sZgsDAA8l
 6hbi9CWT7sJPrwOFMszlbLVlh6kjBGbhBgDXObVoboChTLej27so5vEzZWDiHgvDRUH3iD9fvZr
 7FWCyyzttNKAsPDUJzm8ZkHIA+KKt++57ALhBoDNAu38nvzy2rPcQyJ+3ptEFKF/L2eMVRkhgsX
 58XJ0UqNTVG3nNPjlcA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/t4ka3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/t4ka3.c b/drivers/media/i2c/t4ka3.c
index 187206178854..d08cf125668f 100644
--- a/drivers/media/i2c/t4ka3.c
+++ b/drivers/media/i2c/t4ka3.c
@@ -1052,7 +1052,7 @@ static struct i2c_driver t4ka3_driver = {
 	.driver = {
 		.name = "t4ka3",
 		.acpi_match_table = ACPI_PTR(t4ka3_acpi_match),
-		.pm = pm_sleep_ptr(&t4ka3_pm_ops),
+		.pm = pm_ptr(&t4ka3_pm_ops),
 	},
 	.probe = t4ka3_probe,
 	.remove = t4ka3_remove,
-- 
2.56.1

