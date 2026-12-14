Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797237105;
	b=pQptktvAU6MrZ/q87u7JLsi7GQc569vBz2x647d1TK13U8anSAijOHHHpbJ9CE/Jdj74
	 Wt5EMrQVLpuoOFtgHyc91cm+3zX20SNeQ07cHimS8lQJ2/JjGX6ebrvIVOKCTTFlCln1z
	 1/13A+LsDo0nvWFnNifPK/+C+ReqOFtCT/NJqeVbkmv1CTsgwKUWYXX1uZnTV68fEcZ/q
	 XT8nbHD3KdfrviwtlVNnCvSp1W/BD0ph33y+4NkAttbSdeBDugMnkPusNn+m4+66CUXv/
	 vO82rA/tJOAR5Dm0+3JL1/vLAbVanLlGRaOU4jlFKhc//82eBp1jmr/as0EnFIy5hsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MZm0aT2oaU/ZhQiHxwIqnlp5UkAnTQtDTnMvZtIPbhs=;
	b=5nfD36ZwU8XNqbwUQ5I5fwTZQWR/xivWGnb44iBQ+HPiD7TXTsuzEzmo+s8RFGrIlVbi
	 FAH6wEtjmf2mak/GcyewRw6tR7/csBayPKuunW0BC3W1hbB7iAtfwpDdldi31ucu+P9CU
	 fxMlGLU7OJpUN/BUSruzU4y4cwsGLfxsmfKhaT0aIpVep0dWf6ksPxxueP0BtpUhwD6fS
	 zm2WkwXvTm5Ka1mwvNNDmtmqDEY1pH3CgtzH7oSUaNV/NOazVTCB315jLab8IzuhhRK4i
	 WDMdppIK2UJ7Y1nD6LZbJ89AnOMCOMNf+VLRRBrarlDSMGx3BR95YGnRcmFUt9m0vsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oSpAb6OQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVHR9o2M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C9F606A327
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oSpAb6OQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JVHR9o2M
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V3TT559882
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:31:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MZm0aT2oaU/ZhQiHxwIqnlp5UkAnTQtDTnMvZtIPbhs=; b=oSpAb6OQTORLnUA/
	Wx2bgv593Th9j+e9FNhsDuuGrlAv2qaAJemN64AsRzQYoF6G/U353H/N+IDmXTQe
	KT17yMpWBcL0hLDWmB5UUQZKdpPrc3D+aHMRKXxNaub/4YXpxdT+8meHyPPyoLFq
	ZpT7WI5/ntL1SiOxPALoa7knazKRWKZmeO2DwjJshKV4Uz+Sgzea3J2RkJJFk64N
	qoHuEAqP7BnW2iysXfe7Hxh8PxHzR6AAJhqBdCPmLfUk/qZopQNtL/A4jKx0VMlT
	gOis0I/nPyNFXCLlq2MlH4umo7vIjyoqnLoxjkoIsI5ubnDwMWzMOF9g4bgQdJZ2
	P6zvSQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj35334-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:31:43 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b075c37d7so293286185a.2
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 00:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797237103; cv=none;
        d=google.com; s=arc-20260327;
        b=WaNNfZmySNkxf4jGUE/fUjX/XWekjA27FP6p6dPIfOao41g3/wlKdibS06buoC7Vxw
         BbBeg7bhcoZ9LgIQjQKqIA6SZYVcBmyy1YYHq5PMkP48rYgH+ZCpHhisHF5UWlEIkUwm
         b+aR05N6Ew4kiy0dWK9rG+7KbZmvOIRGyVKwR/67GTsHGXSb679gqrOyXKd9SZLX5Qt+
         69hQ5KuZxnMuw50MOocvLWQWZXGSExGSBzz5mqOC3S3WUUCw1+EUrM6S7YnDzzJyxUg+
         SfSeiE1ipqHEQMS2J0y5RnEDTLSpjFGdWvOPML/vDVX0oNQm59zuTB30l9L+awPGnMk5
         6Rpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MZm0aT2oaU/ZhQiHxwIqnlp5UkAnTQtDTnMvZtIPbhs=;
        fh=MPtIUye9ojm73bstTIEUdbSYaT76Fjz+iRtmxZcK6lM=;
        b=NMF4F9BMx7imWq7t6c77Y/yvA/PFWm+uPWw3GGg46s/Cp9IXCRzE+lNPLyRlab9LYb
         rwOs8YOaARpihwczwFnxkQlrihPpOgu/P6T7hc4bXDO/SbOLk8Q4h4MTRb3Z+pGssNlp
         eSoeHgK+rKZLfKtXV1QpdO78wd4hiTtwK+9KnoEoSLoYjczo5cUYHPPDz7kVkX2p8XHT
         X3n5KOWeApw3h974SElRrpN1jIOQYKpn5jOt/9i2CScyKPaYm6//Cy91YebBPb62M6kc
         +CmM+K4a/1KpwZtrqHZj83vHaEsOss7E8Z7Yfg14AdWFQBvr+kivbg6KGXDgeD9wfNfw
         TPUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797237103; x=1797841903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MZm0aT2oaU/ZhQiHxwIqnlp5UkAnTQtDTnMvZtIPbhs=;
        b=JVHR9o2MTCESU4W5biWlO9TThQg1IE4CQBu49Eu7wc2bdspf5+wApm7ClfLj2LSwRG
         qVk6SftNhq8rxxBUB+8ukiYi5Uhthf1gBA2F+P09l5eGNgsqH2BXH/kYvratFrVAKfYV
         GhoHk6nMphcnrUnTVkNgFmLpppRdp4tn+lrzw9d0hEoA4f4ht5Q0jL5trq3J0hnNFZW7
         OhgDZeqEcU13epdwbGODKdw6J2FcaqaFg1MoAjRjZiDnx9sXL8r0sNnvrw8+5dxChHtY
         cNWF5KgeLQ/PDoAQ9DZsvSNH7XQD0ENauHK6v5lmdHRYksdsK7oBXtkZ0YTldxHG7WIS
         uLbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237103; x=1797841903;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZm0aT2oaU/ZhQiHxwIqnlp5UkAnTQtDTnMvZtIPbhs=;
        b=BwcDer5OD2QCHdc774wW5vC7ohS612nrXIVt7V/0X6CdUmfMVxCg1+BqhwDc951nL0
         mj0+vEPXU+sRTHREAS/qB223esUNrZ5WxSfZt0ebCeiHVhSwK3CM/QLNhDbNMP9nq3xi
         9n4PNvrDTJIGbi+pMVNnNwdKwx6i5lqzpktYFuWdmrO97CG1LI1ykMHjSh9GBCnOptWb
         HmnvsAv5R+Iy+YwIkeBtpwTAESP6gzNRgT81669Ws8hfadj2uNClKx9V9Eb+ICk1jIlG
         jLlCRRVLm4JkKPpOjVbkV96WgtMK7HmouWM7K1TAdng8PWmHjduHTxkTB4pKHMJeWnDM
         jn6Q==
