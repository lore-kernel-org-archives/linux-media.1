Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562309;
	b=ZukDQLCyglFabJ+l9L6uph31qOeLfApsk8l8HAOWYnL//FLxVgwCxa9mfvcGJYl9xcCI
	 5kBz71ptQPJdfaRHwyYHVaBLA8dN7kKZjknWNys+FN4RPphBSBD/0152CEuuLtk/wKtoJ
	 dVVXOU+4Qyt8tmOi4FDNkNh31ARpmw7emyCNN9RCop3/Op2Dgmw2OtXZRrRgd2PMUOp+R
	 AJdyMAq4npVoib3AYG8nw9DT9KbNzD5G7JhmTl0uBPGJ1n98ClRCOQwnsIBT6yVEafdkk
	 zfotgkh4wBPDAUFHlZvUqoSwxmlveHQHGssgzHMSaXEoUWZz771RhrGsRc0nr+kHBOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=;
	b=E+WcMgkWJpKhfJvOTO0jRdSKf0SyG1ec6J1fWByI4YKbtmKj2ByLjk4AjLlu2fTYHrsa
	 u61aCPm1yWn2xL+m8PpmXGHLmGTwFZtX5hKZ6VuJMnlfeoij+vrk/NCQoXkpFXZu+TsEO
	 FQBdTqw/5yJm+K5aW8iaRXfO+adCjFi2iLTPJNmq1QTPlQezZfsBvP/UGB0hME0IjB36D
	 s952mr4ph+whYQmG6bpVcTULhPViVcgpL496zueljP2kSPLeTHoAH/Y4/tJqnL+7G3SfP
	 HY3bzw/iqjgAPbpFCLlpQGVE41yAaEj54w6dTTatkcoq7d1JeLYlyUxj0akiNcwK89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVDWrR73;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxGSGyNE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BB6606A32C
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 02:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11BB6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WVDWrR73;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxGSGyNE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI0EZAA849930
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 02:51:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=; b=WVDWrR73g2ubpw58
	+3j75P0wBq3YjLZGmIx7PVXPFbccvHCF+dg39BwiZNF+rn6HHAariVnTYXI4dkg7
	wA3C+Oh5DhWhZMJvCKDTW2YMvqs5lFj5OyEnYfyhjHz/8Zf/N/KhZHgM12PLzdd9
	mTxXpxJebocHAv2CWyqrCYeZKGKhtNksMjZ3fk9PJZS+pDAkaidyoJZkgRh7ecoB
	urAqT23qrv7mjQZEIpLTcki96Xq6Jr9l6zxmJ4ggzVZodUMS0NTULD/WKza2fpnK
	hB3od8SOkURqGaZ3Nl4jM+uGzy9GGr0pKnmKnpwuLf/4PkqmiSRJfrOiPTx5NNiW
	CdK5qQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0e3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 02:51:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so250225385a.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 18:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562307; x=1798167107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=;
        b=UxGSGyNEVyrnC/CW+SS1R9+U5B8yqK2mXLr5MdtC7lknyKhoOpN9w+P+n0J+jgB9IY
         /7QgjbhFfnLdiaTjOQQAg3pubPLlh7U4wAefsGOElolPqDUidp7q1zemWnzkbkqZJ1I5
         4QKU3p3I3BVqItAl+0F+2CoJRWOppONBk8PBVurTtuohPSjyUbLRpkpGZDLQsYUX7s69
         ux5shlSURTYo5xmTmw4aQ4sMNynG7SHIbLRqlxUpyPRKMPT1PXcPBXY0/n6t0zkaXGfZ
         XJpp6mwtKjLoKC1P637wCbb6xpceiIglwazHprmSEVhzjZhBMeJiCA41kdc3ULXfv8cm
         cA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562307; x=1798167107;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W1U9Myr1YcerBnoOOXT6FtOfdFaNYJFK5BcJhnGdIKM=;
        b=hxl8Ezd+nBmvXd9KPA7VqOgdJR2HAKTuk2Q/SQvOtPcNjxWXDhG9UIqhIiq2YhAfE/
         RabCfPcO2tgQnzO0Gc9BdwYTyctkZgbM5xw/vgrCpyc0GoUZO1tty+dWhZRnwcXiXfhe
         xtnpvZigaZHzD5VTXhbsSjq/y9TdDY2/AJs9ukjNhuGK0UR5CJzZUHPvHdDFZ+3WIFak
         JV6p4mqJIo/5KlkaIbmlrV9nKW92JGJ4Dj/ZjPo0ZdXeGZptdrpCo9Dim+oOKh0OAyow
         uAiGbXDANqDuYm1iuVpQPbeXQ9tbAkIRHbeO0CQzzbj7qKYeb3KMJ4cz2U11PLsl17gB
         OBgA==
X-Gm-Message-State: AB4q+uE+bUABchOyybYqV4Z0ATY8RRK+FODnBdo281iOMgwjsOdhXxTi
	146W+4vFkY0C6AEvJuvjcpMkicRu7DBlixPx6g/qmfwLMVlS1zfqp82fu8RBfLslOATdC1Iqcsf
	Pou+7khnUM8zYsvcWP3QQRAGTmfQqwd8iEHxdu3f0BaAfehENAe6DYzUfyYBe9nL2lQ==
