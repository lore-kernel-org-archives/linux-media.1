Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796390334;
	b=RXxY3zv/9hJ6UP5pNb3eEkEFBW0alKi/bYoNbSlh760/usEblKq6AQtYDOKYX2l6DlIW
	 yRhYZ9rDVYIA4j7n+bGmsFNimIU/c2bw/5kjSv0gnyzNLHC3KjHtKhVjkMq+Dvflqg1X0
	 hMGKfxiR2VDDxp5DPbRgEXa7ANByxhdym64EpI0brFBJTzrcM1qBKBI/4uTNtthVvGPYX
	 Aer8trx74B/+hbVuaGOc9VG9zpd/hntI48Hrm6ECPoo7sRnLJx8u9sSTZfI03c7DNtjuH
	 Jlj4TPo3zy08Ovj6rIVUrDefS/rWzEw72hu8b7c6POMwcSlFhpqs4sVO1s6jjv79fsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796390334;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=;
	b=CxnVsurg61cS808UcrwWupPqElp/vXrZEQfups0XrTODlMhJNRa9IBQ1xbDuuHRlemV6
	 QTjR3yMgutqzgKWOV1U8YyBSW98OPebXKSvhlL/lQDok9QXRIeg5vmjkWt1dlnkG3Woy+
	 e9qm20Rw3PzRmCKXqyXMXsNlq/CRPXidyNeQxKu0yykPpTITRLv/s1TmzH3pwmgVXMPU+
	 QmjAJQ+g9/9tu7fYAMKdjV1ErXQTqFzuz0GhzBWIemlohF6ieX+rderO7ZbAxW+QjWWvJ
	 sz3J5KmSx3C3HJgeGQHj21mVidCA/eDWx8I0yX/bbpfEG0opEKI/VHOeQnYWoibqvqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blbIsknY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNqj5ou9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73859606A333
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 13:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73859606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blbIsknY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FNqj5ou9
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcjC241233
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 13:18:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=; b=blbIsknY0rPTCJzI
	jwhS7HH9JFp0bJ2Oa0kvsaG4alUFvtJRXr0NicHsj9MUtoTwZgoRSPO7hASEw/pZ
	YMxlXBW6HTE29+kOIabTOZ7wB2XspNUr8z2u/IJjAShLqGc6F8YACh3LqP+YLZTT
	RW9NUOXt7le46tBfJVqoJU1LRo5Uth/aPwcOxNkfAz4LhB+c9KebpxRClDHbL3iZ
	X9J261HZBzr1sN8xOAX4p/nQqAv+KquUzz20PLtGSSqNylSiBMf7vG/35rb/yzMt
	AvXo9wNeTBp2zOcosZYa0NlV8DF6yNOUMGh+gn1a1unIDNXzkOb9BKKuyngOjOGJ
	lV/q6g==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w9eye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 13:18:52 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2c7a903a1so594886137.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 05:18:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796390331; x=1796995131; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=;
        b=FNqj5ou9aNkgneGk3ESZUii0Mm/CTXe/vYQ5LnwYjncGW46ipdRZXYDUC+v2AU6i9R
         8azMTSrjfNBFIo2sE4gvWBl0AJuBQ+2LKS2McUIaTGZKwzeDhzNUwcNe+Kztye7VW6Tp
         ccNak2+c4JlKlSXg5UeKis72o8Envu3pgIPTsmIlvVQvNPvcmZf3LEwwCmVe0Oe5GQqG
         nNMSxmxlMXaKqjrzF4ZBMFSxhC8/eIohRFkLEDRJeEIs/OHgGUdCPSCJvzAJ2yM0gnhe
         p831C1xNienA7LQa/qCawGTxcZQalhE23DG7RVvfLH3D5M3za2yf2oFJYEPsL/GSEJp1
         vd6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796390331; x=1796995131;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=19J66HgTXe9SsVz4pCSj14wOwC/x24ZEhXU/okRuhOc=;
        b=M+tSfa7j0I1zc0A/No1yxhizmzWZMBX4eIw33lAoc6QsD3ZCCIv21WSGFOUsj1stOi
         73slbT6Xi3pxB8456UujRm8zQbsez+vQ30FgBwZ1FN6HDlkIqlhlY2Xl3XO+2qDrcf8r
         u34kMIiwhlgTcfztNPEtH636MKTSFlbeCeEpUQwKkZMrbAj9j+T3PNzoNMC5bRbYwM/h
         kGb3vuNsuicjQKm5Zbx26SVtiBGdGcHP5+IzwFlyDt6C7fBHJl0mbgiuD/gyRyFYy2Oo
         SasuhzhXbtHonCsOVlLnQzjwC4N5JjdzNbgL40bkub3CgT9vRIUFBGuXxJz6EKTNjFlb
         qJHw==
