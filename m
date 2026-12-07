Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796635914;
	b=DDy+rtfSMET5b7C9YZZM94Nyc/nQCNjEzEGJgt1Zlwdxgj42Q3djcXAN1YC3xdLXF0V/
	 BNMr9RZgevUTsAKwKoIdqVkx4G1NaXEG0keeQsGr5wzwpHuAYoWAZqBW0DodCrFHnHL9y
	 Y9Z/bZhQ2OshLlCEPxCBGRIC83/FGe8lNzUrjWabQtqVBSpJTqpr/28WmmLAENTR05G+U
	 nb4x/hPFvX9FOE5Ar7Qqcybd7ZyHpxwTCUX086//HWDys+UYUZo1uiNR48NVQ4QBjv3gy
	 9proFPlkzDq+bzhJ0my9HD1OCNlexKXmcTCC3SkncKppbewdnfAdgsAWDS0bPZozGDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635914;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8nW2Jf1C7gNreKZQmFJqMaqVMYUi8IJfPEMa5C/H86k=;
	b=xPnOCmqycv7ruSu3SuNPVGLE1yYEEI1kI0RLNUKhx3x0dknRyFj68ZEznwlFK9CDYSJT
	 Yy48ZoexXaeXW64Nqdkcq/X967xWijGAscyUvlGp6n/Pk1d84+XxatspO7rdRBkmCGDFU
	 vQW+AzH74e0JOs1ODznbBmupTGW6sjh7ZomOM5dzUSfQ1veUfHl7K7qLJlonBtdP+2fDR
	 cdNGP/+DDu/mrv/9u2cwsR6Hx6/uLr1ai/3bsrftBHI/pqmrTO/awdgL96oyEeWlD30WZ
	 N4bSz1hITbMpkSE4BsMvZQTTfMHQ3FvfOkccZeAakN+OAaOVr29KuAd4qyfEqUopGOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bp.renesas.com;
	spf=pass smtp.mailfrom=bp.renesas.com;
	dkim=pass header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Je6TBu5K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.12
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11011012.outbound.protection.outlook.com [52.101.125.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BD54606A68F;
	Mon,  7 Dec 2026 09:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BD54606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bp.renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bp.renesas.com header.i=@bp.renesas.com header.a=rsa-sha256 header.s=selector1 header.b=Je6TBu5K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bwZRCxb7nMlaD8xg6P3K1+hXcFpqQeNYL+L/IKPTprdUCVOly3fSnMAjB1jtFTFutbY0eATvGDb1CPd2/ICnFcZ9q4mIDS33xGhcjvnkgx6oI8+5t3VxSqvqZCOUwfjZt6mFXmZRHK8y/s0z60p0WMwvG1oqxsHmipJnWijy3bdvDQi3KjXfzYLyX1jdnnAFMCotNE09mfhZL65xnF6UIC/WdxOCV3LmH8EJBD36oxCFaa3POxS+vPCBp1o85AsEAaIyXIBWYduejoexh2w/8TiOs2qDaYNAt6tVenAZnOZBjW+zfOUauPjF61R1TzE3gZLzl4mnqLU2vtbwCqtpKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8nW2Jf1C7gNreKZQmFJqMaqVMYUi8IJfPEMa5C/H86k=;
 b=R+WlrbKhInvUSR7XJ/LbFFu/I5aHXHqVIcNJZFfRv1rlItYpueblsTla7r3nTzQhX9AXernFjQGs53Or2Ln45M/Kodj92Rln/rMt4lp6D1xgb9s+ZmRvtGVOAhBP73Sf58Vhh3Pm1L/bzqepjX/YmK2biXPxmFZlx6+7NF0okFX0CBwwT9BATFzvQtgMNPWhM9ssZj4tAB6ejx2Jg+MUucYjaJaq2MltsWVLPfQN8qjJDsprwa+0CsOuT2Sol6PH13ckHdXRhI/JZrU4o8FUaItIpXHR/76ZnZrLEk7u3jnXXjKLbOJcqUnY8bJBCz/VipRe1GiS06TpX+RJ4Zw/lA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=bp.renesas.com; dmarc=pass action=none
 header.from=bp.renesas.com; dkim=pass header.d=bp.renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bp.renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8nW2Jf1C7gNreKZQmFJqMaqVMYUi8IJfPEMa5C/H86k=;
 b=Je6TBu5Ko7591v+rn986LSisR5y+AHPEYFJsLacqmCOBaMMsRm91UBLUST9pQOgOTLSHEsOfg5XWjHflMnQBecbA3e8yj2uqHjFYIK/D4N6B1nnAztDljKhnp+HH79u2tUkf8saWLX9b3u1iAaCvvUbUarS3Rw8GJmyGppcsitk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=bp.renesas.com;
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15) by TYYPR01MB13989.jpnprd01.prod.outlook.com
 (2603:1096:405:19e::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 09:31:45 +0000
Received: from OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180]) by OSOPR01MB295138.jpnprd01.prod.outlook.com
 ([fe80::4f0e:fd0e:ff2b:b180%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 09:31:44 +0000
Date: Mon, 7 Dec 2026 10:31:25 +0100
From: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	linux-media@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH] media: rcar-fcp: Request the shared reset control
Message-ID: <axZ87btMSAyUViMB@tom-desktop>
References: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206151210.64756-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-ClientProxiedBy: FR4P281CA0090.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:cd::16) To OSOPR01MB295138.jpnprd01.prod.outlook.com
 (2603:1096:604:521::15)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: OSOPR01MB295138:EE_|TYYPR01MB13989:EE_
