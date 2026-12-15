Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330306;
	b=w3hB/RmKo7AG+BflJk1Wc3Bf5+KSNviEXToLQGoYfYJ1r72hoxfJnH8jHuB2MxzivwC9
	 7NSc79kOhsu2aXgjXZeiaXBd/Ji6EH43xHqexTku3JpY54C2ARll+kYqwqyZrrRx3r3Dm
	 OCWb5HcluKsojKS8/A90UY8ntFnYt/1WIjZSVrrmSBvl7gyUZ7mdjiZ1uxfqUEWc1CHI5
	 ObIigERHUF49K9jgREg40ZyeaCzOYSPXlyHFy8y4nz6GMCraDC2y7tjmbJP/juKJI5biz
	 EFdij6/dKww6QLxiko4TVcIqZyjVz3Qv8G/bmNN81jwxK6OLJiBKCA4W8+UtOM3vqTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
	b=RYLIarxt1QrIybDB7pmOnz1wLgwavOmltQmJvaeBaOKoAnnA6Hj/6iGLJo2CggtBMfY9
	 MOP6CNDlcZ5AvTNgVb63Y4AqVhnjYqBnTj2INWv+t7WsqHqPQ7zbP6d4D8KLNm/2wOYC6
	 kQNP409E0dbd8BposZnd2gw9Kvsu9+qyiUw58G7OcWPeeR1Oe6wYtPIuFycLF6EUxhXbY
	 8F43R1HJth1kpTwM+Bo129qkAioM6Xz1p7s7AfkQRGfoIF8H8buVgNOMyWAmDepfpAECB
	 O+IujtW7mgfDdOhvVaHaKPxxlGj0KDqlMziTrFb03kxsb60Wa2IUIXUQLmBaPVuywcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y77WNJ2+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+6FfdO5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9709606A6B6
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9709606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y77WNJ2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+6FfdO5
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9GvYu726525
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=; b=Y77WNJ2+XP3uImkm
	/TJCnjBSp/4ydQ7VGK2SNYmddqvmASZTdyO2uzKA74H9Nnu6G4Csx+F1btQQa68G
	r+6ro/wY/qJtVGTliXS8M9962y7WeWwE8ZqHPBZu1kE5y2jwL/YAw3DnAypisSqO
	fe00xRz1bw++WuXjYtlp1JEAjaUMUeG6silpuhUUnL7y6Pfg9Iya5Q7VC3B5eLfL
	xUfBR8RRbl42UrrV+lC887gm3TDuab0x22cRvrLkzIuiwtGNo4HLPkifK6jlpUgN
	niJgrPapMwWqXJmBqoEUpPvtBhG0TKy70WbPdZf2bKpbtESXObYisvqnN2iWNGBA
	d78Q2A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht6br-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:04 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so14843691cf.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330304; x=1797935104; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
        b=b+6FfdO5ctQJCnl//AKUJuFEof9yA/68LfpfmdwtIbrn185LUSZk5AFFDAVsPsMesn
         EJ0XGVlqcm+zjRhfHTSc6Rq+xwU933GIvLtwIvpzF2DFAklQUhbI5KXyDnRROe4l7g5l
         uGp7vQAtGqC3anFN48vCBDXk9GSifhq7UjQLOxqT6vUGAP8F7whmfZZ8OqIVOGlj+/uv
         mO5B0A20mCZZ7O8jGwHMzBusWOct1JjZeMF9XvmqF3i4T9n3MoAtvPJ1I4Mi7HKJjXs0
         frCU8JZfswSYbmplH74LU1d5K21ToGu0t5NDlJ0lJAUY5nJpiZlagoFs7CZFPHmvCn41
         YNEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330304; x=1797935104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
        b=LcCaoP4+wK4CmTVXAoEy2aKatNJv/uCEmzMIkf4jWiUE1emzsXmqIWwXWshFmEF0t8
         hh8LE1jDszFtc1vMj8kX9UYZvIGazI5le3fDfgFqe9i1BHBxUhxyaDcqN0YSJnxn0y/0
         j2cym6Y4xC4JLLD2DeLI5FfhpKCEnviZeJfeiMglxK1NDe1eHmJX0o0zUIYLquDqB5Cq
         fstUrfwFFd4H59EYzAPjZrcsIfUtfzXDpwz0b8TI7M3Bsn1i/TvUPRXyb99JQ5u41R6G
         CRQT+VLdG5oYc0Rfd5LFj8gMP8UIW6uAyNUDCFga9hUnC0eLK9o7DPpWv7W6qpwz1wVk
         MRbw==
