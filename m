Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796280269;
	b=0vhWanR6+t3h3QmtajgqHUHhnz1A9qwe72ca5GjcMNzHuqrhFtPnjz3YIlb4EyPlJfUp
	 eKJ4rk/N7P9JiiNBVkHtG0rimpADbrlIV7OWeh/C1X6MAI4Tgsq5HsLqIcupmv7/8ckGK
	 cZnMwij3BT6w8Xw5dGMr6slslT6ftjwGG0Vzxql6STrlVOHkTkRiZsNbVTpSTnxCts2VD
	 KmeM4vudzNMRg9/kxYHK7INpXtxAnoNHs0194+l6tPEeAl445t4KYrk2s+QhHkXWf+oEK
	 ncLLm2RWqKwIqSZMTai7l021rpG6oCjd6L5c40jHDYoDkmttBTZeAJf4YESWAM/CG6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
	b=l7YUi+XHjxWWpNCniviqyI9j4SPEsCUCjjxoUaxsRYdgoOvG5ywpZTfKJoLwwu+knNyH
	 HZNwNFQs54RVu9wp55iE2F82oq3KBIG8aezxlx1C9KfGJp9VQiq6Wx//VczjjG3IqEkrU
	 rbmvFSTf3MTjxYgChJlarXqL688nilUBW/NrfNe4AxcjTOSVhfz1SQIJ7UMHqfiboWC5F
	 1Sd2xBR7KcWHQpDelNLpMRjSx853nqk+e4oT8TJg1RsL3rzh2hviyJuEt3yrtvv99VsCT
	 wb1GX+g9LXOd03iXDUD1tv91afVa/dMCCR0QkK3sXcdDf383U+u9QYlX2Rs8SBDDFHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16AF606A333
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 06:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16AF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMz5P7cQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HvrKxyZH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3367RF707844
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 06:44:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=; b=NMz5P7cQTwj/+5BP
	Y9ZBtBKMSXOYtWJ2E87CxRSqhLh5t5EJaQRQwXUoq4CVBQ3J8+C+lAYy2Lr1i8yC
	3ZVShWVdBDbvAX+VobIH4+Czwgt9jL0FMW3JyfgJkfHIsXSx7iJBvOmZeUDG1jnG
	E4aMMbUl8Dla6EZxKWLUw3t9xiVB8aTV9shlbQtrYl+geJlyq+oTOPOX889mbR8n
	NJI7OUSYqTeS+d+lMWXkBypOQEj39SbohrRagxtB2UVOYZ0CRGzTtcb0wxf/Vgry
	d8D8srH6uDXsh4eyZhkt40f+AbNcHJ8WGC9u88XNEplfTj0U/hVKi83djQEjK1Sa
	+c61iA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtau4y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 06:44:27 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-836c416b236so242784717b3.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 22:44:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796280267; cv=none;
        d=google.com; s=arc-20260327;
        b=lxiSKjbLmDA1m//KYh4OpF2a58iU3+MgcKYRWTfnJ5MG07KIz0K/es7aYGnxRhGN1J
         E2GMZQr6w7qk019gjy/97mrzP32sMzKVhT228AdX2lJRoTM+yrG/NcLyzr1bSXI8onUh
         +37vXF6Y+WUSAGIWvVGg6bRDlB0nnN2A1Vbh1IQKEWJzaUI16OAZkIOKpMyc1cJkxbmH
         FXZKKmw5AjHK4/0/8UaOBllMJBE+0jOEoxyFE5haOzVJl6VpYnSuZUiF6c4N4hFKoFjS
         gbDRGnZAFMZZ1dnirArygSihhTh+ELUiIaKQKqQBgVVBTVL3HwyEUqA6MOmrzCWQGam+
         8Wtg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        fh=AdQjmFhV34n848/+sSWcFK0bf800Q7NFPqGoH3nVUcM=;
        b=lXEzw6A2aRR+K4aDB1xfS0X1wTMRhtiuf44yUY+iC6D2Iu39d92oQuivUG5E8Tlb6C
         Ch94e1ylKfi4Lm1g6234WCa18C0xu0Lkq0Ieqv15h7Ul//iOHZNkUCI44OptkMw1gZ2N
         oE2gnC4AfSm0BtP04AU3E7iy3bnjqlbVh1KeaWWKcmgy2psSb+QIVYB1NmL9+lPXRiPZ
         tDdS6SmdUVtcuR20r2Yt+BdaRDsPxn9kgQXwEZSuGgmAgVEnMVEEONK4fwCRv7pW/j4i
         fDc2j8GX3A5bfy/Ni9lLbgcvTq8606SjR3NHoIL2m+ulNVnIKJRYcG7ygG/MzbN5rRP8
         oWCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796280267; x=1796885067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=HvrKxyZHA8P8bdq0+U2HFT5aidZbS2leDlusFjk9LOvIVyNcxjz2oCytXuykxEIQRJ
         ytfQNre4TjINJH8BpPqBPkFabhLoL48nqd2UGbTRIFOKH+XEOVtiPYSwFznfsfYu978h
         Lu+qYDJhSMCktu5P+IbZcIsNoV+zQ3WzYTQfMLMwwMASRlOAy3GpUqmtlZKViiR7mLfb
         CFyzwcpdHhuN1074jHIaoR7ItD6OXpqOgmjmCAXYXHQM3TKlyuVMh8LFN9viyl2JsYjx
         8jSwBehWEDsuol/2gtgpe3yWfTbZxGxhdYowC57QASdIjkLHjq1Tr2KKV3jnoNGs08UR
         4ISw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796280267; x=1796885067;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=smYJPs58XW2dpeTBk3bXr6SR0IR97HNUTltL90QIMDc=;
        b=QZzJCqXMYoV9/e2Za9waNyHZpNDPQbcYYAo3FzZsk3pr7c+t8OpKyDmh/oeQdCbdXD
         h1Ln7suebVEbGtbY5zKiNttSdx7UGrWAg8QekNGnLfrOvO3Z0bXZPSaM0A+9AWRvsWqm
         /hn3SNs8OtnosjY06L5fvbEwn0cKDA7khkMykUcZcvU0u1aD3jI5loOyzoGn8AJU5K3e
         MtF9lcffjU9LyqHlLvTfCJuRo2yG9FBhCsSpODDkiMQbf0SOfQ6hJ78dzGLIQIbzLiNe
         7gRwElm7piNxrDOGm9RbA+MIw730ksrdzl77RMK7znpU9tDf67y+FtISitxgWD65ynkW
         HkJA==
