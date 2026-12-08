Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728342;
	b=Yo0Y6rBp/fwsOMb2LBQKr4gbZi/8c1ktPAnCVSZxxeIq+ZuBuvy/CRjTyLDeLrfYj4yx
	 RvdpQpOwYNrngjS8bo/nnGkUO+HyUaNXhaiIE2YpJq+gjsmg+ZdrEWpbJFnGYqvCciZFX
	 R9lMgvEe/+NaNwQ6zj83Fsm5wFZGPdF9dr4itW9O91csYjB6GpwElnZEqYEbsKON9Km1H
	 rgzmfKAtG7IoAemY4gfKU+29AgZl0hbfyUjEOCrK4e3eGl79M1cEedLFGB5Tx040UUrE5
	 zPGY4CXiHtcDsoEFXPMUOHIknDubxddAeE/XTH0rk8ZEnKMhqDl07R1Hr1w0byFXz9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728342;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
	b=CmQmLdxN2hNnVjd6OKHaBFQVfBV3cgaQrOoUcx09fXsSscSyJpqDMTm/dqaufkKjqSbB
	 u8iJqM00Jk4bBOyQnKVlJTkSic1n8JMRQ7BTepvfxOTXxMbLBbNtARdodYR/aTOnI5HKB
	 yDI/e9X0VO9pTV9lNTTUqI3zu97cOSd3kEXDTBAANe2H5bHkMra9ZFIAXhDxe0QYk7kOg
	 iDXwoWqtRqRF96RA6MygEPRNw+RGuoLAP4pExcZUAr9NXVbUr6DXvLMLR/hSgtEYBivDk
	 LSoFVp8FCDpuQ6IYVJBQNMvMrb6cD7d8x7ubiI49Ai3qRjxI/bbXGFwIt/cmlCb4eVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFiWeYMd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAu+7wWa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76612606A338
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 11:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76612606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mFiWeYMd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAu+7wWa
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87osjt2448658
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 11:12:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=; b=mFiWeYMdocoykRlo
	VU3Y5jfmkE7IQLOBf7T2QBtvV7hDjtNiCntX2KRzAkmMJ5Z5UX5Xg5bSNXjnak44
	NnhG5tau9l6h3t91Y9XzevM4JatXzmqxodjKHD233/TH3YZOgWkUdi47aavo0suf
	Jz+jx+eHJ22yWuqpXYQcQG4a4E7WsdqB1Vrc02degtpPqgcOGOLBLHzATg0veDFu
	2QInI96QeqyDnFNkxAKvc/d2+FEku4gMqvBs8a4IIA0clU1E5YLQmOAPZmAyKG/1
	DUWD7s3TGTFTUadEWfAQN8/rTpKjqG/8Me0Fq5L3ca8UqEdW+maBEYldk9qWJKPT
	hho7Qg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv68qjn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:12:20 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so736600485a.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 03:12:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796728340; cv=none;
        d=google.com; s=arc-20260327;
        b=Dm+jioboaMSVUVIogZnKBEB7vStxVlXY3XJPp3I3i5DILesFjquVq4ovzR8e9zH2pa
         hPhzqw2EbibU6P33IupGtdlBulXSCl99dBEGRO3GwLngLrv+ZgbP7y+v1BcuDxB7UtgA
         bEevUdotErXNwdHMfO9bpgwVudyFEbhQ8EUTxyRKilo0kSf0miDbu1RbOxVS8WwjwD+W
         J8cMBiTdiF3SXRPu1C5ooCwT915yunPjunl1qcrZyRJv0XYmR+hb8Icrg7HA8lkN/kG/
         3M3p+dDwsavEYPUJiI6lL99e+q/0bs3FPDlza7RPFQLGRqcLHX3ZUEOVWYiliU3EZ9Oa
         8pfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
        fh=nIvIVumwTSflr/XbDgqEqlCFc4upRcQEMZLI+K9ySIs=;
        b=pwKpgeU6nHOWJoKpsHRZdw5NdOtcRMrj+LvfKAbzi4ax0lCA/6LPKTIFgLXZXKdUyA
         It1Bg1G59xim5q4bT6l8YPzgd2IcyNMTlWxF+RTqEQl8FSgJFXLEbUwsg4UhbKFuiTBs
         CdrT3S3P28qrG74YvDmmy2rEPSuMssw19ZfP/BQbbl/5AK30njzQis3fMtpyTjIbzhFh
         fRjYm8B6yxFF08XP27y4+RK3F6Lz3iGNNsVQbyWXj6WzoT8NRSV/YiKbYMZ3tlaqFeoj
         DnSuDuOkxxKVaV7cfmyyqvPujQO45qIMy/EXR3HIZ5c9d3skPc+9MT5QtIu2aUbf7Qgp
         MfSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728340; x=1797333140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
        b=KAu+7wWa2gtSDFvRFWeh26ylGVj40/h79PTH9r4waNg/WimGgTtrkSjAmMHOqLlEQH
         M3i9XO6DbAL0k7d/4Ojt7346XSVXXFJD77WcMN3gyIM0aeEY67xJMj/EWW4hcy0mW2ID
         ochwEOh5kzXXIny5TxUtWmzzSNyYlXsBzhEDmNqlRBwjj5mYECU2m096/2QWpapKKLrm
         cpxjQ9BkHalm/eCOs7qWpObkp517elGG5eefqFmo5LBZl6eGssyKNjCwlLfty4evn82a
         +hlffHzH1M4+TYGfK0DdjoKH/QPsEH/Nly/VW0VJd/DzmE4/4GHVaQ40gUutGN9USXbF
         yO/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728340; x=1797333140;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95bLc/o5V1UUEtcW05EUGiLhizaRz9eFWMRUcuG8DGs=;
        b=jleecjqkvVA5j+3A8KvGfg0Mj+RzogUNk1UHNrvWANlx4UBUcphbjzXmLZ6JoMyouy
         qKtEIAFsShQF0zU7SwGBx4D3sL4sE086FZPuoLzVQnrBIf5re3DHfChe4toGOi6b8XOB
         dkdvKK3M59RR10Qf3OYrU9UHXydDqpWW1YIYZIsFyeUAJqm7KPW/Tz0vKq54pwMJKvb7
         v9se+qMbVBxMB92WCaMOoz3UHin9EzeeK476npmgStXkRIrC/I4KzQWBHmPByn+O+4r3
         Bvel3MiN1JM6WDYILarYXT0hNN+cGT/Ky7Yv5K40qfcDyU+j1YxmO9k+Y69bNbajl4S+
         f0uw==
