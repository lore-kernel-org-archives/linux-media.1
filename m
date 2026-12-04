Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391838;
	b=iUpWNW1hIDq04OP8pdFT9UzaoYObyQuTlhZ1r4jGSYZWk8NPw+z+qEqSuACWt0pLMuNm
	 s8s62QKp9Lr5xC6a+G/ibjOe8VaAks5zwJE3kpd/Rd5So5EXGSwA/RXKCoN2zI0UiBPfY
	 pQ/pQd7233LWviL8/2rjS6nPGHZIQjA0b8nD9bmL59IPB/1q/kRr7aoUif04CY50E3YU9
	 1zvEYowvBf2ZA4eZMbiCTbyrmoiB5mGS62GxCxc6syZRCVTx8uUgU2Nw+8rpcWOCP9wEQ
	 YDI2fI+O4KkNCF1s6BlRCEEL39+xd/wbUAjX5i9uoSPeRBNY3pcjCFGkGMSngh+pqtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391838;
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
	bh=NO04Y2JABoHYIswjwE3eGMOSgWyP/NVHSnYq0Agq0DY=;
	b=LG5TU4nmWdxDzLLU1zNtt4jAudYXUaFXWR5ZElFlrhlRzVCKFYMzPip+1SQc427Dwejy
	 vYjdrM6TnoU9BRB18TSaGyxF42kX2iIBhinvc31ZiRfldGGDzzleJ5ljlwExL+nA1vEnl
	 R4fZDfaOJcU6DILGW1iTpX6NAV/P1PaQWDrE0363d4QvcOYrlFJoeAYL6XkJP/sfPReLy
	 v7o35hymWszwCtA6sGDCoHTlzoeeTRlEcMZ7USvT6P3HejuBhAaRu7XFShWckSeCKCCOG
	 LCMCJq5c39okVMxhWG8NHaY5EdNilGDLp/xQYOqAOLmcnJjAFEAMhLtSVvyEs5YooBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MMPc7Hto;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.37
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013037.outbound.protection.outlook.com [52.101.72.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2791D606A334;
	Fri,  4 Dec 2026 13:43:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2791D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=MMPc7Hto
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ofVD20Kjl79x5vOtlIQz0y8/R5OCgMF1NEQ9PRCZ5db4j12bl9NLW09L1I8GfmYZdrOi9xEJQy14NnsQ08G+7KhBqX6algb3PApwak7IEmHFokL5zIy2tJTXy3WK2D8Js/ShCgnk62Zg7wSMQesRM+xqG5ojcmNvGJuhcKwyjGMzbdI0Z04eaPzhxnbTdZbG0fCTGThEjALHrmePHVGMLKQmFAi4xdAK1THE1Lib3QMJUd0mWnaP09KhodxDzImyK0MUG7ZN+xowwWvCXpsIJHyK/ncE2RpmeWQQd+zQ3IrZkn0NHaVe1lAOaGUJvTYnOxQWMqLL/GPe/0/ooFw9mQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NO04Y2JABoHYIswjwE3eGMOSgWyP/NVHSnYq0Agq0DY=;
 b=x5WdqpQHdnTHrWPZJNSLJcK6O/EndURiTQ0ulSdI8E3E/V1oKDBX2MnsPQGCRKZZ3wF1nndpehq3LEU5FVktt3yA6r4GiZ7JPNAmPdS3iUADzTRTtIJAKs6EFCUmRtPinYRqOIGTFjvWOpjDXon1epiVUFXsxMSVabcoTCvcmGkffraxy/8vOPsNZHwsWGRtJtUehRLs53DVc/r9/vYKOZm5qw8bYj/9SlyAC6UpcATDkbkkEEUeBBz8h6BvC6OYWD+QVPZ1s5Su1qBeMMUJ4cuXr1T9EsUHYdyJ08weHpUZir8ImgoTrF+QKfEC+N0aaG/Kc8Y9N1I0kgiqiZubxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=lists.infradead.org
 smtp.mailfrom=foss.st.com; dmarc=fail (p=none sp=none pct=100) action=none
 header.from=foss.st.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NO04Y2JABoHYIswjwE3eGMOSgWyP/NVHSnYq0Agq0DY=;
 b=MMPc7HtoYzmfR+3rG+BZkj0Sar7GfHtJd7ya1xcygkJbSe8e3CSz5BX8q587VNjLR61bVmMkzi86HLWS/PUTiUdYHwkZ1XXgqbztEDUEpEXkIZ+gRGGeIOoCOyU+NQjjCwc2pgdEv0GnSEKdPqsI5yfdjcS+LFUIv7cVvkaXl0w1PYTcPVb2d9++51lmdZ1iSYt7C7C9ahbHlCTJl2ZqdnAeUFMRaXC3liENPWk6h7AjAL3VUqYOYP6SD1KIj8HlasmfcjTi7a6ujWbQHqKZPLCFkKzU1ZVTmlCiB3P8LmbFXQLoPovkEFpEWT40kH2hCoGSS+L4SnHevyNuRvsJcQ==
Received: from PA7P264CA0332.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:39a::10)
 by DB9PR10MB5526.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:10:309::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 13:43:51 +0000
