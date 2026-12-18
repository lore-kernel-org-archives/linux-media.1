Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585302;
	b=itzYOYqUrP9iCgRuravWNZkR97rsIr5qCJWtexC3JAmLbhzJM7wcYtXc84fAf6OZAAyw
	 WId/cQWgz/TRhsAzsstMI1KwUFEVKUHmYmZE9WfNQVUWzvrqIPvvfLyfndb85JDrUH3ib
	 xaZPmWhBrySr5jSvosRFIbWk13HNNvdR17KRlb57YnLGZeK9BWbT3I7TfRjbbi6YyeI4R
	 8kM5H4VteARy5B9ImfhQ3n3wvGjrX7Rh6MfcNf+MNOGRa3G3dAqNWN2rBNEsCoKAjCV9K
	 exdUVItLtOVcBSQy6eQgMJgFWMo9jX2JN88ng1p7G9PinwylZUYdUgO5uSuJjdALlKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=;
	b=08Y615qaMlVQ7R2ZiRQwrVEq4xy5lanLhoYrHH/YuuJYobaLMZivAvfQuwFMuVHxh0vb
	 INVr4nnuFkO907IBgzEpBY2C400f6cWmZXtjSZtpjnYEPRhxFbUh2KwXOr7PxT5eYgJoI
	 PIvKCfOacBtsSflVQsuYNxtZgCfYZIifmGZ+9xvVbDlpS1Yt56eo9bzmCJgoc9WYemXYW
	 fuaC364HILm1dCIZepd6oCSfH/T9H4Abx3MDB754sfcmPjtc9N5ycO/h/OjDBx1UEwXR1
	 SOQhjyfhV7hJV9YbXxjAbB+lTCDMgdblYmFGqOezu4Bgqb2p5AuEjCk8DeetLQwpy0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mY6NGaVi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbaLDTCs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4332606A32F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4332606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mY6NGaVi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HbaLDTCs
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7Ae479530
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:15:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=; b=mY6NGaVid7akkdWB
	YdYKJmsgRCG09zsk2UkYn3nRfGLq289dUoi9Xh9bqtza5hP0kMf1NbIf9QY4kkND
	uNfHyFi7bxb+jcWoFdGdJqFR3H+0GktRzvaGg6iE8d/ae2P3OqYxuIEBh/PrH7pP
	4Sm7zoJaKjUHKxT8d0s/ZhLHyJscDs+C4mukP3y74Psoj7+07+hw0qMuG++u+rhI
	SiEAvFj3Sq/Y6bVJC76QaQOd4wxS8TkhXgVoEaLDaNtePnOnz3npgDkUJrwfPzZJ
	6qmq00VXuijNOtOI7PUIyEf38yWFVuFXBa9OcUP18JdFRITSMPe6sVUDV5Yf3EYc
	GW28zg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hawda-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:15:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so186757485a.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585300; x=1798190100; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=;
        b=HbaLDTCskipejl4Hg99bgiYHJeOdOvu+qBLtS3E1gMBTApkAuJFfbKJJeOfEezkK4a
         a4WapoSxMpx8uV/kNxcbnoCt7+6ZE9sHgJHOgAQioF9fyEgP2FTnFDmizzcyTTvzvTdj
         Gspc0F10boAAiGnsSvLBMgZ5uwjawjNtwTyy4/rw9SDFds9x6M+rTS5a6jVmzT0ay0kb
         PmMca8QHE/0UD1WNDJy2JhJ8RqH9s6s9KvqnruOy2PmEkumf+vk+8E1avZamgoywJbnW
         jOHd1xCLmvv8wYBsbRYZqCar4AfFbRdmxzxK3FF2XeCDDxuKA13yp5ONfKHas9TMdXZ+
         jkIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585300; x=1798190100;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ew+dJYPMu1A7Xq8wvi4wmRBeaSUyPKO1WG94wLIptJI=;
        b=Hr3PWEEtsv2oIA89fJB94gOVXFe3oo3GYL2tSaMtDqozbwheDsNo6kwaFKTyVSqrv+
         oWvvWt1RNjyvs3AShAAmrhjSGUOb0SEeXji97/4oByE8+/Q7jkS70tGUo0yK1K3NSXbu
         ky7c052cdy+8vp/YPxi5CqaOUc4C+LoyFSI+pzW32bPZzU/GrqwKDTa4DS6cGpob9Nm+
         9F+kzgzwxzhERDGsbVs18Bu3nPbqK3PghinmjMrd0vwx+aLnmexujw5u0Lz5uCvQucCk
         Af8PpIsw1IyTNi6Btejc+6Xuhyp5CheOb/LCxXn3YarVJKsWH9sWVPoPT2/dGNTxZu1E
         BL2A==
X-Gm-Message-State: AB4q+uERw7ctiZxomJq3v6aqF1oO9Bd+WZ/qR/fByduiH16F6dZmqC+q
	kHuKtlom/PKB1BjlADKaJz3x2nqwpqmZgixT/H6YwmeNJq162wphwMDLAiTlnIB+J1EjkTiXlTd
	oUdjH2a+7kwVawColG8N4SAmujGC5xgXJ2avB7+b/uWcqPzOoWOAMhRdt/b0MyO0Iqg==
