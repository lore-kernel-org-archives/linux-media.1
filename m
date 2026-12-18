Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585307;
	b=hSQ2s0CjvRyDw5d1a4waKgWzH+zRvQ2W6R5CXLJ3a0a5yZHNCyMVgd1wbfduMRKslkYj
	 XiHxaioBJFFcc976zSu6cT6eN9b1o7zevfEdhHenEfClfvASAiBTBRZ0hIrKdrYYSvM/2
	 JyzgQQHvAaGF4EF6NqWIUos4pip95VEUuYxW4Khg8+471p27zBNSYSZYt+E+WfhbG1m5S
	 vXhSOJN2fElA6HNQ8c+mKLNIP/QQKH7xR4AMzlH3R+CAkyjFaGh2QWD/wY8BawsSvCoV/
	 vj5b4jdsI+FXEXGOlCs9zrjAIUR8GGAtBLff6i2W0VvLOngCrdjKrSFsHVVIAvKgnNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
	b=pvJfKDkF8PHBOpFaGgyXQlwiR+4f2/KMlQ59LWfAI33j7b7hhOgH/ZSj9yH45C3nu9rX
	 zpXxdu7kME4qoYY1DfcAHUGR+VNiLvFcEvlV9OL1J+RSHaoaiukJESo39ZMFE1z8l0cny
	 0Ny3x5tXt7EB0Sp4aRbPkNDeEJU/Lgu043tY3KHT1UK7xRIDkPwKKOyIb4HwuMpojEng0
	 qd2sj3IReC7iEJgIqAqHufaQ13dA03w1JMFlS8iRBwlcy/J7xnok2whbd7A6saKyyGpLv
	 nj+w+AguYt+m2Jonq6j0ttQ7/QvSeBAKqTPILItlVqDHaz4wEBPiE4KPVi1KhfVy6TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3EQHFI4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9fWyphA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA092606A32F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA092606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K3EQHFI4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j9fWyphA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pr223124912
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=; b=K3EQHFI49jSAvSs+
	tBISTtdHZi/Ndq3jkuavT6ry8Uc/XP0dZ2pZ+YiAT+nmHmDNO1hrfGYwNCPsGq+a
	RbHJHROo02CoLQSofVVnba+DZ/6yeHm5uXXpYrp//fu+Ucmvrz3XG3zlJm5IcAFS
	R794zzhhIztbWakysaEewPRsDn9Xl3by0P3ZFXATyLa9+mwj4MZWt+pz1AJckUHj
	l6rEni7pYTUyEko3nGXmHDzJLxNAsEadq+R+V8vgbaiPE3P9FkQQq9LW7ULHkhWV
	mO0ZHNR11FRvvksJrmyaezq4x5hXCsaTbue2Xr2cGGmrYCepsIlJ1hC4ozXuaQDE
	8jh/5w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8nva-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:15:06 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so301771385a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585305; x=1798190105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
        b=j9fWyphAyaPdbRbuGzx7n9N55bzrtjhTC5rInuO+hUNKRj9EfOzDMt2uKagq6HwZ25
         NlhEMgH/GzdaNE5fs9EpzYlFJpNcOqevyKeX2/fCSNN63cULGQT5yxqUAypJwbNOYk8w
         558VUefJchTdQmufu2l4vZuVSwuZ5ZydASII09z7iHSE5hkchKaEztv65JkaGKMPeN8m
         lvXjguhTTcoLoH95v6s7TXLqTAA0tltFUi3ESsdnmWQHw9IBofR0lu4OYaDO63lUlSoV
         zI8+ZY7pDPgLISDH60k5TiOh89CEAq9HawdF5IXxt+qylUORzJhYgqmvhcdIzFUlB7A8
         WORw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585305; x=1798190105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/VT5LrsDKEfXg5JAid7mhAyGMFB+AeZw5xc1AJvQJyU=;
        b=NkSWoeLehx1p4nURjR8vJY5APptYuIYkzmajPa5eVipWabtiT03UdsTD12fqOHYu/a
         8UbBw+6EdKSZNKUHBK6NODC9acgduNf48zWfsAR/IP+Gj0qLhYTi55WybJaIhf+b7g+8
         KhDrK7f9cdiuWAn5AMDIbk4Ha9y6JhLAbWYb36p+60+zK6K7B245JrJBHlN1LEZ/D9WB
         aCwc7NrAIn0YQi06EuuYC6cTURhEpNWsLMUGPKrA+gF586+GWejRYFMzyXMaiSDCwZev
         YhdCqp+kthbS7Z+cffF+gzzh41DPA1LnEfnjsMiL44af4iSxdGuvzpjppjGryM9yjG4s
         Le6w==
X-Gm-Message-State: AB4q+uEQZPv8KnVFk2CgM+zRie6MAAUWpifyTtNgtD2UPWA/KHov9utw
	NTqjKFaLJ7de5pT+wxaYH0rFFEot4c2TnniIfQafbKB55hzkqgiuA8QrMqMTSU5ycutMMQkD4rf
	YrUPI7uC8EccfuzwT7ekzw+3BWZ7TaDZc0UtDWN5mALSSxeW1cFJ7NCEM7AkNZH/WbQ==
