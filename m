Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797587747;
	b=mmehSVSCEt3a1T/GsOtiAZWPup/Ij3knokLUBew4ng5Md6g8ANYimR/EiTFmQecxN66f
	 Oxs6PtD9DxCYrbygQd9TTUNbC5ozoDG+toTFJASlQ4nZVtm/hHVwdM7rUiuhkPJPmVlWo
	 vaKaf5NraoAhpafMFE9kgQoSpx+mvpgZwwYOififCgJh+sZtvFhkqU1Jjfa9s/ZNgQ4NK
	 A8MdxRN8/I0+9jr4RqUiFZyVJS7Wit1WcdWrd1GVuSkOY2N8HANQdNd1ORxEdLiL07klh
	 /Ndbzf14e+bLcsug+iZbhFVVlh6BqwI6wJf/2wbFJUVFHZpLY3wtVIHwCOd/AZOvZvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587747;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
	b=uphAhSw926Ei66GRnyuY6ymlwTekBrJkiHNobuq7DRfiA4D80osCoxHezlPUfA/xJQsA
	 R18I15D9MbBt0rrjtNWvRaC90CG+2yf3ebXLIQtTIN/q9ZfrGkuc8apIK1TbucJKNPbhf
	 IoMX1gR5XOT43ebLUT+ux2Ag3Wd8T8gvCPIb3NaFum2EKi0JF8sXkIPhxEKmoVeAY0eDA
	 oVRr0U9zNufly/JWXnY6kZJyqlA+AZUmZAXoCSYTkTHKQxqlI/m8PRld2Ok7yxMX3m0r2
	 x6oKPWksazadBoSwQ/MpxQeLPIVjE5QeYAV1CVwheRnYCnYm2E+FC8kkmdHPIjTkKUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0DVT5Fo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUjeHgRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B17606A333
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:55:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B17606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P0DVT5Fo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XUjeHgRu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Qep83767992
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:55:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=; b=P0DVT5FodkMc9DSv
	Awk2zGv7DcTqPi8WNiexbC9tOwEnROEmq0tc6cq542BMaFFBhXUQ8p5iyWA5a/Cx
	nsXHX3udqhc/R8yR8Tv3gZhefyQMW22j+g3lsDiCeOrU8/fFhPPoS7SDcmDUblF+
	yZaTg/7+bkP/fRcJ8+AOX9XUMNLEo2L8RAIvTCcNkMyl7MTZax/NXgMi3SacOWTL
	LGcPpuDBEPUjIAyyVEp//znb2gUF0FpDTvmfibUHXnQahHVm2nOxbN5wQ/ftwo6x
	H58Y4wxkybRJye5+MMlAAWDnhUiV3szNxLapNpoxbWq7yVp88aAeVlZ1r8zZqcRB
	TCBbig==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90v5d1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 09:55:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f26dd2165so562554185a.3
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 01:55:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587744; cv=none;
        d=google.com; s=arc-20260327;
        b=Ocoz4pTe3wJXb+QUSq+imAoLBmUHsh1Nu0rO5fLZY6XPZCvJskEXwbW4XD/DeeIYtR
         GrgxAEA7IOiyKK4zeNrB9EJQwUTaVUPef98aBG12xL9EJxsJyTi8fmYP0Ovu/ifTvlk1
         nnnl9IkuFsVwkZcISbAWcUwir+wlyWIV4vTFampGI/h03/+TQXjVzSLytnNpPi17ugfU
         sGvZk6WZkE6nQOu6b53d0zZiO6Dg3gHJcCJqjDJnZu5NvvYTMhNd4JWKSmPGjfMIB59y
         ehNJzbPmEWM4Rzd9mdTSzkb2IXbQmUtYaVK3B7Xfdb4TynS9wMaC7QycIDYUifYDqES1
         OnTA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        fh=8/vCbQFUoGa1YUDTmnbvxn+bS9ujWhgqZE/QWH/mlQQ=;
        b=lHZHdAC/rfzNm0CqDt8ObI0XLghjZ3wXeh0zWwdelSkdgYlR/+q5e+hKovFQO8KOu8
         8wATDR619pdpIZU39utlOwRCQKDS+M7/PbN3Fs9+jwaPNxfM/F3REsptCdhTBgDQFmV3
         5f6fpTLmkcb6bdRyTfxLJ8DehPT4dvtoGU8mFiCP+c0GJET+pELQSBt1Cu9/w8/WYMcI
         CT/F8Qy3YxqlQs++5rofWJrEVEpzBWQ4dk/9AnZQJI6nlMw09qUPHBQJesY+ejb/CcbA
         98FXpxuBVaRCdSgZ1nrmwFwoIipxiWfONSVRKux2RB+ja7DAC+lPdnBxqyQGvVexilc8
         omgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587744; x=1798192544; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        b=XUjeHgRul+72yJMrg5kwy0T8sj6KbWeEWb57XQzlcN3hUWNOgOswVLwQgBLSKBlID7
         jWJcqgF4SPKTWz+VsAgqjXfQB1Nyyx+npuuxj6Sa3roXti5M7Zep6oNt7jOUysYAwu8+
         5saVN1JfAZCDFHbR0veLNTyhszrWRsZo/W8jTXTsF94Y/V2cDGvLMFbVeqhxgTQVX4Is
         PnQfGsb1+Av4ppjCEsTYB3bmgkdmEq+ra6MEo8XOi5znEzwM1xwLr2A5ErKkGeo2mBkm
         C+TjF4U5VtyN6uR8n6hsQINq7jOkGh9So5BfdTr6UCpLVx2EDl3kMIM0DLBHMdHyveu6
         5UNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587744; x=1798192544;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ei0KiodWlfBBqWtWqs8roIfer5GL68ePB4VVajrk/gU=;
        b=GxeyHvaF9kkw4mH63MY48PwY+JH36HURsgvvOq6Fv018SeXYiRDPTw5tpNGpqojQqP
         wKZPUwEhEJSyA2yRhs4xFzNzibSQolcOd0Zq+Ewfoe0SEE0vEQnAkevIpU5wAgQfJ3T5
         1rtZYhld4ykXUFzElvFVKDN0ZuIhyBZEGZf3TNFmL8JwEz3HUVUhb6n+19FUNp+1sJnP
         icRv20dXPejnH1/VdKpL/x1FEbFFRjFqhZ5hDGLVhf0gXaJuHByC4+EdsQ3otkOcDgkZ
         VtjJOppx53ezgGqNCgw4CP1kBsyO9UmE3RkRx3Rfsq/c0RithavRnRNkcDpNsirkpZx2
         1GMQ==
