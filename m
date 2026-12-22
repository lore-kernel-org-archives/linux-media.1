Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922495;
	b=pUnaAILzoVd83hBwpdv610DNjBXeAtV7ges4KxdExUngwOX6/cFA7mBjZTgakNem64zI
	 I3PWzBqt3F+JUlTlksVBkKH3FKFT6F8aDx71hG/bZhtYqIeWTxYPTJswHRg/3MfjGO//F
	 c0ftZmD6p9ORXJvco/7ZJs/aPXjbu/5nMLcW5YdlawntsFFbqVIOzH2HBUPkcyBJnByDQ
	 oWdxC6TlSJdkXnQu29R3uSoveLHcIKPEcKQ8iO2Q9NBwFSQJLSwPM7vssrzQeF7xpOMpc
	 aaDUkFUetKGi4GI5xlt7Q6noXYYRIN0+XiyPjofChQhndScvCJ1BomQigjuWkQTf5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
	b=XOVUvANyGQejwUHq36fXBjjKcnCfqRT2Bw7QB8sn8MztKlZ2HbV4RbgvkK2YPpOwHL9y
	 SbYm/szRHjMCbf1Swt1j80Fbft/4GNv5SFgzuzj94OMRDyTGnYPXFOkL6oQOzX9Nh7Ogw
	 rzviSZ0XVMFS3EpPE7406KtwOkAcfpmAM7aVRFOvwPcJhCZ2dJz6TI4kzNEs+a3VPG0C1
	 8x49J0/KPzTXCkx7MFVOrYetUBJzjmDIXHxfiduau0CBbjGrNs2hFcZzy4qKpYCB4pLbF
	 4InI1eBRAzQDLSuEvSzVzpPJSyuKLlMMITIO5pF7sxOEHX/tvjWuO9+L44BUSIi8xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2538D606A334
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2538D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FovgBtzO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iV9ghZ1G
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V8O91519204
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=; b=FovgBtzOc83WH4AR
	1LAQ8dju5ZqkSk08m2KJysf2UAs9lXeq5yEMgGt/IghmiILsSLfGJrYBpENfCRGY
	xAnXPm8Ay5AhGJnzrKc+Y13A+WONZ5JyNTWLrVfxlWKLBL9dH7roFDJQfhgM9Hof
	hIlbAcOWCAW+HPyjKJftSn2KNEwCyuVeWJhWArVSx7O5zLYvK3ESkwsRgJTs5D9+
	PKqslxAq+J0VhbyGQv5cRn0zBI78EWkqfmtoiYuB4KiXKGw/Jg19KIp6ePMiDZgt
	XxWaqtFQKOzhAva3EbgkJx2aGAjKLfK5VqUEyKAFKxGUV2oQVHKeUbik7+uxOgRX
	d7tcug==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvasjcd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 06:54:53 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f716ab12f6so8063145ad.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 22:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922492; x=1798527292; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=iV9ghZ1GWGKE4UXwbzjMX2md9fC9xRearOVqMWwEfVzikwNlgFTnJiuJXOWw1VH8E3
         /02YMMK6PclL+7F3Nvh6XYMVRKxEHyAUt6Jv307EkNHquq3wao5lcOo0soBl/4ZIqCBr
         URZIo+whurJ/rDQ40OJWfO7hZiua+InRfNRtsoRanJIJTOdqac+0N0/uFrgZyGV3khp2
         HXcFvWmj91N1M1Tryxz5KhzaKY5mEozb95npjFvkaq7ECQyBFJ4GKDdd3B4EUeMNg3RH
         1pu5EZTfLMzzi8yPEOB8AiLtiCtf1axK4vM2p9TpVbg4qgO1Oy1lit1JS3VKFeYlK8S/
         Z7hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922492; x=1798527292;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RprLt63WXm/Q8+RFMD1XtWzprVDpc6+0vxMg0p9rEgw=;
        b=NCNgde25V5RtA4dPHJJrD/OeCP/Lq8CfKYvO8g4Wt0kswfo/sDtKoMIYTVcpSv/cjS
         uHegtMtQfZgHYDpgg79oFkoaCv3T9vbgTwcwTkPJOjRZVOS7EJ/SqMMdrjuO2obXDQFy
         ceqszKC43hfYtdZlQ8tWWjFYUhdafPa+/6uoohDxMhmGr+IJBJuA9d7BMPZf0Gz+bMqr
         DQhRsA9z0HRIUct1iRWt+UDg5QRSCQwwal8Y6VxSR1+l0wxn1Trp5Z2c/oD05Pebba7j
         Aattb2BoOIw2mht+xGV87NeHoeO4FecXzPQQTfm6QuMZgWY341KUg44/y8hPxE5BD6Dp
         BSdw==
X-Gm-Message-State: AB4q+uE+kj+9ia8RQJMQv6HfifoWIfc3elbyCo9IaqdYbWSrwsUrVXsY
	8T2MlV0YJ4EIN+nKF4PcJAQlmvbpTruu+rKNjsfFWd+1vFfTIi1WxgiVYM6vq1iXCYYhDtWKURT
	+j+eIpQGbzeQKgmKJp1MhzHj2Rpr7+FfGMWELWHxBiJXMamBZE9r06HZtNUn8x7MWTQ==
