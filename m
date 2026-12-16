Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442640;
	b=bCCCxISxi384WLhz13B4VTb1RUdYE0PrcedACbo1cqgnV+O/2qHPrEXx8ogNTQmQBalb
	 oKpkTuA9c7cLi+XXqPa3bLRa9pEYFwUa0fIfLouvLTfBcUCPAFqXevdbSbo8GRPLrzs2+
	 so7uhtt8CBFAnA6zGwZr1jSC7EKSrxkMCYdxwL/LXjkPGy8TN6HKuw7rQrn3w0y9mQYm6
	 Uy9IXEJp+qw1bR8dXbeR4x7KxRFf+fDlYBDP9vfafuNebTQh8E5Phfm4bqG5gduhwKu57
	 ljebM8Cv5bqI48G7l6ZfjNIwzg7lCwq8Z6mZjpjxj/IchaNxEdGFJkuAi1qtUsIF86A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442640;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M6B0nkINT4TG+aNXlJkjkNT2YH81Rxk0+xDv+LxYfek=;
	b=EMi4Vs0VZIWtc0uLrMSErBHUdmkLFTjCmXsyK3vCaqQSglfThfqdzEleJUBgi/I5+Y63
	 EXfBS6ybRE5AgpUFDW44qK/YneJekzEs0E70DBBS/10MbJT012dLSjCpgS672OQB8SnsL
	 BTinlPCuxbmoaT7AWiBRL/y8oekrxZD4Ilq6CbFVXL/V40fYNfzRQ+5f9T6NRRdGqWk6v
	 npUVIxHyDP9k5pL09skkRQXzwoOiei7cBSWypxeufVVZuApuyB//GLugK20YG6YYG2Umb
	 GsUgo5XOvhvyvCiTdlC9CI20K9Poc98iZavAqMcYpbq0raQh/ziQUsPx//zn51Dmplg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L8l+zJHg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcTWP+bu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A1A4606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A1A4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L8l+zJHg;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TcTWP+bu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFopVK2893185
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M6B0nkINT4TG+aNXlJkjkN
	T2YH81Rxk0+xDv+LxYfek=; b=L8l+zJHgEyV4kw97ZE3BfLMVudoeuFmXw5DASp
	wdZ3Yt5PbuglzTZXJEVRk5CDjxN4Mi1OwQn7oLn6kGIv0h0mu+r7qICO3iXV/bwl
	W8cNq4ae4oypOXUy4Zv7P/Se7czTskOgi3tSHjSTwgWygZnjchOiAFdM5kufbFTW
	eKLCJk2qRro99GVo57ccd9/HsZZ/P+lM0z2NSIQZeiVeKgBFFz3nXBWBPSv2HzpZ
	TZr8XI5INfDe8Hh91ptVV8FYyH9AkczpJdAicbpYKcYwLZ+8hRUZTnY+HxWFCNlx
	U3n/Ms7/+c0+s7VuYvj3s+fxwtByxqJU9V2QBXV+lfgjsqdg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9crvtx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 17:37:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602bc25cd4so31466001cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797442639; x=1798047439; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M6B0nkINT4TG+aNXlJkjkNT2YH81Rxk0+xDv+LxYfek=;
        b=TcTWP+bu7bqB8/6O3alO/FuT0fObRNaDQDsRuxMo4DDir7JG6Mwk2SPtuM2NGlPesk
         +LeuxN0XtMcWCEagZfuiVINjU+afgKm+5OzIjtXDZd18uQ9HSP6aucF4Y6Y0gwiK/59i
         /kqAjy3qi8IOgOIGqa69KaXdgUfuKbCQoKv1HHKi9mMNl7tYaMbB/YFOhw0SG1ECRb9q
         mJGuaA07nsRbJ3Jwo88dG4OPqmw77QzOTdc/0DJ6RsmTrMo+Xj3VGpKK+L+ro6KFPaJK
         0I7V1esfP0sUFhA+R8PfpJur7M6t+XATf668MCX6Jmlfk3i8IxbCVo+lN8PwPHUxdTaU
         RnKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442639; x=1798047439;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M6B0nkINT4TG+aNXlJkjkNT2YH81Rxk0+xDv+LxYfek=;
        b=HrxqiPWUPmGJrZw3WQ5rFsbA9nD7el/EUbGsKfnZ1Kbrx0hUrPhYvgL9nC8GjgBfaC
         Qv9VtipAyQgj0SMu8ck1kvKnlB2/OMIjQ7j7td2xzOiwM+hep//4z2Ylvl5QMQU2KQCC
         XhzPwAkPs4VC2n9/ShR/br2/PrcDtosjUryzrkoQ8aZDzcR+87fzD9MQMyOLExO0rqya
         5wnvtfliSuz11C4jfzHLPySTu4nJntukF00bS2wYfwJ8XaEzmYSxi0jtLP57cA1RbcRu
         joONPZmLsfhPLAXyN8UY+/NBQhrRO0ipqQEspPJ1cI6FPWBpxl+pr/9OgzFeo+N64ESD
         iaBg==
X-Gm-Message-State: AB4q+uELYvPtMQ2hW9YLfXlgSWHGE8RfinZk+FHSM3lWFFe67gUmEcGx
	lec/i1c1tulAW1bDrnoBBvP3E3aU4w/Vztbc8nMvtH3YS6P1V7TSV1g57BB97Ne/MZ8N+nP0qCn
	/roqlC93hEi/6xS8hFrE/DODOAmtySxvRxnDvUFCA/dBMIvx9EgmNbtJ36Xz4q7SMBg==
