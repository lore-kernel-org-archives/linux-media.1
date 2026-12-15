Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343158;
	b=Fklt79+dxVwaKAKv+punilucY3E0THE8DcZCcqDjCz1Ne3vaYbjqyD7exwYDn78F44IS
	 X92gjSX/w6lNEoUNyhf+nuBW5GHsUlntcWTdaNitS7t0liXf+wC98atJdwIawKMRTH9w6
	 yAfF8/dnbkgamVl0ESzwNlzSEm8TYysxLztWIpa3NSTubW8v0BPCAb0G814dv96gWT3eX
	 X9qLLcyik2A1svyFn/jJdlLevX1kdfSgu8Kee6UGJFZf/EoQQlVcWkIbH0MOSA5CEo2KD
	 PmlbEVs5vd6tdTps5v4Lf1b+9PMWNf/5ZYQZeB+J9V4+rBxxEteE5Fte+2zNe7BCuNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
	b=5HXMotYAtjHmIp3/MSgYu9MgAA2uTE41gAB2WFFhqE068yezsuqoaLc2H+96e2E9TQrv
	 VmjtLoaL1o09xL1BpS4MhDqutVbM1hotRDeF9GHlyXTUQP2Il+cvAd21dNRyWl87VsqoX
	 Yt39LoCCC9993IJeHCTd7uWlWobkuVX5+hVzF/hdi66xafTGeBew3w4YcN240uriBfKfJ
	 UPlpCx9gJ/5MZp4FKYA6x/HtsFLP8yEh1ZWjqd9TSYDXG1bfQ+m6sD+flNkq4xkTSHJJM
	 WULuP6lCHERBIHrY+nK1HYdOcbBI373CtldgHDPDpzWwHC2Huj7JcEdajJQi48MivBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLPDqwuy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOHiKDgA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2919E606A695
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:59:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2919E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLPDqwuy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOHiKDgA
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2dJE2052280
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:59:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=; b=YLPDqwuyX0Cr/7Rx
	9kFkN6FdJcOr2ATkeSDVpdCQkzUf7+aHMLH2PghZQgrxGUXQkuWRqAcQsz0Ss8RL
	P+svkmjr8qPEEGoOZ6b8FfGrPsH0et5LOc8nrESOpPCRxp6UllKNdY3107D77P9X
	uPX4GcCJQIju7VXx+bTBhUYQ7+Myq3Zjfn/AxOdsEp34IGrt7Si2adCnB18+EHjN
	u7M6+2793G4ZlkcbL34mTzcxc5oyUMqrNnbU3q958+yIRdb6uuAZXcq1HFWsIdZ4
	BHoYM1jsVy1YtT1Bqi8n5u/CZwFh580DFK9Fy0KucXnsykDI4qbK4WlpZgXuVj1L
	OEhURQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhu2rx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 13:59:14 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844cb60so147389585a.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 05:59:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343152; cv=none;
        d=google.com; s=arc-20260327;
        b=kKvrL7OHdGR5OuJvGcVN0bBmcCklg38pB06RYNqx2hU6qeSj1KBWiYLL0OGtb/Yn88
         PDOm3C1sw1GGwvEYsrs5EeZSny05ErNyYn9ouNCJ+RxkMh9JsDrjRxyVgpozWJWoIxPG
         QCh8mG36sk7pkHCkaijctDETQkXKGG0wq2+NLXL/Zpy5F7GyWFLkE9wQN32ufIojqJlF
         6HFqokftTO5IEJywb4Tk1NLHvdnFNlcQXCKtRF++GmrTTjFCBH0XlDXAIdhqwQzE3sny
         uQYC2NF7mNcLX89geTRcaVYo6rY7hGUwHEf+Z2bNBib+Ul8Mgc/YHdfDraE2FX7XwBLN
         Txsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        fh=AUseleYGu24WkUTOUFb54+9l9eue+tDyVgCurA3kqgA=;
        b=ayJ88AuxFBXA9Elux82ANPiKOnFZaGFHk89Zk+8r+8QwvziOu+i40NXZSJwBlgcgZn
         Cq0gOQjCbvW/QeUAz9a3mAePOqGk9xMFVuoEvCV8thVLIiDYhn1dszc7MF7pu6cGcoCA
         gw553dp3t8gy0KK3vCA0KAx3rEHFPrNuiK5hIEuV5+irgrqIv5cLXPFlXAsPvlMuCs16
         9OKiRaE8wXr3tRC+t9RoCQ8C2xj8B1NTYtYSYIEt0QKETY85zMmaK4j8WvwQ57vEAW7D
         pjbm8MdOR+VCrVp/p4oWOztpZ01XgxQ3+OPkZWsCsnSbCqMMcDzuUgvBjOHm3RZPhilA
         ACeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343152; x=1797947952; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        b=UOHiKDgADqmqoIQ1A5jf68CHYBmevlqkfc0g44vjGHUPPHNjDDsnzBLYNX5IHtORGV
         wMtlE8QAGFHLjRwYHyUX6//gORKbv+f8bHDKqp/QiBVhH6DQAvG3ci+444oUZQ6zuNUn
         a44LlEIDUur7hDkPD59dI7YozCdRJAIUcN9te23qdix86V4Eu9x8LLtwNtLX5+ljdnZK
         LhkECiK6R8cT20rZ4chP2IC6Aso0bWq2P2MJhtZqT96xv/JEyru2cYQdH62GhywDztnH
         PI0X2hBkDISt4cr9iknFqHmWAgaahEWMYJLO3GT+rYHEZen4nJbrHPgI5qkhYP6DXAv6
         O7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343152; x=1797947952;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8zVbOw1eNac2t6y1W4M5sK0fd/vt2K9Zzh1vy3URy0=;
        b=fjb+4Q+vTLwHlWT1ybzlrjjq05DKaDkc5O5zyV3MXwpNGqwCwSkNUPKKwy3Osn6tif
         gqHobrFlDq2m9qdcarK8u3auSRvq6jS4H8IE+zAYui4yM+aKjjaPc3dG6b7Jh9OAYTMs
         ChcLTZw0zNGgamI5w36jTpUzwKXsYiUL1IllWNstjVQZQX79TeXbaZaWo5Nx6KSEyNY2
         IM3eeICUQ3A08/Ogs8cBQfacCKWE5dEuhnw9ecAc39Lf/k7r1l8usl8JTjKClpA5j/O2
         SkOJZ1S/22fCsn+hhBkkjy3CSu4eLMOtBnexTA2IrnEFmWkzV9m6/q6g3rvbeZ+BJ9/Q
         svKg==