X-Gm-Gg: AZFdTZf+pYnT0A8YdI4MaAt06TzC4RX/blzvynA9Na1ITlm5Wkm9punuMx7xsdPegka
	Jn4gJw+2E690CuCkBCSsBwDEXN+A5g4zcat+8TtaV0N/5WJkQ7Unsrtkz44hXrBTFxfMdtgujn6
	4WRP1ILU+vNfMsMW2+cjZVWYm01WPCAef6AwU8wCAP43c/yYaVd/7IqtbQLmAAph/oIGoIqo69h
	D5cAFgLizKYdwCZAzGSUJ9MsQgk2JBAUj6w4mpewHnkh4qzTCFVblzot/AaxBoN+EpjuogfmnwX
	z7PXNGlRT8VJkaIVmw0Zgza6Lxcue5CIveQlNHw1rsMUD0XiU9eLiGdErOUOK4SBFeqvibY5jWW
	MBLM9AL0xg64syXeiO6EGR/CL+SlaAui05WFeeWXwUJm2cF21b9AmD7HDPy5AfWN2i5DCQdVZnD
	kY2il5sWJb7IMMOVI=
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261395ad.35.1797922492074;
        Mon, 21 Dec 2026 22:54:52 -0800 (PST)
X-Received: by 2002:a17:902:e80c:b0:2f6:ddc1:5056 with SMTP id d9443c01a7336-2f772144af7mr11261145ad.35.1797922491619;
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:51 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:21 +0530
Subject: [PATCH v2 3/5] media: iris: Fix NULL dereference in the decoder
 instance init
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
Message-Id: <20261222-iris-core-open-error-fixes-v2-3-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1131;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=RrXfzmj9WO9fyYrv263+NufW8iCMqqMu0I9dwsrXIko=;
 b=CRADzy5N7zkbmyp97aMUb4tA9vhTKDXg609yObegH7THo0orAnHbCi2sDZF4POGDqNLaH8sFN
 +2NBpMLkmwUBJK+0ANOHzmfrlsvbgX4a7TQuk/KgFCVASLVPv/tuTM8
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a1ebd cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QVit9S_wQwOreKLCQWgA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX0rdt6Q70KNJR
 lFj2bto1od0mLOYIsLnSb845F6JrLqeHpI0WPcn04ibepE3iCMHly3CmbQiMRjlDCXzObC8wVsV
 nNOXyB4zBTXR5u8SLUvbyNtWn5dcg9cC3jpzcPCf6rtm8LkICcV5awuLv+KjN3+jKpwsKyLGxWM
 lh8jfOv7bSMysqdVDhHGyzNvu67zMOh4Fuq6dOmkNi+XlKyg+PutxK9QHPWyx1fj3XmX5M6H/6V
 nt0w8e6fDjogrkFtQNGSsBB1TmnhmhXQ+uQ6dTQyH99KenUdFfInKeVz4x5JH50y4TtXVXpiM4q
 9F18wQ+1nt8+48ra53gcpmIxT70ytNZnAQIKTHSOc2gp/F6iYDSqNgz1ohIF0pf6hIjAbDCJaS2
 Lc9JCJoG/khmhH7b15xKrNcvXXov6SY1KyLcgGThzlUfn18yMBEue4ScC7QvEaVZfFlzakas7vj
 8u8y6FmuRcRfstOdOYw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX+lc+YU2SaTS7
 U+RQxW4yy/L/c81E1tpXJxYyyHPSZ9YZh4vmE7luamUt7D/pJjCnnFnaTlijl8l2OnrxxuSuQQF
 0g4gpGjTVgeytRewo4sq2FzYntzhXyg=
X-Proofpoint-GUID: btki1r0rwdut-IY4ujpXlDC-2rj8u4zW
X-Proofpoint-ORIG-GUID: btki1r0rwdut-IY4ujpXlDC-2rj8u4zW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220017

The decoder instance init uses the format structures right after
allocating them, without checking for NULL, so a failed allocation
crashes when a decoder node is opened.

Return -ENOMEM when an allocation fails. The formats are freed by the
error path in open.

Cc: stable@vger.kernel.org
Fixes: 38fc8beaba55 ("media: iris: implement reqbuf ioctl with vb2_queue_setup")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_vdec.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
index 0dd33ff447bb0..2c7d173ebd0b8 100644
--- a/drivers/media/platform/qcom/iris/iris_vdec.c
+++ b/drivers/media/platform/qcom/iris/iris_vdec.c
@@ -24,6 +24,8 @@ int iris_vdec_inst_init(struct iris_inst *inst)
 
 	inst->fmt_src = kzalloc_obj(*inst->fmt_src);
 	inst->fmt_dst = kzalloc_obj(*inst->fmt_dst);
+	if (!inst->fmt_src || !inst->fmt_dst)
+		return -ENOMEM;
 
 	inst->fw_min_count = 0;
 

-- 
2.34.1

