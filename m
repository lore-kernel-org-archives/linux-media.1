Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961972;
	b=tsXO8jO97seUOp5cFugBWEEsTwK9HuYw7IOFoBrSXdrcwpQrAzk+hZRtDnG6yHhqKSD2
	 Z36e+7DOQQONZL8pbz5FJvpXLDmhZhN4b9ahHHG9jqnGwoJFtkDDoFqpkPupMs0IlTFJD
	 WSZFgZ2UbTyah/WSaoUt9Jk/4sK6U2M3yA5g6bFamSVbtAsLfoUE5pAV6FvYbzT1Iw41V
	 qDjzG8DlSOjf2BBdpci9+T4gdTs28i/GYfzhAc1YqddWqpIMT7K4j6Vov3ZFFDlzDGG1j
	 /Cl9r2Mcjy/ooV7WEBwQR11OERGlRCFzMo6kajM47Onlr71HJTufh6E4fETQ9yxnUXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=;
	b=UED+YYIq+EjYh3OMETtk9wor3sxaKxHkq6DGwPFcUw8KC5QYAl2sSCHkBEwlM3RDTdQu
	 IItz/dpSbXtiVAICOr71qRDRE4GRgjN3W8EOaXba4Z1yfMORiy9Eb983QnxIBZfK+Nn27
	 R1EZKOwi376AqaICp13ckwb+oZwYZEqfUWGThblmPybBVWlpk4m7lU4BAgmxwCS+MWJdk
	 qi04oOYocEicwwxtEbthBrX9gGhV5RKOKd6Gd/jNS1Jk71mQhk29WKlriHMN0dtdvmGHi
	 FtWTdEQwpcWCQ7rEoXyeQaX71OVLmLWdD6dBphiXFp1/ayD7Uz5xzQQR7cko2bOa/CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcK1aDJd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUomptq7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75FC6606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 14:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75FC6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TcK1aDJd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUomptq7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATAMReh1886884
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 14:19:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=; b=TcK1aDJdqWLEeW+3
	68cdt2bEwpyUk5uC19Sn/pDu3kKF3h/5GsMHieffg3bHlOS8PSkBGnTAPhOy+Asn
	RLtVRSvy746FoWpqEZGI86BawN9qGYbU4LH6CyrBbVLF98mFuHt+pN+noDlV6qD6
	6TfOeVdfeDlZ3MjPq0qzSJkwVn97IscdcsHj8jc0iXiZnrKkgT+ejs3OE6y5Wgvv
	yzXrS4H92eFsng/Bi0Viz8SsFLnTL1BFUGiCmoNuFGZlAKidpjnHzTutOEYvyhmL
	arW/lSHmcNjROn1LzipojTmZz5e64G+CXYpex6OgGynTCMt+nvHWf6kkLgZVDXuR
	lZ7F4Q==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jawu0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 14:19:31 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so14039694eec.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 06:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1795961971; x=1796566771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=;
        b=PUomptq7wDd4/R3rxl7laHSxdtZivlhlFPTxAF5Q797rGqZSaazZ2dbpgU4lwqzESV
         jHch1BE4Y2FczwR1cfH2xfn9LXaKvk47w5GUAS2E02+me/oDoOxocSr2lpdbfjYBSnI9
         yPR5TkSuwI1uoRp3hyfv9CXOxmLjeXdc/RakTrmzoraIhkwI8bwDTO9EkTu0IYfK8vmg
         puIVLiApSe2BQy8FxPwJKnhcS/ZAvTeVOpPkdGznD5TZUe9KBOr1lq1/BrdosAxNiPzb
         EyMefYzxLhAix4RT4CYcURMPhFVdvjiaYgQAEX8qLw9kMplsZDqljpKdKjfj71yGIh74
         E4UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961971; x=1796566771;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CQDN2m2viyr7Zk3bM4cZYf1mtDU/IvEib8U7xkza+K8=;
        b=qaPu0y1Is0K6Je+U7EKRmn1/ftw3kYcTaBFONfZN9O7UtBLoO8gi0Ak7fge0lmAvdV
         gKVds3igTwvHvUbpTmSXH1lMjeqcKcqxNcnFSA/LBZpKODoZM6azdseFu9t04oD96Lls
         W2RsXFgvTIaiIXHFkR2J4uBh4O+eJUTIo1l3aYV47ls1evLayBAdPqpV0FN5pzVwhThb
         PSKBsiavjiyoIF17V6WGnGYS97g33vf8ou0QhkeISjxMRAt50Kd09KpnWC1TYWSeervC
         J98UHWMh3AvSmUUMhOeva4rnpYy7Dah4CPzBQfoqISgJyZMh5viaGSyWTQidh1TsZLBg
         EiKQ==
