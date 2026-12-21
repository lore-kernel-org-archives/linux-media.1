Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818694;
	b=f6UmdwmmJu6dTc+FvlTcwkLpgu4v4WhbAK1deeut4j777kQ3YM+9UvDwzeWQo0L7j/B7
	 SE6no1JwxZ6nw+vd4hYuzwnDjSOaIuZ1yrNXyysrvFaXUXiCrO7V/Qe79yTekPSsnh/6e
	 S37z67zrDQjnA+NkPNTDz/TuaZAKw93eQW/fevKdz5G3LHVz3DT4HdyWbY7Ghf6Zu51JA
	 LkxOn2EiBNtEBZGzEq7CBg55nzFKyOFksl1XOHYJMcMG9Zbh7Dwrw9tc7k+yDjhFIgy1f
	 f2EX02Of1rO9ImyLRrZytLObQWjyJrlmS3bbJUJIB/fmZAp2ViPDHXGhfTIf2ysRDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818694;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=;
	b=vw4Y6qcDH8Sn6+u/O5SrOdPdmYo2XWlamS8e8XlggpAZa1xV2yOJJQm4byw3NDobzQbt
	 4hZyp1eFhQ3bO4HEjh9JzI+K/4rx7ZLtXUxRQZk3EevTwfmI7eAAxLWQrI1IwCM3a+iq3
	 uFLh5GloLTc5Ffni71ZyCu3eMeCCziXfasv4KA+5SYlc8XkoFYaHnTKACk9zfypVzzBAT
	 rBeuJsFATrAjj4yq7Tztal6LqAGU3GSx+caSbZeioNJ27D44/AU7uD9jmK7op8iqIMX1y
	 Dax+N8549YPvqnqLwY+UwLYKKyf4KYn+JmMzw3AupqljJBc6QBSPyA7FP4TFvwLzmJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvevfREy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB00nJxh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F8F606A333
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F8F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SvevfREy;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB00nJxh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v3TO3127808
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:04:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=; b=SvevfREyqVwBNF/S
	cipvCGgAvTFe8679La297+gVi8m7Mh12n+lvUnF/gtdVlgW0dWXTBeH/gxFLtDNJ
	dGEpQFisIyxmulQ0STiRDOTuYiewzqWOsRhOFQK85rwBiaD9hjxZ1R2NJJXjEqy2
	QjPym2JFHmsq2/lkf6O6Arw3/KT4dXqkZb47d7d3G4HVGNhEwQmEoZBx7NbGbYwQ
	zuPJ5Owz29ihaCZzjpQkVLchIv/u0tcktSTkcS63HuRqp+aMm9nE+8t/hJA1F8CB
	129ccTlwvHdKO5a3Azm6RzlCLov+/VckM+vWIU233JDTuV1eS8X84Vyxfh0kumgj
	Pux6BQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k452k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 02:04:53 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-934963b2bc0so831127885a.3
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 18:04:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797818692; x=1798423492; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=;
        b=KB00nJxhnnSp++0kOwhxleDMZ1zLPxkFswj8fwrGnDO4T7/NQ5WzSaqRdl3Tpcsv9d
         xnVTnWQTORgnExxPX7GU45CW6Nrt4xV+Qc/5wWKrWEycn/s7inWYlmXA5+wnx7HLw0bO
         hzXXyLewiD73wKNSyK4A1NbJY8L4+8augvA6u588ZLb19hojeot9Pr4Io2/RNYiue9R9
         VNQvvi041FOGkzmeg6YYhZo2/34ke+6kjDykQmQDDBXmMQJ69PG2mUV+VTEaQ3xMTLKE
         QoLcmoyNhTjBDzqIpe37hrpjhf5R93cZdRHagM7oFNG4RWV5KSxi/ULFcUdCe5nRxhqS
         qbMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797818692; x=1798423492;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k4ueXzim5dz+v14N0BO1WkwV0U/d8ThcW0IKEMRmXRs=;
        b=YaTQjJLNAUTKhODIalx/kzOdlnC0QLdH+WX8dgnSazTREySgOEGncm80OCCvV172nq
         q/ZJ8hToZX29IwsdMHkyWf8nH37YAC8a2diiJRLroc0+IxgM8n1+19dFFGN9ZQEJxdPK
         RsstiQ55QFXYqMlUL2TkkXER/eHhDugeGRUoFQckjsgil9ftOL7qf/XqsKiyv42PUzVZ
         gsiGITI3o92+BL1XvJx66Z6Yy6ga17rVs9zLSLmFgUvNpO3gc/Nc6liO31FWEQb0Io6G
         q9Lacy/lzDEHHlyUiT21qclFi8hQbYNdMPOWA6jHwkvR7a2sHhTrIZZXr6z0cZj132ep
         gDiw==