X-MS-Office365-Filtering-Correlation-Id: fc93ef54-4c67-4a11-ee04-08df5444e874
X-LD-Processed: 53d82571-da19-47e4-9cb4-625a166a4a2a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
 BCL:0;ARA:13230040|1800799024|376014|7416014|52116014|23010399003|366016|18002099003|22082099003|38350700014|10067099003|261102123227099003|56012099006|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
 j3n4h2rYmorHyaeYLJCl8fL73iR7FFKnmsEQdmjUtxdGxAHQ86aT2GF8h0umynihwp2/pxRxz8bo3+zAB7H3iY0kZRCagFJ3cFXjoy8isxKW0+70tZQ9skd+xTYXbHvuHzhu4HIUczxsDuGtqaTkECG9XlN7cG26YOFMhkVs0edvHkKUWdEUXS0gvF4u/ZCsvXTcb2OeYdE0Aep//tRROa4NGQMkJ1ilaZ9YA0qwBbLynRyv5ZMXejVDUcQYUgOqwZKmLyibwzi9HJ4GHEQDDrEuqSMCfkqHzkeCzEw/OTRbf7m/PIJ1lnWYaxWMyDAdJfaz8btnzw5lZJFjIZlk0C/CYLXO95J9lR70g+T7Jxx31FkhsqnWwizz/Z+wwpjyTJKgBTOSNbTTw4dcZKeLlnrs59w5lS+WV3Eor3i/fcniu/8LKrGo1LfzBZxfNBxpkYEJcLzykkfP8LT928rgjjIUJ3zYnmYpZUQY9pJKiRYooGW9MqvoMrZ3fzVv5R2NoyDpURdYKQb/XpUzRfrAo5i5XP3RBp+hTRbB97IA6lGFdolJRvazWl9V0gmly87v1VFeNCqtJiivreJLFUuo9PSrbl7YYMcIBOZkbFSMjnOv4LdupNuH0QNKyIB+5f3YkAatNBmt8tgq7cHiwCuQeQy3DFuCqC64Dp1l7q0PR3cpCBbUd+US6o0Y8RHlq6S0EOC3b8VaZOM98xRBolM3kV/Q9wuwdSZyO7wSc1IdRKE=
