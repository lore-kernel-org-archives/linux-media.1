Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796289217;
	b=GZS3gtGOSf+Y82d5auDo/4h/u5BWA920qqXB75QfEaoflWpJ+j9hSx/YhxPJHMTLkH5p
	 HCmx359+6g81NHoftKu6czjCwgesiC1JMiV7ZmsKiVGB5NxJL7wuyV9pOXnU6EEhCJIwX
	 2BW0uq2jVQzg+AD0DR3DtYuO4N6GmB4Wy3o0HWsfCz324XWcYWhNaB+HZTbPyXIG4r8Nv
	 2XYNQGlrM7aHswtXnHXDijH9MuyTcK77CGvW83EJ+Twg8aKsm5c1T5cJdCEPV1YX3GMKw
	 9MQoAGEWnzuJbVObyIr7t0M74NEA43wqWGyBGRIaytlWNdfa8WC5vR9vv1sz6fiB9BQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289217;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=RJLRDMqgnrqC7pz07TalB4r+1CDaeY28GmPQHukIgXc=;
	b=s7h4kF4oQ2L41AXN0OYb7t1cZKEnppMdyA0ICQm6VZpUsfaiBCisXu8AhA1iqExOnONS
	 0F394LmK3DhgEs21OJHi6mHepWPWesE1+ag9t9c8uMfMG+Fem0xlGz4c96/lDUC64Ne+E
	 EOUi8uBd0pCy7gItEI/3hRSXDXIXHEwEkfFlOu/myIX52KTdYY6Xdnzqfr4Hq2B/8VC/H
	 45pngh+Xl2Qx+xPrR5rOG9J7hOwdkHlEZOP8J7Q1uzDBksCu7M1KLTObZVjxs5fjfsbrP
	 jewZWmLc5IXFu48RlvmyjKOcQz5Mficd8AzK1ohcayMrvpzQXcgEEWSPfTV4iPOP/qA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UQ70YzZw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.46
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012046.outbound.protection.outlook.com [52.101.66.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8873606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 09:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8873606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=UQ70YzZw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QhIOX7Pj8jWBxkBBhivdQXx3Z3QEXKYcQ/vAQ2fkt4yuZ/b/sTe2ECVzOOXDTOnpr9J+6PfIvkdKnuvYkV/2qWyDwdM3IaGJylEbwIgdD0ORFgxDw4kehqpo+1XhgFBUkRpPwsLfEa2kZI574DBM58+luuPMVIr4u2MgjPi1enZewetD/xFlYuEwHqk900Rml+WhvmT7v1qQ9Pq0v6yssZ+mbLbbyXw1s2Xk8JJQvce8oai/sAl+05TtbZwt+z71tB8RRFyNMhdjZxqNnRNYg/yL2D3fh5rv2HUy+yIibXG12xj/HtvtSNiVl1dEzAVuRDpsQix/fFT2xbLWZ+3NYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RJLRDMqgnrqC7pz07TalB4r+1CDaeY28GmPQHukIgXc=;
 b=vO105FW5V7whjy8jwjEC7RedvUQyKrCpMbohSfOTv1qaXpNFn7BvVUV88iVZiZDo0gh3Zs+3pF/m8douIc6PS7Biz5wJQqSgnu/A/muYR6HfcMOVpQMF5ZgqACWCjmSeUF4TYGyzDeLkDxWFqT73wAwye9sXR0OQdmf/ngv5y/NVk+L/53lenH5NKoA8p3WPbr2poTN7Cs0JXKMB36TOzNtw7meJRDWbfycKjwHBZF92cXC5+YohemxKYIlHq1SeRHQSRCDD5OkgJ79LSwReov3NtJHugoybyHtqSxllAlbWspfzvXSa8dcUYqX5EIT+dMOwFLdgKQW6iFMk0reRcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=RJLRDMqgnrqC7pz07TalB4r+1CDaeY28GmPQHukIgXc=;
 b=UQ70YzZwN2IghJhVTNAAC+rfU7bmB1OmuEIOJycW6O+reyR4qsPZUBdj++UvFGSg8o5Bjpf8QeoVzqMPGYGcsCZzYLvKyYBIcZr/Qe6VgMRZ1ouAqDRsNv5YDmrrO5Ze3ldfaVZyGQiXqB5T+Z+9cXZs+H0rjoDJ/Aq2SLMMEHHIfMYmAqgMKzFid7pD13zocNaTZqYEoG8mkauYivBMrlQcLUq9GEwaiveYf7M9Kq4JURuphqggP5e/RDXULB7gP2rkLW7pibTzpjY4/jtOsLiQ2q0gnGqcsTiaopdyUyYWD9oA/jyrt3MyGEG2R9SNs3MSqIH4T6MjAuFKdTnTOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com (2603:10a6:10:1c::21)
 by AS8PR04MB7847.eurprd04.prod.outlook.com with HTTP via P2P; Thu, 3 Dec 2026
 09:13:33 +0000
Received: from DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c]) by DB7PR04MB4698.eurprd04.prod.outlook.com
 ([fe80::c571:bdf2:afe7:c03c%5]) with mapi id 15.21.0662.012; Thu, 3 Dec 2026
 09:13:33 +0000
