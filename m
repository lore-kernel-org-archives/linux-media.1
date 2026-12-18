Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594976;
	b=DhXSPTefUfKnEkYZnK8xifBfzD15grrpn8SEZOztpGqKXf35PJrXlQkyIeT9GSUBByCc
	 d4j95Skph1sk24RChMLxYdJFW+UFMkGziJf+ipYXn+lrra1d8EHrkHpPj63vCDrXUGscm
	 0m9IOsNF3orujnqP7PgaQCEMEPEz49t3smvGa8QxxY1mrq2+W5KfjB82AUvnRdH4sdCgI
	 n57J1RaHsAZTJhgFrocO7OLwy2kNjk+x2Z/+A/+blnNWBIS0CEHaNb18LobBYFgge7gUU
	 CtZMlukwYch/+I2+8iNBasOh3Z57MFPMNoRCKYSgHe7m4w7Ly7ZRr4dn7WyARHMGMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lr4+Cwxp/TbN0DgblL5SWmColFOqTHfIGzRLmu8xHc4=;
	b=HYgUAjHKFq47iYnASekbFn/xi7pbTJuZ0BH+B+usRc/FsYAHOIcqoVlqxle7AJvZ7wVh
	 JYPfzK/kWzFgKWUE/+2K+1oFT5ZdKmE1JQQUsw2fQH3LdSE5wonw0pvPJmYsXK5ekhIQj
	 rTtz22yYd8cU2pgtzmlB9AI/wbCKkXwgwYGmGxt8KrdqIonMSfZ9kqOg12YBeLkEizIBE
	 oQvBj5iGZ2m2+yC4/JoS2JlXyyX44Je34hPCflncGAaI6lryIQAqAyJ95cbfFlir+En76
	 BervdNvDW0tzPPq9dwEGCXn6C5+NkvbHUU486MANPqjKoc5DIV3AsmEwVZyI24lwJoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLvL1SON;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AvNEvY75;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E76B606A32D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E76B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SLvL1SON;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AvNEvY75
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsRA1523781
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lr4+Cwxp/TbN0DgblL5SWmColFOqTHfIGzRLmu8xHc4=; b=SLvL1SONrifaI16H
	XDVlbrqYLtuSHWujjtaMd32KGITkDNWhzf7dMNJ0gaGdSO9JbXW1aFfMthOa1JEg
	yzi17JzuQOP/krafa+gRcz5bOxOzX+hFXRL4PHBxc06igcNCmibZ6Ge/IEWNE3/k
	rz0q8emzzSuYph+OWEZE/t/dweJkXebYCXG22F4tBrxbhZ6nbfbZ1ezq5JMKn235
	ehbxBC6QFti5lpswwxAUKqkETc11QkKM8Ov/AVrvbJJyPX3+EeF2C9Asl6t0V4Rg
	b2oDD/TxZtfeHsVZwUG2rPB6xe4D0kqysVMS1Rw4WaEsLQQFRi+RKg6V3XC8t+h3
	BJqVwg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hugc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:56:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f37c94ceeso122358385a.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:56:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594975; x=1798199775; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lr4+Cwxp/TbN0DgblL5SWmColFOqTHfIGzRLmu8xHc4=;
        b=AvNEvY75OOkfULe3RdFhiVyTnVEzcihiI5qGdtsA3wqEm0+rypaLZ/gH+5WB1eLEs2
         GdN/8L1e+pmnVWWeozX5yUERzlU09ir8O7SqznKdMgcvkH9LaMxuDFOMbtA6BSTWnZV5
         1w6gson4rxTreqdOyI/XF+F+hPNJb5YpXE0grh/DU8Oa21W23D6D5NEc0r0r2bpzVaca
         Pv7SfMI38ns5sTS59LUQ5DTopU4ykn4j6l2HS7IWTlIvbeMxMNJYeyajPNRX6Ua0Hw2m
         2eOur2uGmYhSeAp9QwUdEFA1llCbIUei/oMfVaUvq9l9stp+cl+1JKZsw0NqrTuWDvgt
         CpDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594975; x=1798199775;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lr4+Cwxp/TbN0DgblL5SWmColFOqTHfIGzRLmu8xHc4=;
        b=UbtNAos9rlvN51xtnjKySlvIlExMCAxqIDeb1QUbm6PlxXe4up272N9SWps5UCK27n
         c/useD1O21B8ZPDtcl8Aq/AuJkaeduWOItF1ymhQqfb4AMVMR3fb84D5zIFkW6zMGOxu
         Sthi/cyeBoZjLW1hF/1Btwad13H5BWqkCyddV6rrtazAlPvqnlH46A3TLBM9IpR3wxL3
         esWVg5RWCpSSBjxrcBtcwNVvE1lH20YaZNXAWZg2RxpQZcBEBlwvRNMSkry6F87LdgVm
         WGLZUQrBI16MdX1xFbad7cT5ax+qb3prvonmIzR28QzqVcMw9YSaBb0HU9GSLtuFdyef
         oS1w==