X-Gm-Message-State: AB4q+uEvuhrf7hNnhTyDzMxKIySkjsbVSX9VptTybV3GZ5vpVO7RQp9Q
	FnI4sZBGGV8x3S4O3IH63DR9LGIT82nioFnsyiDLOX8ZE4UHxO0JvpSPsSNVYA9kZhsRGfrhBzn
	FFozaHbky2lGWUi4XvzsaCDC+KuT4EooESPXPOY1ksTaApj1x7+VGn8xaQMUAcC9IBQ==
X-Gm-Gg: AZFdTZe53zTa9B+cc5wH344PmCyPYG0DrfcPGEYqSR9an7mDfE0LWIEhWFw7ZUYjhZy
	YeUC2Lu2pl+hLz48JayukqXa9ExE2YzHPgezO9ygndkvlivA6sEKFu+3x5iu4C3frT/AStkbThx
	u9KYHML1dqZmfuWx9WDCsgoo03l3767ioLWCciztz2XY0KZkG+b9ZDqaagdB5cBrNDEqUwR0ROF
	cZBvLDKbSL7K2fQ6Deu0+i0Lz4yenow9tcWQei0Olw4KkhWHn8iaxgLEW6ew57e92Eeyriyzotf
	5zxBuymVIpuIoRl1eHFPjajgCI2cv+S5Kz770eHcP1u+ICnnwEjRoCRUgvol9gxhAUEwYNVrWFU
	MCkBpq4AQvJr8FRvhUNBAdnZbvzan5CPXFXduPwCRvbyzZKhhiSya1o7UuPp2F9gJZmvE4Q9ybS
	OGVH7kuv76u5YNjKp3GtMpOWcB+NbUQP45xYV5xJYmKs/z1rs=
X-Received: by 2002:a05:620a:d95:b0:94d:6c7c:f99e with SMTP id af79cd13be357-951da7dfa88mr1137821885a.2.1797818692223;
        Sun, 20 Dec 2026 18:04:52 -0800 (PST)
X-Received: by 2002:a05:620a:d95:b0:94d:6c7c:f99e with SMTP id af79cd13be357-951da7dfa88mr1137818085a.2.1797818691682;
        Sun, 20 Dec 2026 18:04:51 -0800 (PST)
Received: from [10.38.242.210] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dffe2adasm444614685a.35.2026.12.20.18.04.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 18:04:51 -0800 (PST)
Message-ID: <6e28c57a-8bed-4158-9514-1d1e7ef38685@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:04:45 +0800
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
 <774b9178-4b73-4d42-a10c-2d7c3bac052b@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <774b9178-4b73-4d42-a10c-2d7c3bac052b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwNSBTYWx0ZWRfX/c9bKjp3PalP
 mrK0UpAVaBaNzL/esjNaHzDdL2D1w+y9k7xSeUXKe0CDzEdmcf/kPCgndvINEbwCrt/z42P3ALu
 YVsx3T4akzoddziqULp4qvQfMdcykDI=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b288945 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nN-FfHr2Cqw_AkU_bF8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: DtcW18-I6gSo0Ud3vpBaEup0pNNCdGPN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwNSBTYWx0ZWRfX6j2SogLIs7CL
 nryIV8ToXG1M8FAk3xJR+DM96dNEFVeIJ+mnlcw3BF3YRtKiWJoogIp+gwFTkH9PGjBWr9DSNMG
 WsBdoJc1H6i0fboo8G8sDFWEYHHJwb2uhTSjLu+TH0622nOsNABmJB6zblsdl+WV/XGOv88SP+Z
 G7zqf/UPuPwSt4z1mqRI1vC93GSjLf0bDZ9yydS8xe+u2txzzEcchMMBTAhoh8+nOFVZqwRvvSh
 943gY4+jH1JWYNFCUSyIbRr4SdHLbli6KOJsjBUqWylf5h7Qh1Vl5qPofHclPMYMHQ3cUJ621Rb
 WoRzZz8D+asKDxc7aPmt+Zuv/gQ0CUnrOg/d1g4PNOy+7u4+TJoo23G9IDMUxOdXx6PVAXd1/2X
 dJFwoZL+jw/Kadp6oyTifNeZ9Xv0mJJXW1CcHTSu091f1QgSdXjVvGMh5lsreJGXb/pkI6HPAMr
 07juPd1PPzZINIDE1+A==