Date: Thu, 3 Dec 2026 18:13:25 +0900
From: "Ming Qian(OSS)" <ming.qian@oss.nxp.com>
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Ming Qian <ming.qian@nxp.com>, Zhou Peng <eagle.zhou@nxp.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Subject: Re: [PATCH 1/2] media: amphion: store only whole messages in the
 instance fifo
Message-ID: <axEykYPo0GZZelVu@lsvm11u0000189.swis.ap-northeast-2.aws.nxp.com>
References: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
 <20261203084704.1181994-2-maoyixie.tju@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203084704.1181994-2-maoyixie.tju@gmail.com>
X-ClientProxiedBy: SI1PR02CA0056.apcprd02.prod.outlook.com
 (2603:1096:4:1f5::7) To DB7PR04MB4698.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: DB7PR04MB4698:EE_|AS8PR04MB7847:EE_
X-MS-PublicTrafficType: Email
client-request-id: d82704fd-44f0-4698-985f-d594952de7e7
request-id: 752ef1b1-c11a-46e0-1b07-08df511db44e
X-MS-Office365-Filtering-Correlation-Id: 752ef1b1-c11a-46e0-1b07-08df511db44e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|366016|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261022105027099003|261022075727099003|261021121427099003|261028144727099003|261021135927099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	Zu5iclRJlNudSfwIkbNyGW/4Appq3xzKrZ5+SrpGH2odKhNL/8E7j4pUHAGUFNyHDEyd9H1l7WCbpKmYGrn1k0DxJO/CobrTXOwmWNiEOjOk8wYBcZN7CTNMGEtPwcOSizCtL5dAQ228DNO+bs0l3tW6UB19qWQMoCq7Nau01AdlwPDChN+c/oz64u2G9AXLqbi7imvVVd7gqZeY4EP7fKPW2Mr3a3qnJkUg9flGK0N3VLQB7DtA6tDgtE7oyXaJQ3f9i/LsJu0YSTJbI/fDawNtuHAw5LXiBDvcjd5iFCwIn0yTqyYa7eSZXYLGTBHpPsum/57f8SvS2z7viU6iKy+JKPy0+HejWLaFNNPEoMf3ofiSM+DXvfjOsZArEJCVNkshz1WaMQtE3KFhIZBYVqVzK7xpVnnUqyN5OrbHlApnKqW/0cw4I06WCRmVGx/MP3vvlBLtJ8Sna3Jjozqb6iVRPyMiHKasqnlNuRpPIP7K+nrW6oHxUaYzwsdjDzvir8rsPAMfetBZJkNg6IWZbhPKXMEsrhKHyB7VNtJYf8N4xfRrXL9UkMnJScxfrJh3SMOz8/16PFhseE5+QHf7buJfeV72v8blW1w4qmAHZkfoOflCqN3kKAvPNWUz4U5y8KcoLG2g9VmIHblG8TNH3uFJN5QbcgN3thB4TumPgIc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(366016)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261021121427099003)(261028144727099003)(261021135927099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zZt5apGriP4QqOEyOa7Ch/fYuuX4zcWDiKSn8BgZ5DpaCHzv+GpJCGSOqBYm?=
 =?us-ascii?Q?qqD311lkwTXqFLpYwPsea9kENkqg5UZB5LqxU0VuSREpGk5JdYAIHw0TZLZ5?=
 =?us-ascii?Q?q3RTTt9zjBxLyKDcjR+XUsE7LcPROlEtjOZNvWa3HnoC+vBTT23DZtewNqAI?=
 =?us-ascii?Q?EnczwFYH+oXBPq1uSu02+4UZ3K/DK8Vj9JzGmkeYt4QQhaIYodAGl1z4ums+?=
 =?us-ascii?Q?RmcsBS/MKs8pnA2TYPQ6rzKEKY1qTtI1wWhooFWPelaLf64ZgGzJAut0AP56?=
 =?us-ascii?Q?g1BF5j8aBSuYS/os1CKueqAXQoxzC1YdE0JdL1zwmIwMgt3CxVUo/H9j0+o5?=
 =?us-ascii?Q?6gIPFVUXAk4Wluht1mr5XEXskehYwLv8sQAGiYy2vO7CDBwhIJvLzWBcmWq1?=
 =?us-ascii?Q?EmDJtOi76pN3RgtPTbLYf2bnBbsxskDiy39oicgx81yQOI7GjZ4vNpQQwp9h?=
 =?us-ascii?Q?nn7oQUb6SafP3Vqj9BfzwJ9uILh2z2NGcKYHFHIvnakcwL0GvwjDzJlV8HW5?=
 =?us-ascii?Q?4RhQ8zaUDmZRC3ygmJro2IfX5dGL7vu7ina+lacX9qtGlyYhwKnxfr/A0ci2?=
 =?us-ascii?Q?Bjcyr8hqJNnZnNWW8jbEVN5qeo5xB6jUnEiSAXdAtVuxzKK/GDzoOgMIPhsb?=
 =?us-ascii?Q?M0g4xVoZdUkuwezdyz/qPVhCZwcrYQ1fdDPOj5RJusXaBYJHfyfl2QxddtTB?=
 =?us-ascii?Q?lrIHx/93TbiDcj8K/o7P5E2di9MMOzC8tMQPzDCQDEX6oU3scU8pv5qmTPXE?=
 =?us-ascii?Q?8ibmKTsyOcbfZBeyNsfKrCi9f+bDAM0spTvT4cUu7C1n6MsPLhtql8pnM9Y2?=
 =?us-ascii?Q?tl4e04I2X9JRltnLZk7mPtE6DuFBvJtd4oWgGAaz38BVMg/NRixxq9LX+lDv?=
 =?us-ascii?Q?0DWLSQrisW8F9o/zmH3yQCxytxfiPFMW5d0BAj5JNiAmUwAVxWCaAEek2zek?=
 =?us-ascii?Q?HluvyTt4B0zRqrn3wFNohZSn7bDNJ6PmMKwC1V05Ob27hEIVSXLcH9LjIHqU?=
 =?us-ascii?Q?4bbt2o6Jhzaweo9+QW2sw5/GI4K5cIUvROoQNAiKgNAQ/Tx/iStWWXWY7NGo?=
 =?us-ascii?Q?oAL8KKwxSvahVyLrxEHTPXzwN/8m1Q6kXgzIFVdmmDzFxg45LwNLcolHLqej?=
 =?us-ascii?Q?nFpQ8yFP7naJBiVTL441t9G7G81BijY3N52uMHiJCzfRTEwq5iwuJ4vW1D4g?=
 =?us-ascii?Q?uKGv81vpcRpT7OBQhdyoXbczjynVm1Lv5lTGihELDXUMmX45yq/NUnRJqDq6?=
 =?us-ascii?Q?8iDgCoPKfKsqYNOsUDSRjrZbIowkTm0f5Vf92LVh5rYkNPnbgYQPZDmqfSY9?=
 =?us-ascii?Q?ti8+XJhnl7be0LhOobqibJdkNKXuXleTjkorR/3exE7ZbV5o0OeTvKdr+dDd?=
 =?us-ascii?Q?q7Jq3mB5nZ3ik5j2fy1j0EobQ7CiCp7KdleOluFaivUBQXlatXHy9ddPc9tS?=
 =?us-ascii?Q?N5MM9Ow4gTFLzj3taMCuwpbV3DrQmye+nWgwOuCBf6BTSCh6/PBgxWYCCovB?=
 =?us-ascii?Q?wT8WPFqHcDw9HuTWPyPwXhJ4I1h1aAUHvwwqTr6gheEU13lsVgE5udPsdWgP?=
 =?us-ascii?Q?o3qqIwjdui5E1QQKyKMPqZ0IRwgqIX3QXNTN7Pnv8Gf7IaIb8LzL3TrJurus?=
 =?us-ascii?Q?TAc/YYinwnMm1Qfec7rme6jUUF2UCesGo37H2MH6XyP+kJK2vVpYrcX9y5N5?=
 =?us-ascii?Q?7qdTO1GezTf+3ykcOGbl+FMViUocsBafE0E4PprzvK0NIrWJHApFiAUr2NSY?=
 =?us-ascii?Q?o+RDIzG34iJ38gbfZbpEyyW++8302SmG2c5gTX2Glsuv1euP3HKx?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 752ef1b1-c11a-46e0-1b07-08df511db44e
X-MS-Exchange-CrossTenant-AuthSource: DB7PR04MB4698.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 09:13:33.2881
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MVFLqhHp8K8UnltAJBo3T/uirKTD4f7yrz8zsgCL5tAOUqK2cEoG6VfTDgYBrwScg5jnZ8+rt17L/5OtqiFUM64LHtPvTZw0fVynECD0zgJoxfCXcTQdjNjUuslov9it
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB7847

On Thu, Dec 03, 2026 at 04:47:03PM +0800, Maoyi Xie wrote:
> vpu_inst_handle_msg() stores only the part of a firmware message that
> fits in the instance fifo. If another message is stored after it, the
> reader reads payload words as a header. Its num field makes kfifo_out()
> copy up to 8 KB into pkt->data, a 512-byte array on the stack of
> vpu_inst_run_work().
> 
> Drop a message that does not fit instead of storing part of it.
> 
> Found with a CodeQL-based static analysis tool. Reproduced in a
> userspace harness under AddressSanitizer. Not tested on hardware.
> 
> Fixes: 61cbf1c1fa6d ("media: amphion: implement vpu core communication based on mailbox")
> Cc: stable@vger.kernel.org
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Reviewed-by: Ming Qian <ming.qian@oss.nxp.com>

> ---
> I used an LLM to help write the harness and this patch.
> 
>  drivers/media/platform/amphion/vpu_msgs.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/amphion/vpu_msgs.c b/drivers/media/platform/amphion/vpu_msgs.c
> index b74a407a19f2..a5bced4c1c94 100644
> --- a/drivers/media/platform/amphion/vpu_msgs.c
> +++ b/drivers/media/platform/amphion/vpu_msgs.c
> @@ -284,15 +284,15 @@ static void vpu_inst_handle_msg(struct vpu_inst *inst, struct vpu_rpc_event *pkt
>  {
>  	unsigned long bytes;
>  	u32 id = pkt->hdr.id;
> -	int ret;
>  
>  	if (!inst->workqueue)
>  		return;
>  
>  	bytes = sizeof(pkt->hdr) + pkt->hdr.num * sizeof(u32);
> -	ret = kfifo_in(&inst->msg_fifo, pkt, bytes);
> -	if (ret != bytes)
> +	if (kfifo_avail(&inst->msg_fifo) < bytes)
>  		dev_err(inst->dev, "[%d:%d]overflow: %d\n", inst->core->id, inst->id, id);
> +	else
> +		kfifo_in(&inst->msg_fifo, pkt, bytes);
>  	queue_work(inst->workqueue, &inst->msg_work);
>  }
>  
> -- 
> 2.34.1
> 
> 