X-Forwarded-Encrypted: i=1; AL+hErGID5xS061Fvl/Qeif54HySNdZJ59QlepUI7j7p3k4EDAMRSkxkfLjYxinPvu3X3NIDLYljE9t/HIXM+A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHONGLvIz2AJgJ8Vf3Z3vYu2YpeH1ieuIIS9yxUbfpLo9TOgZYf
	dTbqsOc9sLXFHd+BoAVKbnmqv78rDEmQomtSkecgZRUbv8dI1kFavkdDBE3vD8xL4M12ZZNQvYw
	Q27tg3VF7EQVTrKNaJ3NzomDY+9HjrHBRXnbA7I2MfogshONOFFOk6hHS7s7O5S1s9jRODuNKwO
	s7LISpArpOfKTuKo2qQLQ0nqp3Fd7Hufw2tevWCTRtpTAnrb64k5xR5g==
X-Gm-Gg: AZFdTZfNt11sQ19h4XxRseQR9GDZqf7AKi/9PIc3Zpl1WZpbq5A0lX9dm4pQXj3JMv2
	9NvTf6IPWU0kHby+8wSwsrAdgavUQrvkP3jYpTNwgGnErIcnCSeYzTC3tOUH7r3TnV3Y+tvKQOr
	hMAObwWIj/bpdmk8T5UlLG7J5xeMrX775PcZ2ng+gtMo6972rMVwArLHTzY8AR9NlJISqwvzxvR
	HM3wSSMscW0VtjeutrUeKVIriwoHSn6So8uTCP1Bq6YjW0oScZ1fDvFcVqnWIbcm8mjudh4/Njh
	LZdw+j2FzwKidaoCsR8LMNUERafIJn4hLnrt6ag=
