Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578360;
	b=BpYfyWFhEWlYzHlEMx3KzCHZtSceunhcq8HbaxL42jEIlHvbcjkaTf8ksB6AOXNHS+Vt
	 mA5gcJ17ZoyKTlcbYOXn1D8H4XymRcTnhzjbivdY7qgBZ3kH5NqFLRAFYa+jTV6YeeIzK
	 cYcn7UhBSsaOYDJTamZ2rcPgGF5/LY76yjg/Sw/DXIN1H+ELWroJWKl9VXoJQOG/U/EEG
	 ErON3W1UiSowOGV/jejMfOCWof6C4cDp/0hFwxy34GhlqV0lM4dYq+Qy/TNv6ZT5ewMkz
	 E5Gv0Q8nFB2jNXrW7AN1X/j2RADMwidGgEL9WidA97bek8bTWKW2oB6VJ65MAydbrmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578360;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=;
	b=KtO66hyl4Ut4TipXFgW931OKSWs6OHJGGyBKxUk4Vlnt3pUa21sd9yDoq8i+3FblDMip
	 DD9pMI64xeOTkHtayQEN5DbQwnbVgUQMk2R+oAsTZRfFFb4ObBWPGq0Ae3BEdnphRfKml
	 wBfEkg2rB0Dnoi8iVS0SCC1vweDcvthNT+LMJ/gSnCbsKh1V60PrGGMiXiB1kARN47qxi
	 bTXpYz89p2IrYsy6R9XsYnyV3ZYJikNe68BFDxZljvt01X5KFlN4REIizqpVr9Z/yTHyK
	 PMae+GDe9XU21/70wDVAc3eII7+vEHLrNe8g9WWc3VvxV1gssNXi2lccH49dpw93wFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wrh4utsH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWNe+yC0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2EA606A332
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2EA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wrh4utsH;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iWNe+yC0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3brq7393828
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=; b=Wrh4utsHeg/iKtep
	h0MaTc4g4tQKUUw05qvRUGCfINM1F7S0l/PR1LL8jvcl3C7CgMTMmpQjR6R/XJQg
	B5gIlMblR7CXvwGH++x7DNGlUIsyS29WGk8gfrF75+hUjVxIVgzrmnW2o/aDtNEp
	u4C/1j+9iIlvKFmWp548MyY1tzRVzru5415ySUU1XyUj+OcdLDbftEOCSenpE5vE
	acmHxUy3wuyd+1JgxcVzMDelAJLhE5XhEcShZaappxRV6ssfdP6Pj8Lczd8IWJ1I
	g3jF9ZE+xKgW7Rp6OBvftuEztzjgVVwXM1yVHWi8xmcnJttQgyOukwJ3lsCiSL0v
	xfvrqw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htcu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 07:19:18 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so453009385a.2
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797578358; x=1798183158; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=;
        b=iWNe+yC0qaH1a2L9ZtjYVM8/aouwcaIFuJrN7MtQaaA2b/aGLVKBR8WJ8SHzjj99+A
         dZuZHA2NZURaPuHadPy9gjozd+EikfmAZBXqbT/rkZAtezl05TKdHQTP7u8mi/8BroUf
         cnzbrsDjkIxMxnruZz4G3Z3ACxdLlccD/RM03FnY3nSxlWAa65/8p1jALvsB3R6M4ee4
         ydcoG0KhBeUB3LWleeDbZFn+Mq8Ku5CD1vOtrj/SMJrCfYWf/vAz0HqabHRCJ7qVaych
         Eek3ESaVuW3QXBd6FLosr8djc7if8GAfb1b5EzzcgCiMuHGdzWuWJRgV1bKh8UAEMBWD
         lfmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578358; x=1798183158;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=04TFxjV3XaOszOLlABsiPsngo/VbspUpJaq9BqOMj1I=;
        b=Rk2n++XbQ88CZ3JXRNIciUX+gutbBsh0cgPaJf+t/XEjPDJySMVpPEiO2huyW1RL4f
         qAksDKnZmCiiS76zmysli2z0x/uB7mjKW/UtHFINDLQvaFN9H15c0hvwzN1csX1vlopQ
         Ti5CbAdcvKSU4Z7TUwUwW/rOw2WLEdnMrPpMofx9TJ2sCHrvPai7vTLL9PD6NCESyzry
         b+supsfuXKkJ2MwqUkOAqEfqZvnTRGANWir+gWFVdu+wJcilMRIkZKEAMDnKdtxeAY53
         F1/DnqzP+1tqXojgFD3yMOEWDy1UiJjFQGei2dJbJpWY0hFOz7vssZ04fZIP1bc035DC
         oYQg==
X-Gm-Message-State: AB4q+uFiOGCMyxgZGSISNFyj4Q6IVVT7M1rBo3+ERMmsFn9lHdtIH1CF
	Rg7PM6mq3Uviyzqx6eaEFxp9pGvJGfxpjzd7wSslcRQzodoIVIuiW39L7hotCrKGP+V1Et+AO/0
	M6vNNtksmEDmyrgJEAKA2gyFPMLmUdUYWrXJxs7h6f9p7b6a4rp/Pcsaejqi1dNdjEg==