X-Forwarded-Encrypted: i=1; AL+hErGFCEHHeyk/BZ2yXCPnCVOn94mvlJ4dt9J1+icHTs6fgTZQIW7HpmXD/0+sOuGPPApEwYMQKias47vOGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHn+4XGcGjfZCdnrq2QNiypT8Y4OXXBhqaN05wLcTfJNkvDT9oy
	gVTGHD9MgN7X1CO9+AzMlTNtryVJawzuLH2YPa3tHVK0IffF9NCPxvTYlA07pn1B3MZSlVkqJU5
	pqYWaSBB19C8d/w8AuCMRrxmzVCZrvXz195SAF3drSdY6TLsbe/DmvIeLdFwnBP3/jVdGORnZBG
	oJiEVLgermFkD3XNLdrdy0jhQTlHl93Afj/FsIvXQ9
X-Gm-Gg: AZFdTZcAF23irIlm91IE1BsQYI5sxxFSlGDVV2mUWf4VsVR2XBieemh9T6CxF33HYl9
	Gqy6EK7HT+er7ADV6FO7ncFFnzVG98rZGltvRFivRxObkjDqz0jM5CWAg5awlQCbzz1J2F5v6nM
	Ad8oRpqSx432xtG5NI0iu8vZOSgNZ2b17/WMQ2cr8BRBjP7imuZS5jVKae23dDXcywINtOz1ptu
	AVgQBfme2XV1wwogNqGk5kvZ+Hsgrq7PbM/EG6bTFYBxCz/omJ5h0WtRU+WG3JFlXFgbUDedul0
	6LmbH1LpCu4/uGutZwEP98TzmI1N+Dmjz4QF5Pk=
X-Received: by 2002:a05:620a:40c1:b0:949:6f45:8244 with SMTP id af79cd13be357-94cad3b7c56mr416689785a.40.1797343151779;
        Tue, 15 Dec 2026 05:59:11 -0800 (PST)
