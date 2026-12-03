Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.71
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796290484;
	b=YqefAAQNstTjvwUPkcRD/6Zj4zShkk5HaoSwD4/S4AYuU9je8AA5k1JLmd8O1ukn3ux7
	 vWZ2eFZW2NldvI7cbDIYXEGYphbJCONazB1834X9wQ1ccE1x5DLXAoEpHURjDxk+WqNVD
	 +o1xWE8cYlVCqj4Fo7p7Y9u+O5a/ce3USxg/4A/4uSyxVDDrVWvmhHikvGXx7f4jxYPzF
	 5exgSmWQNFtcGBkLSJTe4PP29O9LyzaPd8o6YLNTjkGXSfL6AnKquzaNIXX2cNu/BkodG
	 x5nGXzzHYq7Es607lQ3mQcGAZm1GGZkFhOcGoy/7LubEZ59qgZd5twkC1klQr5bqqKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290484;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CiZDrnTsnyHB8PSbTHLPC/Mj6pJYHEUlIWHw3t2nH9U=;
	b=gs1AxfE1Q9DKrQ1OdGzXy9tMYwY4fautQEBGRZoEmoWamQPH6D40tz+cvdnIDqJxGYf3
	 vUF9CZwwLsECLJbecIIx/muKs+LssTkDj8MNyjbfFd7ZBeN3ubCyjnJjXMCDoBZ8pQcHn
	 z0aINjbQOKjcLoUyMAVzAGVuLyDgcQN999sieSOOIazwn0NYFGburJpPi9P7UfM2rI9mO
	 9mIri/kCJSck7w/wiwwJaweZQZRis8Ag3i7QZP55ZcrKqLD0nU/ggZibsGYuCwnztLoGj
	 hX7dRrab0Bwxp90Cjn1/3VMFTWjbhhr2EjShgmI9zxm7yoZ5kkznoJndwVXIUqe3dqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OJfNBU3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.71
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011071.outbound.protection.outlook.com [52.101.65.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B05A606A338
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 09:34:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B05A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=OJfNBU3A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cCX7Puwy1yxtxVB2SPrPuOc0Fe4XM8DAu7nwmqJRZ7TqHyLriPriGCiHHBFcuW7laD2fafg+Ntob1+KZj6zLpl9eW9EFMP+fz1bRPGztt2XvsVbmdhbCxFXICmclZ7ix5IwW0u6moBmzuq4iHFTtNCHFBs8pjnJvs6TK1uhG/OV/4K6YVLx69f1E0B4NiNlCfvObWpO5GpyseIxH48/8efLdAhg42w4wClYrIZ/QYKbq+FG8aad8+kAsxfcqv/iQ8rXw8an9LTlfaLrYKktlxQ7OI564cKDEM0YFEhQfwA9MRH2pIjR2YZK4dO6XJPj2vYox3TRXSHgCpOqFisJLmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CiZDrnTsnyHB8PSbTHLPC/Mj6pJYHEUlIWHw3t2nH9U=;
 b=Mb0Ckqq4RPAiaaoj5iByKVQyO4uHIm2awvBG8Jqr1COI9IaFQwom2b8pWhu/q7Bm+3iJvzqo6FIIT1RVoVoa9nV9N+jEzc5CzbsSgJejbCdrgYzBlV8wn19KLQOZ6E2SZqDTkhOYSyT/q8tOeLJcCGbf2xkXOqiPO1KQJYmsnEIMh68CPQvhbbqa6oIZoD/xmwZwnWSaF/O1EN7a9Il/hSvp7079ff74u5kSeT1XoJwUbXfpIiJemQm/+6kB3jc0606rP2SVgsttDGkx+v4qpCf0d2rhRj/aibuJMTBojbPX5NzJ+zEKoYvfxl5LroZ84HPlazXd68C6cbZRz/O89w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CiZDrnTsnyHB8PSbTHLPC/Mj6pJYHEUlIWHw3t2nH9U=;
 b=OJfNBU3AswwLFJMKsQHOpnkpn25mNskBRCnHzQVygnNC5BGE+uyFhnXITso2InHSXbNGDBEkZ5GwF1NxfnrE+lbFAbtUin4Y6iRJ+GxG7lCMzGvhefoqNI8AgtIC5DRgCQui3voK6m40l39IQurHfnHPlvGXGAi6jwSeSwOh4dr06LqUs9cyk6WPh81gYzUzmJNMcZhv7RHtsxDfR7VzRLeN5SnAJLdLzuoCGrcObymFg9Jf4DJQ38YoHI87yDVouEn9G7De+FY4PWG+lXv96TOX/dwWQXlTChywNn5+pz8jg37eHwIyLIQlKte5iObUkGK0mp4TIoWnOEW9y2t0KA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by AMDPR04MB11297.eurprd04.prod.outlook.com (2603:10a6:20b:6cb::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 09:34:32 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%5]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 09:34:32 +0000
Date: Thu, 3 Dec 2026 18:34:22 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Ming Qian <ming.qian@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Subject: Re: [PATCH 2/2] media: amphion: reject encoded frames larger than
 the stream buffer
Message-ID: <axE3C5xfD3o6G1GY@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
 <20261203084704.1181994-3-maoyixie.tju@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203084704.1181994-3-maoyixie.tju@gmail.com>
X-ClientProxiedBy: SI3PR01CA0007.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::8) To DB7PR04MB4698.eurprd04.prod.outlook.com
 (2603:10a6:10:1c::21)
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|AMDPR04MB11297:EE_
X-MS-Office365-Filtering-Correlation-Id: 0b11deca-04ca-49bb-554f-08df5120a307
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|19092799006|376014|1800799024|4143699003|22082099003|18002099003|3023799007|10067099003|56012099006|261102123227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003|11063799006|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	OOJY/2guX6ptS2L7xYJUcw6L9lF5+599C3g0pdyYBQj3XibMYM+1v7B4fuIzwB2tzMF+qyTh/8Xqt18E2gDZaaUDDtBqlf0tnnQ2ZWvupnISo2OaIpD1seQtV9n5hNJGHD4V4+jLZVIB/GP6BAPX82QJL+Y6HoUnCSRvqzvV3NzF8muH6evAFBXilX9bKFqo7BCpaeyJwS8uPESCleQm1pr+wj0MZQy17ThkbNc1XXS+YK6ndvnoE/HG8n+LMAN9PA3yXEPDYV8V2a5mHdIDlH+6rblASS2tq/s99TpSnRbZOI6y5TQ+uM0EYT9OGqIca2mNBQGK3HIZaMZTZwRJ7To7/EIZK3YHAjpIIH5nHpgc6g0USYWRLhA2001S32gbk6rBi5atgnuNYk81as2swuNXCIvjkXkJIYaztEa4G20crI7/7uuL3RRWDD9fnL9/OFGQG7LjvgDXaarP0i77q73bWho7YjlMgJucrp1z4O8kXspuN9SAYQYW0CozvwM/XZo482EZaBkPMSsPRP6ogeReQWD+IeIiC5KJpcjbGuXBI0DiT9k7nsbjhe/gtFK6YfVYqnCqgOCShp33YXTNSwbYPkusZf8vrjD4yZiK7206CjxpY4f24eOsGutxLL+KgUADO8F+oWddvT4049LJkixVLbf9lb4bAhTbIIBYvzY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DB7PR04MB4698.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(19092799006)(376014)(1800799024)(4143699003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(11063799006)(261026140227099003)(261022075727099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?p1jvknjiBuaXbvDEcFudjLPsgMobm8TDZD4TCj20XxIvLG6fLIRMJiDeynKZ?=
 =?us-ascii?Q?JaAMBp3aeXsvuqGSWK/iT1S2ILyyxwU+oAuMXI/fLLWj6mU7npLPagVnwwAE?=
 =?us-ascii?Q?EDDIsD9h2qPL4lUll6DlxnVxqMzEvrf6yFv0M5J7+LmgSovmX8MWtnf0fy6p?=
 =?us-ascii?Q?gw9EDe0ScKKWtec4jBM2I+PgzypvvUCLXCi8/auL7/s4aWZvUsJIdWBtT9IK?=
 =?us-ascii?Q?VkwI1BXNGQnIPxmkc5yWNsmEIcyt1HzaxLU1ZwY7JN/VcSdsOd2K+xcXBxTp?=
 =?us-ascii?Q?OyWWwIKtQEWoonNArljYnkj/mC7uASNg0+QINWQCmMNvORvYGgoolqWUSuYx?=
 =?us-ascii?Q?Ua0GifJggXqBMa7vvOklvy/3ggY2i8dw37OMgXfrF6N5dbbjo7UQN7hoQRZz?=
 =?us-ascii?Q?st0b5PsA0d+cyLhn9Pz61+O5gs5sflwBUO/BsQspKyBPoUJPTcEc0bxUHgz3?=
 =?us-ascii?Q?Zf63Qe0Lrd4l5byS1bEH9gTl7xtVUid1cbkT6as6aQdIOJRxQeB1zY+fD8je?=
 =?us-ascii?Q?uDSFXncrEOxnLtfBea6FFPSjJ4uLY8t9fU3r5dXbZtypPd8n8YFKLGg9p5fE?=
 =?us-ascii?Q?m7dHhM01MMqa5lY6KJMrlfk9sIMsBSgaHNtl8oXaByZ4YakuEt74wELRsWga?=
 =?us-ascii?Q?uRVHEl5X0/i48jSVKKB3kmbygzU3gpERNPMcqiRB7fFXXhVQbeQ6wPA0pWEW?=
 =?us-ascii?Q?4Q/KVw/wbdg9HFyT3MsF8BmOjWnN7v13gCCDS+f/Vf2fX56jzmo1fagmHZ9k?=
 =?us-ascii?Q?pVfEhhA90iBmsyM5eCFnUf/E4Hjdcj7hIhtfVOe70UDqgg3D3zH7VioQokMJ?=
 =?us-ascii?Q?+LJQoPWQ1lCOZOwZ5954vmtZK+ad5kGAdNTmgwsOHoiXQVUcJscEbVLkHK4h?=
 =?us-ascii?Q?6rknmARi6ZlH+8GmVD1+pjG7amxpcxEP78OcBSwPg0Mo9nm32MZHDi3me8ro?=
 =?us-ascii?Q?IqIaOkladvLVCxYVmaDTrxr3TuEbaedUts+QbZxjcVl8SQrH1d3pCOPXtF6q?=
 =?us-ascii?Q?LVmZhgPUYDKc+wMP0C0bq2kPIOlB/Z5H4gXwJi0REqgFy0PKTZ6EnbsUHZ9Y?=
 =?us-ascii?Q?3WmpI2VunXET+Ipyh9iodNiyDgRSg3BCPUz9GheY4JFpFiTZFUOCxXahF4xu?=
 =?us-ascii?Q?RXWFVlLBohCrtFpNxmvmyinOwXZkI9rbFOjCvXNkWkRo/iNT9DGVjlpig8PO?=
 =?us-ascii?Q?GwTQBQw92W0LgPu30O9/Hs7EceDYFwTWqMbz/SA/XLsDX7uVhxYpgpEUGOzZ?=
 =?us-ascii?Q?NmCF2MxM7nfJKWlWR0N1oQh3HVZ82V78baiHOHMX7PXflvlgcD4cbTgp4SZK?=
 =?us-ascii?Q?1AUEOxw5CiHN66T0LhWmCbLE18j1J0fzwgF8524FMLwgqAWrKQi8Jv9a9ATi?=
 =?us-ascii?Q?A52hu+GxoXdDzTRiDaqjSvvqyuktFofjuZeQYW8eIUD31ozzLeeJ2t3/ytfu?=
 =?us-ascii?Q?Wga6JtQfsZ0DWN7NaerypQc2efQiRf2HR/aQg+Khv+vAabHrQZMLKqfBmJ8S?=
 =?us-ascii?Q?55L9dv1ppgRnxVD7mcAUN/xu2TVhedqlKzvR7i2KsDVNI0FhVUEXv1qrzYTN?=
 =?us-ascii?Q?qcEB+ma+o8C5qxpov/JLdPVI0TvyCbfM/RShB5xp5fsA08E9ITpIaOI1K9PS?=
 =?us-ascii?Q?U2QBY68srV/SCGK0AOJ9gvUXzGDgeGjP1OYNnduis87GdMv0Z7kI5rfFeuq8?=
 =?us-ascii?Q?8z92CQ7+uaKbFrTXHw8JUwd6ELtViAE9Wzsa/rGBzEbLOWn7LNsPADEDX0es?=
 =?us-ascii?Q?VtnPR66l3tjnYY1/vo6WNYOMfdhzQug=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b11deca-04ca-49bb-554f-08df5120a307
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:34:32.7199
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pqmguL1+r++99Ljk0kVtpyifpSDPNnSA2RdEZIqeYy/J7EH68qb1jFp2wTp63cwgdD7oh+gThhugzOQd+95MzyxC7hdyLFMCfXXwyuwfjkl/Eg+e3uWLmGai3iqqU1PZ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMDPR04MB11297

Hi,

On Thu, Dec 03, 2026 at 04:47:04PM +0800, Maoyi Xie wrote:
> venc_get_one_encoded_frame() checks the frame size from the encoder
> firmware only against the capture buffer, which can be 8 MB. The stream
> buffer is 3 MB by default. A larger size can make
> vpu_helper_copy_from_stream_buffer() copy memory from beyond the stream
> buffer into the capture buffer.
> 
> Also reject a frame that is larger than the stream buffer.
> 
> Found with a CodeQL-based static analysis tool. Reproduced in a
> userspace harness under AddressSanitizer. Not tested on hardware.
> 
> Fixes: 0401e659c1f9 ("media: amphion: add v4l2 m2m vpu encoder stateful driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
> ---
> I used an LLM to help write the harness and this patch.
> 
>  drivers/media/platform/amphion/venc.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/amphion/venc.c b/drivers/media/platform/amphion/venc.c
> index 2ba4ae20f829..3d8d46872bc5 100644
> --- a/drivers/media/platform/amphion/venc.c
> +++ b/drivers/media/platform/amphion/venc.c
> @@ -797,7 +797,8 @@ static int venc_get_one_encoded_frame(struct vpu_inst *inst,
>  		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
>  		return 0;
>  	}
> -	if (frame->bytesused > vbuf->vb2_buf.planes[0].length) {
> +	if (frame->bytesused > vbuf->vb2_buf.planes[0].length ||
> +	    frame->bytesused > inst->stream_buffer.length) {

For the Windsor encoder, the hardware writes the encoded bitstream into
the stream buffer. If there is insufficient space in the stream buffer,
the encoder stalls when the write pointer catches up with the read
pointer, rather than completing the frame and reporting a size larger
than the stream buffer.

Therefore, the reported frame size should not exceed the stream buffer
capacity under normal hardware operation.

Regards,
Ming
>  		v4l2_m2m_buf_done(vbuf, VB2_BUF_STATE_ERROR);
>  		return -ENOMEM;
>  	}
> -- 
> 2.34.1
> 
> 