Received: from MI3PEPF00008559.eurprd05.prod.outlook.com
 (2603:10a6:102:39a:cafe::2d) by PA7P264CA0332.outlook.office365.com
 (2603:10a6:102:39a::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 13:43:51 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MI3PEPF00008559.mail.protection.outlook.com (10.167.240.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 13:43:50 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:44:58 +0100
Received: from localhost (10.130.77.105) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Fri, 4 Dec
 2026 14:43:50 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
Subject: [PATCH v2 00/11] media: stm32: dcmipp: addition of ISP params &
 statistics
Date: Fri, 4 Dec 2026 14:43:42 +0100
Message-ID: <20261204-stm32mp-dcmipp-isp-stat-ctrls-v2-0-73b25e8961d7@foss.st.com>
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
X-B4-Tracking: v=1; b=H4sIAI7DEmsC/4WOTQ6DIBSEr2JYF8OPGumq92hcKD4qTRHCo6aN8
 e5FPUCX32TyzawEIVpAci1WEmGxaP2cQVwKoqd+fgC1Y2YimGg454JiclK4QEftbAjUYshRn6h
 O8YW05lKqalBC1oZkR4hg7Ofw37uT8T08Qaddujcmi8nH73Fg4Xvv3BKs+rO1cMootEyZVnMlo
 bkZj1hiKrV3pNu27QcygUlC3gAAAA==
X-Change-ID: 20261112-stm32mp-dcmipp-isp-stat-ctrls-513394b9235f
To: Hugues Fruchet <hugues.fruchet@foss.st.com>, Mauro Carvalho Chehab
	<mchehab@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, "Alexandre
 Torgue" <alexandre.torgue@foss.st.com>
CC: <linux-media@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	"Alain Volmat" <alain.volmat@foss.st.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008559:EE_|DB9PR10MB5526:EE_
X-MS-Office365-Filtering-Correlation-Id: 042af9ac-63ae-4525-3aa7-08df520ca15e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|1800799024|11063799006|6133799003|261009223027099003|3023799007|13003099007|261026140227099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022115727099003|261028144727099003|261022105027099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	omdRg9ocaTEVi+uM/OxvtykibfazZx0dBWtXX7gFdc6Bq3Tz//sONtT5PAoTfowv7tn4M2sVFxxf10v6tFypbnQhxEWJLPkVExygRyCXXhLj108ZGzWBy/0lD3OOeLAn3RiD4HfiPYV1wClsIfKaw1MaaknONy+GXScQMGXWOgUU0d72FqHKn7oTsJGDhGWGvd84LIA64llTKnaMPFoD6qArJG7BYYsIuJ38Vl5pOaLfBs22367/unN9kGzTiYFhL36kQZg5i/HE9XyCGVg+lE1V1/H0Q0EHzeGlW0ENJz12rYkusSn24fWBiVFIzycAYNZks38hhwHs51J90q7rZH8Y9a8AP8gZgc1yzGLnaZ7NpYJ+KCzaosokkXXg30hPna4wHQRkyIK1OJOZrR05llAOzECw+r5X3td8Jt31WC8FCN5i7IliPIcV5lND38OG5GH4wJo+6hwTUXVztzteoOQWmK+VibTSr+CXyeUOVBxscNbHDhdlZ90Z+bRqhEOnP2CIQtmt1DfqNtxFXpiOpOvhExPNOTBLVpTTHDiCDxFUUcJKTd/W1C87OgkgsZbBQT/aLFfOqpwLsJ6WGLnB8X1BtsysNkzFYqriWa/uJTzFpwRQQUFxuI9Fk/IPoraZdmFiKGUK9Z+4xPH6M9/XbQ==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(1800799024)(11063799006)(6133799003)(261009223027099003)(3023799007)(13003099007)(261026140227099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022115727099003)(261028144727099003)(261022105027099003)(261022075727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	8shPx9lO+RuDv0RU9FQmPFxMTQwW6cNTVhEZo7kLjNn4PkHQyhY79h+McZNU5HdqrdXuR0VCa2SNV1ISRCSuLdwfDsBi2iddbsW/A8Mdrk9znK+nt00z9bqH3jDnhDyNmUOmrgO0URKoPscYDiLUOyB99gqxvIwUrym+ehKImqcX54TKgKB/BCkWb6kvnNtxhDdZplrBJz22Hw0ACdINlsUgo6K/UlZhaeBMiHLr+RfxHXSnmCf3iwhdS790DC9ASRACYtK9JX2toxaDPQ0PLIUc5sLAAQRNNZD7bER5BOIF+bNSf/LqA979OuecwZRZXD2zHoYTZ6UbGqs3JPOakT4R9MuOC8NfMnihxxY9XxOp/GH5qnoT4kAFCHON3eLet+XcoQ32O+kB78FF34JOBTknSq+1a6YvKwlpHIyIjkTSr2Vqfra9rUP1TZFhZ+QL
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:43:50.9842
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 042af9ac-63ae-4525-3aa7-08df520ca15e
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF00008559.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR10MB5526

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
Changes in v2:
- Removed Gerrit Change-Id remaining in one commit
- Link to v1: https://patch.msgid.link/20261204-stm32mp-dcmipp-isp-stat-ctrls-v1-0-e809f8c193e6@foss.st.com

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