X-Forefront-Antispam-Report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB295138.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(7416014)(52116014)(23010399003)(366016)(18002099003)(22082099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
 =?us-ascii?Q?0D/Lt4CUdsdSy8CzTJm6pUwqPiSXAvqY0k1RWOiIGmpi67yy0Z4InPYS3P3x?=
 =?us-ascii?Q?IpZZlHN/ckgVZ+y05k8pVepolVX/6NXsbnfmjTi0kJNtnhXOQ7sQpEBQigPB?=
 =?us-ascii?Q?6PYX1NNd88yIxOWL/d5e3uHIRHrstJ906+oF0o7QwRpopv1U2Z2xYD1PlNCd?=
 =?us-ascii?Q?936ifTZKGZ8fL0b2ec2o2JRhOHGmK6Xso6TjX2LQr0JD+gIfGmXkyhmTcnhe?=
 =?us-ascii?Q?PgcBdmFteXEYYDZS8Khvz6GyfHNAx5T2kGP6nGAXhUZ1jpsg2cYHvlIauidW?=
 =?us-ascii?Q?w3b8ZBzxc1utWGryUW+85/81YH7fPJBHI3FCPR+McLzjlAsCrNe9pHWriwd2?=
 =?us-ascii?Q?56oxUR836B4gMVXqwj5jkkq15czkd9uxGOWimaq8KlXeERyIkZw7iOGQtrfV?=
 =?us-ascii?Q?5j6/WkYWAUhjCK8unBXQTKsPv/tIB0TnjBJm7J2pt6NSO4kzzH4NJr1eZTqf?=
 =?us-ascii?Q?n4PZMDR2gMmw1tRG4Lq97CJpFbU2kX+dYmz5iyDeiyclScEAeh1ZLO8EHU4i?=
 =?us-ascii?Q?X4/wDQulLrsf2HCZuTH86t6dFm/vhRXvlx/aLuxvgNmLyibwe1n3/j43Ngl3?=
 =?us-ascii?Q?dfUrmLEg5VCokNc2TJmW96BLNPWWldaWo/dlBwuGJeGZcvI3h1DMhlZyjPSr?=
 =?us-ascii?Q?sBcn94Qc/v28467SIeXy8pNjxkBP1H7mx6EABXZh8XUFwg4BYthHXsi+hvk1?=
 =?us-ascii?Q?WyygKO2cr6DgCciu/8hsbGKJxU1hfWwB72dbP3Z18vQ+qRO5YvZR+0uqveSE?=
 =?us-ascii?Q?TqAy3joraWlHkgkrA2GXPUmgWl38VRCFysA42fv7Q7dxtaFyZCZrSIufpApz?=
 =?us-ascii?Q?LQKM/6oVkeKbaZblyi3sd+OZmt0HV9Ok65NzpXY+M7pnINoeAL7BYu/PsYvi?=
 =?us-ascii?Q?hXHBIaRNCZ0a5e/v63JyQVsNP/fk55GwNWGXoHUbQjSA87shi/mRcXWw7oqd?=
 =?us-ascii?Q?mkTxPcsZ4pHPrra+wG21bM6nhsfv/DIO63hSs5JGTKNkZaOAGRmnkRmRwfU3?=
 =?us-ascii?Q?J9GZvsma0wLUaXiaenmHfDD8gPstin0pAazm669+xjgVvh1TnemEMM3RrdGU?=
 =?us-ascii?Q?fJPcilDT10mSPpN4TSrH8gSHaeXhSMr2iIkO8kdtAMn4AJKjRgDKmUhNuHQO?=
 =?us-ascii?Q?hbrzEuZEFH71KI04GvY/vNvSBOcZv2Jz+0NVzWlA3OZknxuBR6+Fr0CsanyO?=
 =?us-ascii?Q?zkNbQFQdtU7N48sWRP9nrGPaSxQOEN4ivO4nnLCntwmjV8fH+AqyzbKTzfcp?=
 =?us-ascii?Q?XUXvYd/xAx6NE1Mz5T5CGJTqYQ8nYXAJ8zPVH3Vr+Ern+uw9uwE1c8u3nt3V?=
 =?us-ascii?Q?ZMrePq85TNVG40W/2Y/0JWYgbLXcfu+ulO7Fb4l2r9V6voXutKqjOdgajO9H?=
 =?us-ascii?Q?gYDsL01yurAxc+nnb/CpAynZ2ymD/bCZf68xwBrj+LExxzsNQ7fbYC0p41di?=
 =?us-ascii?Q?f7fdHLApFA1B3FpyV2oHCIcMfrLnydEoPWBKrJ6N126l02DViTj91qSSW6B5?=
 =?us-ascii?Q?eli7x5rZbPLPYCqQHpgcVPNoSKzTsDR0y0f+/E68D8F5HasFAP3pDnbv56Kv?=
 =?us-ascii?Q?xLmvyLysB5CEnDXx3EgUzSC/kP2pOXdDl/DEdo9hAf33Uo2HBdgp2hsKG7Xz?=
 =?us-ascii?Q?3WcAmw041ZRYAQcdC5kKjdVJX9xVcAGJlDtmc32nQOhKGFNWg7uwNd7a2wNj?=
 =?us-ascii?Q?tYFoWrclbMYv4Zyupbu8ugplO2VvtZsoGiFFeJKYRloJvD51DIrHrMEG7zEz?=
 =?us-ascii?Q?3X+tNcWgZ7ln2bZR5pCfm1LHUZZqKSMUNRnxRG7pVgpSb9eM//O6?=
X-OriginatorOrg: bp.renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fc93ef54-4c67-4a11-ee04-08df5444e874
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB295138.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:31:44.8493
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fPqN+Bcbh90GdVoHTKkCm+YmCNv3MBE8euRTyGQ8S2WWMYEPsfoMo54Vz86vhh4itchYtV9OKeTPCZZT+txCpaXjWvho482Mw/y23Yo6AJ37nJJ4rWh6Vy6iwn+A/ga8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYYPR01MB13989

Hi Prabhakar,
Thanks for your patch.

On Sun, Dec 06, 2026 at 03:12:10PM +0000, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
> 
> Several RZ SoCs have an FCP and VSP that share a reset line. FCP
> requests it exclusively, while VSP requests it shared. On RZ/V2N,
> this causes VSP probe to fail with -EBUSY:
> 
>   vsp1 16480000.vsp: error -EBUSY: failed to get reset control

Same here:
Testing on RZ/G3E on top of next-20261204, I'm getting:

vsp1 16480000.vsp: error -EBUSY: failed to get reset control
vsp1 164b0000.vsp: error -EBUSY: failed to get reset control


Apply this patch solve the issue.

> 
> Request the FCP reset as shared so both drivers can acquire it and
> the reset remains deasserted while either consumer needs it.
> 
> Fixes: b6b2f3d5779f ("media: rcar-fcp: Handle resets")

Ack.

> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Tested-by: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>

Kind Regards,
Tommaso

> ---
>  drivers/media/platform/renesas/rcar-fcp.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-fcp.c b/drivers/media/platform/renesas/rcar-fcp.c
> index 157d4d697571..ab5d792372ad 100644
> --- a/drivers/media/platform/renesas/rcar-fcp.c
> +++ b/drivers/media/platform/renesas/rcar-fcp.c
> @@ -172,7 +172,7 @@ static int rcar_fcp_probe(struct platform_device *pdev)
>  
>  	dma_set_max_seg_size(fcp->dev, UINT_MAX);
>  
> -	fcp->rstc = devm_reset_control_get_optional_exclusive(&pdev->dev, NULL);
> +	fcp->rstc = devm_reset_control_get_optional_shared(&pdev->dev, NULL);
>  	if (IS_ERR(fcp->rstc))
>  		return dev_err_probe(&pdev->dev, PTR_ERR(fcp->rstc),
>  				     "failed to get reset control\n");
> -- 
> 2.56.1
> 
> 