X-Gm-Message-State: AB4q+uGYOOlfZN4XP66DpmWQZCS7q662JAO4aqAm3BGaE/I1oCzZbdqM
	XM4YN3q0s0H7Ss0xOmwt9F3EimNT3Mw4vdgWndWtFoLqARwr4a2fnnsZ1ARIzv0Uy9kURVlsuL/
	kMLxqlNTQxY5bPmUdnC6xynIeca9nU8KohJ9unBdnyrNB1pfLn9mgn+rnj5owQcxloA==
X-Gm-Gg: AZFdTZcohMXMWr0R5RshvC10CbVXq9OlP1sjVr38HE3k2xuKxIBy8veXXY4UlGVkliP
	NAWXMLpaj4KnufabtS5ENBsUZ5yOraEcBAOQNOc6lQsc9wNENtLRk8FjYOoSwbhsyYAqYW5Wqem
	WSxQlePJ68xvnxU0w9CuYtGQQ9J+uv/TpGwZrrX2hsxVOiSRFYwh2tdXB+x9Z79ksc4XatF2Ggh
	uZT3Z7CGlNu8EMXItgg2c1JKyU9keiiXSOSzRdHO+JIdXA+u8u0A5o8Oby6KvUJJBWxuHnDN/l5
	olSoE0FLMOP1bZwHsDQ5cF4fw5d/7nK3KkGbLtq0erx4w1kukeW2lbr8AmrZJ0lqnXepvT95BKS
	oOzgyJLEF31+7zKjlNexemJW1FSUvUDfdfxK54jVMQn/MepWtNVAWi2Gg+ZYMej46XqX9BIZTuR
	OyAGqG7UPE+RbxTea2T8im071dUghtFQ9cb9fZaWpZWVO55Bcxp0E7IltMb8l2zqGPZp/X+1B3
X-Received: by 2002:a05:620a:28d0:b0:94c:9839:880f with SMTP id af79cd13be357-94e6cb82392mr1276133085a.11.1797594974823;
        Fri, 18 Dec 2026 03:56:14 -0800 (PST)
X-Received: by 2002:a05:620a:28d0:b0:94c:9839:880f with SMTP id af79cd13be357-94e6cb82392mr1276131385a.11.1797594974431;
        Fri, 18 Dec 2026 03:56:14 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c569802c1bsm536625e87.44.2026.12.18.03.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:56:08 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:55:36 +0200