X-Forwarded-Encrypted: i=1; AL+hErHBuoB6l8YryvpTfGmO4KqwUv4VZzPz4bB6OO7HYSSTa4RSiw1MV2fNl1/wMwNmC+YMfJZmAfy36D9qIA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+sh0zShPH5BYlLYLklS5U52wlOoZiUoqn3s5ioWXcOm+qsdCdA
	wKHIUuU9HtMcXtbp6dzLYLthhmxZItkRaYfpbSQq3P/Xlg83R20sAbLlfxyCCg4wk2qOnlfBgXZ
	DLom0cvjC59rHbEzhLbG1bLgsixtmB9QluGejCmNkb8S3kocO+h6cpcVGbYbY/2khWoNiNLvUcD
	DB12XrSkqkJUqnQd84pxhbSesY/r9F5SGrwNsBf7UK
X-Gm-Gg: AZFdTZepV85anJatLVvuLu9YfoodHEN0v4I0hiIzrTS0PwG7lplspkoZEeKYhGSStiS
	8OW4mJBLEiskiyqbfVQGds/8/Jw7trDhNiKZwwgyCF6TcsfBHbPnmsP7imSjeGjvhkd4PyPVGql
	7L+voV0t0FbTOQFQZzrdecvI76N1NTmtOJH0sd2H/1YbdvIJJW+/ihYfIgd/Z7Vmu37xir6YcRw
	RLnc4AWEvnnHMS+cQa2jC/C2N72m354SFnnS8YfIxStIVszKDjVk21+GUZuOOqkefH+JUeT5zs=
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94a82693d71mr1842563085a.12.1796728339385;
        Tue, 08 Dec 2026 03:12:19 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id
 af79cd13be357-94a82693d71mr1842559185a.12.1796728338825; Tue, 08 Dec 2026
 03:12:18 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com> <234eba73-cfa2-43b6-8003-126794170f2d@oss.qualcomm.com>
