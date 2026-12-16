Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797426660;
	b=tbTCETxuENfxs/c+jfNI4UYbqmioHckA8S+GLd3x3emamuCPePXobvdy0kQDU0RHuVXs
	 /CNlgheYtEnuKwOarA2JpmS4zqsFijfRXCEVM++Esdpfwlfc1fpaoMb3iboz3PLkjcVKF
	 aK66HcNeOyeAGfrKjyg0rAt+zpc01Z0qCRW+dnOtj4tO3A6NxHt/WpsTq3uSPR9BsatqN
	 55NZHql/K6Wc0YyFB9pCVy9ZodI/suWwWGM/H4lcT0TtXaCGa0hEBy8ZIc3krwN3Ew1ZC
	 BU6irurhdUjjtMPyA9F6C2I3B+6p3QPjth4y7DtD5YHr/H9bkPx6ORzOo7ftBoIR7FQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
	b=pCVuRGTCHmjPh068lAHW9oGrrjSNoLh/bpPFB2wz5RmQm2cgBOv22ThAm8xVSWioAy+G
	 e5LaTePdLB/93I1aKonDRSkUP3RMVTe66fyJY4KLFl6novJ2KCOX8RqImU7NcuNxLyWFM
	 2QoTW+YsowOG+ZAL6b8D60KzYq/FoT2Ba7ZI/uwFlZudec8TfU3vRHO0l/ilqxLSBDYbx
	 g8M2rD4Hk7I2yYBQVG362bTsGkLYQ3hV5hchBYNNAHLi+fZeX47ed7tGEFCcGXln0Tzoh
	 ptuPIw5YCJN07q4j4V7ghutNuSpwItfX1zVkoSxXs1dXKRC+tNerGP3Bj434+CJXpNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCV1BpRL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B71606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B71606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YG499ABx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iCV1BpRL
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEWZ3506326
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:10:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:reply-to:subject:to; s=
	qcppdkim1; bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=; b=YG
	499ABxMIgaMacCrve+L2yse1shr0Oz8k8lBNSSyj+EfP0fstyZr6fCR8t6r6qe8w
	dchm+j4vvBNNXTJs9V/85kZ8HhM/jmkiXMl4TKYAUgZAE+sxbiQuJGTYvG5sy8Oi
	r8NcR8wOTb3v5FWVy7zgQeZfguoIrPoRP1NmaODFyvWnpquTBPcXyFMs5x8pq3B8
	9na1uN68WsyUNsBCDZQeG1DAzkDuX1IcPbRe3o2wf9huTPuSVaKRWSpRjDomFh6/
	lnlhLxtfPIaRBY09bzJSpp1ZsAfoMOT3uuOxSZIBFzkRdESgyGxNar19THe3b6Ls
	0DZLZxEVm6j9V5++JoyA==
