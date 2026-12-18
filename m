Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797563198;
	b=uyWKH2hV7yrH0w82NjSH7ITLcAQMx42wSUaOMM9HyipOD8FceGiEiW2itLiab3TpRiD6
	 fY9/kzm5SfEkr87Z5gO7r8r2X+tH1eAqQToicbQhpKE09RrUQi8nXKeVWh9XohjhlGNDp
	 tzmX7rEVNYaDecgBoDR+F37lTI9zJbN26GhW4JYsWg1/EQNboOv2ugDnpvq3+Bc9203DV
	 BZjyWkulMPkqVJPgRhocqQsLtNn79KmOlDHQXCYDCKnNvTC3kYIIa5RdRB5UCA/cLZ4PS
	 xMsXOeJArk/MgHiar8W8EfZ8/5E8dEnhKy2xVJX2hlaqTNZ94vJHF5Au420AefplrWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563198;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=kuJ5EgvN1iIyUXmk9gqVfxTgWG/Aaw77Ks16p8cPG5E=;
	b=QmTgWAzUuE/vw+6Uz93b0AW85urtu95Zj5G7XQ0M1RJqMGvkSM+4QdNxpOk8BDf4b79R
	 4BLG0evrXPHHpNH+IUV+NuUyuaqPywx2CivOVNwmsY2073pFCIMKlTWSnqgs/p4uQM3AM
	 Z3j1A2TBrMxJ1272GT0C9o/6B7aD1qc56jVPXX0c+zdbnoH6/4P1/aXZYGufeP61hmKKO
	 VLrPZmyV6msQ7hAFLv5hFGPcXtnDb80/ZdTfq8cb/YFpf3aDiGjaN1GOJ2tsYmyiXjWDW
	 eRKkIWWfP2ta0wkyxcxmwiE5/TT+5ltCdq1cPr9gETFLRc7ZZx9ULkXcc9VaTZap0tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Rp3RTBx5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.66.61