X-Gm-Gg: AZFdTZc4yhXou8O83u/gdpbBBSJF4tGNOOL4VFGrTRONPbVVpaEQnT4tdcyapFAkyhl
	gCos95Npz5V5oOR++zKeWAZsMgrOuj9Hq6BeSBllx6S2IMDLx+J8EaFKbE9kiBIjJfePjcOPa+5
	ex7LESCKxX3ndvSmFYEQPxkVQ4wVIp9x8n2Mwz+X8Zm+4l7xFJI6bnx6Ubq1w1ffhRbHVbjxRP1
	JJCXwAA3WcI553d8zUvh0KnMzVE0PP17x2QaFt+8Y9TnSx5IPUPOk1JjlSuBv3HVSnZTv3+Xf7A
	rkMnYegkQa1WwgKNhwl/CTe8CsAeADKTMbiMoapu7pIIFd6rFD6DNX9nujWVE1G6ts43V/BBj0h
	ASZ9hfmeFsGa19AdedNsaSklPKMy9Znszffte596vQzSGqF1GyysdcOK4uNNvbfxkqzAoA92c87
	zWbU+KrtcVb7L17/lb+e5imGHvwRbfDKj+pA7simfZgB9tEtrtPjX9eijIyqywDPnr/TswtDIP3
	Zhd+ST4vzTjiA==
X-Received: by 2002:a05:622a:8d18:b0:536:7bde:d29e with SMTP id d75a77b69052e-5603dd14cc8mr46237501cf.35.1797442638647;
        Wed, 16 Dec 2026 09:37:18 -0800 (PST)
X-Received: by 2002:a05:622a:8d18:b0:536:7bde:d29e with SMTP id d75a77b69052e-5603dd14cc8mr46237161cf.35.1797442638095;
        Wed, 16 Dec 2026 09:37:18 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93496beasm44533565e9.5.2026.12.16.09.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:37:16 +0100
Subject: [PATCH] media: qcom: camss: csid: Handle all source pads in
 csid_try_format()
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
Message-Id: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrA2YRC30KqWLZBx1pEbJ2CIE7
 26sy7f4P4FQZBJ4Fgki/Vh4CRm6LABHFwZS3GWDqUyrjW4VullE4TKvH3YBSTUPa7Vx1teVh5y
 tkXre/8vX+7Z8/US4XR84jhM8vv74dAAAAA==
X-Change-ID: 20261216-camss-compliance-573312a3b40b
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Robert Foss <rfoss@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
        Milen Mitkov <quic_mmitkov@quicinc.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b22cc4f cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=IkOlzw6ImNWnIyXv7_cA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MCBTYWx0ZWRfXydiEC4oydkR2
 T4OO7W8rjCwIo1FD2JrBJZrWepYAGq6P/MK6V7uGSF3KIJDUZQ4qM1tYdJWSvRePLHWRJ2k5kfs
 0+UE4VsQ/EvaFaJWxqR+cJWpsiDzaLk=
X-Proofpoint-ORIG-GUID: zcZOKMt70mQP7sQIK1dKq7DrA1weQCAK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MCBTYWx0ZWRfX5Y8wp6KiYqJS
 9JWQVsufxxF3P1J69lUb8vhUfYYUk0Whl1fMlZ9Y3UHFQBuC/Oto3SKf4XfYDugpZH4bgKm9RWf
 2MwVa24u9piIvCfu5y3PfsOWODsinq/fetX1pzPYSKwfj0Ugw9lq9APsu3hYJF7PbF1oLwl0XcZ
 IRZ2T8iEv4iX0BQortON1V/7BwM4UFNFE8oxPE/tbrTt4koiEAUWwvTgXt4Xtl6NO3HzkmoaQ0Z
 CzEeuyOMzvIW64lx9XGJUpswFOKvJ3IMAq5m/OrMlWVIz6Vg812r2EclS2XoxB4ZweJJZIsiHL5
 GkuElWrizjzXgzqu6ZV2P19sdOM8ygFjSXS4mCKXHxfKNTmgYBbGdvwy2xfeOJBgy0VDeYEXhHA
 +PI9WvHm8A71jpvMGQZRH0x2tZ06tMiriarjD/dK2emUF6fPQzLTYRsYiOCXRURpALSoozhLmop
 UD9zNZyEkesfFIbEQqg==
X-Proofpoint-GUID: zcZOKMt70mQP7sQIK1dKq7DrA1weQCAK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160070

Since the introduction of virtual channel support, CSID has four source
pads, but csid_try_format() only handles MSM_CSID_PAD_SRC (pad 1). For
source pads 2 to 4 the requested format is returned unmodified, which
breaks frame size enumeration and set format, as reported by
v4l2-compliance:

  fail: v4l2-test-subdevs.cpp(171): fse.max_width == ~0U || fse.max_height == ~0U
  fail: v4l2-test-subdevs.cpp(448): s_fmt.format.code == ~0U

Apply the source pad handling to all source pads.

Fixes: 3c4ed72a16bc ("media: camss: sm8250: Virtual channels for CSID")
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7..64508633b2a2 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -843,7 +843,7 @@ static void csid_try_format(struct csid_device *csid,
 
 		break;
 
-	case MSM_CSID_PAD_SRC:
+	default:
 		if (csid->testgen.nmodes == CSID_PAYLOAD_MODE_DISABLED ||
 		    csid->testgen_mode->cur.val == 0) {
 			/* Test generator is disabled, */

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261216-camss-compliance-573312a3b40b

Best regards,
--  
Loic Poulain <loic.poulain@oss.qualcomm.com>

