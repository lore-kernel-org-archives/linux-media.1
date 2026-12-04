Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382724;
	b=RYK4r26OybicIqCbJNsyYkvhUiNB1F1ZyRqhFztlFJrqZ5wAVPmPhHCMe+cOZo6cNlV7
	 QCLmQBVlFTmPYGmIY504N9Pc/yHpH7bIV39223wiskXk1ra6Wwocn612X6KETE0DY9Ds+
	 rZPFP+DOdvIa+l2gaDD0ZXGgIla+vL7++lJUFrQHZ4g6ri+Fh1/5y32AMV9V2qcCjexIb
	 GQJYkTiYuT8n0c4u99CeVjO8MTr9U6djZBqfua63qqWM1EG6fbWRhmPeqh4Zdu7bjzOYc
	 5e0HH3D8ta+cBe5yFz0VId647YAAX5hzn7G6fxJElE3pHMP02vXupVRqiX18Hy4Yehw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382724;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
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
	bh=x4Ys26dCqx2EXqVQolu/KdiuBGOWvY1A+y4tkCk0io4=;
	b=gW0iHgkxXk0FMVJ/vgcuk9Qccpg9BAp9i4ZXYWKz+YDdRCGUG9Uo/cKvhIgGKmDTLr7S
	 aq3lKvG/YSEl3U+xU6qriOFSTz/dLkfmf80TXFx/pt/gtw628DeqKe+k5721sGLHNaJdj
	 OV7A8Uf9HSDS70NBHrwLxDk4lgYe3J+XBE9T/rffDYMvWQAGspHS17t9IBOpN1dtOS65Y
	 9S4LOVROlgghwFusKQFXHV3rlTbpxzq3v/EB4mJy1VWSppgh/P4GvnV52bKSvUOxQO5yS
	 8/k7W4jzLd8lhOTCyhhm9DpGYGOcetdx/NJwTsohuVFg17o+2mmhSA2FwUXV3ruWd4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Bq8nVoMP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.46
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013046.outbound.protection.outlook.com [52.101.83.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82DFF606A69B;
	Fri,  4 Dec 2026 11:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82DFF606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Bq8nVoMP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g7bohkVTjGKgJPlnMTZVrprOc1DwjWyX8zetsCjwYKDMESmV2bKr/48cVIQa+IpSyilXbgFZMf8TXBCyKt559eeKPfNpj2SOx26/hWjcRFj1IEJMQJNwmqSSu9HrvsOAJvG5/FIi5yEBqi6sTVtHbjr7mDBu2f2I4rbXxW8FK4/Vap4ed9r9Lb2bdFxovDZMrsg7pZBG6JRt7A6U4NHis5qbkNw9Oc6Gvjq0s/ijc2eHCEfIxArmz994u03TKfG2EndjyaCyHu7P1NboOakDN7Xg/4c1TR/GH6ND/Ak79f67smAbjZCmJMvMVKEpk3vH6U+HBfLydNGAyIm13LpavA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=x4Ys26dCqx2EXqVQolu/KdiuBGOWvY1A+y4tkCk0io4=;
 b=QSYWWuQsUVNQH4TUX3Phg50zgbFvwxrM1aU9ChEJ5lRSoAz6/vFmzZ9yuk8LfInKLgCPyp4L+TqqK2rLjZMtAyMTfvjSpP678JfH3AcWFgLGe+oHQ0VoCmnwpha7a2r2Kr1z5fP3yMQGtvmHLgjfEV3V7tkHfUvyOFkoL5zYgdfPpcyHaWJtQEltNE7zxuG/uTCWmN13hcZX08NHNhOberaM3K6HvTSlRpw0cCptfNGKLobTxseKMp+TJmkZDngi28UKepVwdX7uaavc7ONiA3Q3xgDRJRfx7D+en/YQ/YI2qV0DyFK+PqueNA05Qm5LC1M8RtgY3o/DUw8uQNhmIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=x4Ys26dCqx2EXqVQolu/KdiuBGOWvY1A+y4tkCk0io4=;
 b=Bq8nVoMPswM1nqAVuzEfIaqL+X+exHrZzAFqHwLrk8kgng1rBg9bpMwlXNMZVypSngV1qTdpvlefYpJSC9kQX3gcUiiXG3E8VoB7mR4Ss0YwycNXbzIVjqfISI/sLOTTcv7+Yku6/fYdbqScV3xjGWX+fJXhDx+Nnvcz2nBwX6vS5JIwzpCpIdUmOJcfKr/BsyapF2ies0Zw/Fvwy2ySijMrz+0gww5HQfa4jbpA41lplgUo7eSczzBKyMHRV1UA+Q9lRJoc3qWjwLSGXFN+NluCbFei7xxZWBUzgOH6/kXgqRwn9ZhkmfjPa7Yq7mUZDKKIfy4sVT09okw3J6lq9A==
Received: from DU2P251CA0018.EURP251.PROD.OUTLOOK.COM (2603:10a6:10:230::21)
 by VE1PR10MB118985.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:800:1f9::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.7; Fri, 4 Dec 2026
 11:11:52 +0000
Received: from DB3PEPF0000885A.eurprd02.prod.outlook.com
 (2603:10a6:10:230:cafe::2c) by DU2P251CA0018.outlook.office365.com
 (2603:10a6:10:230::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:11:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 DB3PEPF0000885A.mail.protection.outlook.com (10.167.242.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 11:11:51 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:12:58 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 12:11:50 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Subject: [PATCH 00/11] media: stm32: dcmipp: addition of ISP params &
 statistics
Date: Fri, 4 Dec 2026 12:11:31 +0100
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAOOfEmsC/yXMQQrCQAxA0auUrA2YjBXqVcRFO0014tQwmYpQe
 ndHXb6/+Cu4ZBWHU7NClpe6PucK2jUQb/18FdSxGnjPRyJi9JICJ8MxJjVDdaupLxhLfji2FEJ
 3GDoO7QT1YVkmff/+58vfvgx3ieU7hW37ALzbD3SBAAAA
X-Change-ID: 20261112-stm32mp-dcmipp-isp-stat-ctrls-513394b9235f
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
X-MS-TrafficTypeDiagnostic: DB3PEPF0000885A:EE_|VE1PR10MB118985:EE_
X-MS-Office365-Filtering-Correlation-Id: f259f584-48b2-4ccd-fbc7-08df51f765dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|36860700016|376014|23010399003|11063799006|6133799003|18002099003|3023799007|56012099006|10067099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|261022075727099003|261022105027099003|261022115727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	scxB/skn0rETzH+uwLYUGkntnWS7Z5ryRIYk6J943DSrKOL1g/Dna78DrMUe5yGf5qwvyV7+Npzf5TKscqJ07PLwesgnvz3A8AVR2L/8iiFODpRddJNPDpceLZ7rIvU/fUY4TwU+09Tm/LDQqDtpBiyNAe8QlRcLFzN9RwbJM+MNiQfKBll81jDxYWZXCoNVl1AObN1Xw0dnN/pwS8QOoSp9pBL4QaT8rggQDJjJxgglNWT7+ZkaZPcpBntuOSpoQOdWjBeOOh1LjCxTf8WDUuc1Ow1eLHrnMVipxo5EF+IuidmU8RoLmfH2y9CBjedC5B/NqnpraUps+3e8Ko1DO38jVxRqFCa9SnTkQUxAGZF+Z/UbfBEi117lU3q7oUedOSvhcP/8dMuSKgHCsFjlFXCLGtbMiiciALhe+/85whrBFY37GhZIyVJGRYz2Y0WW2yR+qYmkQmBA+Xvdc9aBcHRJOnJ2Sq3xXuLN6wuXPtnZY6Fr8NVVV5geqkjd+8M0N7QBQf+mQ8lMW9cV881wTkIlbZ7+ojCDtzp++/uUuF3GfcIF/X+mxZqNlfmQAWVArNqcumLadKiu3Gxuw0pXttwZVZdfKMokoMtTM+tG6tTraEqroHOV2mz99+/IK/hJlWakU/6ig1crwsqKPLAp7Qm1WniW4HU7+GzSLO/EAvRo8xoEJCbskV1CDlNGEKzGn+roBM+nR2H6ZTX790usBQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(36860700016)(376014)(23010399003)(11063799006)(6133799003)(18002099003)(3023799007)(56012099006)(10067099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(261022075727099003)(261022105027099003)(261022115727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HljdQk3YLvksDVJYZg24IMshdXKftD9JddcSDh7DaXHK+MArpZyZ2XBlEscL2cjcBnTnyPnjeyhlv8hChk1qxCogA0RSiMCctCb2jh6CJLiA4NfsFm7uQopi7+hyXCTq/7SOgVMf9E5WM/NBlmPkstJJVSMFDByqx2LFSJy9/NCLVsKGrX/41OTY+7fb1+9fZtBBm+BwLITziFkqihBOBQGeCNuNb+eMWE76Fs691N+e9hhMN+IJOfaENe8JWCzZR3/Vy10/5iEk91XgmHBexiY0X8MDPjUbQYnDFePDESHtIlnRMEy1dM0qvK/pmcQ3WCa+9C2SNW35SfizXV4qaEHl3qmTYM6F5JI49QVbzSbMnAgOnKK69EjuBLk+hOfKp1RZulm3ilSF3mQnJDAF0il65ojr2PJ3M+aUxnqX1bcFwXlKYuaLB/uxw4l1xEF/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:11:51.6337
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f259f584-48b2-4ccd-fbc7-08df51f765dc
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DB3PEPF0000885A.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR10MB118985

The series adds two video devices connected to the isp subdev
of the dcmipp. The param video device is used in order to inject
controls into the isp for image processing such as demosaicing
filter, exposure, contrast, color conversion etc as well as
control the way statistics are produced.
A stats video device allows to extract statistics produced by
the dcmipp on each frame.

First part of the series rework existing code in order to help
addition of those video devices, such as in order to allow
synchronization of the sequence numbers of capture / stats
and params.

Signed-off-by: Alain Volmat <alain.volmat@foss.st.com>
---
Alain Volmat (11):
      media: stm32: dcmipp: add entity pointers into dcmipp-common.h
      media: stm32: dcmipp: add enum to name ISP subdev pads
      media: stm32: dcmipp: isp: keep a frame sequence counter at isp level
      media: stm32: dcmipp: capture: use ISP frame sequence for main & aux pipes
      media: uapi: st: dcmipp: add description of ISP stats & param buffers
      media: uapi: add STM32 DCMIPP ISP META formats
      media: stm32: dcmipp: isp: expose active sink format & compose
      media: stm32: dcmipp: addition of a statistics capture device
      media: stm32: dcmipp: addition of isp param output device
      media: stm32: dcmipp: isp: add 2 pads to be connected to isp-params & stats
      media: stm32: dcmipp: core: add isp-params & stats devices

 .../userspace-api/media/v4l/meta-formats.rst       |   1 +
 .../userspace-api/media/v4l/metafmt-st-dcmipp.rst  |  74 ++
 MAINTAINERS                                        |   2 +
 drivers/media/platform/st/stm32/Kconfig            |   2 +
 .../media/platform/st/stm32/stm32-dcmipp/Makefile  |   2 +-
 .../st/stm32/stm32-dcmipp/dcmipp-byteproc.c        |   9 +-
 .../st/stm32/stm32-dcmipp/dcmipp-capture.c         |  66 +-
 .../platform/st/stm32/stm32-dcmipp/dcmipp-common.h | 180 +++++
 .../platform/st/stm32/stm32-dcmipp/dcmipp-core.c   |  16 +
 .../platform/st/stm32/stm32-dcmipp/dcmipp-input.c  |   9 +-
 .../st/stm32/stm32-dcmipp/dcmipp-isp-params.c      | 860 +++++++++++++++++++++
 .../platform/st/stm32/stm32-dcmipp/dcmipp-isp.c    | 135 +++-
 .../st/stm32/stm32-dcmipp/dcmipp-pixelproc.c       |  14 +-
 .../st/stm32/stm32-dcmipp/dcmipp-statcap.c         | 773 ++++++++++++++++++
 drivers/media/v4l2-core/v4l2-ioctl.c               |   2 +
 include/uapi/linux/media/st/dcmipp_config.h        | 313 ++++++++
 include/uapi/linux/videodev2.h                     |   4 +
 17 files changed, 2354 insertions(+), 108 deletions(-)
---
base-commit: 4926041f4195fcacef0f84c0e388c3be2ddb2b71
change-id: 20261112-stm32mp-dcmipp-isp-stat-ctrls-513394b9235f

Best regards,
--  
Alain Volmat <alain.volmat@foss.st.com>