X-Gm-Gg: AZFdTZf+cM86bsXNZWX8mu/UZhd0etcNRELSRdro084ptaqTdqa0iW5ah8hvjJqH25N
	RxQbMJwfkbetqrCmjM0llhRSm6bguNnuMa13eD7wawLZ6RoT4gqEw6OK30u0af7SOQx0IKY2wiW
	kjRabWqvnk/BQQlVU4aeL2d0irmxgWOHYz1CzixiWRwhB9q0qZsIGo211S0PK0FFuM1PbluAide
	vazEeFQqdvIU6HRSE7n8iaDET3RL7cIP6TS4fczKcANEgW4ALaFmKmcD38H5JrmxaomqPeeEAH6
	z5OIBBqq6qFk/aANf9/md0A5ATXrYMBuyjnoCWoUBaxiv6lyzwpcuVgSc6W4OMYm61iNPMQDhH4
	zyrB7KtEEnxFKLSRFu2oQ5A8GgVdTspn1eRiG2aktC+bfijOoXv5bff2oTC9UmdoyKO0VBRdzkt
	db2VCq88n3loFwErHVjJz5VxyhMG2NaS8tLu276VILixJFkbCULds=
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr989471085a.28.1797585300010;
        Fri, 18 Dec 2026 01:15:00 -0800 (PST)
X-Received: by 2002:a05:620a:2808:b0:94b:7d6:683d with SMTP id af79cd13be357-94f11149dfcmr989467485a.28.1797585299508;
        Fri, 18 Dec 2026 01:14:59 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94dfe81f958sm503403685a.15.2026.12.18.01.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:14:58 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:38 +0800
Subject: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup
 in buf_done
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
Message-Id: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585289; l=2377;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=YzlnxpTmvTTPIW8WdykeBau2eOlVujuRScvZbqMyffQ=;
 b=It3DNe9b7YJe2qbci2X6tNUNB0ijz7bIL0Wfwfwp0m/toy4S1delRIn+p1JZ825KDwis0krwQ
 IXCTtOJGLq5C34BmaiYZwVIJ16VN/I+vMFQWBCJmz9MzHgwYZZ7PvNS
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX8Rd4H3HJv5hb
 0Bu5veh9EHkyIImUcq7HUp1eIUl02SGyH4HDoZ3nW6LmL5/9LK0mFq5yyGKxoWNhkOOEzHNDE5N
 YsbTjuZMuPrMFa8cYFEFa1rrnVc50uLOAqlXDzxdqb5MWk1/8RLLBaynQRTG8SfHCRW63azLRiE
 BnclGXqT4YdWxvp0ACGa1f9Ga0TNhjcIZildM/AmKB77uE00dJio0FezLv/pea7XgMAouYN2YzO
 nae3L1LypjFRFaP62yIeOyfQaw3QwxMWCMxZZp2RgZIKyibHMnJCPZpJqJ2V7ekJXhwj34PePY4
 2oFMwR0+Zusn1tpdX+m7SIrL2GUhrnGHEXTYz1ZTh2ckXPGDB3wHgUry7XmYmH6kmpN86t/i4WU
 pCLmsLd9oY0YAZo97hRRLXs/BvpyIH1F0DuQ1qUS25okY6pPE0WVire+guZkVRoIbFBsT2vWnzR
 hxA31w2FMeeKxGyJ/zQ==
X-Proofpoint-ORIG-GUID: pkk7XMATSf_S_c_K_uMwtaTUvR88Ctdg
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f994 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7jchi4dqejmErNQZQAwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfX5qhrq+/lmnr+
 0aGBYGEyurbnbLY95keUQEQ7PV1LfBEr8nbC0DlQWgvZlazN8OG+eZmLHmfUh+u9sEH57oX1Ia0
 B7Gt6Tm6Rty94+rXub/Jg6NNmsz59To=
X-Proofpoint-GUID: pkk7XMATSf_S_c_K_uMwtaTUvR88Ctdg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

Hit the following crash during stream-off:

Call trace:
 vfe_buf_done+0x238/0x270 [qcom_camss] (P)
 camss_buf_done+0x48/0x60 [qcom_camss]
 csid_isr+0x230/0x4e8 [qcom_camss]
 __handle_irq_event_percpu+0x68/0x2a0
 handle_irq_event+0x4c/0xc0
 handle_fasteoi_irq+0xfc/0x1a8
 handle_irq_desc+0x3c/0x68
 generic_handle_domain_irq+0x24/0x40
 gic_handle_irq+0x54/0x140
 call_on_irq_stack+0x30/0x48
 do_interrupt_handler+0x88/0x98
 el1_interrupt+0x38/0x60
 el1h_64_irq_handler+0x18/0x30
 el1h_64_irq+0x70/0x78
 cpuidle_enter_state+0x294/0x518 (P)
 cpuidle_enter+0x3c/0x60
 do_idle+0x158/0x2c0
 cpu_startup_entry+0x3c/0x50
 rest_init+0xf0/0x100
 start_kernel+0x7c4/0x7d0
 __primary_switched+0x88/0x98

vfe_buf_done() reads wm_output_map[wm] into "line" before taking
vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
VFE_LINE_NONE under that lock on stream-off. The two aren't actually
synchronized on this field, so a buf_done IRQ racing a stream-off can
see -1 and index vfe->line[-1].

Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
Cc: stable@vger.kernel.org
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0b569aea615b3e9c 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe.c
@@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
  */
 void vfe_buf_done(struct vfe_device *vfe, int wm)
 {
-	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
+	struct vfe_line *line;
 	const struct vfe_hw_ops *ops = vfe->res->hw_ops;
 	struct camss_buffer *ready_buf;
 	struct vfe_output *output;
@@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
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