X-Gm-Message-State: APuU4Z9L1rcGaExzlF45ygml4I4NSwvw6XGAs1y1ljdKrlmbeUpuWkeh
	0yN2MO8N9w3qcyOVj3x8qqA0dH4/ZNlMhCwGP+A2HDauBFAw3IuEbTkKgcPYmyVxK+dSXX0cVrY
	bGMhj8/4Jcf+KKnApaZK/9ViHdNZd+Mbl4/ksEvt3puuxcdNebxgOaGzNOTft3zxZ3Q==
X-Gm-Gg: AZFdTZdNnaCpfS1UbeA4fDkNQll09usMRgiNOqlpZDPcnjwW41l/FxPfTaYNQovwziG
	74mNG97rpVJ758qKj0WI97XSAqvBXemhpQ57qa8sejk4OiWbmO2YcIM/exWB/ETqqWI0zvKavRG
	/kvwIdgyGQMKdzqGTlgEywV5GPuRJuOlsNq7oCaaY9QNDfQAsx2PwWGRgIIRy78AT0su2oUNVWS
	eF7tVkNOmJ1LnxtS5b7wNP755KsHmtlkyhN5s08ZKGAi63OQ3Ss84y4H+atw0wpJ+mvb54jULi+
	JO2/IFHI8cvPAWe2Hz//TOILIcedFWaTKCWgAAsniRVn4R8X1fuiC/qkLx7rbiloe+pA4PLr6mF
	22jjptUUomFeV+acLbYcP8KDSOsoEtD6Obeq1wFVHe86WGO8OMyjH6roKtrwplA7PDxd7LJAvgl
	rnew2XW/6dK5+Nv0RBiTCUw7HoN/QouRkL5b8nB3Gofpn4kEmpbb6xOd+J+sbI1w0THjRCd4qHH
	Y3aBw6c+tiLdvMA8Lyk9raXmT4l6cwkZIN6z/o=
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr31261391cf.37.1797330303997;
        Tue, 15 Dec 2026 02:25:03 -0800 (PST)
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr31261041cf.37.1797330303519;
        Tue, 15 Dec 2026 02:25:03 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:02 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:55 +0100
Subject: [PATCH v5 04/15] media: camss: Define timestamp registers for
 csid-gen2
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
Message-Id: <20261215-camss-hw-ts-v5-4-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX9AGNrbbfcCPH
 nvChEbzCl12IXZxUE6dUSKMn3jkgiiT/TEmWEGrPVXYRjKICoI8tczemsUNdBTu7IvvyKn8i1DO
 jKNKj0GcU5A1en75KajFl44w2ajQ+RnGptsoDE3gtAy0FZ2G00+G5Lo4Voy0BwGWQoZr1Ebl7/+
 60YOa0p0Enx7HYPRUYcgRtZMBHZWYStsLUluUsA18MZ4vys+EBonewh2rKR0WGP4fNIdmGV0NqQ
 7knT071mR7blb/7v2ESlqDUo0vU9ramsWBzjovmQboxwjvZT2Q72NZphUkG0Z4ax8NNRvG1PlUV
 JzvQeC1EKMZIbBA9At5ZqvKS9LsJP81wlEXQAyG7G3+HGjD1NNAXOLwaTAcG8n9pIJLQdWE7NTW
 hJ+WspQenkqecuSuuzGN2LmmSyzvwoAgJQ2rbgHtblwyoQxn/p6GOx+TlSlxfJ2CNmWC3/5N9wq
 dP0nYcGcLxbdXjeyxWA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211580 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=3Wk6MWIrbtHnLGL1blMA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: T6OHgiu8aSBA8F5ZY7dSF2fW91Uftf83
X-Proofpoint-GUID: T6OHgiu8aSBA8F5ZY7dSF2fW91Uftf83
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXzNGYjwd8P8OL
 Tz14Vayx/RKY8il+tN+5dgWwtUHvux1+4FqFYTLGeROlLp5sf5Jgd0zE8R76Vzq+lsWJ8jcOP6y
 qT5PdKTOSAZwRgC0uRVHOaUdb7G+kig=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Timestamp registers inside of the CSID block are available at different
offsets from the CSID base depending on whether the CSID is lite or not.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 44c6c214f50be13dfbb8ba5d9e2e16964ded9ef6..429576b108c5292888c527633d9ac19682d06377 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -121,6 +121,22 @@
 							+ 0x100 * (rdi))
 #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
 							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
+							+ 0x100 * (rdi))
 
 #define CSID_TPG_CTRL		0x600
 #define		TPG_CTRL_TEST_EN		0

-- 
2.34.1

