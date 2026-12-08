Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700803;
	b=Dcmxdtfj5k4//AAgst7ZYBvP7Fw8quyFB3aSXg3JQDpvWfjjhvUwFq5MXcAlXAJfKtBj
	 jbYDVyxz1gTG02R6EXhXxUfhJMgcNlAMrhYNrgeLFkw28t5+p6J9HX+bdi4iCRVi7YS97
	 hXfFHxYf/HsCCa4xfYMzUtm7XYqwu3VkWyPBvoJqF2AshCjcbHL2CV+lvKNftV1oQS8h7
	 55+tHpiSYwvVPn0Rle8jo2jROrNEUdA2bTef6nIUVpM3g7B24i+s44vC9HfjmKqn1dObw
	 EOcpJ96CUXJD66E+lcCdJfRRoSrOQgUuHAkmS8mgemZeoq58N2yrwyi4kXSRV0+YyZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kkbHhW3RGt9wnQUQ0baC6UpZbhQtrdHxpUebHPERxM4=;
	b=MR0JmIvsSEyyD7K89AV/TnnTVygQcPyPvo5S+OO9Rec8ATRMxTWkbsH+DnLoZRW9GvQA
	 Ar+YLSUhunbGK0wiKW+GXu+PwWm8Q9TnG1s8mqMsRSCYkJJaQAWMCplGPgOVBT8ZHUJS+
	 tyaGcKDBu1Zd2peRf79/50t5YcVFr4rSnH+pz6NevLcBpx6EsSgoIBHtemhjqNwUQ4qN0
	 dXKrqAOX72sTq/uMQOgHL4Zvs/pwXcuA3l14cMsRWL6Ps7fptqlL86v/hfUcdxJ5I7Pck
	 mhwaFURY5FYt6bExG23RdsjpU5bouEeozGAolPlR4Nq9BVCZlOrBTOlaKJ1K3SauVxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxRmmqgL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8sgTqOu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39058606A333
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 03:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39058606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PxRmmqgL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E8sgTqOu
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWE82547746
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 03:33:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kkbHhW3RGt9wnQUQ0baC6UpZbhQtrdHxpUebHPERxM4=; b=PxRmmqgLBr10sboy
	wWGsHNv8TmIWDK+onO1/KUSDb1mXdCwB29VTpS9jJINsW5Xajb1dU6VBZNCdIJMK
	0s0btUOr5XuWgD7ntxcjlINiqHWjsOTWVLgMXpjYJeqKyKcSUNKHJ6rkdOQuZC/V
	f6SVbtNXnCco29CbNurib6vWCuA5EGNzxuI8vQFuOSBuR48egQmkGCYsBH6qpbIt
	AhQMPp84wgUtXz/zvgh73xid7hs/Q4NzDhdTUNDdT9yB44C4nzizq2oDA9fap9mX
	RRPwXudXqYUVoKsqdoebZk8ef+kCOfrGG9WKUasKvlWvEQe02UPMm392K0WeVjZ7
	lHsF8Q==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j39nmg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 03:33:21 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so3364605c88.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 19:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796700801; x=1797305601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkbHhW3RGt9wnQUQ0baC6UpZbhQtrdHxpUebHPERxM4=;
        b=E8sgTqOuyEu6B2Jo+jSUFdAP5r1MzMJ8/NsKyDjUQt18EGRYPV2ik9557lm/xMnILA
         lti2iL6oO/InLbUqDKYY/weQFelDF+Mrec5a34xuDseZ2lZB/EiRUomIkOTQZozHkHM4
         Cpq9T+S9bAmO2/7I9o3xYKyPd1MoDDR+L5erL7IkwHn4UudCoTbYTzNv6PPjfOqelTwh
         VWgu1dzJ4L1Gf4r0YkmhFqAGVq7Mx56PzOrm9sQxczZXyzbzilhg1Cg/CUgCgsfotxZo
         vuFN20coLTpm+Q+tltYWivrZs7xoqUG3OnZQtEhAgwCcYkl725pbJ9DSwUvD/5ixYOj/
         5J1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700801; x=1797305601;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kkbHhW3RGt9wnQUQ0baC6UpZbhQtrdHxpUebHPERxM4=;
        b=lwlwydgIABkcOpGYaZkSSpmXetClmJl0tcCwyAUYY6E1Z01o520IluTsLYtoprU54K
         VEfP8kRkPUjhdZSulgM+swqy+TZSad/ea0eO4sEu9CAWyVG6QYPyXtFpPSj2yiGj4aWa
         5TrOIlb925ZnFzt9eght/hgV0jGnGsxFrlpnq2SsVfuB3IfLV3PoG1qFijrcXwLb3OSV
         qe3Yn0X+5etxDUxzRkvpg+xqQiwfiQZulPFlgMtzCg53arXnw+BuhpneO7TlhFFJ6J8O
         R4YUWTuebrM1hPWIYnKpWPvupYaTGVmtgbW5wiXkP3tWhE5JMaE4ycYdRbwto80UIsVF
         g0xw==
