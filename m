Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795958957;
	b=aG8BIKor1v3oBofTNe0Xie0MH+5jurB/WdTk0YtXwXT0ArTV55hFeg0rvBWgcf2T6ZQT
	 FjT7Unois+ObDhvYdYdRX38mKcQyu+MyBUl1CcNzIdVV3iXSc4BL7HVWN532ur6YFw4YS
	 b80IFwy2XOtzm028fAL9o8eZCEiBmSX5O/hiFBkiaJwQPGJahFS7vwNGhWy2Hgf02vRIt
	 Y/J5PuoM28jbsbK57VrYn5bPSVWv1VOh41OFR253StqpJb5qCA++B93v6NEp/DL4nye7J
	 dmL6w3pX1GTMeCqmi28iXVI1dA6a7UOWQiRvFplFuSi+PgEWkc+tlumJGQj9x0PZ9dA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958957;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=atoh6k6CzrNiW/3aDc+ut1xp9kJFctxWPz0bz4AS6Uk=;
	b=sj05+9Awj3CU3BDybN9xb2JNMvEkBIvTMrxK7bwBjdh1rPGay5yg+wzmUCjZvlQWHiY8
	 ZchVwP7pKfhH6zYZFmeNiI9AUpvn5M0Sg9ZB9L6DifJ7TbFoOYuYpK1mu6pb/2D6IHQZq
	 2ZZq9xujqikh2v1xPhxWy+z7qXRWGgoDZbURwKfSz3YF1dUHla4/44sreMR8C/fEy92AT
	 x1z+l8QrHCFSc6DaNxpVMleT8PLt+GPh7+Ov4zj2XNuhBXA6QnjpiHcnwAsVEGIaMUHP2
	 SkPrjuo9fbRou2JV46AujtSvdY+Ypo1Smc/FUeDXwvj6PnpftXotv2n5u3yrdgZqYew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=eLsuMYT9;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EJpEDWOG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1B6606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 13:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1B6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=eLsuMYT9;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=EJpEDWOG
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATALL843269221;
	Sun, 29 Nov 2026 07:28:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=atoh6k6CzrNiW
	/3aDc+ut1xp9kJFctxWPz0bz4AS6Uk=; b=eLsuMYT9D8+yxp4uaxDUT3mv4QdR9
	sKnQz2EP+UJgBH0k+bmaBZ3qraLMRb+xQLJsGCH+OjCB7JHnZCkbh0iRwnAx3pEx
	DgmWw7F7wF21B44Hk1uxjlmIXgq7qfaPsrgeb/U8eZan3BL//fcIkFDwVk0VhIG9
	p7P58DudCDj68FvPnvFrnyE0k9x0xomMZ02naxRM/UyuXKGv+gmZGUMyb1Zsonpg
	GMkxz05aDi+0nNzYib1ii17qK/FKeQnMc3J4FMk8sx+fUZ01bcVHj1uJzXBAD1Wl
	LnD9bjqhAIQccnDYaK1QKG9tIzHNRaefcG59iRaDvoOAwt9rt/YV83m0g==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4j8f788rur-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 07:28:46 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b2HPn7mWOrFtqK0DoJ3FIVi/qGlkDVGWHMBYl1OmVepIv4oxyL6VGHFC8sr0rO1MHy16AzbYarGH9iEa3wllk7wl5TyiW2rUG0gSFZT748AYn7j7Kqo0XSaAHhhWLujBv3oVw9wSYMoDcelUji5l4UFG0/NSeS+FujwpwiEB01EGi4TmVOUnrRf/wpMJqkdisNUZx8rY9jt0jsiRyW+aFznbpDpeZhtO8mFShAhJyLwoeHnFO8bo5lGMtJZrUt8mgZ6ab8aguVaEwwwShriERFPx7j6imyu+aj3AK/Ky5AW9oDkjGZON9kxNjAXQ3QmkvVvVOGbMNlE8pAR+UeC8UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=atoh6k6CzrNiW/3aDc+ut1xp9kJFctxWPz0bz4AS6Uk=;
 b=Q0sb/a/k5uPAIBs8g1yyHg+4dIxApRXDjZEFsJpNB1v6cMTPqmqLzAz6i9GGT0oMx44Ym8Degbz+wnYVT6vYgeL9Ugt3voXKpn0SA2KNeqN5I9e9iV2j3ibFqTts2PkZHxk4K9oTic74lDvyRUHmI4+RpcFClKx101kd6kGioU5/MbYbAoU5VLLOjmLU8Wr5Gt5Ucw4v8oDBhqmnrG3QMn+fpA7StwYCmWINcvTaIEViKI9akffQu48mWxNme0Xa0iRcbXR9k3JmOy7Av+ZILA6nPbtWdb/8h4GTy8tA+3sTuEKFbgllw9LluZhGqoeUy1YayusVO8tUTrVccOj5ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=lists.infradead.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=atoh6k6CzrNiW/3aDc+ut1xp9kJFctxWPz0bz4AS6Uk=;
 b=EJpEDWOGD6/BXcVPUJcLfwNZtZhe0YV37YF01TsWz8WiLF4tC+z4JZkwkQxM5sYCagifKXUQvNwwDucRUSlvapB0bj43Uw5wN9fFUt0S4mrZMUMhR4o5/Fl9GnT5DxGWYjoUCmosBJbBbrEi6wuWbUxA7ZOAQ9ldvCrIl9/VFkY=