X-Gm-Gg: AZFdTZfArixdk+UjoOY53PQ/DdjVz6T/ITC4/tC2//yh+jDa48JgeAiQWMdQfaqNZdI
	zc03fHho7d5cY4LHHmAsDrSY7HGp5gZV8a27gJDwhx/gL8aEmq0U3IEM9fcoXAZ/pai1MQMwLHh
	zNwp3L/kSX1j03qgzLN0qkhzNq6VItmtoXOTpwLH0NULWhC3+ZuPMn42sp39m5ffp/urPSkPH1b
	XAbXvQB2HSMGfA3UBBIsQW4giwKhOP2WhczEpX5ziIpk1K/bD4LwonrYeKEGiCQGuFRzEaXM/Xi
	x7sJh3LkDRLTl/yixE/xKNd4gKULN1ZDjLfqakYfEaD7kHwniJYCycJgK2G3k9IVfJbMCzFY624
	PbvvZxBTl1/1RLmLsn82vum2MK4KitmbBw2gsMyNYxT+P+0rEsbSoURV+Ffu/OffdXa52XUwGE9
	9sfvuZt3zxhYuIcr84n0ggnQ+9WfAUHlDJb3nibGM2F+cH4/M=
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr633427285a.78.1797562306892;
        Thu, 17 Dec 2026 18:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr633424585a.78.1797562306453;
        Thu, 17 Dec 2026 18:51:46 -0800 (PST)
Received: from [10.111.168.52] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94df6075427sm450552385a.17.2026.12.17.18.51.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 18:51:45 -0800 (PST)
Message-ID: <7f95b6c8-bab6-4e0f-b9ee-cf628ae6e774@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:51:38 +0800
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
To: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>,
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
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <dafd1ddd-ae10-409f-adac-dd194ee01024@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b249fc4 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=_kHwtvTogR8cX-Z_GE8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX0fYS9K5Q7lKA
 x8/SVmPaG63jGIa15xp8Go8jmcZETVTMI3FvAaKXtNSRPAEIMyBx1wkdI+0t4J6dOiRI0BJeV0s
 Ph4BLvocjHkEwtUOAdaVV2kLUf5hq4bbd4zKLfMJehHR+fzmFX17J+1+oelbb4VUS97OZ7DckTR
 IgO4OP1WPuSe5Qzw9440d5zgdFPzlv8oTS964GBcQKrMCAJHpXXiCYU3pdF3kszQ48Ztk5vaDiu
 MLkwQij2I/bU/HIM49SsdXT9kXjhdblQh6dbANDJzbsjqOaiBi6h40MbP6H8MC44wNDMG9LPazl
 HHJ9L29D89ZLifF0n9bV98KdseNMTfg7oxE0Ia4FJs1njiQwI22JZhvnKvf/BB4cLVBxeI7wErk
 4EDgNmx0/Oa9NpWMQZrlIwTvj6U97tWOkyTZ6XQaNFQFwQDG25j9/AktpUeC5ZQxA2MJs8/h4YD
 1sXHfnklykwWiGIR4aA==
X-Proofpoint-ORIG-GUID: _lFOO9EOvhjd-2rS56FZpe-dSQxmufDp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfXyELeReIl0OZb
 ZDuNgi89Qi7gqDJOsQVdbOifFTekDsMOsKqcmgp6iN6Qx4OjCU3pfij9Q1s3b94MuKJaIJwSUkB
 NXXSA1U19dCwCm2iEKtg97wy2Lfsvyk=
X-Proofpoint-GUID: _lFOO9EOvhjd-2rS56FZpe-dSQxmufDp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011


Hi Gjorgji, Loic,
On 12/18/2026 1:26 AM, Gjorgji Rosikopulos (Consultant) wrote:
> Hi Loic,
> 
> On 12/17/2026 12:53 PM, Loic Poulain wrote:
>> The TPG subdevice does not set an entity function, so it is reported as
>> MEDIA_ENT_F_V4L2_SUBDEV_UNKNOWN, causing v4l2-compliance to fail the MC
>> information test.
>>
>> Set the entity function to MEDIA_ENT_F_TEST_PATTERN_GEN.
>>
>> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/camss/camss-tpg.c | 1 +
>>   1 file changed, 1 insertion(+)
>>
>> diff --git a/drivers/media/platform/qcom/camss/camss-tpg.c b/drivers/media/platform/qcom/camss/camss-tpg.c
>> index 518bc800fd4a..33524e7ab59d 100644
>> --- a/drivers/media/platform/qcom/camss/camss-tpg.c
>> +++ b/drivers/media/platform/qcom/camss/camss-tpg.c
>> @@ -495,6 +495,7 @@ int msm_tpg_register_entity(struct tpg_device *tpg,
>>   
>>   	tpg->pad.flags = MEDIA_PAD_FL_SOURCE;
>>   
>> +	sd->entity.function = MEDIA_ENT_F_TEST_PATTERN_GEN;
>>   	sd->entity.ops = &tpg_media_ops;
>>   	ret = media_entity_pads_init(&sd->entity, 1, &tpg->pad);
>>   	if (ret < 0) {
> 
> This seems right way. But on some generations we have entities like csid which
> have two functions, it  can accept the stream from connected entity or can generate
> test pattern.
> So far test gens were implemented using ctrl framework. So we may need to add this function
> to csid's generations which support test generator.
> 
My understanding is that this series addresses standalone TPG hardware, 
which has no suitable entity function today(CAM_SENSOR doesn't seem 
appropriate since it lacks sensor ctrl).
An entity has a single function describing its primary role. For blocks 
like csid that process pixel data and also embed a test generator, the 
entity should retain its primary processing function, and the generator 
capability can be discovered through V4L2_CID_TEST_PATTERN ctrl, as
sensor drivers already do.

Thanks,
Wenmeng

> ~Gjorgji
> 
>>
> 