X-Gm-Message-State: APuU4Z/vwtnMb/45igX7loZx4WmpNXl0qZd218DcnuRcT65RJ+5G4PPL
	ZNuaWa4SaXbNXTO8VbtSShhz6Zv40BTDpabNmQdLJcJQypCvufFo3dV9pSwVotrxPOsyAr8YQ2n
	GEPtmvW5cNZY6rD6oCtxloB0Ub5KQHylWQkXK401MRGTukYksm4q7MGwgOHh2KaObHw==
X-Gm-Gg: AZFdTZf9IZC8rlUhCO9eWw0j7gMyadxXHc1Y6sUj1fOxODcVyfw3TsKKyAVVafvBh3c
	0qG8J4M8J912TQJ5V0hfE4xnZPDy1qK1/MGwQVapkU74F/gASvvb5wdzCrWIMLXDg/JHJ18M9Qq
	gDbxOXn42z1U7Oc+j0dfMeZalsSfjFgNXFqsarOv8ovG+IsLXBGt7ACI+XiRmmsRFYoye3j7mFv
	McCeuHUcTN3xQMkC8qOPgoFmlFPQOtPVclhUM+8QXakm7LjVw0zVCKropDbkr1Ohh+zMaMePlx7
	af4theYZS1m5J+080X10REahFj7rI5AnoZ6dXAlGRZdQ0LQPZMqx4/A77vtjOt6n9PclQx+S1o8
	UdeJXQFochqOdecUcd2K1O0TL3m4NP2mPNdE1Y72/Fi/XXGk/cfQ6mLZK9S2/8yFn2AqcZ3m31x
	mjp1NXjvx4UEB8NV9jA5R3SRV7pks=
X-Received: by 2002:a05:701b:220b:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b5d711415amr11451074c88.34.1796700800447;
        Mon, 07 Dec 2026 19:33:20 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:1b5:3490:d715 with SMTP id a92af1059eb24-1b5d711415amr11451046c88.34.1796700799713;
        Mon, 07 Dec 2026 19:33:19 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm44313012c88.8.2026.12.07.19.33.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 19:33:19 -0800 (PST)
Message-ID: <234eba73-cfa2-43b6-8003-126794170f2d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:33:18 -0800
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
Subject: Re: [PATCH v4 00/14] media: qcom: camss: Report the hardware SOF
 timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxMyBTYWx0ZWRfX5UqIvW+MEFyI
 py3gKSoTGFHjTSKrBc3uC68x64Xy/cQjErPD5V84v9+VWwile9OKqaf4ksgxigoELaha3c6YSRd
 VBFAAVhI5D7hqmxD4eYKFntbdx1YJD6Nj6mz+dVCjdAuze/WNyi/PvJRFdTaSjl7blg6tuyDZ88
 VfFpFK9zh6zP+cVBe4LoYD7pNMST4TZ9RbaJ4nNAyTps2EZdQn1NcreCxfM3aJHIk30w5dNLxcd
 +DmDNFFXv6vo5RDwWq3UFRueM6DAleDUfoLStjadpHyctdnc9+XmMT+mZ7BulBZutfc0a7p/A29
 fyhMXLv2SUWMbB13iQoB6THX4ly+0s1DdYvttiPyI5ErJpQgsAyk8/d+0MvquPm0q1bwmQAitTn
 qqnHwSpObUywiTz82Rf7H+mHDOfyVdYtXsSFljo0isar+ePmZXjnikC31lJvhiDZlMEV0Cn0kpz
 IMJ980tSMol6ov5YxzQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b177a81 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YeIf8Zlg1ALQn1HJLJgA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-ORIG-GUID: _EfxgKl4wkMWIIXFbNCpNmlIx_jRpZob
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxMyBTYWx0ZWRfX4BPxxEUXPm4X
 hZbd33qumIdOEJN+vemPwX261mbnLLNhGykWkE3mIohthmVI8i+WC1Ah5umm6XIPyERzRj2Ev1F
 oDpdLgbg1jlPrTo7oJY8DNu7okYjW/M=