X-Gm-Message-State: APuU4Z+IzHkQ1kvK/DvbrEdQZlRCi5ejL/4c6Moch+/vTgcL8OZbloF8
	mTSlb4sRXemtlraWxBwD+AhdslIdyM55q1IG3uw6sIGr16BCQNxcremn/ZEvO7v11yaefnptZRj
	za6WwE4i7QUUC8R5T+S9X/CQt+5OS9and0cUcoz0K1VkJjau0tnmJjdA9uXD8fRxQHTzREOr79Q
	==
X-Gm-Gg: AZFdTZd0dORMcudiW7nE3NrV4S2z9eGwIhOT389x+3iFGnG0cFHq6104KKQSbqiekC/
	k1AqetaMDPP/s/UxKi0DAGy/3jF5kYCFsixAEDxoFjcDKQFdufKpe5cXo5GnMRjY0BzLjJAcC3n
	uuVSS+5tWuce0zBZSSDjWEr5HCAibRTKBgK012e0hQGIYU4C8RLAW7Pz2nPOBw4K/xeI+5FVekN
	gZ8wR+vk9GMWaBhlSxOFTNA+Zda1a/nlOiDvFH6h81hYxh18xcQFWfT1FEQKsuR3YIz8a0tu5E7
	AhgxZXaw9SQsozctfsCvljxQvWgQAG8peEX7K/dyM3Hz0fjymFmLubRghQCH4PKcgtfQN/IT7W7
	X3ArtXLD9Ur21utvFckvqMrYZTwvlxcH0Zatk8YLW3ozcrxrXqBEu920ZZP7wkD2EK1HpHgyx/R
	tohEneEPE00Xo=
X-Received: by 2002:a05:6102:8092:b0:7da:c57c:d4f2 with SMTP id ada2fe7eead31-7daec8085e6mr1626942137.25.1796390331420;
        Fri, 04 Dec 2026 05:18:51 -0800 (PST)
X-Received: by 2002:a05:6102:8092:b0:7da:c57c:d4f2 with SMTP id ada2fe7eead31-7daec8085e6mr1626909137.25.1796390330861;
        Fri, 04 Dec 2026 05:18:50 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e0b0c9bsm5468905f8f.3.2026.12.04.05.18.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 05:18:50 -0800 (PST)
Message-ID: <cdc3058e-4caf-4874-95de-d5873669212b@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 15:18:48 +0200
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
Subject: Re: [PATCH v4 10/14] media: qcom: camss: csid: Let a consumer hook
 into the frame start
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-10-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX4vgp28t/XLrg
 cMjrcqgopbadckt1qqMjC7ev+OlL1bILICFghOtLpRYxIFtNFXHWFgZrweMyA6Di9UonbRvBpEV
 E/ZsOWgJs0sxKNRSR1/zMSIZ1a7D8FErA2dH5n0xGHOXaR/DtbvYip647FAyKxUD1KzpNbf0CZH
 VykgU5Ia5F74ZidxCrhKNHxyAq5lamvZddd/4zfCF7jF9Y6KnyOYF0+uvHvXa5+xMlliYgVOy2F
 MnvV0IFLaK+lJy0IFH1kN4NFt5oMgl0ObOFhm6pXIZlwXmX9M4fzQW5NvNyQZ0dNAbpyLC9/CZg
 7wOH1FOIvMXaYejX3aSQQBW1YIzYeoN0fuj1k4PhyY8+P/HJ8ZE++Wsk/mFT9gPuWMxodkQJiiR
 Qytu52xc/mcJNWdMRjnyedooe6qoWDJIbJ2N3SUmqd/+waiI1MzEkdrYje2gfucWhIdhtSllYeP
 KwDCcjnwPfbXG2Mg4dA==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12bdbc cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=roehnrkoG0YElRrradsA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1MiBTYWx0ZWRfX9SJc+S+fQ5Hw
 9oqHUGv0Zx0K7Eb2/H8EtCtQ3kXoSm8/sGTpUvXzPrLXe74epqpVAG+EFAownpMUeYEwldTZ6p0
 ldxdfkf/BXKrmYfcqArT02ioEhfvbk8=