X-Received: by 2002:a05:620a:40c1:b0:949:6f45:8244 with SMTP id
 af79cd13be357-94cad3b7c56mr416685685a.40.1797343151347; Tue, 15 Dec 2026
 05:59:11 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-camss-runtime-resume-cleanup-v1-0-5a262995f188@gmail.com>
 <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
In-Reply-To: <20261215-camss-runtime-resume-cleanup-v1-1-5a262995f188@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:58:59 +0100
X-Gm-Features: Aa3M54qwPfJjjXBiRgAOpKYevNxiD-AWw8w97dgKF996VhiXbx9bqCtVwcA8FEQ
Message-ID: <CAFEp6-04-Lta3Z9KH=Z0mQ8F52Px_WWxg8Udgu2H+5RvcQxqSg@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: qcom: camss: Roll back interconnect votes on
 resume failure
To: gollusciolorenzo@gmail.com
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9f2ZV2X3zKnN
 kPJ4m1qGL0w4n5wBGGy41exqcdqqpwR5bBuiqqd9qYrzqnGhDMPn+Lsua/Jf6u+nUZeGWI6YRuC
 RQWBb//WymDDglZgdeFJulXl8Ak2o2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX+PdrXaUYaP0G
 DQL8uXuIuop/qWdK8LWyZAgUv3V86gzeE3CQAYUapzvO+WSb485o+g87G2VZRF9RIqUSrnM814H
 TFAwgr2CPkLwvMVFQ7yt3YnTXWoTJijylXbP53UXjp5804Dx230VjkD07MKo08BWgJS+QMTuSN1
 DTwra8dHsAeZ2QmgxX14/7jt5bF9r96PE0fISetc8fQRhtHgaGRN1rXWU4iSBMtUtiBOhzYDQ/K
 Om+9MnKxOCMGqxmO3D3nVG6jMrfoTPFBm3Pw8jSVg4EpgolQmhBIlUWG6PxSh6z/ficwg/80Wgk
 04F2fWk9inrroHU5a0sDwrcGOzBI6OfQRf2EvsXuRDcr6D4xx05+/u0wQ2qJvinQaEZBf1jHvr4
 qdoE/7VEB9FHoKIYWDbFNwejGyIwcA==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2147b3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=LEQQVRREmqwPgwDVj0YA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: AZB-ChUgBAL9H1R7nJFcwLYXU64M5-Sg
X-Proofpoint-GUID: AZB-ChUgBAL9H1R7nJFcwLYXU64M5-Sg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 bulkscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

On Tue, Dec 15, 2026 at 2:12=E2=80=AFPM Lorenzo Golluscio via B4 Relay
<devnull+gollusciolorenzo.gmail.com@kernel.org> wrote:
>
> From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
>
> When icc_set_bw() fails in camss_runtime_resume(), bandwidth votes on
> earlier paths stay active. Runtime PM leaves the device suspended and
> skips camss_runtime_suspend(), so nothing clears them.
>
> Clear the earlier interconnect paths in reverse order before removing
> the CPU latency QoS request and returning the error.
>
> Fixes: 5ba38efb2622 ("media: camss: Add SM8250 bandwdith configuration su=
pport")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Golluscio <gollusciolorenzo@gmail.com>

This is theoretically correct.

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss.c | 14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index 189f4bada..f0125792e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6528,13 +6528,19 @@ static int __maybe_unused camss_runtime_resume(st=
ruct device *dev)
>                 ret =3D icc_set_bw(camss->icc_path[i],
>                                  icc_res[i].icc_bw_tbl.avg,
>                                  icc_res[i].icc_bw_tbl.peak);
> -               if (ret) {
> -                       cpu_latency_qos_remove_request(&camss->cpu_latenc=
y);
> -                       return ret;
> -               }
> +               if (ret)
> +                       goto err_icc_set_bw;
>         }
>
>         return 0;
> +
> +err_icc_set_bw:
> +       while (i--)
> +               icc_set_bw(camss->icc_path[i], 0, 0);
> +
> +       cpu_latency_qos_remove_request(&camss->cpu_latency);
> +
> +       return ret;
>  }
>
>  static const struct dev_pm_ops camss_pm_ops =3D {
>
> --
> 2.56.1
>
>
