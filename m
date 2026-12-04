Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382721;
	b=QtdO0+MSA8mNpZ8M0LsEsQs8soFn0RlscfzfuhTNJT6JNoa1LNHsQQ46xf9SHOV9lYjm
	 kqzvlo3ogXAdw+dMLJ1T//1UKdMNMAlfwuZ0hmLNuLl1z3Ch6cbtfMdNS1No/4ooi4Y37
	 y7h3QMlQFFczCtcwuFWf/z0v7QV+dOs50CQLfuOPg8OPiQEvr7/5pfmv3O+e2kn7VyS6x
	 aeQQtFWmawJHIOI9PyxqVJVNL62JVf3wV02U2AZ9JYcAMG9zTbcXEwCCOXs0RDi/gCEpQ
	 us83xTiLjb0R5xDiHqQQlJ8B5ZQN3yfZOGpW6kGAbwrEqdNdCPK70TMzECvHLyyEsdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382721;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:CC:
	 X-Mailer:X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
	b=SRAyebGmnYoPzHmKZVarfj+IPP9cX+uGgRh5+s4+p4FBcepgxebC8IyrK4L482uKRXYM
	 RVLSKJUfo3GzOPmcCUDOxpAdmJWBoCUeKSiiJ5j3difjaSkb/JWGRbIUFI+7V/OlWSu8K
	 YrhMLNhb2T013OxUGBy5/T73ntreNSh+96twm17heecQuWiQmrpfKUKqgNsxIIgNRMbwo
	 bIsGXBT6dI2j4uNSnFbulBfyt0e72489XvQS0DITQcNeXmuPnTTycOB+n0ijUh8ZrOntg
	 kE1ak+vZyIW7sMvyNZDSKO4T3ZuOrLLUMiUgtAch8NqNtlFOWbn2yvTCgmum7o7mwcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZGASmcLH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.15
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013015.outbound.protection.outlook.com [40.107.159.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8A5606A32C;
	Fri,  4 Dec 2026 11:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D8A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=ZGASmcLH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k3oIdQNsJyf3Ppn10zGgaLdEZL3lEUxHuL0p0zObLTW6abOZOsUhb2suQvahqz2e7jM5mcipghxknZuON06eZoj/BsDg+9NeTQLpwUp23+SG3LO0plHS4C1agm6uaefLvYpTQdbhNqFwKy9e27sG2xd97F9WkNYde+pQLh2bautR9gMYjMEGACWE1q6WT3cS7hafi6X/82NYQ6cWYtN3Cxa8j6dqH8AOeD28OWYyZjEr5Gtx86o+MINm6vniU0NZakS0s5qpYuT/diGNDimeGn7njb/IY+DQ/ZndIDczVVdBIC1V9cUnSFvaxjmZSpJ6qInuBU4tTtaYSLxs9COsUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
 b=t7A/5vMx7ein3+ZDRcn+m+QS5kUzoKIHnMVU6vPqh6PJgfwshK/eMclgvfxuJkWxJYdM3mEtFmxzhhu59VfMOYrT/orEpTRuKffsRoYXi6E/d5aI2Nyegt3qVsH+mhJvmXAERyIcLs3v96n5cHBRbwTIVgwJqRk2xh398OcyxY6/4A446YVe/YiALSlyPY5wjvLx3K++uG17iK8i6lKJevO4wk9yB0nHj5qh8Yw3TxUopreWX7V6QszSeFNjrAtzi1XirgKdyPg8gImRLv9DwxD5kaRcoEGYngeI7l1kJHxFNHrVuGjAHYQvmiGZzcIv6IjcYYH/jxtShAETPysWxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xULT2MugD82m8iKQ873UWqejaSzeDv0Ml88w5xVlofM=;
 b=ZGASmcLHP6SuWRPjjyBeYy8HrtByd6pyn5yjJ0Qf2a0/fwJ7m29/sW7xjQoBLb3d5zJXpdNiKcN2Z9oNLu+W/mZZZCC8oG8VWrWhjZ8gnXpzrG+USfkmr955VhZRSHmSFJEAq7o2usTHsqYY8/72aFhEeTrdSO/XbLuwx7Ho5lcKtZZB+rnHP2N2fgpioQNT428QsRYzNZIQ1SsICNmxT9d4YKP9+lKxXZJOpmv9Y14QnrHPm5kncW7s3l/0Jc5qyMxJwz11dDGn/M5jTL2zo/mYq6sM5tVf3jFHI9vkZn/PpBZoeklS31YHxfLkKXyN2p0jhkCR1j4H6RTVfqTJzw==
Received: from DU2P251CA0013.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::17)
 by AMBPR10MB9732.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:20b:767::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:11:56 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::32) by DU2P251CA0013.outlook.office365.com
 (2603:10a6:10:230::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:11:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:11:55 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:13:01 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:53 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Date: Fri, 4 Dec 2026 12:11:35 +0100
Subject: [PATCH 04/11] media: stm32: dcmipp: capture: use ISP frame
 sequence for main & aux pipes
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
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-4-e809f8c193e6@foss.st.com>
References: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
In-Reply-To: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.15.2
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|AMBPR10MB9732:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a1cf808-150b-42ff-6a82-08df51f76871
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|261009221227099003|261009223027099003|22082099003|18002099003|3023799007|56012099006|10067099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	kLZ5ZAMztHC1Nvy04qOq+geJxExjNjCa3mioYdVy+sjMX18Yl/NSGavtRb+7qAHZzfok8FP4PXwR0oSmhLRszYWrR+oPERScg2cgGA8MXVaOR2nryhWfTFkFV9QN/jJKTI1xe/XVUaG0IuT8Fe0Dhq9miWb4ScnHlOWaipfBstE/SffoLSpRZpvzuAwlsTHRW6nXijFjhJ4AzdzJa8bNxTdz1YiACCwtQUFJGxfC0V8SZ9c0zNRNTm5JdkcBx2fAVvQkTGqJgkqjh3eT1DQpB69a+YTVVswbQMK3bqh39JklqzpERZS1xML6TpALOifXTnaQPNEkprbBQ1Cb8A/DCj1U3nrK49qGL7m9tGgsa32WLPXB8KpkmpBZ/U1PbBeNcwFmCyLZrZvLRMIXiujf9RKmjTBQ/60nUtt2+4o5loS4Dw561y2/z8oNsI4JClkLTC+sEEsGX7HIQ72Lyqoo6jzlfxRLdPtneL2NW0+hgR27om7JiuSi4say19GNmbzTvCcVCf4VundthvDPsna7K5gFchD/gED8vPYJi4B+2LRpaHBw6EZF3OMYMasFZOmHHkcEpf+mEIDty1vHumWU0EIwg6PtpVQ4s8LOE/8C4vUOKKTCuioY2A3xAVyVHDOaO4qCYISDUZPdp8zceeMFFC86A+vRhelyFVSD5pjAncoJynAjJ+JikuOPS+cl6Q8i4hTHB4Y8sxTlJ/BN3avKEg==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(3023799007)(56012099006)(10067099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vtwlIrcDSn366Hvl/yWtS1bT8AKJLRNXSk5MUBgh6TH4BNBVIav+/bT/gc3AojolTGQd4E/f3YkuHJbUvb8yaR9DfxCCZx62SDp6k3gMWC2CWmHJ7VfDM3DiIV8IT6rQEi0foFCeizN3Oix7FIEyeao7GWb16ES1M+MujhcVxH+QkPkDI9IUbhQpikWzLBYlyG/zWGCr+3sj937StQ0o1coGijLnunXCxjn8ak+H0YfxNHIRuFXMpnQf94dnPwDYG2ddCgRk465DasfGDSQvQqRQHRsbniuunRh7Wyw9W5wJKErrm1GscLXt5h+sSJC2+U5TkAUQRlOsk7EysFF63CJHHzI9RImsZ0t92r7nYZNKBGbUR0+hefUBxQQSCC5j/DY6XsjHNzxcrndIwyA0L7yLbEgg30TjnEuNfc6HKTsTLTY4IiztklQn7XZR5ZnM
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:11:55.9827
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a1cf808-150b-42ff-6a82-08df51f76871
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR10MB9732

When the pipe is fed by the ISP (always for the MAIN and depending on
the media graph for the AUX), the sequence number is based on the
frame counter coming from the ISP subdev. This will allow to have
frame sequence number matching with sequence number used also in the
ISP statistics / control buffers.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c   | 13 ++++++++++++-
 .../media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h    |  2 ++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
index 4d35372c292b..2eb0e1997f78 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-capture.c
@@ -558,6 +558,11 @@ static int dcmipp_capture_start_streaming(struct vb2_queue *vq,
 		goto err_pm_put;
 	}
 
+	/* MAIN pipe is always fed by the ISP, AUX pipe only if linked to it */
+	vcap->isp_fed = vcap->pipe_id == 1 ||
+			(vcap->pipe_id == 2 && vcap->ved.dcmipp->isp &&
+			 dcmipp_isp_is_aux_output_enabled(vcap->ved.dcmipp->isp));
+
 	ret = v4l2_subdev_enable_streams(vcap->s_subdev,
 					 vcap->s_subdev_pad_nb, BIT_ULL(0));
 	if (ret)
@@ -854,7 +859,10 @@ static void dcmipp_buffer_done(struct dcmipp_capture_device *vcap,
 
 	vbuf = &buf->vb;
 
-	vbuf->sequence = vcap->sequence++;
+	if (vcap->isp_fed)
+		vbuf->sequence = vcap->active_sequence;
+	else
+		vbuf->sequence = vcap->sequence++;
 	vbuf->field = V4L2_FIELD_NONE;
 	vbuf->vb2_buf.timestamp = ktime_get_ns();
 	vb2_set_plane_payload(&vbuf->vb2_buf, 0, bytesused);
@@ -969,6 +977,9 @@ static irqreturn_t dcmipp_capture_irq_thread(int irq, void *arg)
 
 	if (vcap->cmsr2 & cmsr2_pxvsyncf) {
 		vcap->count.vsync++;
+
+		if (vcap->isp_fed)
+			vcap->active_sequence = vcap->ved.dcmipp->isp->frame_sequence;
 		if (vcap->state == DCMIPP_WAIT_FOR_BUFFER) {
 			vcap->count.underrun++;
 			goto out;
diff --git a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
index 442d4c90e591..b40ed25dcf73 100644
--- a/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
+++ b/drivers/media/platform/st/stm32/stm32-dcmipp/dcmipp-common.h
@@ -223,6 +223,8 @@ struct dcmipp_capture_device {
 	/* mutex used as vdev and queue lock */
 	struct mutex lock;
 	u32 sequence;
+	bool isp_fed;
+	u32 active_sequence;
 	struct v4l2_subdev *s_subdev;
 	u32 s_subdev_pad_nb;
 

-- 
2.34.1