X-Forwarded-Encrypted: i=1; AL+hErGT5+S+5qNgJuiZGaoDARDSnYwwdoijc41nDZbzcFb/ds0gc24Y1D4gWo55IZV2cpI4Cpy9rXkYfmq97A==@vger.kernel.org
X-Gm-Message-State: AB4q+uGboBf//8Wnup2J5K1eB7rc5l7aKSF8nBoVm1eWzCMJwEvyofyG
	yPgyxEoz11zyj7Q0RwBHtQENwwmvXIjBWGGcqxtrZ3j0K1u2aM2pGx7gdO/2skI0lsmcCAYuLZz
	VTmv4uiBjbgQLcgBWcW5rGqBj+CcRcj1nKq17x74+RgbgGjdBZy32maLP4Z3xZ/u2SxukMeP+ch
	Nei/QJzrSLi5uBkoXpS0ehyBDA/v0FKpcc/ZEMr0yP15OB1TjiNO8=
X-Gm-Gg: AZFdTZdQYdkqA3GuNkvAJ+3vO23NlDcgpYt2yEYlR/fWCQYoRA8Dim94if3K72nuWWx
	+zLsefBiXkWK7yukyxGjf1k2J7rZTV9fdG1w/asF69uKtqyWWyXPt9uFn8Ag19G+ZGaMeNR2LUk
	B+sFuzNDbpWvIiJO6/NljCIHkV+X1ns7dizGkEPplXHrc45t0uusGvyDkqpAkdWJiNqDaCIJBaE
	hGVchg89pju7nw+JV+fq057znFOiUVF8d4ibQpj/qnBl0r5QtWiBxlLA17oK+fVkNWo5n0Z5Co2
	D5VULdWj20Y=
X-Received: by 2002:a05:620a:4694:b0:93f:2b23:481b with SMTP id af79cd13be357-94b002295e3mr1142578285a.22.1797237102694;
        Mon, 14 Dec 2026 00:31:42 -0800 (PST)