X-Forwarded-Encrypted: i=1; AL+hErHrgVBalH+80vwCpt6iO06tNMhQ8+uVrPzH2LPtt1uYoDXiFAMpe+L8Is5dty8hHMJEFISX8/aClC69Dg==@vger.kernel.org
X-Gm-Message-State: APuU4Z93eTyQwAn8S2MucuO0hEhCfaoHu7y8DQJ6JCnNKcIa84k+e8KZ
	Qiwfitu3nKZ5RORPrSR9nzV5vKwE2P+lfCwDGh/V1dQDQwCvj5VnWciM2bNbif74gQfN5oilP9H
	bsK3YPjT68r73AfOphTeghSZEenGtElsuXEX0tvH4WGBTsnrddjM2V+4G0DeTndVEwCXNWP6bmY
	AGiWpneNfL588NHwNYLC0T7GrKi38Pd3Bm+KGaolbR
X-Gm-Gg: AZFdTZfOFkmK2PwXVw2aiQkYwx+R5P1b/pfo2vrLfy+id/1EHBr8j7H3d1kVGLdytuQ
	Cc2/pqh++229Y/lD8hlkIg22ZMBiUT2lYVj6aMCdclTiw8ZntBpjJLXYaIFuc+EgJqtnV/uKnqm
	/oWvGPo73YfWLcrrfPhzmB8gkTziX4xB283IhW+9dFeAXVzPQRSvWZ6FPRHA==
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id 956f58d0204a3-67e8a56393cmr6062443d50.156.1796280266892;
        Wed, 02 Dec 2026 22:44:26 -0800 (PST)
X-Received: by 2002:a05:690e:118b:b0:67a:2a60:3556 with SMTP id
 956f58d0204a3-67e8a56393cmr6062408d50.156.1796280266444; Wed, 02 Dec 2026
 22:44:26 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
In-Reply-To: <20261027-pas-id-media-v10-1-8a5312d3050e@oss.qualcomm.com>
From: Sumit Garg <sumit.garg@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:14:15 +0530
X-Gm-Features: Aa3M54pCcydkJ-vKt-pZjD57HrWz73ChIvZIpjgfLRVnzhpN5FP4g04TvlGSzD0
Message-ID: <CAGptzHOqYRK9c4iQTzX9rpwWuiy2u84CUwOtC=jSSg3_FS7L-A@mail.gmail.com>
Subject: Re: [PATCH v10] media: qcom: Pass proper PAS ID to set_remote_state API
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, bod@kernel.org
Cc: Sumit Garg <sumit.garg@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        akhilpo@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, vikash.garodia@oss.qualcomm.com,
        mchehab@kernel.org, elder@kernel.org, andrew+netdev@lunn.ch,
        davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
        jjohnson@kernel.org, mathieu.poirier@linaro.org,
        trilokkumar.soni@oss.qualcomm.com, mukesh.ojha@oss.qualcomm.com,
        pavan.kondeti@oss.qualcomm.com, jorge.ramirez@oss.qualcomm.com,
        tonyh@qti.qualcomm.com, vignesh.viswanathan@oss.qualcomm.com,
        srinivas.kandagatla@oss.qualcomm.com,
        amirreza.zarrabi@oss.qualcomm.com, jenswi@kernel.org,
        op-tee@lists.trustedfirmware.org, apurupa@qti.qualcomm.com,
        skare@qti.qualcomm.com, linux-kernel@vger.kernel.org,
        gourav.kumar@oss.qualcomm.com, Eric Dumazet <edumazet@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: dmP2noH03eIqf-wD8Pdu7766Tom4kVVX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX1NSxElrMu1Kw
 6m7AMdr1bErt45VpdmpXNZhYIevm94gUW3uGBYq0QXe5Hg9i8Te9oEdJunujbqPqJoF0N/epoIU
 xdbuZoY6Wf8seObjy8fBOelDp02wGtg=
