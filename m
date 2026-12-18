Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616179;
	b=xppp6WuPUsZWT23CZ66cTw91hfKMy3SEYsZl2xi8Unc/I3tO+NFq2uDNn4BqkRJTiq90
	 ZjrzKOrd4n7mvVKeCLrYF2dBDps9btQAz+SPw4s57WW71c+rOkUFzbJJG9Ks+a0CHSbUA
	 I5nvmeltY5q8eAzb2qmSn08ctVipxH2E+s72T1TcrNsF6kwOOrV6fW3WmPPJBAi8cTUdc
	 8XCnGh+KZ+/gNKTWcvRqm50wKU5zo+LS4LBBSbXuXFNeK1ftL8dg/5n0JAhofWAPjMaev
	 KjtT2QbCp5nM1JDU32BzAwnaYGwxyzxi2V4L/zz9keqJldQhU+MOg94DilZDS8lfdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616179;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
	b=fkTo9HTEVGg4T32vks9Cuq1SLS9eQntVIw60pXwvPxMzBCvUhmhgGXPdw43F4kQxM+zX
	 0HAw1OVH17lEITYeGXH6t6QjdSfvl31+0UQlXyyJdbE+xBHkclWWqOBIen0pYp3nXiijB
	 N0GTNEbxo23GqgYj/ctbMLeWvw2cO1JlPPJNTrQgGSuyghA8gzk4p2C3X1/FNWkrQVjij
	 MQFtQFI+s752E8ep2a6f5esrCujU4F3D5NJZzqCje4zyjJYGJsGTNalxvTUjzi88zRDuH
	 8lmdcZ+elwzDbBIe8hqptGujFYcLQcm1kC4v7Cl7Io0f+svtj64DKGDZCMA2jvd7Wpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FA7A606A68D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 17:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FA7A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HLAxnLJO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TYCXuc9k
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIFuAEO3816605
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=; b=HLAxnLJOGM8TuE2l
	DGJzrtg1KV5RjtdP+XEdRLIGjH2bjc8gBuczODLymRTe9vLYxiWuHCwmSk7G8fLn
	J2WPVwomUb66exRAfNtfosEYnd0+niyGCEcCrM26TQ/AYgZUP9R53iOze58wBPQK
	+LRdQSnf7mnYNWDTGRI9eSYcCBcupe2mnbzzudMOdN2dtT8noomIU2odDVDiUPFM
	HtGKsy7FrqNklE1N3u1FX2HfZVYD0H37xTU00BOIbIpLKUwIj1Fr+ErP/SdOjp0y
	SNCVOfVFwAid9UbkZd6CDIRGg0rrJENCyZ8XDz27CCnxhPPe4RSF5XlqnQb3qKp5
	I/NwdQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryhtgm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 17:49:37 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a489564e1so2300335eec.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797616176; x=1798220976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=TYCXuc9kfYC46JlXtJwWUxqJBAQmWthzIAXYVFQUQ3R/1+mACvoxm15QSEXFx5RGW6
         qgsAVPNSVldm3PUwn5SKG9AKevTvXSASuEl4TP5xkKDSIluNU52o472cy2r0csjTY/Zb
         wyvejg2JhFJpydxkYDfhyqtiYOyPCUuLriDkSYs6qFxCPEf1UGUPq6iqDAnqRQGsSS9T
         3sexFP6aO+t+4WdRAnBExTYOap7H3zI84vUEYD6J/TLpR/bLx4ZUxXcwoAgigyUWhJ/7
         SJSL4IEBjszMu0WgyUArAfc1rIOJarefr1a+TwFBv602yRy8jbvahGfB4qkZ1WRFRqjm
         v/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616176; x=1798220976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhVgVsSd8YclfiAY3sdQsN3Ae7ZLyqMJQJJp64heCR8=;
        b=LLhtsFoQ94xeCmC4+AQVdtjD9wb+AUBqyaZUu3ezm9QvpQdLtMoN8ZgfTnEq0kVYfh
         syXwTFmDrjBryFkdzdJ6eO7YVtZQ513yjcx6MN0pzFv0VGlb/uEAPYk6TTZ7j3rHngtn
         weynhKBeo1FwI7MARuGxnJFaWY6HwkWbEXEtRHkFncl6oa43Wjkt5MNmas78uWcmMcJF
         36g8Usx9ykNlp65MnkyDTMWe19XLC6SL+rcxaAz/siOrWx2l4TVQDdty0BTZ8BT7mAMC
         +hE3emLg7m6wEjl+EbWoPiJ8GHr2I21CuwpnOx8aRx1J2QrJafgosaEF7Znl/73ZjH5i
         0WQg==
X-Forwarded-Encrypted: i=1; AL+hErFZTMbyuM2q1IjemK0dGntT9aiTZPqKVKxslH6zrJ+eSnc0VAcTtbQqmYzZFK2wvdWomfvKuDoFvZoKKg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEjSLKbXIb2f1LQvUbPZ22Qfn7j3Kuq9W9Z4JZ4l2N8y+k7usDM
	WzkC0Gu0PqyRyfdTijCtFBL+tuaGqfNIjI4Y4EDUoqb5yiJLe+r8K1KQrudCP6WdBQoOT/Oym0h
	Ll28frHAwJR+Zk+cUq0kYEOUr5poMrYW81F7yJ8QDVGFvgEA4/UpXfP6Z3jmOmF6rNw==