X-Forwarded-Encrypted: i=1; AL+hErFOqwsHF4HrYLaZEzPU2zDO1sCNhPD41ZCZ/gpuDZvLkBBRGErMwB+/+NU4WMgbw7hk/Tf8H524vwpNeQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yj6ySp5v3wixKz3N3aoiYiylMnAoPdasyeBHcyS1zo/OpFcmd
	p8Km8j8R+IhNNJzKTmRO4TZcoEgpRKR0bA86Ep4kHsaDiYyZHnZhpLn2i6o2D6Ee9xrNSLZDX/8
	qXZfpvH2DsYfqBoFYNEn8CSzAhPS5YOeMD5wDudNt/Fhaye2Lsvkcwc/b+aEO0A+DWw==
X-Gm-Gg: AZFdTZf45XC42yWxbLM57Gv0L/jxUYve67vAs6eR4IDSzIqaSjSNdOAWswx9SWfmsLa
	G7IggvSWblXZ+kXd5V8cO98c65a072Q/ZR4fLRg94ifIrIY2bDrzowJBwDKM8hEzCJ3oY7VxYOI
	ik2YKqobsDDMtLN9zzJ8LOC+cOi0z8m74gsj9ufHWApBjBYjitxxe/WlCVxnL4nb/jsherBCJWq
	QIQcoNhkKOfEcMF8Ou5EPw+skdhR+vze3I1nR8RPfAvRX3pp819XxRq6bPkOOFSDWnahvhKLQUN
	AKQgRL8dR/Ka2NtArWuHThyAcxz/nrJWHXJNmObMSzsrI/LOiZrk7y6IWED/bdDy+oJh+zb075E
	4kDn2adU7JlcbmjBk2YSClRJbbqH/4FHTgnApaPF927wAR0FUWZvZmQ/PxBQHaXyTeDy+SsWQNp
	FK4MbHw/o=
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr26930242eec.37.1795961970853;
        Sun, 29 Nov 2026 06:19:30 -0800 (PST)
X-Received: by 2002:a05:7301:211a:b0:373:5561:8d06 with SMTP id 5a478bee46e88-38570c36e7cmr26930211eec.37.1795961970165;
        Sun, 29 Nov 2026 06:19:30 -0800 (PST)
Received: from [192.168.0.172] ([183.83.136.190])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm102466079eec.26.2026.11.29.06.19.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 06:19:29 -0800 (PST)
Message-ID: <0b76ccad-877d-41b9-a7a6-02266a7bfd56@oss.qualcomm.com>
Date: Sun, 29 Nov 2026 19:49:20 +0530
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
Subject: Re: [PATCH 1/4] media: venus: use dma_iova_size() to check the
 reserved IOVA size
To: Jason Gunthorpe <jgg@nvidia.com>, Bryan O'Donoghue <bod@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Honglei Huang
 <honghuan@amd.com>, prakash.gupta@oss.qualcomm.com,
        Alex Williamson <alex@shazbot.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>, stable@vger.kernel.org
References: <20261127115849.2780625-1-m.szyprowski@samsung.com>
 <CGME20261127115859eucas1p1ae20b01eec39080daf19dbd71aba10e9@eucas1p1.samsung.com>
 <20261127115849.2780625-2-m.szyprowski@samsung.com>
 <nohVXMHveO5nQuD8sOn0QoENkIUC-GQzMCh8HTX6v2eezbtW6OM5gX5JwJ7_MSwfWj3bC4Zmfz1CrxTDKJeFGg==@protonmail.internalid>
 <20261127142912.GK114472@nvidia.com>
 <dcc8689e-41bc-4a18-87fc-2fa76e11eab1@kernel.org>
 <20261127172626.GQ114472@nvidia.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261127172626.GQ114472@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: E3tqstL2ZeT7-kE59hcG3jTQwA3NXKxm