X-Gm-Gg: AZFdTZeMFqI+aGt3XE6s4zsC0jkMFA95Vk27VWqb86iQ0EPg0UdlDbux6hfvqxwgwuP
	WpSjL14kCRzrjS137v9DAAbCZFYipXEAJ1HG9KgEJldBOH6wSGIEYd+eRoeFuXiEqXFASxpm5bc
	Qg/jF94oRXH3bBslHMEoosMneku7aLzcSBAjC3tln1V5OGcwVaYdqTghwLtxjBYhBd1IFfJXAty
	NGUlT5NEQ0C+TGgdtaL/fA5/r5PlcR/S17QPol5BbKg5yJsarGaBGtZpBaNFL1C72jnlVBPA52D
	iUWD41DLGhJRFT91EEw1HAueCKz3G91tQc/P2IRXCeMN3xksRbzQoj4mI9vUu4xPrWsIwK3l+1u
	u0NNNc+jbZ4LFHIPpqL7ixHU01UQ1cpui0WYBAd0w45qD0yuzDbrTNl2wUfQBWQAyGOhNaV3HPq
	Oa4daE/xLOmrRvlbjMdJe95qvRjRN8eA1jqclNSRmN3WZ7WIcE1Yg=
X-Received: by 2002:a05:620a:1a07:b0:949:49f0:3adb with SMTP id af79cd13be357-94f0f2333f3mr912670985a.3.1797585305170;
        Fri, 18 Dec 2026 01:15:05 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:949:49f0:3adb with SMTP id af79cd13be357-94f0f2333f3mr912666085a.3.1797585304666;
        Fri, 18 Dec 2026 01:15:04 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:15:04 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:39 +0800
Subject: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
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
Message-Id: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org, Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=1701;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=dm9AyCr7yezrpD6ATJwOMn3NVFjwinm5vAcy2RVOyio=;
 b=dS5Mrtp6fL9RQLrygwjOWowbq1J6Ensei1z8C0oojsNRF/z68Y3wq2cOpEn4vUNvEgwLWWeoL
 l5ZtIRr92TCCULDwK4HKJaFMmFowaM7dajldueE1Bx+Fk8jqqDEG9m0
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX0zQB2JR+aydm
 yQze4nKRbolprsufGD21QWS20chGA236pG/dOEvdrMEDKz0QK/8HDeryhFduXDiTg2n0c9CfuW8
 1p1ab808VGVXpP5WVPtPrRJoOKqVX4XVu2hL/m/f32/FpbCvmuJUkIMky2JdwtimPnWEeRftEXg
 kZoPArOrnBvRYAST192Rh84+Q9/QfbhTdmCx5E54gZLGJdmUy99oS3lKgDwCf6oOXsaLLXXLwIY
 bEXsU12+16/vIRTc23t4bIPaevGwxx+rEvPf0s+fA4oQCYU76/4dVwy4M7aycaOVU+TByq/fpws
 P3FmbSjTz46OjDqG1Q2RZC0AvdpNzmG6J3Wx4iy+oPj+LQ7NW4kzQAukvC62Wij36Ex8n2Ko6NC
 yTOJrh1JWncttDkdXSScaCGv+RrSIoyYHWIkxko/e2bJy/A9bUn7ynQxW+GBR2YGVvavbZBr+3h
 RPzT7MNtPT4kbUpDabg==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24f99a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=J07SpyfNFAF8WK74auUA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: YoUZ8iKahZBSfNsk_tvx0W-a28P08mUh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX5cT5MDmTpxNk
 MGHupsCo9TJNIsqGqh9ZHSXB2vPMosHpFALTq1+Eq4R81dvCuJPodl8CwHJFCwH3fBxqJk+4uOh
 CF+78/xlYCRQOoUi3PgB4uDwYms0iLY=
X-Proofpoint-GUID: YoUZ8iKahZBSfNsk_tvx0W-a28P08mUh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180036

vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
wm_output_map[wm] into "line" before taking vfe->output_lock, while
vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
index vfe->line[-1].

Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version Titan 170")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
index 9606236046629c2210740d829bbf5f55cbc09f1a..11a1a18dfba1c156ba0dc80f002729cfaf6339ab 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
@@ -467,7 +467,7 @@ static void vfe_isr_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
  */
 static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 {
-	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
+	struct vfe_line *line;
 	struct camss_buffer *ready_buf;
 	struct vfe_output *output;
 	unsigned long flags;
@@ -481,7 +481,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
 				    "Received wm done for unmapped index\n");
 		goto out_unlock;
 	}
-	output = &vfe->line[vfe->wm_output_map[wm]].output;
+	line = &vfe->line[vfe->wm_output_map[wm]];
+	output = &line->output;
 
 	ready_buf = output->buf[0];
 	if (!ready_buf) {

-- 
2.34.1