Received: from BN0PR04CA0119.namprd04.prod.outlook.com (2603:10b6:408:ec::34)
 by PH0PR10MB997782.namprd10.prod.outlook.com (2603:10b6:510:3b1::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 13:28:43 +0000
Received: from BN1PEPF00018075.namprd04.prod.outlook.com
 (2603:10b6:408:ec:cafe::64) by BN0PR04CA0119.outlook.office365.com
 (2603:10b6:408:ec::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Sun,
 29 Nov 2026 13:28:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN1PEPF00018075.mail.protection.outlook.com (10.167.245.203) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Sun, 29 Nov 2026 13:28:42 +0000
Received: from DLEE203.ent.ti.com (157.170.170.78) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:31 -0600
Received: from DLEE212.ent.ti.com (157.170.170.114) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Sun, 29 Nov
 2026 07:28:31 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Sun, 29 Nov 2026 07:28:31 -0600
Received: from toolbx.dhcp.ti.com (uhda0492258.dhcp.ti.com [10.24.68.238])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6ATDSQVo2337407;
	Sun, 29 Nov 2026 07:28:27 -0600
From: Siddharth Vadapalli <s-vadapalli@ti.com>
To: <mchehab@kernel.org>, <jai.luthra@linux.dev>,
        <nicolas.dufresne@collabora.com>, <detlev.casanova@collabora.com>,
        <hverkuil+cisco@kernel.org>, <sakari.ailus@linux.intel.com>,
        <richard.leitner@linux.dev>, <jackson.lee@chipsnmedia.com>
CC: <linux-media@vger.kernel.org>, <linux-arm-kernel@lists.infradead.org>,
        <devarsht@ti.com>, <vigneshr@ti.com>, <srk@ti.com>,
        <s-vadapalli@ti.com>
Subject: [PATCH 0/3] media: Add V4L2_EVENT_BUF_PROGRESS and use it in j721e-csi2rx
Date: Sun, 29 Nov 2026 18:58:14 +0530
Message-ID: <20261129132825.4031308-1-s-vadapalli@ti.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018075:EE_|PH0PR10MB997782:EE_
X-MS-Office365-Filtering-Correlation-Id: 02180e46-ee6f-4efd-e534-08df4e1caf8d
X-LD-Processed: e5b49634-450b-4709-8abb-1e2b19b982b7,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|18002099003|3023799007;
X-Microsoft-Antispam-Message-Info:
 C189Xo4Al8KWOSFe1XUECuhXhxxLf2Q7nPI9x6KutArJSpHq4t6gSpxSYpuiV8mHC0GQUMI0D2NR7a1j6ua63cxYwM5D9LArar/zXjOGLLbPaRglqBTqXesaM7MhegxNNx1VIarQxvMfKZOzMgiPtRMZ8hjmDBoDdHAQXODDyItdGg5tYqXp1kc1iGH3q8QS423l82RPGYZeuJfg1HXPGS6ZpO6rHlAe+ve3zgeu7Rn14j7ql0xr378RGk/V8YCAMSY/zfIWSxEd7RqBL+YpE3j0+M+C0aN3uhcuZYZTlDYhX+nS3Bf2bpMn7wbxxq+8vVw15WR0rNjCPII/NsfTHeJAoGlDjXXyrsA6gxdzKbaGHrb8knVeNvO06lBiOBEmEsmPKbm1EdlEl95jzfvChzwoJWeY9SrS18VD6SL1kXq2x4zHgPZYoXb+tsh4SJESt4B5oHlbFnUeYV3WWpVhh4eeHLEtTUr1D5QQBuuOyfQ/xbps2LEHvcDo/8W81rr4nlhVnMzA5gAp4cmeU8f1/U6jeVX5pT1Q8u3CPrHcqUZ3PI9fGNyVZJuOI8MQQ/H7YZenKr9+c05aNe67wVwvEdxaCaZS68ePTI8jri64kqZSzSVwZmhfwiHb3yMwhGFnNtKwJ8QRialzElN/LSK+P2AV5l5FccHXgcjFTikFIwCOrRUdkbK8IPOP3/PbJAOWZWqZV9hDKedJcG9f22ojWw==
X-Forefront-Antispam-Report:
 CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(18002099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 o6LWA7ntCtUoeHujRjCX2IQ2tDIxpuDkfUwZes5WLj21rQHQxUzZluyDkysN+fPKcgqFfhjZTfFYo4+xBn5jZ5N2+AlrUbCsjsDrv5NNIfXkSLrBQUZ8TrKuo/OmJwqk6LcMTd8u2JwsDrlarpPzcqImun/j8HRszPINhp/HgcKl4fF3bYkJhHiuED6MR+SYXa71h+UyRlLnP0QULhXwMprS6FV2i+mTAhnTXnJ26m5+OjtX9R2odeWm9aGroedkbuzaONoBcJyNFj0JET9BZUtoTjmJnKS2Mq+fh4ZhhkXQGusdJBxH5FEpdDkvD7IeoLB1xZHzP/+YRRMNTr8CRctYlKJ0GdaLWRCXwQpVPqJbtqUQ1P4CJHnGHZjE4/bRWXQuKwacUZUGw/QOHVhHznp5F6NluMFRROXwbyUXSvriNGzTcpqBA8nvo+IVQKpq
X-Exchange-RoutingPolicyChecked:
	hHFRHuZvTyQWvav/6+oH/A1GayDtBhtEeXoUlBmpLX60ouJrtZK3Pk+2bKBoaFP6xr1ltJS/DiEZ3Fyg2TJCSIGjz+UpS63/QjJ5Rp9pBcWVWEpIRl7IuCFO9BXkHBZylUtiA/GUmn07uGq0OZuAABPnv0UdyuPxjFYA4CcqiBXT1psxVqVtyojJCwYaRyptoZp2qXmYZNS6zRSZ8TbP4HmrMGo4LcoShlcB+Tlskr8wBr47ISO38hJa9+d52j6pixqC0Q9GfclTbhVg1005xoyLiw/GNPaldDvj46FGRLm4u9EvyxbFdHCu6YK2ZlJpPlUu4ni8K/wVcYKwq1OJkQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 13:28:42.0029
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 02180e46-ee6f-4efd-e534-08df4e1caf8d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource: BN1PEPF00018075.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR10MB997782
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfX90DTCHngrjpo
 ZAr3dZJn477GSYnfOY5gHz81BMhi+U1fJXffLd7AFZoyakNeY7JIqEhC5bQX1FtbZwt3d7P/YWe
 vZEFb6Yhm9+5NGkhXTSVlmwbgnTpIvQ=
X-Proofpoint-GUID: Gk4_U8w9Ha_UD_NwEFsS2BIq7UIKweyb
X-Proofpoint-ORIG-GUID: Gk4_U8w9Ha_UD_NwEFsS2BIq7UIKweyb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1MyBTYWx0ZWRfXwmgrRPhewjti
 VlUnp92iCFNKhm9UM5IWyb/kshNTk7iMmMjWpdlt7dKd3je0U/q4WZGoxbFmSjFditOI50FaMkh
 WHb1RJEAhNz3czleyhQg+nDE72XW04VMlp8/bEIf4ztFBsY4f2PSj3NQ5ft8JSveWf9R/2PgL1h
 hR6h7odufmAHJVz8NqcD5f4akOKjGzw4Z7RE4UJhNInG+HxdcGDkODg8XuqFjOlnC82TLY3uKVc
 /+x+L2uOhgV5wBV8Tbf/1zdVboRsKuBQtfYkSfQNW6vJvf9/BtYzF685pAmmnvrg/1jpK7inhkP
 uu64n8EzhY3jglcTZLJgJ3LkqBeCDfCtNpc04tcnZVs6UYgsyHwkMg2DDpzSVrdWswIFAiHfaSO
 yWJL1RAWx8OTDljyn9U766ESdS813emYKlX235Nil41Wye9POf2Sz1CsrLTRfxsTYbZ5NW1blw1
 136elz5SDyPucYo4RAQ==
X-Authority-Analysis: v=2.4 cv=DbGCOftW c=1 sm=1 tr=0 ts=6b0c288e cx=c_pps
 a=VUNJaWZlx74G+l0QYBOIDQ==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=HnxqRSFR88imn-5BKRsA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 malwarescore=0 suspectscore=0
 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1011 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290053

Hello,

This series adds support for processing sub-frames of a capture buffer
before the whole buffer has been captured, in order to reduce the latency
of video pipelines by a large part of a frame period.

A capture buffer is only returned by VIDIOC_DQBUF once the whole frame has
been captured, and no generic mechanism exists to tell userspace how much
of the buffer has been written. The series adds:

1. V4L2_EVENT_BUF_PROGRESS, a generic event which reports the number of
   bytes from the start of a buffer that have been written so far.
2. V4L2_CID_BUF_PROGRESS_SIZE and V4L2_CID_BUF_PROGRESS_INTERVAL, which
   select the granularity of the event in lines and the interval at which
   a driver that has to sample the progress does so.
3. Support in the TI J721E CSI2RX driver. A single DMA descriptor is used
   for each frame, which only completes at the end of the frame. Hence,
   the progress is sampled periodically using dmaengine_tx_status() from
   a high resolution timer.

The vb2 buffer life cycle is not changed. A buffer is still returned by
VIDIOC_DQBUF at the end of the frame, and the last event for a buffer that
completed successfully is queued before that.

Series is based on linux-next tagged next-20261127.

Series has been tested on the AM62A7-SK board with the AM62Ax SoC of
Texas Instruments connected to the OV5640 Sensor.

Timestamping the v4l2 EVENTS without sub-frames enabled shows about 33
milliseconds of interval between frames corresponding to the 30 FPS
frame-rate for a 1280x720 resolution. Enabling sub-frames with each
sub-frame being 10 lines and the polling interval for HRTIMERS being
100 microseconds using the following commands:
v4l2-ctl -d /dev/video3 --set-ctrl=buffer_progress_size=10
v4l2-ctl -d /dev/video3 --set-ctrl=buffer_progress_interval=100
shows each sub-frame being queued to the v4l2 event queue every
258 microseconds on average (with a total of 72 such sub-frames
i.e. 720 / 10) resulting in the entire frame now being queued by
18.5 milliseconds and a blanking period of 14.8 milliseconds.
This not only proves sub-frame queueing to v4l2 event queue but also
shows that the OV5640 sensor which also supports 60 FPS seems to have
the frame ready by about 18.5 milliseconds even when operating at 30 FPS.

Early processing of the sub-frames by userspace applications not only
reduce the latency but also provide a safe guard-band when the Sensor has
a blanking period as seen in the specific experimental setup described
above. Given the benefits and the use-cases that can be enabled with this
series, I hope to receive feedback on the implementation with the
objective of eventually having it supported in Mainline Linux.

Regards,
Siddharth.

Siddharth Vadapalli (3):
  media: v4l2: Add V4L2_EVENT_BUF_PROGRESS to report progress of capture
  media: v4l2-ctrls: Add buffer progress controls for sub-frame
    functionality
  media: ti: j721e-csi2rx: Generate capture-progress events for
    sub-frames

 .../userspace-api/media/v4l/control.rst       |  21 ++
 .../media/v4l/videodev2.h.rst.exceptions      |   1 +
 .../media/v4l/vidioc-dqevent.rst              |  74 ++++++
 .../platform/ti/j721e-csi2rx/j721e-csi2rx.c   | 251 +++++++++++++++++-
 drivers/media/v4l2-core/v4l2-ctrls-defs.c     |   2 +
 include/uapi/linux/v4l2-controls.h            |   5 +-
 include/uapi/linux/videodev2.h                |  18 ++
 7 files changed, 366 insertions(+), 6 deletions(-)

-- 
2.56.0