Received: from OS8PR02CU002.outbound.protection.outlook.com (mail-japanwestazolkn19012061.outbound.protection.outlook.com [52.103.66.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51E2606A681
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51E2606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Rp3RTBx5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rHjxP8GmFm+fdigDKv9ALQO9Ddt4bYzxJZAwiVO3FwxZmUitkoBsitDf8hXu30OV+wfYEm0qwcZvL7NIuFkniymL3NG4pI6HGFfyoXEBKe4OIOdaje46E1lv9x4V+qRAOOGj0PIO59iA6J1q2Dk4P5s/Zt0mBw+VqPmfJPwdVT994L4tKcwnFfdI9QWkqy+1/MRkuSa/7j+oEpXfqlJIe/9GVKbqYZuvU57PlPyx/8J91UjNDFk6BFcyPTwq/LV1IxAdMhr1aIdoIdBkKOoaldHfJWqLmYv2lA5IJGpIomnO5THh9tUg92mKcSbsotwJPb+QQCEwImAwO6oyZOFOLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kuJ5EgvN1iIyUXmk9gqVfxTgWG/Aaw77Ks16p8cPG5E=;
 b=V1xroEZzXgyDO3a0MTjLAw3sDTICtzyvEPAXy8uhvKpPTmlmATPqqMG9KOhsUA/C8azPX4PZLOrhKnon5olEqUVujx8hAsQWwpEfnENo3QHzEczMX7q63j3AGx1tKeCiAKUOnoUtBgwyavZq4ff2p8w3n0CjitM8xoQzq7Eb2TxRB7S1D2++0r6xLW1OgIIEDEo0lGaY5dBKQFym6CWApatqQ91bGMXenvN8Cf/2U/AYMnNaJ4q7ipl2LidMNSP10GpqTzMXjselAeHda5ZmMGOSlkXfOtfnve8fizlQu3J3nfeid2aiHnYupPg61WbQKWeBXteS8OSvVQcv6DQTJA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kuJ5EgvN1iIyUXmk9gqVfxTgWG/Aaw77Ks16p8cPG5E=;
 b=Rp3RTBx5v12GCpGV+YE/mpP18d9RM5PebVIHKR1wFdUbkrzewKzhe1CiSiHLeAP3Xo5ZAw3JILPreK32fnfUijE5HNM9C+3L17x+H4lPI4Kwgmg9pl/EOe+BtOkNz0bQfK6VTO1TP8zyhDkwhZlvzfHjLyaYgHPPRONJ4pG0yygs/v8h9jwWYrWd5cYozeJWX5Xu7kMaajkoLNIUOjFmmgCWLlmHQIt/WiesGvqQQr8+aWAZUcrRuZnNmRmPi0iiar/Zp+2ZZEVJWS94a+VR0Y5iGCegRwFM7KRycAQBG6CfA1bNlqlK05jHUPpyKpV9A8PA1fJKF7aMNVicZggzcQ==
Received: from OS8PR04MB8354.apcprd04.prod.outlook.com (2603:1096:604:2aa::10)
 by SEZPR04MB9553.apcprd04.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 03:06:33 +0000
Received: from OS8PR04MB8354.apcprd04.prod.outlook.com
 ([fe80::cbc7:95d2:fbe3:8370]) by OS8PR04MB8354.apcprd04.prod.outlook.com
 ([fe80::cbc7:95d2:fbe3:8370%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 03:06:33 +0000
From: Ruizhi Liu <rliu0@outlook.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Dirk Nehring <dnehring@gmx.net>,
	linux-media@vger.kernel.org
Subject: [PATCH] media: smipcie: read EEPROM before attaching frontend
Date: Thu, 17 Dec 2026 22:05:52 -0500
Message-ID:
 <OS8PR04MB83549F3DEAC8134F9329EB23EE5C2@OS8PR04MB8354.apcprd04.prod.outlook.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: CH2PR03CA0024.namprd03.prod.outlook.com
 (2603:10b6:610:59::34) To OS8PR04MB8354.apcprd04.prod.outlook.com
 (2603:1096:604:2aa::10)
X-Microsoft-Original-Message-ID: <20261218030552.27891-1-rliu0@outlook.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: OS8PR04MB8354:EE_|SEZPR04MB9553:EE_
X-MS-PublicTrafficType: Email
client-request-id: 4247f5bf-322c-45f4-96c8-a3bd8f9b6f59
request-id: fd674e8b-a66e-4821-0f27-08df5cb3eb49
X-MS-Office365-Filtering-Correlation-Id: fd674e8b-a66e-4821-0f27-08df5cb3eb49
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|39105399006|4140399003|25010399006|19110799012|8060799015|24071999003|20031999006|5072599009|15080799012|260925184616899003|12121999013|41001999006|25031999004|5062599005|23021999003|24021099003|40105399003|26104999009|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?nyIsHhc5lRD5O/tZcKlPbGZ0yYXDnXfOzkUoh/QeBXCji9Jp/a2PRk9sfIiF?=
 =?us-ascii?Q?0fQWyeDLtRWxw7zH8QIa11Cfg0LNij05KKq+smgm7B1eeALSkxL4U3xeHS2E?=
 =?us-ascii?Q?iTw67Cu1tKZPPfiyfYh19m/lScmuZLYzveTfqVYI7aX8erslii7CXQrrTbmE?=
 =?us-ascii?Q?DXC1Pa+73Dd3ifUiil+eZAltuGU/FMDsYWMjZGk84WbNdTYGKM+hceOVNdU0?=
 =?us-ascii?Q?tOhT6RaTxZauUfZL+LxRiTAD/IZuYRy4vqxLLsDIFvspWxXliQ7SMLqFHBUA?=
 =?us-ascii?Q?wCUtJhkGWNgfWCEtaxE5whIi8MAFmaRxkx/F6atnbVyCULbwm5IPqwH5y7A1?=
 =?us-ascii?Q?VwoxyQXf0tn1SM+WNud/FzVJ88B2A02IpGqwRhU6KalEYTcTgV0RuWm9+nkj?=
 =?us-ascii?Q?YfvvhgEaD8bIIZAU3zszw9h1Jqsx3ZtVNadenIHHScEWfAe1eJwX/M2sfato?=
 =?us-ascii?Q?M/SR4KTWgVTzCFmwo4cd8eJCR4E4sBl78Ik0W3FcGpcjp9Ghy1rloCW0P9eA?=
 =?us-ascii?Q?1E807qe2ZWsg5HD3lFfTC9W5I9qshTW2u7O+WJ5TETDvnXXHzUIDcU2LGJaU?=
 =?us-ascii?Q?8AkE/8fVEG5qLuH04O7CrZVXEuniWV09STwPtcV+axYV2wH4ByyqZ5ULzynx?=
 =?us-ascii?Q?HbPZE/4IZqqNZsoNZIPqghMn4IVqtmvqI5dZdbuXCP4JqyrXFSERSeXxkd42?=
 =?us-ascii?Q?hoWVa5o+0x7RhNcLvnrl+HE59hHw+ym8oxymlSgtVnCOw7d6sBiJr5/mlIFT?=
 =?us-ascii?Q?j6xArWt9HXz3CfB+hXcnPi7duEhotYmvm6r7oEHvKGGNxUBs5/tJT+RCsanV?=
 =?us-ascii?Q?1mLChAasnSWRKS3TgRKsLbyESySt4etnnm6AzMUB3m91aZMQHiLvBd5iebz6?=
 =?us-ascii?Q?GJk88MoVO1m3n6w013faLbWu0NqkqopamoadISxFzzZ/r1w+Z6xNoIpkesQH?=
 =?us-ascii?Q?Dsj0msRgpCKsL54GGJrE35iJ0p6C2fZ9IEtkbpl8siOb/aWJvTSUgfhDvoc7?=
 =?us-ascii?Q?bo7ZaKudMF00+mupCUl66fJz/XsRwC5H0ZqroPMBG0GZfpLHns6Zb9Ue4190?=
 =?us-ascii?Q?QmcupbgavWuWtvKg8zCu471m7QrKnXzQpp+xJ8LeIMBFj0I88HPYvGgdU0O8?=
 =?us-ascii?Q?VKi0oeM2hll+?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ifLw9BETLSyVdh8s4tWz1AE8V9n7gUrsYZEPB+uHufaD23KBexv0jU2sVMJv?=
 =?us-ascii?Q?egX56bV16e5edVAKpgocvSCZ8w8c/3f9Fzw9Kh2lqHLiaS2JAqouLk72xrs9?=
 =?us-ascii?Q?m+1NNVozV3I02TZIIuvHoZ57SF2XuGLeRGsDSH9SgY8SJ0geeL3Rk17VXH6a?=
 =?us-ascii?Q?1HcwcAYgcFabVsFFlQAmEK7gTgN/8VPrdSGTLpOEdmVUDjhueWUZxk9TBYMC?=
 =?us-ascii?Q?lawvLZc/ueWF6C+wHevQeoNmReXkng83zB1YcKr2Gwg+Ogj+JbL3BboGIj2C?=
 =?us-ascii?Q?VLuGEEpkqvKmCdOgshdP9fOjICS5xu77C65fI0a+wbAAu9sdJdAlDkRoQLMv?=
 =?us-ascii?Q?x7vMU75W6uXPVi6HY0uihkyKOk69Gfxz3wql1FAtxAbOUIFhLzERUecU/lMR?=
 =?us-ascii?Q?QtGpkxXTzXj6Yv5Gnh//gDv9ikjd/eLfU58EJ0u3mxHZ9nSxrHT814/0w/FK?=
 =?us-ascii?Q?g5RS2y6ztCG26Itw5GIBNNk6T6GgNyEAQlxmd3RsrSZJXTtWm82q2nMgztjH?=
 =?us-ascii?Q?igYV2bRQTQ8J7GmuaXKtVXwkeTu3D/n/9Ay07uIQl/I2Gry3FWTJU++k5MDb?=
 =?us-ascii?Q?K02X0I/690GYuPZKSsS+2QLLhf3eWt+RsoEh2aO65ZvpxBVcVAi2wcmGxS1k?=
 =?us-ascii?Q?XsNQwD9MifNnkoi39sjmyyNVQfynkZsD3H9S+sTV0ukVd/0QM9ogCaHniG1d?=
 =?us-ascii?Q?f463z6AyMrvJkx9ZsA7RHeqx7XP6z4fH2nThAjHBL1fDihhCxEP+FrH+b6t5?=
 =?us-ascii?Q?UrU5zh5vcew0e+5i7UZBKbYDXlZoYUZyN09l65YHuxokY87k/wOwKfWzklSl?=
 =?us-ascii?Q?IkKiYHyaydbF9SXftt/zayQ1/kvodixjptajw5TM5Ywz9DmtA23WX0GYexxM?=
 =?us-ascii?Q?HloI87D9QEYm3ZzIaMg8OS5G0ZXCPZBTCycYHq18YcufHAtDqZRTDs0ENEY3?=
 =?us-ascii?Q?e7cvpcHhVo4R/80g2YRBLuEu2JvdwwwhfCpfh/vZzliectmdChGon+AL15Nk?=
 =?us-ascii?Q?H2JBxPh5rD24sjrf1tFIdD/5mzQUyqA6Wb79QYF26Zz6AYU3BegsCCMjZ2Vi?=
 =?us-ascii?Q?Q8V+iHkxdZx1UYP1urPe7p//N2JaReQK/1MBCkNzEX8X2P6Zb+mwvTayg2HD?=
 =?us-ascii?Q?I0W2A34PmUkl3SkStczEg3N53KLOo5p7WR8STqJG0ts7bmaUdkpceC3TntCi?=
 =?us-ascii?Q?GuNvev4bZyFKNJmdRKiu1R6ON06rl/UvQMc4lSe5IrfkUt1B+NoAW02tHFi6?=
 =?us-ascii?Q?CwkL6y8plABjktAv48w1sdtMdF2+g8704OCLrgzyXMAdRKyKQXf444biAm+o?=
 =?us-ascii?Q?cckWTYb2LJNY5b4AiGvyBt97Q+MOC7QNB2427HXW8R+9CcHdxLYFcjWjWQtD?=
 =?us-ascii?Q?xJwfVXg=3D?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fd674e8b-a66e-4821-0f27-08df5cb3eb49
X-MS-Exchange-CrossTenant-AuthSource: OS8PR04MB8354.apcprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 03:06:33.1905
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEZPR04MB9553

smi_fe_init() attaches and registers the DVB frontend before reading
the MAC address from EEPROM. If the I2C transfer fails, smi_port_attach()
unwinds the DVB adapter and port without unregistering the frontend or
dropping the tuner module reference. The failed probe then frees the
private device state while the frontend device node remains registered.

Read the EEPROM before attaching the frontend so an error needs no
frontend cleanup. Treat a short transfer as an error too, avoiding use
of incomplete MAC data.

Fixes: 8783b9c50400 ("[media] SMI PCIe IR driver for DVBSky cards")
Signed-off-by: Ruizhi Liu <rliu0@outlook.com>

---
diff --git a/drivers/media/pci/smipcie/smipcie-main.c b/drivers/media/pci/smipcie/smipcie-main.c
index 5f18abb48b17..98bb72188238 100644
--- a/drivers/media/pci/smipcie/smipcie-main.c
+++ b/drivers/media/pci/smipcie/smipcie-main.c
@@ -681,6 +681,10 @@ static int smi_fe_init(struct smi_port *port)
 	struct dvb_adapter *adap = &port->dvb_adapter;
 	u8 mac_ee[16];
 
+	ret = smi_read_eeprom(&dev->i2c_bus[0], 0xc0, mac_ee, 16);
+	if (ret != 2)
+		return ret < 0 ? ret : -EIO;
+
 	dev_dbg(&port->dev->pci_dev->dev,
 		"%s: port %d, fe_type = %d\n",
 		__func__, port->idx, port->fe_type);
@@ -709,7 +713,6 @@ static int smi_fe_init(struct smi_port *port)
 		return ret;
 	}
 	/* init MAC.*/
-	ret = smi_read_eeprom(&dev->i2c_bus[0], 0xc0, mac_ee, 16);
 	dev_info(&port->dev->pci_dev->dev,
 		"%s port %d MAC: %pM\n", dev->info->name,
 		port->idx, mac_ee + (port->idx)*8);
