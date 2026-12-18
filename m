Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585297;
	b=WOl5py2DBQzLJ8gZu0nODwtgkCJWRiUa1gBU+R7C7dKUoVOjmFlo4xc083NnTccK77zE
	 8xmqhobNLA9YW6QmsetPeFgUhvjBEfL7c5ovlGQqCIeeQ+b5up9ITNAg8cbunJo3QH55+
	 B62VGfJGZFfINmx16nepCL5nxGWBSZmMrdtKCc9XZgYKtQNHnVnAEVVln0E1UDehKfen1
	 QrZTpuVDzzcP4N2VgfaqPU4yziRw/olpq6tId1sFFlbyVq0Wm2OZDeR41jYaBxfL1ua/2
	 e4puvzSLlvAe759EfR2dI65Ao2AC2xNzi6M5tRIoSzoyn+DiV/FlAfJdcr/eIMb6txw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585297;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
	b=WbX7qowD5ztDf3IDAqW0YUIUzxGsnRSK/WmZteOM1AU2ZGhgT+gzdQPltqxyQMkfudAW
	 NI4nggFfMaLeGzZ+Bcff4Mn459p2tBA72n2ejtmCAzesZcpYrMmJ/HV1rHLzRiLdqhM9f
	 odHRg4sUgrG/NWFKPdVgGNZm9fIiBEx6IYgzheB4u1ij5pnifw/SHpeWUgffHjkOv3RTV
	 ViCg1utmhf0L1Xv458z4SXurhZDspnc2Qfjdzup7ayVbCkeDYNqiqdAa7FKhxjToBBRui
	 wNIhepLDTHqWVzMvhqy4lg841gRR31FV+Zn6XHPYykLh+QdMNtBqADjeomsUgNBRdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZDW6D7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dayqWDbT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83CAD606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83CAD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fZDW6D7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dayqWDbT
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7bl3189162
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:14:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=J2qGE54g9upAXJS54nfWPE
	TgS0H1Vkmew/KzNpyPSIE=; b=fZDW6D7nudVY+5dHwPD9gzPq2rltJVgUfbJH3X
	se5dWkqOBSRRN9V40g7FpGEsP9JMpUIfsyoX7cNNLteOYDPdmvSfXoPw1Fzy87ie
	XSffowC2+Y2jxuRZznTSx1AdOEsNKAgDHBr7XDlheX88jU+RRIrKmBX3r4Obmy/i
	FS64yZopuHJt/IhZd8ii17lLw/0JJsmVPoo1q1uZFg9N4Q0fqGYUeMQWMbDIG/7Z
	G2MccNksZg0UtMiNHDHjpDr5R/NJkl8Zfa3kh/vljBEN8CE2Vy0ErKVCtRq40piU
	xBsZJWQSvGwWyz3DmePT/3qI4qg619d149JT4HwMmeIDqIaA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313f3f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:14:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso276445585a.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:14:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585295; x=1798190095; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
        b=dayqWDbTnlHtWLA7eSAoDWkogJmEQ2C6tG3YmZx2/EW2JZRKNyJu3PIFIRHY8UJ3j5
         7bQI9F9qsG3hKM/rfmHJR745EJvEmhuZfAp+4iTP/vmSMJ2nuLBt5qAIacIRw8mMizGH
         2Mo2z5Gu1JdwXa8+izR5wTn3lHVbbcZigDTngjBbef3g9eXBIjpq7x3Fu5gJ2pGEet+X
         QxcmBqR8okMxoJhY+tBbrrYM7uwy0lAZn0v5o8Y8/UGlfrJf4WcykgHHKFA8ZR/D7dBV
         9RDYqcQA2NuDc6w9T4Zd9LIpZJLLSkowpIRYqyXRF+ypdlNA2QIQuYwzslw8vdQwpZPD
         Ijow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585295; x=1798190095;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J2qGE54g9upAXJS54nfWPETgS0H1Vkmew/KzNpyPSIE=;
        b=qKoTWFjyyc1C864YyOLNfN5KWEt47zfLXNuAyWiz+jpfmbc8gi3O/7NW/1UUjxZNiA
         NpBrvifZm2ppqgpGXc5jj8mcAvD3fQ/0in/2aZo+z3rmm5Xt4wIrmijLZLmEX9wkFLGV
         hbDPEOfhCFcHitN74JuRSvGlMzBQwD0CacQ50q7FBe5SjSzQcY8tOZKD3jrK0tNqi44L
         pku6NLia8vDjtO/TdWBRRDEMMYvqnSJXbQXzmZhS0uXtIFINUE5zLi9WgLIa6Th4sPUY
         +wVRDAvq4W13dQiiDaECRYTVguUOe2OERokU3Fj4a+FAZUfeLEc8JlBSUoQiQM1ffvdZ
         Un5Q==
X-Gm-Message-State: AB4q+uHEekuJxTioBbBvWFpDNn4XvGzWP0nTTz4FzbPhE2NUYjNLslKs
	vRVBIew3KtkPzbOCV96rW/+BBC2/CWC7OYGTlOZ8cvlBSE4Frj4b+k7B+8N5sg4XSp5BAV/B+Hx
	t7t+5JEWg8G5LrYF1oOlNKTu8F3LtPq8uzjROVHUmji8hGwdFZi+jpuPeUER7p2ecEQ==