X-Proofpoint-GUID: xT5KCnRkZCUyERye-FnZEBgntgiGxnH7
X-Proofpoint-ORIG-GUID: xT5KCnRkZCUyERye-FnZEBgntgiGxnH7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040052

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> The CSID publishes what it knows about a frame start and leaves a
> consumer to read it whenever it next needs it. That is too late. By the
> time the VFE handles a buffer done, the published state may already
> describe a later frame, so neither the timestamp nor the sequence number
> can be attributed to the buffer the VFE is completing. With two frames
> in flight,
> 
>   SOF_0 BUF_DONE_0 SOF_1 SOF_2 BUF_DONE_1 BUF_DONE_2
> 
> BUF_DONE_1 reads back what SOF_2 published, and the two buffers end up
> carrying the same timestamp and the same sequence number.
> 
> Add an optional callback, invoked from the CSID interrupt handler once
> the SOF state describes the frame that just started, so a consumer can
> act while that frame is still the one being captured. Nobody registers
> one yet.

Just to add i am not in favor to this kind of notifications. Apart from
that it is called from IRQ. So i think is better to have a flag and call
directly the function you need.

> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid.c | 15 +++++++++++++++
>  drivers/media/platform/qcom/camss/camss-csid.h | 17 +++++++++++++++++
>  2 files changed, 32 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index fd53e854454a6fc9d7cbe0c946a852a6f009cab3..b237eb6a47c59626f33ed8342104b333dff98e44 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -1400,6 +1400,14 @@ struct csid_sof *csid_get_sof(struct media_pad *pad)
>  	return &csid->sof[csid_pad_to_port(pad->index)];
>  }
>  
> +void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv), void *priv)
> +{
> +	if (notify)
> +		sof->priv = priv;
> +
> +	WRITE_ONCE(sof->notify, notify);
> +}
> +
>  static u64 csid_timestamp_to_ns(u64 ticks)
>  {
>  	return mul_u64_u32_div(ticks, CSID_TIMESTAMP_NS_MUL, CSID_TIMESTAMP_NS_DIV);
> @@ -1488,6 +1496,7 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
>  {
>  	/* Read before the sequence number below, which arms the first SOF */
>  	u64 ts = csid_hw_sof_ts(csid, id);
> +	void (*notify)(void *priv);
>  	struct v4l2_event event = {
>  		.type = V4L2_EVENT_FRAME_SYNC,
>  		.u.frame_sync.frame_sequence =
> @@ -1496,6 +1505,12 @@ void csid_sof_event(struct csid_device *csid, unsigned int id)
>  
>  	atomic64_set(&csid->sof[id].ts, ts);
>  
> +	/* Internal notification */
> +	notify = READ_ONCE(csid->sof[id].notify);
> +	if (notify)
> +		notify(csid->sof[id].priv);
> +
> +	/* User notification */
>  	if (atomic_read(&csid->frame_sync_users))
>  		v4l2_event_queue(csid->subdev.devnode, &event);
>  }
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.h b/drivers/media/platform/qcom/camss/camss-csid.h
> index 4925ea714aa74081a2b602f08696734b1087babb..53c82b0546cde02b07ffc6f841ff02b8088e3d9a 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.h
> +++ b/drivers/media/platform/qcom/camss/camss-csid.h
> @@ -168,10 +168,14 @@ struct csid_subdev_resources {
>   * struct csid_sof - What the CSID tracks at start of frame, per src stream
>   * @seq: Frame sequence number, -1 until the first SOF of the stream
>   * @ts: CLOCK_MONOTONIC time of the frame start, 0 until the first SOF
> + * @notify: Consumer to tell about a frame start, NULL if nobody asked
> + * @priv: Handed to @notify
>   */
>  struct csid_sof {
>  	atomic_t seq;
>  	atomic64_t ts;
> +	void (*notify)(void *priv);
> +	void *priv;
>  };

Just to add i am not in favor to this kind of notifications. Apart from
that it is called from IRQ. So i think is better to have a flag and call
directly the function you need.

~Gjorgji

>  
>  struct csid_device {
> @@ -298,4 +302,17 @@ void csid_sof_event(struct csid_device *csid, unsigned int id);
>   */
>  struct csid_sof *csid_get_sof(struct media_pad *pad);
>  
> +/*
> + * csid_set_sof_notify - Ask to be told about every start of frame
> + * @sof: SOF state of a CSID source stream, as returned by csid_get_sof()
> + * @notify: Called from the CSID interrupt handler with @sof already describing
> + *	    the frame that started, or NULL to stop being called
> + * @priv: Handed to @notify
> + *
> + * Unregistering does not wait for a call already in progress, so @notify has to
> + * cope with running once the consumer has started tearing its stream down.
> + */
> +void csid_set_sof_notify(struct csid_sof *sof, void (*notify)(void *priv),
> +			 void *priv);
> +
>  #endif /* QC_MSM_CAMSS_CSID_H */
> 