Subject: [PATCH v2 13/26] media: iris: refuse decoder and encoder commands
 after a session error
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
Message-Id: <20261218-iris-gen1-fixes-v2-13-5eaaf1d8b652@oss.qualcomm.com>
References: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
In-Reply-To: <20261218-iris-gen1-fixes-v2-0-5eaaf1d8b652@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hungyu Lin <dennylin0707@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1811;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=i+VKoA8IISHc8MZnus25CxgJnDBut8wIbAA0Am9gPbY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJR83s89X3EA8US0f69zzzjF+waN14QtKJ2CMK
 1d3v3X3raaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayUfNwAKCRCLPIo+Aiko
 1cKMCACIV+mE9EUdQ0KhK3Sfyl9JWLVYj/tPyYnBtSj5MLpKQ3cYt9xOf4TnTnIRnI6fVsHTVLu
 cNle/H6TqUMLkM0byeLw82EQwsEmQfGesVT5eA81VvhGDgiaBI72yt+Q/oAgngUaC368Baqwfkq
 8SJ/XHf+/KG7+L7q1NNTLtY4hqXA0Je7AUawOc3tV0WnAVOb6xx6oCuUC4MtAlKYg+NBP1V14e4
 evoEn6TR7h9TtP5bzKBBRIKZv3F9b+Ujvg+8ZnEzp1rlip4bXPkq5GQR+0cK65EwuBOEteTQXtE
 xS1rmVH6zNLFBwKFurKqxAYrke51LRm4eHlNM6VCmxjKO/FJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b251f5f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=dAobwsFCaUZEYKZ_9yoA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: UKGH3PtfwX-OZOUPGMaGFH1pX7q5VtKi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX6mNfsckGi4C3
 tTfElGZIVOxA7B9iaWeE08VazzNaj1KQdzHCv5Wu+wTQ1iYGFXPVRRHG02Ri8n+MMYra6g/UqCs
 VzYvUSPIAqSTKYskMpux1ohYgq3C59zGiTWwucaHR/2FG7s95LXaGnDJbQxTfpIPvkcZr3vnZfZ
 g0Mpr1Ozfka6XoC1l/UoAi46iKcrX7o/AscoYpBix3YzC6ntdtET1EaZNJf50DojSwPzk5zgZ8Z
 6wYyupDmBDcaD8S3OOi/GSwW+ywXU8kfh7diOTlwIk7xhpIEstNoUuZeOgbUZFAAnm9MxSzETyF
 CqAHbz/W2aEkzSv6YuTuuE2yuCJC2j9Q9zEUeNaoDhuNPh0SEvojpBGZ48hqJvRimo53myfv7gO
 BVq3DqE+ty8LocbPqQSTI9CYBWG3Xw4lWnN4/Z4E9EA7ow+SNazjPr8gTzum39GdKVy5xDHWa5N
 I0kUT0ulI+Yeo3yil7A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXzT1bQGKAoned
 k9TZfXrbWiLYWkGWQ9wKJO+sBSmnUtB1YA4+KurW0ADUYrktoihzKflA4eWKD/tG5Q4QDO35CBN
 ICySVY9e8U/FJJ/e9Sw3M2NgFUJxNUQ=
X-Proofpoint-GUID: UKGH3PtfwX-OZOUPGMaGFH1pX7q5VtKi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

When stopping a stream fails, iris_kill_session() closes the firmware
session and moves the instance to the error state. Closing a Gen2 session
frees its command packet buffer, but the source queue is still streaming,
so iris_allow_cmd() keeps accepting V4L2_DEC_CMD_STOP. The drain command
it sends then builds a packet in the freed buffer:

  Unable to handle kernel NULL pointer dereference at virtual address 000000000000000c
  Call trace:
   iris_hfi_gen2_packet_session_command+0x34/0x64 (P)
   iris_hfi_gen2_session_drain+0x60/0xc0
   iris_vdec_stop_cmd+0x24/0x50
   iris_dec_cmd+0x8c/0xec

FFmpeg hits this on SC7280 with the Gen2 firmware after the firmware
crashes in the VP9 suite of fluster.

The buffer callbacks already refuse an instance in the error state with
-EBUSY; do the same for the decoder and encoder commands.

Fixes: d09100763bed ("media: iris: add support for drain sequence")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_state.c b/drivers/media/platform/qcom/iris/iris_state.c
index 32a6a9184039..55ae233d6212 100644
--- a/drivers/media/platform/qcom/iris/iris_state.c
+++ b/drivers/media/platform/qcom/iris/iris_state.c
@@ -263,6 +263,9 @@ bool iris_allow_cmd(struct iris_inst *inst, u32 cmd)
 	struct vb2_queue *src_q = v4l2_m2m_get_src_vq(inst->m2m_ctx);
 	struct vb2_queue *dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
 
+	if (inst->state == IRIS_INST_ERROR)
+		return false;
+
 	if (cmd == V4L2_DEC_CMD_START || cmd == V4L2_ENC_CMD_START) {
 		if (inst->capture_setup_pending &&
 		    inst->sub_state & IRIS_INST_SUB_FIRST_IPSC)

-- 
2.47.3