X-Proofpoint-GUID: E3tqstL2ZeT7-kE59hcG3jTQwA3NXKxm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfXyiX95gWQTDVv
 orSKN3OOaCwxwMk6Gi+BffIC+NefsJ+XaMeLHxYLGOTEH2zwKILEAlxRABBZck3+mtPkZuPcupo
 coj4HDTAXvjB9eBj155vBhTr1ex1PouuKaQ+8z0JOHBR0+CtjFoVNAsMx90tM0kSjyb7BkQr+TG
 qhcCfaD2VFMtM5yTmPmSetKrHZjfnZOInrxvHVg3ajc4XYuNqoXBYwIWdsGuyd3pjjdzsyy2k2/
 DoxJDLU9vX8B+lcNRvTvdMzWO7JC7WZ6+yffj0TEv8QjAzLpooAennrBmIcUzn8cadmOFLiqbpC
 HpiNazz8nXquxZCX5IC0ckveMtrx2J2pWXDID7k8Fgz8a9PDJCrgqtlywIoJ3t1SK76RG18RoEE
 2Kl9zSfTWjckeelL46LtTl4/OZ0aRP8c7gWIhwlNznpDJOQvLqPg2yl00jxt0N2YiUATWKFc009
 Sq3F3rdPv4X6JaDmapw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA1NiBTYWx0ZWRfX5+gXSFi3c+xO
 tpSvQO/5GRCH41ullAJ78pOaVrIc335WBWqx2WjMC7ExZC44pZFI1xPi8AVBhcXgdKdrNZ7A5Pc
 pSXjBQPs/ReNZi0+wMPRvZ3tqIrnIwU=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0c3473 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fjV5My6G2CU5Xc20peYewQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=47BFAQx4unGWZVW6scUA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-29_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611290056


On 11/27/2026 10:56 PM, Jason Gunthorpe wrote:
> On Fri, Nov 27, 2026 at 05:21:35PM +0000, Bryan O'Donoghue wrote:
>> On 27/11/2026 14:29, Jason Gunthorpe wrote:
>>> On Fri, Nov 27, 2026 at 12:58:45PM +0100, Marek Szyprowski wrote:
>>>> The IOVA reservation code compares dma_iova_state::__size directly with
>>>> the requested chunk size. __size is internal to the DMA IOVA API and may
>>>> carry flags in its upper bits, so use the dma_iova_size() accessor
>>>> instead.
>>>
>>> WTF is this even doing?
>>>
>>>       Fix this by reserving the 0-600MB range, below the boundary the
>>>       non-pixel stream cannot address, using dma_iova_try_alloc() so the
>>>       IOMMU-DMA core never hands that range out to a real DMA mapping. This
>>>       reserves only IOVA space, it does not allocate any physical memory.
>>>
>>> That isn't what this API is for, and it isn't how it even works! It is
>>> pure luck that the first call to it happens to take out the lower
>>> address space.
>>>
>>> We even had a long discussion about this driver and this need in
>>> another thread and this is the hack job you guys merged?
>>
>> Have to say I wasn't aware of an objection from you, I don't think I was on
>> that thread.
> 
> Nobody ever shared this insane thing with us. Seriously, this isn't
> even remotely using these APIs for what they are for. Nobody thought
> "hey this seems like a creative use of APIs, lets ask someone" ?
> 

Sure, its a miss to add the maintainers of the file which defines the 
api. Relying on b4 alone was not the right approach. Noted for any 
future submissions.

>> It would be possible to reserve this IOVA range in DT so given what you've
>> highlighted I think this and the Iris commit should be reverted and the DT
>> constraint implemented.
> 
> That was the other thread, obviously using DT to describe a hardware
> issue is the correct choice. But there was some problem where they
> also wanted to split the SID space using DT and then the DT mechansim
> doesn't work because the whole thing becomes too hacky :\
> 

We discussed this earlier here[1] and concluded DT as the right place to 
address this.
The DT approach is waiting for the series [2] to land, which should take 
care of the reservation in a definite way.

[1] 
https://lore.kernel.org/all/c7b956a9-d3e8-4e18-b780-5d08f5cd2ca1@kernel.org/

[2] 
https://lore.kernel.org/all/20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com/

Regards,
Vikash

> Jason