Received: from mail-oa1-f71.google.com (mail-oa1-f71.google.com [209.85.160.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7u35b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:10:57 +0000 (GMT)
Received: by mail-oa1-f71.google.com with SMTP id 586e51a60fabf-45eb9967696so1991840fac.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 05:10:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797426657; cv=none;
        d=google.com; s=arc-20260327;
        b=YYtFE22Ic5uvHo+cpf+Hi5F7oAadLB7igXg2F4gVaharjAzJDPM7wtevtzPHusccSx
         OPubmoeMhHKzaJyIMz20SfKaGzvrRKE0LLLsjVPUfKMaYooLUP/5UjOf/733xHW+VJI2
         Qb+uopKeCHGOGg3thIC1S0C5EsWyBzC/xhHbY3iXeahyLUK9rTRK4RdIbAb25gWHu5LK
         SoDaJz0+2Z8i4il+/HHRogjuT725dw+odidYbeiXYso3Q82/0IEs+4V/oo6m4uUJzd6K
         dqhGrxdTSSMcYIrjy+Kt0AMd2Aftg/i0lOG8qj6GehSLYzYenDtrb7gcBIliJ5qhu6DR
         yvcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        fh=D7MDM5q7ooHNHtG5CJ5mF55CJEmgptu0xf0hzWXiiVo=;
        b=HIkGZl7HqYwOMGCRmzTo+NRlqt105twLzFoJOePYSG3GvUKr1N4QaVG5Mb3bJ6skNm
         iAvGgV/p2mclGZ9bb4XKoR2mx2yunEdLqXJ/wTJKkDOVedFL/wIM7MlopCWtfL63pD6F
         snb7uzmxi+Rx85NgebCbp/0tU3qQzOQPGx3T3cEmCeb9s7J+39Zy9bp5nO9Prw8RuHx4
         r4h1AucdTpBReFxXHEjmEWrkxvea6geiXb49YVQe1qf//bNNBQ+4+l58diJV9erd6M5H
         wt3R6b1YI3iQEppAyHAPAVuiDZ9BftJwNXYVnOkDOm/IZDztVDFldOeG8seawlgsO25s
         J7ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426657; x=1798031457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        b=iCV1BpRLeBhmRVHVbyIoOQfscn6hHmLW0UYKz2B5mxyf3r7gvUC/Qzn5wJQ7+T/wWL
         Kyogz2fvXHS62204uxeJciwUcCqNw2MhjwK5syKd4VUGApIj7BL6Gw+2OCJMiBVbtpZe
         lhuA23NVpyVdHAzJSZjVcdmNLi3dwyLJZmxHAZz+AmggReulxPpIcERKkVFQC4hfeCa5
         0Gin+zE979P9yN8D4a4TwjKMiTpW70jfHS18JIEBCPci3wYyUSr6V6in60E9Zv7O9I74
         K02Qltx55qzEbseavBCQFlglccHnPoY8OsgIZbFdXQZdCGFjvWLJ3O3a6u3IYkqnwB5f
         GjKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426657; x=1798031457;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBKZeFwBXuHLiEaOOmjJrhE1WTa4hvSO96NW4jHZCOI=;
        b=gHnzD1p3lyLSMGyYqsl2SNjTqjuoCWC0Q299QbIDqB5yseYmF9+hZubpPtWr3EAAsz
         6w7sBPkB/2Dqt8uaRzuPRtB9yPtj0D5HXj+18VIU23c8RrAOUEe2dY2mKkgs5zxltpKI
         CsHMu+nqcUSjNaTJUdXk9mLdlOfMMIfEtVxglOBvXqEBrJYqJv7zOW9/ESkHpsUAYnQ/
         5Mx3LqRAUZT67cNUahBR22J/RqY0wNzSzR6OApT+ygIAGTBtCToJtfEpzXurBuAso6gX
         0kOedfnNdS97RW6ExdLgScPfI5EuQRtmFBBnN9P2TB3r28sPhyYUBkzO/o6oWFeEPUcv
         fbvw==
X-Forwarded-Encrypted: i=1; AL+hErEU6kfs+itCTXcaMQUwZloGWN5KX/yoLpFfwWUx0Z53qV39fFdK48xBpM42RapjIbkS6SHb1l7xM3XGFg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4BItucXjV6nNAsECz+Sn6btpx8WUzepGxBCsG+zbQwz1kZ7nL
	HImKbT/l0PRTyx9o5W9dxI4XXxyeBaUAaPoE99cYQraqlYzebpNKbNke9nn6A3wWq9jtGs3jy1b
	4GQobIebpRCJ5yHDA3aQqnxvfKORasd7KFXP5kHb9x7ueKwcoiS22Ua7DxOAPP0cUjbk3UGksnE
	pQWT06NJc/BBXPIbU/NY1Mjw5/Ubv3KED3C336WbhY
X-Gm-Gg: AZFdTZdsRw+bbXA0E2WXyFIlVoe13aL2oienYP/qCvjnhv1XAqmdcxO7pCY9JNbxa0R
	2F4OjOJiZKtb/mPLHFYpu8+pvClhSxe+IeqAXWJfUvRYdslLyZRnqhFxQibwrKKa6pnnF8s70UZ
	Hj+9H5un73nj6SWTDIcAezR/m3xi715hkrEuI07L+6Zh/RriV1Xx1tQHqMM4+1oS16zRyATumF8
	hBup+MvAZaO4vPVrCvOfXe2oIevCgt0
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id 586e51a60fabf-5092234f80bmr1580606fac.17.1797426657249;
        Wed, 16 Dec 2026 05:10:57 -0800 (PST)
X-Received: by 2002:a05:6871:341b:b0:4ad:5c5e:5e79 with SMTP id
 586e51a60fabf-5092234f80bmr1580591fac.17.1797426656836; Wed, 16 Dec 2026
 05:10:56 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215223743.233144-1-robin.clark@oss.qualcomm.com>
 <20261215223743.233144-2-robin.clark@oss.qualcomm.com> <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
In-Reply-To: <8e6efc73-9f17-455c-9323-df8823199e2f@amd.com>
Reply-To: rob.clark@oss.qualcomm.com
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 05:10:45 -0800
X-Gm-Features: Aa3M54pWl1-QjMu3o_GlV4nwWIbMkr4RZOVY6HMCnWqGVEBijVYq1x2XsVrogS0
Message-ID: <CACSVV00fhY5S0xgk4cp++FcRP4L6X9aa1cLeewh-yMfcb1mgyw@mail.gmail.com>
Subject: Re: [PATCH 1/7] dma-buf/dma-fence: Add cleanup helper
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        freedreno@lists.freedesktop.org, Jiwoo Kim <arpe1618@gmail.com>,
        Connor Abbott <cwabbott0@gmail.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        "open list:DMA BUFFER SHARING FRAMEWORK" <linux-media@vger.kernel.org>,
        "moderated list:DMA BUFFER SHARING FRAMEWORK" <linaro-mm-sig@lists.linaro.org>,
        open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX7NjQX9vtPRTO
 AkbvuldksfygVinxokX6HwZ7O0GprtMj3wSrMTtHaZmznnIfnFwaEAJEJ68KCbvBWRs2vuvBIQJ
 +5acKDkzHbr5GDAxEoueSoyYqxp/Ankk4EnA24v5CAr7WE/eKHtpW008760ifKpjyznDXUEOWMd
 8ywD6LVT5PgXFaFPMRG+kgOYMG9Ar0Ua48Yt02c/hviUb/YooDxl4Wa+oMP4N6JWnm/6wbiZbYR
 25pfJNivWmGYvRiNWpLR/rUsxxbQrlriZsOeXJR0RX32VGzN0FPsa7WS6EHMB6yFtlmCW/SY5R5
 VsLApTn4SZnZ/XiyP48td+wpjg8+vTWw+OLMff1CsddDhmkEPjZofG8nJwgTyTTm6Gw2tpyGoq3
 U0m+iG+MGIN1WhS+upD+g5kSegZrQxm2qwNyE9UmnLS1/F9TDyFZmNIynQ3qpz/pEKQq26lSkzN
 XsHzRjX69eTVG6hlDPw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b228de2 cx=c_pps
 a=CWtnpBpaoqyeOyNyJ5EW7Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=KYGn5dTgTlxWiKzkOHAA:9 a=QEXdDO2ut3YA:10 a=vh23qwtRXIYOdz9xvnmn:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX3meqf76ereMU
 8ztMt7LF/0hStVit4dZyYSg7oMQ4nQHCzQgL+kWLiomy0bNtJFAvgIRcY7gFKdknw+giZHJAmt4
 mENWoosqybpOtWtvH46XEnCvU7/bG0M=
X-Proofpoint-ORIG-GUID: 1mR7fb0L-bxqNTrc95vSjfSZqnOZHi9B
X-Proofpoint-GUID: 1mR7fb0L-bxqNTrc95vSjfSZqnOZHi9B
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On Wed, Dec 16, 2026 at 1:57=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/15/26 23:37, Rob Clark wrote:
> > Make error handling vs refcnting paths easier by allowing a dma_fence t=
o
> > be annotated with __free(dma_fence).
> >
> > Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
>
> Reviewed-by: Christian K=C3=B6nig <christian.koenig@amd.com>
>
> Feel free to merge through drm-misc-next.

Thanks, I'd kinda like to land it via msm-next/fixes because of the
patches that depend on it

BR,
-R

> Thanks,
> Christian.
>
> > ---
> >  include/linux/dma-fence.h | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/include/linux/dma-fence.h b/include/linux/dma-fence.h
> > index dd07d128adc3..93c04555495c 100644
> > --- a/include/linux/dma-fence.h
> > +++ b/include/linux/dma-fence.h
> > @@ -311,6 +311,8 @@ static inline void dma_fence_put(struct dma_fence *=
fence)
> >               kref_put(&fence->refcount, dma_fence_release);
> >  }
> >
> > +DEFINE_FREE(dma_fence, struct dma_fence *, if (!IS_ERR_OR_NULL(_T)) dm=
a_fence_put(_T))
> > +
> >  /**
> >   * dma_fence_get - increases refcount of the fence
> >   * @fence: fence to increase refcount of
>