X-Proofpoint-GUID: _EfxgKl4wkMWIIXFbNCpNmlIx_jRpZob
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1011
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080013



On 12/3/2026 8:53 AM, Loic Poulain wrote:
> The CAMSS CSID latches the ARM architected counter on every start of
> frame. This series uses that time to stamp the captured buffers.
> 
> V4L2 defines vb2_buf.timestamp as the time the first data byte was
> captured, but CAMSS stamps buffers from the write master done interrupt,
> once the frame has finished being written out to memory, which is about
> a frame period late. The hardware value is free of interrupt latency and
> is directly comparable with CLOCK_MONOTONIC, so it can be correlated
> with other timestamped data such as IMU samples.
> 
> Patch 1 adds a helper to convert a CSID source pad to its port index.
> Patch 2 adds a CSID operation for reading the counter latched at SOF,
> converts it to CLOCK_MONOTONIC once in the CSID core and keeps it for
> the frame being captured. Patches 3 to 7 implement that operation on
> csid-340, csid-gen2 and csid-gen3. Patch 8 uses it to stamp the buffers
> and patch 9 reports the new source to userspace.
Is it required to handle CSID gen4 that has been recently added in 
camss, in this patch series?
> 
> Patches 10 to 14 then stamp the buffer the write master is filling
> rather than the one that completes. Reading the latched time at buffer
> done is late enough to be wrong, with two frames in flight the done
> interrupt can land after the next start of frame.
> 
> Patches 4 and 5 are picked from the timestamp support Bryan shared
> earlier, with patch 5 adapted to the operation added in patch 2 rather
> than doing its own conversion.
> 
> Tested on QCM2290 (Arduino UNO Q) with an IMX219 sensor. Over ~1030
> consecutive frames at 60 fps, the jitter of the timestamp the CSID
> computes, measured as the residual against a least-squares fit of the
> frame cadence, against the interrupt time it replaces:
> 
>                          hardware SOF    interrupt time
>        median                   43 ns            356 ns
>        p95                     113 ns           1135 ns
>        p99                     139 ns           4901 ns
>        max                     181 ns          10680 ns
>        rms                      60 ns           1123 ns
>        cycle-to-cycle           72 ns           2658 ns
> 
> That is 19x tighter in rms and 59x in the worst case, and what is left
> is essentially the 52 ns period of the 19.2 MHz counter the value comes
> from.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
> Changes in v4:
> - New patch 1: add a helper converting a CSID source pad to its port
>    index and use it instead of the open coded subtraction (Gjorgji)
> - Patch 2: group the SOF sequence number and the SOF timestamp into a
>    struct csid_sof and hand a consumer both at once through a single
>    csid_get_sof(), replacing csid_get_sof_seq() (Gjorgji)
> - Patch 2: document what csid_timestamp_to_monotonic() returns when the
>    architected counter isn't driving timekeeping, and note that the
>    counter width and rate are kept in the CSID core because every
>    revision implementing the latch shares them (Gjorgji)
> - New patches 10 to 14: describe the buffer the write master is filling
>    at SOF time instead of the one that completes. The write master done
>    interrupt can land after the next SOF, in which case the buffer gets
>    that later timestamp, and with two frames in flight two buffers can
>    end up carrying the same timestamp and sequence number. The CSID now
>    hands the frame start to a consumer as it happens, and the VFE reads
>    the address the write master is writing to tell which buffer that
>    frame belongs to.
> - Collected Reviewed-by tags on patches 3 to 5
> - Link to v3: https://lore.kernel.org/r/20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com
> 
> Changes in v3:
> - Dropped the v4l2-event patch and with it the event timestamp. The
>    series now only changes the buffer timestamp, and the SOF time is kept
>    for the frame being captured rather than put in the frame sync event.
>    Reporting it through V4L2_EVENT_FRAME_SYNC needs the core change and a
>    decision on the raw-value field asked for in v2, so it comes
>    separately.
> - New patches 5 and 6: implement the SOF timestamp on csid-gen3. Titan
>    690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, so patch 5
>    picks the register per SoC before patch 6 reports the value.
> - Patch 1: fall back to the interrupt time when the CSID has no usable
>    clock snapshot, and keep the first SOF of a stream on that fallback -
>    the register update arming the latch is only committed at the frame
>    boundary that same SOF signals, so no counter value is captured there.
>    As a result the stored timestamp is never 0 and needs no fallback of
>    its own.
> - Add measured jitter numbers to this cover letter.
> - Link to v2: https://lore.kernel.org/r/20261125-camss-hw-ts-v2-0-24c955e43d75@oss.qualcomm.com
> 
> Changes in v2:
> - Patch 2: read the latched counter through a new csid_hw_ops operation
>    and do the conversion once in the CSID core, instead of passing the
>    time into csid_sof_event() and open coding the register read in every
>    CSI decoder (Bryan).
> - New patch 7: report the timestamp source as V4L2_BUF_FLAG_TSTAMP_SRC_SOE
>    on the SoCs that can track SOF, rather than leaving the queue
>    advertising V4L2_BUF_FLAG_TSTAMP_SRC_EOF.
> - Link to v1: https://lore.kernel.org/r/20261123-camss-hw-ts-v1-0-7b62dda6d7a9@oss.qualcomm.com
> 
> ---
> Bryan O'Donoghue (2):
>        media: camss: Define timestamp registers for csid-gen2
>        media: camss: csid-gen2: Report the hardware SOF timestamp
> 
> Gjorgji Rosikopulos (1):
>        media: qcom: camss: Add csid pad to port helper
> 
> Loic Poulain (11):
>        media: qcom: camss: csid: Add an operation to read the SOF timestamp
>        media: qcom: camss: csid-340: Report the hardware SOF timestamp
>        media: qcom: camss: csid-gen3: Fix the RDI timestamp controls on Titan 690
>        media: qcom: camss: csid-gen3: Report the hardware SOF timestamp
>        media: qcom: camss: Timestamp buffers at start of frame
>        media: qcom: camss: Tell userspace we're using start-of-frame timestamps
>        media: qcom: camss: csid: Let a consumer hook into the frame start
>        media: qcom: camss: Stamp the buffer the write master is filling
>        media: qcom: camss: vfe-gen3: Report the address of the current frame
>        media: qcom: camss: vfe-680: Report the address of the current frame
>        media: qcom: camss: vfe-340: Report the address of the current frame
> 
>   drivers/media/platform/qcom/camss/camss-csid-340.c |  37 +++++-
>   .../media/platform/qcom/camss/camss-csid-gen2.c    |  31 +++++
>   .../media/platform/qcom/camss/camss-csid-gen3.c    |  44 ++++++-
>   drivers/media/platform/qcom/camss/camss-csid.c     | 145 ++++++++++++++++++++-
>   drivers/media/platform/qcom/camss/camss-csid.h     |  44 ++++++-
>   drivers/media/platform/qcom/camss/camss-vfe-17x.c  |  11 +-
>   drivers/media/platform/qcom/camss/camss-vfe-340.c  |  12 ++
>   drivers/media/platform/qcom/camss/camss-vfe-680.c  |  15 ++-
>   drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  36 ++++-
>   drivers/media/platform/qcom/camss/camss-vfe.c      |  73 ++++++++++-
>   drivers/media/platform/qcom/camss/camss-vfe.h      |   4 +-
>   drivers/media/platform/qcom/camss/camss-video.c    |   2 +
>   drivers/media/platform/qcom/camss/camss.c          |   6 +
>   drivers/media/platform/qcom/camss/camss.h          |   1 +
>   14 files changed, 424 insertions(+), 37 deletions(-)
> ---
> base-commit: 9bac1a31a7d2c1b9022913e52adffaff63c0784e
> change-id: 20261123-camss-hw-ts-e0297adb69d9
> 
> Best regards,
Thanks,
Vijay.