X-Gm-Gg: AZFdTZcAlGdffRyjJF3e4C8cApk9z0YTPCsWoZ0p4GBKIi/x3+XtQ7K6tQlAnrLUGtU
	nh5JltvgyQHBb80jiizQ/hE7h4RC0Q166uvhMnwGK3+e1jbUIPhXPwr2+Z7CHNcFuE51WRywVx5
	ivnmCGj+XLtspiClRYmejyvqBRhWhUb1/QryBOnR+gXVTS+l2qj0lrLt5T6aVM5rQoBrLUdp9It
	dQbnYKhY6rbDX8wb1QufUVvHVb2SFV02cQLOBBVICeXZeJx6I7p4cea0wCqR5zoSpeDy0XEqdoo
	Q37TVOgELx2vHUQvReawU6D7ipl3MFMiMUHiLkTa7laFzvl80y+Yh9rUgXsaUGZdNUXevjLksxD
	3jhSs/XLJqaWjvrivC2B3fOnrS0h6A2BnoOjxisd4xoHGuc2MVhufZCC07B64eefZMjUBsID6Hc
	wqbkNqU/hoVwY+ipMcqjtA910T
X-Received: by 2002:a05:620a:3b14:b0:94c:9c7b:901 with SMTP id af79cd13be357-94f1346112amr530471785a.55.1797578357936;
        Thu, 17 Dec 2026 23:19:17 -0800 (PST)
X-Received: by 2002:a05:620a:3b14:b0:94c:9c7b:901 with SMTP id af79cd13be357-94f1346112amr530469285a.55.1797578357431;
        Thu, 17 Dec 2026 23:19:17 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm240140066b.25.2026.12.17.23.19.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:19:16 -0800 (PST)
Message-ID: <ed216fc7-bb4d-4424-abfc-2013c81e96a8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 09:19:15 +0200
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 2/2] media: qcom: camss: tpg: Set entity function
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261217-tpg-compliance-v1-0-847ea066ea04@oss.qualcomm.com>
 <20261217-tpg-compliance-v1-2-847ea066ea04@oss.qualcomm.com>
 <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
 <7f95b6c8-bab6-4e0f-b9ee-cf628ae6e774@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <7f95b6c8-bab6-4e0f-b9ee-cf628ae6e774@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24de77 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=aSfbx13R2LPnqeiUAIAA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: DEZ5sg35kq4fDFsOLcOojAaYm8a50svm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX+A/N7fLyUMTQ
 T2Y9ItERUFauXxx0ylzWeKxT5KiWUc9UuDYCA5GNVx+yhLQCsjR+sjHnO4vquOa3cDFXWdR0FMN
 xoSB3j64DO95XPgjuYqP5svQekqPPFOi0GsvTDlysfMHZgReF1h4+iWKlKyI9DP/n3oQAYAQuKK
 CYCfyX7yux2mrk57abSJjTXgc6spl6hzRmq18k0EHFAiONa2twU4eOBnzn2e55SZakcno4MebaJ
 crw9MT8q5tKs8GIgR0gVdxRJE1UI3NcdBoNcxeUuZfrqFBgRb98RRbJSnzyXbxG+byAc2Uzy38i
 maydsAfGPhorhUVtuk3Uhxdj90hQWNvpWc/pws+FWCuV9u5chs8+wO+SW9k90HOrh3LQp9tqcXH
 QrWk6YbCjaeE9vOh2Cb7F08iZ8R3KUzLAX9FT5h0UXF/qkIjM2p/WKC/DOq7UO4WLQCfCR2aBKs
 l+70Xrx3uCC50L4e+ug==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX2Mr9pcZuTRW0
 nf+1Yq64sU9XWDHFFhuXN38saGt0dgle2/Y/RFrZPgTEJm6dl8SlT2Tzg4K18zL5VKcFEJk7hOz
 /v+boDokquubIhhJgjG3RFO5k1HxumI=
X-Proofpoint-GUID: DEZ5sg35kq4fDFsOLcOojAaYm8a50svm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180028

Hi Wenmeng,

On 12/18/2026 4:51 AM, Wenmeng Liu wrote:
> 
> Hi Gjorgji, Loic,
> On 12/18/2026 1:26 AM, Gjorgji Rosikopulos (Consultant) wrote:
>> Hi Loic,
>>
>> On 12/17/2026 12:53 PM, Loic Poulain wrote:
>>> The TPG subdevice does not set an entity function, so it is reported as
>>> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
>>> information test.
>>>
>>> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
>>>
>>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>>> ---
>>>   drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
>>>   1 file changed, 1 insertion(+)
>>>
>>> diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
>>> index 518bc800fd4a..33524e7ab59d 100644
>>> --- a/drivers/media/platform/qcom/camss/camss-tpg.c
>>> +++ b/drivers/media/platform/qcom/camss/camss-tpg.c
>>> @@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
>>>   
>>>   	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
>>>   
>>> +	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
>>>   	sd->entity.ops = &tpg_media_ops;
>>>   	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
>>>   	if (ret < 0) {
>>
>> This seems right way. But on some generations we have entities like csid which
>> have two functions, it  can accept the stream from connected entity or can generate
>> test pattern.
>> So far test gens were implemented using ctrl framework. So we may need to add this function
>> to csid's generations which support test generator.
>>
> My understanding is that this series addresses standalone TPG hardware, 
> which has no suitable entity function today(CAM_SENSOR doesn't seem 
> appropriate since it lacks sensor ctrl).
> An entity has a single function describing its primary role. For blocks 
> like csid that process pixel data and also embed a test generator, the 
> entity should retain its primary processing function, and the generator 
> capability can be discovered through V4L2_CID_TEST_PATTERN ctrl, as
> sensor drivers already do.

Yes i agree with that. Just to add that it should be mention that this is 
just for pure test generator engines. And that it shall be used only for those
types of entities.

> 
> Thanks,
> Wenmeng
> 
>> ~Gjorgji
>>
>>>
>>
> 