X-Proofpoint-GUID: DtcW18-I6gSo0Ud3vpBaEup0pNNCdGPN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210005

Hi Vijay,

On 12/19/2026 9:50 AM, Vijay Kumar Tumati wrote:
> Hi Wenmeng,
> 
> On 12/18/2026 1:14 AM, Wenmeng Liu wrote:
>> Hit the following crash during stream-off:
>>
>> Call trace:
>>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>>   camss_buf_done+0x48/0x60 [qcom_camss]
>>   csid_isr+0x230/0x4e8 [qcom_camss]
>>   __handle_irq_event_percpu+0x68/0x2a0
>>   handle_irq_event+0x4c/0xc0
>>   handle_fasteoi_irq+0xfc/0x1a8
>>   handle_irq_desc+0x3c/0x68
>>   generic_handle_domain_irq+0x24/0x40
>>   gic_handle_irq+0x54/0x140
>>   call_on_irq_stack+0x30/0x48
>>   do_interrupt_handler+0x88/0x98
>>   el1_interrupt+0x38/0x60
>>   el1h_64_irq_handler+0x18/0x30
>>   el1h_64_irq+0x70/0x78
>>   cpuidle_enter_state+0x294/0x518 (P)
>>   cpuidle_enter+0x3c/0x60
>>   do_idle+0x158/0x2c0
>>   cpu_startup_entry+0x3c/0x50
>>   rest_init+0xf0/0x100
>>   start_kernel+0x7c4/0x7d0
>>   __primary_switched+0x88/0x98
>>
>> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
>> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
>> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
>> synchronized on this field, so a buf_done IRQ racing a stream-off can
>> see -1 and index vfe->line[-1].
> While the fix looks correct, the scenario described here
> seems inconsistent. vfe_buf_done() already checks
> wm_output_map[wm] == VFE_LINE_NONE under output_lock and bails out
> before line is used. So I am just wondering how a race with stream-off 
> end up dereferencing line[-1]? Perhaps, an immediate stream_on is 
> happening before that check?
>>
you're right, plain stream-off alone wouldn't bypass the NONE check. The 
actual window is stream-off immediately followed by a stream-on.

Thanks,
Wenmeng
>> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>>
>> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into 
>> vfe core")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>>   1 file changed, 3 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/ 
>> media/platform/qcom/camss/camss-vfe.c
>> index 
>> 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0b569aea615b3e9c 100644
>> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
>> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
>> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>>    */
>>   void vfe_buf_done(struct vfe_device *vfe, int wm)
>>   {
>> -    struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
>> +    struct vfe_line *line;
>>       const struct vfe_hw_ops *ops = vfe->res->hw_ops;
>>       struct camss_buffer *ready_buf;
>>       struct vfe_output *output;
>> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>>                       "Received wm done for unmapped index\n");
>>           goto out_unlock;
>>       }
>> -    output = &vfe->line[vfe->wm_output_map[wm]].output;
>> +    line = &vfe->line[vfe->wm_output_map[wm]];
>> +    output = &line->output;
>>       ready_buf = output->buf[0];
>>       if (!ready_buf) {
>>
> Thanks,
> Vijay.