In-Reply-To: <234eba73-cfa2-43b6-8003-126794170f2d@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 12:12:06 +0100
X-Gm-Features: Aa3M54ocLlmpTOB-4J6m0M5NAlGUUewknNJtkQOwHrqxaTch1viySo2J4emDmrw
Message-ID: <CAFEp6-3HWBh4o4Pcn8EHXdS88kNCiRLOC5SZAwPX5Rgk2AWv=A@mail.gmail.com>
Subject: Re: [PATCH v4 00/14] media: qcom: camss: Report the hardware SOF timestamp
To: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
        "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 9z6eOIoBrTnigqvDK996nWy-PgNoIFXi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX+3O3zsujlIuX
 NC0Kh7NYq1JlsN3jgpDTD3z6c4GU6Xv130LRpWs0O86PHdJWakCOwIGzyTEzVsN8lr4fC1zses6
 GiGBlRAV1HZ0HXLhQOea4bntZCKzH3s=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17e614 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=C2uIrh0krT2CDQK86dkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXyY+3cOxvbXLI
 Bu7gDWFE33/ewtZu1yiLHIWALHkDHLSqCzv2kO9Hzs0Hf3EWXEy86GSX6WPr4HuH3y651RR0f/J
 +Yw6e9Sau3kcDpSDksCgXVWZh5vnZaqxB6r80FTAWDsfPBoN43SgoMloQTnINgwjQgCKY4HpOHT
 6gvzJPj88rUKVh/VUAWTymcGde7/wLnB+Z5zSUk/akb1WBV/jzxv0z6t/967IomTCUhjv9UhObm
 FCA2FkSjfBZvL0BOuYbmJ3bvMEhve/kC/aSotLQvlOJUy9apfQLSkfc7MyiJ1A+3xc9RRkeWKpF
 rdjCh6b4u1Xoq94eeuPiz5bfvgGl3/J1nYOBe02qnbODkPLfErHKup2106t73ao1Ib4fF8Z+/KK
 pclDP9XagnXtiMG4f8rMpzUcEr7v0wohdF72C4HxFoCm1TZ0k86AG6/zR5JZbo62KCKMOALdDoW
 fARCM5C0+NQx0DzPGlQ==
X-Proofpoint-GUID: 9z6eOIoBrTnigqvDK996nWy-PgNoIFXi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080037

Hi Vijay,

On Tue, Dec 8, 2026 at 4:33=E2=80=AFAM Vijay Kumar Tumati
<vijay.tumati@oss.qualcomm.com> wrote:
>
>
>
> On 12/3/2026 8:53 AM, Loic Poulain wrote:
> > The CAMSS CSID latches the ARM architected counter on every start of
> > frame. This series uses that time to stamp the captured buffers.
> >
> > V4L2 defines vb2_buf.timestamp as the time the first data byte was
> > captured, but CAMSS stamps buffers from the write master done interrupt=
,
> > once the frame has finished being written out to memory, which is about
> > a frame period late. The hardware value is free of interrupt latency an=
d
> > is directly comparable with CLOCK_MONOTONIC, so it can be correlated
> > with other timestamped data such as IMU samples.
> >
> > Patch 1 adds a helper to convert a CSID source pad to its port index.
> > Patch 2 adds a CSID operation for reading the counter latched at SOF,
> > converts it to CLOCK_MONOTONIC once in the CSID core and keeps it for
> > the frame being captured. Patches 3 to 7 implement that operation on
> > csid-340, csid-gen2 and csid-gen3. Patch 8 uses it to stamp the buffers
> > and patch 9 reports the new source to userspace.
> Is it required to handle CSID gen4 that has been recently added in
> camss, in this patch series?