X-Received: by 2002:a05:620a:944c:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-94f131751demr629715685a.51.1797587743729;
        Fri, 18 Dec 2026 01:55:43 -0800 (PST)
X-Received: by 2002:a05:620a:944c:b0:94b:3ed7:1ffa with SMTP id
 af79cd13be357-94f131751demr629713985a.51.1797587743273; Fri, 18 Dec 2026
 01:55:43 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:55:32 +0100
X-Gm-Features: Aa3M54r9QoSBbexo0ho8VO-APQTqhuh5FkQTeaF9u8tMBUHfe4LyiwF_iK_bUjQ
Message-ID: <CAFEp6-3vC6bnG+DXzfB9yswwqt153n55z+1ctA0sF4gzFukJfw@mail.gmail.com>
Subject: Re: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: 2UETN-yc1owurvL--JYsgnsztNMsVubD
X-Proofpoint-GUID: 2UETN-yc1owurvL--JYsgnsztNMsVubD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfXxm0Pcy693bNq
 duK1BfwUPczGfA9UCn7TGeF62SFpK0DcQ9wP9DKFS+QxrAKWqddXTZ894BixzSCrmQfcy1jF0NH
 ByCDo5Fxb7Ey+ouzqCTvHyZtDfYt6Scv4LBsgUCGbTObkoSjS0Pub3PwVAee+JQLZUJo/DLpz1I
 ZVzB7IYREmrL2hNfJRLmldHoat+X1ZmLAx/g2cwqJ9ls5xlYd6bBRekajQrRGKx7nJeu6Kt/+Ue
 3Osqh1dbII667OMUkEjOtVl/agxDRHh8FTIPKoO5ysfsLvgExS8eUoqTQQTbqE8wxYrwLTLIHz2
 p+tHZD1LZkSim6mAneZ1AhHMKf2oT0z/GUkH5ZsaxTwh5SlcMeLGzBaUSBNKgRJroub/o3CzsZT
 fWIFWtjiQ8rOSczGtcWxBXoOxCeVCShBDYDRsgo0U27yefBvwF2Fq7GouYmRDI6Dk+6x7V9jbOV
 1untoUXTS+SDZDmE6jQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX//a57Ie8D1u1
 iMFoD0nFr1hoeIj+Zl+2xIZeFhc3LIuupQHcls3g0TUloSAHhAvm4K71IRNaJuZ6/OZ8Bv93YKB
 i+PHB++xf+JEinh5RCfKdaCk8FnCn0U=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b250321 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=f6HmbmUWzevSxzM-J-wA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On Fri, Dec 18, 2026 at 10:15=E2=80=AFAM Wenmeng Liu
<wenmeng.liu@oss.qualcomm.com> wrote:
>
> vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
> wm_output_map[wm] into "line" before taking vfe->output_lock, while
> vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
> stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
> index vfe->line[-1].
>
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
>
> Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version =
Titan 170")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
>  drivers/media/platform/qcom/camss/camss-vfe-17x.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe-17x.c b/drivers/=
media/platform/qcom/camss/camss-vfe-17x.c
> index 9606236046629c2210740d829bbf5f55cbc09f1a..11a1a18dfba1c156ba0dc80f0=
02729cfaf6339ab 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe-17x.c
> @@ -467,7 +467,7 @@ static void vfe_isr_reg_update(struct vfe_device *vfe=
, enum vfe_line_id line_id)
>   */
>  static void vfe_isr_wm_done(struct vfe_device *vfe, u8 wm)
>  {
> -       struct vfe_line *line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       struct vfe_line *line;
>         struct camss_buffer *ready_buf;
>         struct vfe_output *output;
>         unsigned long flags;
> @@ -481,7 +481,8 @@ static void vfe_isr_wm_done(struct vfe_device *vfe, u=
8 wm)
>                                     "Received wm done for unmapped index\=
n");
>                 goto out_unlock;
>         }
> -       output =3D &vfe->line[vfe->wm_output_map[wm]].output;
> +       line =3D &vfe->line[vfe->wm_output_map[wm]];
> +       output =3D &line->output;
>
>         ready_buf =3D output->buf[0];
>         if (!ready_buf) {
>
> --
> 2.34.1
>