X-Gm-Gg: AZFdTZcH+vPGhL0+4BAXgR1RbsygUntVZp8bDLT57uA078Clot44Op7ujs5rhusM9+L
	EF/Nnc8rDtOh+FXtbDrjGZChKK1ywAwejSRaRjtNekDRaEkwhoOLnXFE+IcdcpOBaFUSCdZf0OZ
	i3is+dvWfREHhJyZuFeDkachXIV87lbS2UmPVq56nto6rALDmIDeyYnNsqtJVgVtpet9LmIKj22
	lYUDBoRjYhY0pA/tsxq7OjXe39iG7WRIj1S/J155bhn8OOEL2uYP2btTcoSqcvjabQtNkcdRsZ1
	DmCzR1W9BYO+slJeXulhkN8LUnXUaoAhrcPXTYwTfzsmzIvF7oKCs9XwkFkUacRTmK/4TmZivrl
	Vy4TJQUhbmGYWHZsiRwVDJ3Q8gnxe4STZCTyZUPoWkABBJdAtopycv1ixXqWY1qan3zIaqtxm4P
	HbsI44uJjGjAd+9verubnNBmwOiuYwkWIdBw==
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010677eec.28.1797616175954;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
X-Received: by 2002:a05:7301:4b15:b0:386:a3fe:44de with SMTP id 5a478bee46e88-38a72650d55mr8010598eec.28.1797616175314;
        Fri, 18 Dec 2026 09:49:35 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm33340719eec.10.2026.12.18.09.49.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:49:34 -0800 (PST)
Message-ID: <1f462fa9-4afa-4279-a9ed-3fbcfc1fe54f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:49:32 -0700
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
Subject: Re: [PATCH v4 3/7] PCI: Pass state restoration result to reset_done()
 callbacks
To: Richard Cheng <icheng@nvidia.com>, bhelgaas@google.com, dave@stgolabs.net,
        jic23@kernel.org, dave.jiang@intel.com, alison.schofield@intel.com,
        vishal.l.verma@intel.com, djbw@kernel.org,
        karol.wachowski@linux.intel.com, andrzej.kacprowski@linux.intel.com,
        ogabbay@kernel.org, yangxingui@huawei.com,
        James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: iweiny@kernel.org, ming.li@zohomail.com, carl.vanderlip@oss.qualcomm.com,
        linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-cxl@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-arm-msm@vger.kernel.org, mhi@lists.linux.dev,
        linux-crypto@vger.kernel.org, qat-linux@intel.com,
        dmaengine@vger.kernel.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org,
        linux-wireless@vger.kernel.org, linux-nvme@lists.infradead.org,
        linux-scsi@vger.kernel.org, linux-staging@lists.linux.dev,
        kvm@vger.kernel.org, virtualization@lists.linux.dev,
        intel-xe@lists.freedesktop.org, newtonl@nvidia.com,
        kristinc@nvidia.com, kaihengf@nvidia.com, kobak@nvidia.com
References: <20261217091617.24097-1-icheng@nvidia.com>
 <20261217091617.24097-4-icheng@nvidia.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261217091617.24097-4-icheng@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: K-OIcy1RlnlFLMbKKSSXijleXwgsdDP5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX82YVwsVsm8jQ
 j8szBzHyc1rl1AHmAZ1Gjpc2e8iKnbYyjeLwsBMSuhyIh+13IrL/prF/qzLo0so/CQkAjxo6Nch
 MeGWAdz7dcddFpBIyD8wNVIqcIJri1hIYHPE05bsMMJlpag5kbLTysBZRsfGwvPqm/genK6Gnqd
 VKrRGtkZ6rdVq9KVsRUjNNazldtOOU35SmleNwzHM7tD+2MC/uczkcY2ldb6tBqEm2R40gRsn4Q
 GWiksYyyOq+3Ldkm7s3KhrQGnxhiBXqq5NKm4dZ9MqxknYv+fE2iGtXPJq+e6FyvCE9UWEDcF+M
 vWFU1RT+lnd79uTuwlVo3bEbs9gMN+/GadaPwAfrYRVmRDiVBasLcbFdRn7Qe1P6JakS6t8IXnY
 uprMNWAUqthkjUBw5dGTUNth496WyWsXuskT78ADG10MFnsyKnfLvMqARABWKG7Q60GUbl/qFA5
 6gHG6RBJHqkDyIdQtng==
X-Proofpoint-ORIG-GUID: K-OIcy1RlnlFLMbKKSSXijleXwgsdDP5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA3MCBTYWx0ZWRfX4UNGye/HbgNt
 2XT6T4hwkVH0cjfw1XLP7+W/cq+B8cTX7jguiXZ+osd3B2+znIiuuAin6fe9tROIMbq1aP7sEMI
 0EDZVNZ/GCgZcsgcEeQK2h9Z6xAUDPc=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b257231 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=Gq4w8IQdo50gm2Gex1QA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180070

On 12/17/2026 2:16 AM, Richard Cheng wrote:
> diff --git a/include/linux/pci.h b/include/linux/pci.h
> index f4c86ac3dcfa..782e776fcc89 100644
> --- a/include/linux/pci.h
> +++ b/include/linux/pci.h
> @@ -964,7 +964,7 @@ struct pci_error_handlers {
>   
>   	/* PCI function reset prepare or completed */
>   	void (*reset_prepare)(struct pci_dev *dev);
> -	void (*reset_done)(struct pci_dev *dev);
> +	void (*reset_done)(struct pci_dev *dev, int restore_status);

This needs documentation.  As a consumer of this API in a driver, it is 
unclear to me what restore_status is supposed to be.  What values are 
valid?  What should I do with those values?

The error_detected API has an enum for the parameter, and the enum 
values are described.

 From the changes to qaic, it kind of looks like maybe restore_status is 
a bool, but you've defined it as an int.

Not only should the documentation be here, in code, but I think 
corresponding updates to pci-error-recovery in Documentation are also 
warranted.

I don't think I can properly evaluate the changes you've proposed to the 
driver I maintain without additional information.

-Jeff