You mean CSID-1080? It's not strictly required, but it would
definitely be nice. I'll include it in the next revision.
Alternatively, if you already have a tested patch, feel free to share
it and I can incorporate it into the series.

Regards,
Loic

> >
> > Patches 10 to 14 then stamp the buffer the write master is filling
> > rather than the one that completes. Reading the latched time at buffer
> > done is late enough to be wrong, with two frames in flight the done
> > interrupt can land after the next start of frame.
> >
> > Patches 4 and 5 are picked from the timestamp support Bryan shared
> > earlier, with patch 5 adapted to the operation added in patch 2 rather
> > than doing its own conversion.
> >
> > Tested on QCM2290 (Arduino UNO Q) with an IMX219 sensor. Over ~1030
> > consecutive frames at 60 fps, the jitter of the timestamp the CSID
> > computes, measured as the residual against a least-squares fit of the
> > frame cadence, against the interrupt time it replaces:
> >
> >                          hardware SOF    interrupt time
> >        median                   43 ns            356 ns
> >        p95                     113 ns           1135 ns
> >        p99                     139 ns           4901 ns
> >        max                     181 ns          10680 ns
> >        rms                      60 ns           1123 ns
> >        cycle-to-cycle           72 ns           2658 ns
> >
> > That is 19x tighter in rms and 59x in the worst case, and what is left
> > is essentially the 52 ns period of the 19.2 MHz counter the value comes
> > from.
> >
> > Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > ---
> > Changes in v4:
> > - New patch 1: add a helper converting a CSID source pad to its port
> >    index and use it instead of the open coded subtraction (Gjorgji)
> > - Patch 2: group the SOF sequence number and the SOF timestamp into a
> >    struct csid_sof and hand a consumer both at once through a single
> >    csid_get_sof(), replacing csid_get_sof_seq() (Gjorgji)
> > - Patch 2: document what csid_timestamp_to_monotonic() returns when the
> >    architected counter isn't driving timekeeping, and note that the
> >    counter width and rate are kept in the CSID core because every
> >    revision implementing the latch shares them (Gjorgji)
> > - New patches 10 to 14: describe the buffer the write master is filling
> >    at SOF time instead of the one that completes. The write master done
> >    interrupt can land after the next SOF, in which case the buffer gets
> >    that later timestamp, and with two frames in flight two buffers can
> >    end up carrying the same timestamp and sequence number. The CSID now
> >    hands the frame start to a consumer as it happens, and the VFE reads
> >    the address the write master is writing to tell which buffer that
> >    frame belongs to.
> > - Collected Reviewed-by tags on patches 3 to 5
> > - Link to v3: https://lore.kernel.org/r/20261127-camss-hw-ts-v3-0-e4b6a=
d98ce9c@oss.qualcomm.com
> >
> > Changes in v3:
> > - Dropped the v4l2-event patch and with it the event timestamp. The
> >    series now only changes the buffer timestamp, and the SOF time is ke=
pt
> >    for the frame being captured rather than put in the frame sync event=
.
> >    Reporting it through V4L2_EVENT_FRAME_SYNC needs the core change and=
 a
> >    decision on the raw-value field asked for in v2, so it comes
> >    separately.
> > - New patches 5 and 6: implement the SOF timestamp on csid-gen3. Titan
> >    690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, so patch=
 5