X-Gm-Gg: AZFdTZcvF362CtzA6pav3qpJIpvVG2ui/11yBZdYOUamoVeQzd9mRQBZWzmuExnAk76
	jMdod1JB7y7FOiI67ETRbzGhfH+0pfReYq52AxjD/ppXAob+MrOCTM7Fwhnio77EHl9Ae+08BP+
	sJtJC55WSrOl9o5vUCZCnRvTfS1YK7R/EPP1nlvn+cdb/nliGPAZRh0cX9pmOLDN8TLMsLSKYqa
	b6A/plkOIU6yxoNwEXBXmzGBCU1aiWnSDbZM0r3vKqqi+1CGG+hNYZKtE5vSIodwl/QhZkrcXHd
	cWNLpVl/hepKjJiTAETlvLwNgJ9SpCO5nN1TQTu9qrrAutQL5u67jZZLVTnsPdnUPrJxLxcVymG
	9tUyMfwxh86TWQrh5UyV3WC9aW7ro8h/6FNLD5srxqGgEXLbr4yu4sgnleFUNZpyg4BsvaB9g0R
	m3oB82nJ0q8Jpnh8MEYm6t3JL9SBrNqEYlbvNPcgO5zcmy2r5BmuY=
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr894054785a.5.1797585294760;
        Fri, 18 Dec 2026 01:14:54 -0800 (PST)
X-Received: by 2002:a05:620a:28cb:b0:94c:9e64:a808 with SMTP id af79cd13be357-94f0e9791ffmr894051385a.5.1797585294298;
        Fri, 18 Dec 2026 01:14:54 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:14:53 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH 0/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup
 on stream-off
Date: Fri, 18 Dec 2026 17:14:37 +0800
Message-Id: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH35JGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3bK0VN20zArd5LRkoyQzU0NLE2NLJaDqgqJUoDDYpOjY2loAyUA
 DkFkAAAA=
X-Change-ID: 20261218-vfe-fix-cfc2b6519439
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=854;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=BFKb0cDriDctjFwIpZos0O372sfR2oQpLiepCdyQ48g=;
 b=p9HYuFzaaS332C4Ue4Z0bHbyuIDUA6782EA+yRPNC+//quTAUL6xlrsDLSz9bqH1aSedhGe9m
 Lc0Qm2CI3krCkleJcaueRfQi/lIikEHl+E0u4SYt8AvP078owZcj7ec
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX2XUXH1ppY9rB
 m5Yn9jekX69czq5C0wjFLZNrc8Wz9uuw+2l1NSN8n6v/GSgYpNNFpzr5QYzHpa9dSa8i0mG5Eb8
 UOqYvRd6lzhymgEicEoyDj7GAROOKuM=
X-Proofpoint-GUID: gg6pmv1BHJEzaG1CDXN62_UjgKDtMow7
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b24f98f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=xX_6fddLSoL7brW-6-AA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX/XZUtkpmIgPz
 ZuPP9owN22hrR4JqxjxUvkS3JQjDYeFvI1AvxC+2fcg4n1o01kSWBJouppWW8I0sox3PoWkVd7n
 YUxC253LYYKlcGibdY65OPSLwVGBf5iYty7WE8RC+nsREQHCtaMOindbXnseiqb4yNoNPRMCJkV
 jHVtqWu8o6CPXOQQoLYjWQSaZeMESQX2zQE8RtlA+ygqJEtIIXvcGfq8c9FzbJ8G5hf9ViO1Ye4
 tSARCLDKSo7LVO0C7T5jLFmC/troSJ5I82G9PiXQSCEx0vZ8rTU3aT8jBOmeigX4uUNQ5p/Iezw
 3ovvmsGcZ7pNREEg/Zx/ND77nMlQ49wIpbBwOb4kqpGaUpP/jkweA0nnpmxwkotj16P06wirR+D
 phVMh323FaX2/mSph6oGX4BGjNPQs4cNCNi4ars+LZefx0zcbl3XDK8xDFeYIAo8UgDqfIdwiGW
 BoHSRc8KCFw8sUhjvpg==
X-Proofpoint-ORIG-GUID: gg6pmv1BHJEzaG1CDXN62_UjgKDtMow7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

Both VFE buffer-done handlers index vfe->line[] with wm_output_map[wm]
before checking it against VFE_LINE_NONE, and before taking the lock
that vfe_put_output() clears that field under. A buffer-done IRQ
racing a stream-off reads -1 and indexes vfe->line[-1].

Split in two because the two sites need different stable depths.

---
Wenmeng Liu (2):
      media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
      media: qcom: camss: vfe-17x: Fix out-of-bounds line lookup in wm_done

 drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
 drivers/media/platform/qcom/camss/camss-vfe.c     | 5 +++--
 2 files changed, 6 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-vfe-fix-cfc2b6519439

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