X-Received: by 2002:a05:620a:4694:b0:93f:2b23:481b with SMTP id
 af79cd13be357-94b002295e3mr1142575985a.22.1797237102270; Mon, 14 Dec 2026
 00:31:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
In-Reply-To: <20261213-contig-buf-fix-v2-1-cf293a717e6e@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:31:31 +0100
X-Gm-Features: Aa3M54rjHbiM93eO1GOG9iEX2-dnLRazcMspRBCuMpv2IDZCpg9mDQC775f69MI
Message-ID: <CAFEp6-1QQA2Zj14q6nwOCRwpMWjq7v2U-r50jdpgnSmiuc3T3g@mail.gmail.com>
Subject: Re: [PATCH v2] media: qcom: camss: Revert to using sg buffers when
 IOMMU is available
To: bod@kernel.org
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Allan Siriani <allan@fatecpompeia.edu.br>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        David Heidelberg <david@ixit.cz>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: 5bS6d6B7KA-L9WMkin1Bc_KSsiTtj89D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfXwA+D2XGRqyHm
 5R2aOJQwS+AjQR3RF5hUqWM6Fb97p3tGM+jlNa4/KPlGbZykZk0ADK7WAdpyzJbEB4hxcvGFogE
 G5Lt/pP3GUW4AyV4o/umZBAM+LpCTBWRUvnrLYPs6O0ji0bghi36JJunqFzl6DxADXRmZLTOiTW
 FURGq4H0MamJvylc/fZFGBfdFm3R3UkxXE608m+lAFD3JmPF3vF7hSu9m72iN/1CZekjCxhcxgX
 8WF6VZCD7cOKCFi7oMzv+HkJqWXFCNzmy9MggNyExxoEq9W2apTAfUHt5eAvY7OreabMYqcbzPj
 y9HBpZULNgCFPZDa7rLXHKPBx5rOUH08+wAQL3/jyPEGQpWN/bGqH5cviD70mFD7sgpVsOKz6u0
 OQ5lGkEKfg2oApKXFIKw5+XlWgrM9opVQYlH2h6a3F7HgW61BOXv6Rt2Ek0O/FTwP9YHFNFtoDJ
 5TN3QfrkmuXF7+reJJw==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1fa96f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=T2MgGtCLg8PDZ6-s-AAA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzMyBTYWx0ZWRfX0EssZuFnwp7Z
 c9Rphkkk5AjBwtVRT4+ZgmVwA/cwvhzhln0CRQ3q7vmqMQCa5SG2yVG1O7puVXPmFBn33/exr28
 83oEdkdB+0fqARa0G7c4y3ka5QogEN8=
X-Proofpoint-ORIG-GUID: 5bS6d6B7KA-L9WMkin1Bc_KSsiTtj89D
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140033