> >    picks the register per SoC before patch 6 reports the value.
> > - Patch 1: fall back to the interrupt time when the CSID has no usable
> >    clock snapshot, and keep the first SOF of a stream on that fallback =
-
> >    the register update arming the latch is only committed at the frame
> >    boundary that same SOF signals, so no counter value is captured ther=
e.
> >    As a result the stored timestamp is never 0 and needs no fallback of
> >    its own.
> > - Add measured jitter numbers to this cover letter.
> > - Link to v2: https://lore.kernel.org/r/20261125-camss-hw-ts-v2-0-24c95=
5e43d75@oss.qualcomm.com
> >
> > Changes in v2:
> > - Patch 2: read the latched counter through a new csid_hw_ops operation
> >    and do the conversion once in the CSID core, instead of passing the
> >    time into csid_sof_event() and open coding the register read in ever=
y
> >    CSI decoder (Bryan).
> > - New patch 7: report the timestamp source as V4L2_BUF_FLAG_TSTAMP_SRC_=
SOE
> >    on the SoCs that can track SOF, rather than leaving the queue
> >    advertising V4L2_BUF_FLAG_TSTAMP_SRC_EOF.
> > - Link to v1: https://lore.kernel.org/r/20261123-camss-hw-ts-v1-0-7b62d=
da6d7a9@oss.qualcomm.com
> >
> > ---
> > Bryan O'Donoghue (2):
> >        media: camss: Define timestamp registers for csid-gen2
> >        media: camss: csid-gen2: Report the hardware SOF timestamp
> >
> > Gjorgji Rosikopulos (1):
> >        media: qcom: camss: Add csid pad to port helper
> >
> > Loic Poulain (11):
> >        media: qcom: camss: csid: Add an operation to read the SOF times=
tamp
> >        media: qcom: camss: csid-340: Report the hardware SOF timestamp
> >        media: qcom: camss: csid-gen3: Fix the RDI timestamp controls on=
 Titan 690
> >        media: qcom: camss: csid-gen3: Report the hardware SOF timestamp
> >        media: qcom: camss: Timestamp buffers at start of frame
> >        media: qcom: camss: Tell userspace we're using start-of-frame ti=
mestamps
> >        media: qcom: camss: csid: Let a consumer hook into the frame sta=
rt
> >        media: qcom: camss: Stamp the buffer the write master is filling
> >        media: qcom: camss: vfe-gen3: Report the address of the current =
frame
> >        media: qcom: camss: vfe-680: Report the address of the current f=
rame
> >        media: qcom: camss: vfe-340: Report the address of the current f=
rame
> >
> >   drivers/media/platform/qcom/camss/camss-csid-340.c |  37 +++++-
> >   .../media/platform/qcom/camss/camss-csid-gen2.c    |  31 +++++
> >   .../media/platform/qcom/camss/camss-csid-gen3.c    |  44 ++++++-
> >   drivers/media/platform/qcom/camss/camss-csid.c     | 145 ++++++++++++=
++++++++-
> >   drivers/media/platform/qcom/camss/camss-csid.h     |  44 ++++++-
> >   drivers/media/platform/qcom/camss/camss-vfe-17x.c  |  11 +-
> >   drivers/media/platform/qcom/camss/camss-vfe-340.c  |  12 ++
> >   drivers/media/platform/qcom/camss/camss-vfe-680.c  |  15 ++-
> >   drivers/media/platform/qcom/camss/camss-vfe-gen3.c |  36 ++++-
> >   drivers/media/platform/qcom/camss/camss-vfe.c      |  73 ++++++++++-
> >   drivers/media/platform/qcom/camss/camss-vfe.h      |   4 +-
> >   drivers/media/platform/qcom/camss/camss-video.c    |   2 +
> >   drivers/media/platform/qcom/camss/camss.c          |   6 +
> >   drivers/media/platform/qcom/camss/camss.h          |   1 +
> >   14 files changed, 424 insertions(+), 37 deletions(-)
> > ---
> > base-commit: 9bac1a31a7d2c1b9022913e52adffaff63c0784e
> > change-id: 20261123-camss-hw-ts-e0297adb69d9
> >
> > Best regards,
> Thanks,
> Vijay.