X-Proofpoint-ORIG-GUID: dmP2noH03eIqf-wD8Pdu7766Tom4kVVX
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b110fcb cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8
 a=iTN_uy6KaVb--KMa9i0A:9 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX+m4H11rvfH7N
 WDfyRyTynhfYtpsv0SkgSKJmlb8HYjGBmrzYwiAcUPWsI5sjc6x9geRhvtaRY/xYDJMvkLLKzxQ
 3js/uOkecUZWiFP6mpJV9xVsLVv2jRZ1wQbus1nkCvMLtRvsyV9F6yXsr+bgxrw50nqBVmk2PRD
 SlHnQ6TyaDLfAw2l5mIRRc/79sB+7zxTJAeC2TYvv2CQtPRBpiB4m+ju+1NdfX9pNobl/gId2ih
 tsFimAR3MrM8+ljGq4F3r0q/A301TFLpqBi3pxrXBLQP8Fg6Q7w2jcxefcN3X6MAncP/iztvNGN
 5DMtdYgbBk54qMmls/Dvuwd4IWmxFt1jyWYvRzMTmvak7h7BW7YuCNpB8ctAd1GMdcL+6S3tGyS
 Yrfzgrv42KVt3cFqstxGhbM+eWMJE9mPruVYnsSbBjBVxOV8WS7c5R2+4PmFOxl0oQ8XbI3YTNr
 JTh3Vq9UgzPWzbNWXng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030026

Hi Bryan,

On Tue, Oct 27, 2026 at 5:32=E2=80=AFPM Sumit Garg <sumit.garg@kernel.org> =
wrote:
>
> From: Sumit Garg <sumit.garg@oss.qualcomm.com>
>
> As per testing the SCM backend just ignores it while OP-TEE makes
> use of it to for proper book keeping purpose.
>
> Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
> Tested-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com> # Lemans
> Reviewed-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Sumit Garg <sumit.garg@oss.qualcomm.com>
> ---
> Changes in v10:
> - Resent standalone, as all the earlier patches of the series are merged.
> - Link to v9: https://lore.kernel.org/all/20260702115835.167602-11-sumit.=
garg@kernel.org/
> ---
>  drivers/media/platform/qcom/iris/iris_firmware.c | 2 +-
>  drivers/media/platform/qcom/venus/firmware.c     | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
>

This small patch has missed multiple release cycles and not been
picked up. Are you fine for Bjorn to pick it up via qcom tree instead?

-Sumit

> diff --git a/drivers/media/platform/qcom/iris/iris_firmware.c b/drivers/m=
edia/platform/qcom/iris/iris_firmware.c
> index 21f57d37da18..ed2bd0e83797 100644
> --- a/drivers/media/platform/qcom/iris/iris_firmware.c
> +++ b/drivers/media/platform/qcom/iris/iris_firmware.c
> @@ -262,5 +262,5 @@ int iris_fw_unload(struct iris_core *core)
>
>  int iris_set_hw_state(struct iris_core *core, bool resume)
>  {
> -       return qcom_pas_set_remote_state(resume, 0);
> +       return qcom_pas_set_remote_state(resume, IRIS_PAS_ID);
>  }
> diff --git a/drivers/media/platform/qcom/venus/firmware.c b/drivers/media=
/platform/qcom/venus/firmware.c
> index 3a38ff985822..3c0727ea137d 100644
> --- a/drivers/media/platform/qcom/venus/firmware.c
> +++ b/drivers/media/platform/qcom/venus/firmware.c
> @@ -59,7 +59,7 @@ int venus_set_hw_state(struct venus_core *core, bool re=
sume)
>         int ret;
>
>         if (core->use_tz) {
> -               ret =3D qcom_pas_set_remote_state(resume, 0);
> +               ret =3D qcom_pas_set_remote_state(resume, VENUS_PAS_ID);
>                 if (resume && ret =3D=3D -EINVAL)
>                         ret =3D 0;
>                 return ret;
>
> ---
> base-commit: d135ab453a7400a34930bdda1ef4bdc8acfac80e
> change-id: 20261027-pas-id-media-7cc70fc5716f
>
> Best regards,
> --
> Sumit Garg <sumit.garg@oss.qualcomm.com>
>