On Sun, Dec 13, 2026 at 6:11=E2=80=AFPM <bod@kernel.org> wrote:
>
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>
> A previous commit moved all of CAMSS buffers to use contiguous buffers.
> This was done because on systems without IOMMU we need to guarantee that
> addresses supplied to the upstream writing bus-master are physically
> contiguous.
>
> The problem is contiguous buffers derived from vb2_dma_contig will also b=
e
> uncached. This causes a massive performance collapse on some older
> platforms which wasn't immediately apparent on newer systems.
>
> Revert to the previous method where IOMMU is available. We want to retain
> the fix for non-IOMMU systems as the over-run is definitely a bug, but fo=
r
> systems with an IOMMU which is literally every system since aarch64 we wa=
nt
> to keep the existing cached buffers since the IOMMU handles physically
> discontiguous buffers.
>
> Fixes: b54a4c8ebf61 ("media: qcom: camss: Use contiguous DMA buffers")
> Reported-by: David Heidelberg <david@ixit.cz>
> Closes: https://lore.kernel.org/r/03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ix=
it.cz
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Bryan O'Donoghue <bod@kernel.org>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Changes in v2:
> - Adds note in revert about relying on IOVA contig.
> - Drops Cc: stable as the relevant patch is only in -next CI complains
> - Next kernel cycle will add a check for sgt IOVA contig but this
>   is not for this cycle.
> - Further work down the line for cache_hints may allow for userspace to
>   request IOVA contiguous cached buffers with the kernel automatically
>   handling cache flushing but that is not for this nearterm fix.
> - Link to v1: https://patch.msgid.link/20261213-contig-buf-fix-v1-1-e9897=
aa25bad@kernel.org
>
> To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
> To: Loic Poulain <loic.poulain@oss.qualcomm.com>
> To: Mauro Carvalho Chehab <mchehab@kernel.org>
> To: Allan Siriani <allan@fatecpompeia.edu.br>
> Cc: linux-media@vger.kernel.org
> Cc: linux-arm-msm@vger.kernel.org
> Cc: linux-kernel@vger.kernel.org
> ---
>  drivers/media/platform/qcom/camss/Kconfig       |  1 +
>  drivers/media/platform/qcom/camss/camss-video.c | 21 ++++++++++++++++++-=
--
>  drivers/media/platform/qcom/camss/camss.c       |  1 +
>  drivers/media/platform/qcom/camss/camss.h       |  1 +
>  4 files changed, 21 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..1a879c65ca70a 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -6,6 +6,7 @@ config VIDEO_QCOM_CAMSS
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
> +       select VIDEOBUF2_DMA_SG
>         select V4L2_FWNODE
>         select GENERIC_PHY_MIPI_DPHY
>         imply PHY_QCOM_MIPI_CSI2
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/me=
dia/platform/qcom/camss/camss-video.c
> index 678d1cae8daec..a5bf4b21af3c4 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -14,6 +14,7 @@
>  #include <media/v4l2-ioctl.h>
>  #include <media/v4l2-mc.h>
>  #include <media/videobuf2-dma-contig.h>
> +#include <media/videobuf2-dma-sg.h>
>
>  #include "camss-video.h"
>  #include "camss.h"
> @@ -154,10 +155,21 @@ static int video_buf_init(struct vb2_buffer *vb)
>                                                    vb);
>         const struct v4l2_pix_format_mplane *format =3D
>                                                 &video->active_fmt.fmt.pi=
x_mp;
> +       struct sg_table *sgt;
>         unsigned int i;
>
> -       for (i =3D 0; i < format->num_planes; i++)
> -               buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr(vb, i);
> +       for (i =3D 0; i < format->num_planes; i++) {
> +               if (video->camss->has_iommu) {
> +                       /* Relies on mapping being IOVA contig */
> +                       sgt =3D vb2_dma_sg_plane_desc(vb, i);
> +                       if (!sgt)
> +                               return -EFAULT;
> +
> +                       buffer->addr[i] =3D sg_dma_address(sgt->sgl);
> +               } else {
> +                       buffer->addr[i] =3D vb2_dma_contig_plane_dma_addr=
(vb, i);
> +               }
> +       }
>
>         if (format->pixelformat =3D=3D V4L2_PIX_FMT_NV12 ||
>                         format->pixelformat =3D=3D V4L2_PIX_FMT_NV21 ||
> @@ -712,7 +724,10 @@ int msm_video_register(struct camss_video *video, st=
ruct v4l2_device *v4l2_dev,
>
>         q =3D &video->vb2_q;
>         q->drv_priv =3D video;
> -       q->mem_ops =3D &vb2_dma_contig_memops;
> +       if (video->camss->has_iommu)
> +               q->mem_ops =3D &vb2_dma_sg_memops;
> +       else
> +               q->mem_ops =3D &vb2_dma_contig_memops;
>         q->ops =3D &msm_video_vb2_q_ops;
>         q->type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>         q->io_modes =3D VB2_DMABUF | VB2_MMAP | VB2_READ;
> diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/pl=
atform/qcom/camss/camss.c
> index ddf85e1b8ceac..3c47136da246e 100644
> --- a/drivers/media/platform/qcom/camss/camss.c
> +++ b/drivers/media/platform/qcom/camss/camss.c
> @@ -6026,6 +6026,7 @@ static int camss_probe(struct platform_device *pdev=
)
>
>         atomic_set(&camss->ref_count, 0);
>         camss->dev =3D dev;
> +       camss->has_iommu =3D of_property_present(dev->of_node, "iommus");
>         platform_set_drvdata(pdev, camss);
>
>         camss->csiphy =3D devm_kcalloc(dev, camss->res->csiphy_num,
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/pl=
atform/qcom/camss/camss.h
> index 734023839abe9..bf823b2bbd8a8 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -145,6 +145,7 @@ struct camss {
>         const struct camss_resources *res;
>         bool legacy_phy;
>         struct pm_qos_request cpu_latency;
> +       bool has_iommu;
>  };
>
>  struct camss_camera_interface {
>
> ---
> base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
> change-id: 20261213-contig-buf-fix-cced00135b79
>
> Best regards,
> --
> Bryan O'Donoghue <bod@kernel.org>
>
