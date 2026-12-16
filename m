Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457698;
	b=gO/9/FBEbni8le5DOgjPfuojDU3DPchLpqiY+QI6Iof3VqVF+1dDNmJALHBI9Hc027Ph
	 4MNKojtYZcGPh3A5si7G3kOaeLd30wtICTLV5jvdbcMiI/EXsssfMYF1h6mDwiAH8Knj8
	 n0bjLSOarmNyiYjDcvW9JQEyYZRi11fH2x37BpNFyb3rfnRm+Dd698xMvP7YvgvRsi5Ya
	 q/Vf49FqdLB10tOnHmUUJewKZJHBjGCZ0Hf4RbhmloVfZzRfS24Iixg2udB+6HiuKS35Q
	 C1MpV/FQMHkTcfxs6RdhMeDT3KlL/rj/i9ulw2lszSnmHX6F81murJ3y+E0sNOqaJkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=;
	b=bFzMuFUc6+Bp2fm7jdrKYPfPR6oWGW/MZrEogig1ilkyVHWoPxv06Wg6/WKsSDSFFY2E
	 Sxt2T4nCcr4U3aV9LYCvegxR+kHkgufm7CJCO1hHW4R9egDwSwk3peM8x+rezeEIbQseX
	 eB+uFwdXIqY1ASU2GIfRgfKifkHDLtZDj2FITalkmg6O2cwW3hNCz4sQUFAfAIqD/zIlY
	 tsZVXXfNJWnvxRaQh9nEuAMXaIELFj5G+uXP9e9rJ3eFnKZVY/npycpkZyjuy9mmPXDp+
	 EQJUhltm/1KqEGvNL9YfAxXRWmNGupOQJrlvz4++Y4TOZSnyca6+3lNPfXwq/Wj+UVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fh4MyT12;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="aU1Pv6/7";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81792606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:48:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81792606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fh4MyT12;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aU1Pv6/7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6eCJ2540260
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:48:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=; b=fh4MyT12ypLVickr
	uRaetDQU99bj5DcgchJ51ytN4ycCWG+NCTubzfauzEiWDLHNaMIhU9l4kiy4fa07
	bANCHNWcfo7M5/Kc+rWiniRlWfctkZNN3QCvU5mQXtgQLuuqQ5UAVPGEAQDZmFs7
	zcq/znouJ/NtUD2soEDbbY/3CaQmDm4l/shAfQziC8oj/sMVZABDPrbSljd1dHQq
	V4navQkrGJU7VfTesKmEMUgAMsypyTaJZT6SzjSrl0csJOhHbEJUAuZozGSAQUNF
	Juo14zfhp7azRKtn0UYLT8K9RSkUdBulktd6h9KW8Ff4YEOpRwcC9J2L2g1QrpM/
	083YYQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h1vmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:48:17 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-544019b1831so2534021cf.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457697; x=1798062497; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=;
        b=aU1Pv6/7Ud4Qkzd1AboVhlzne9Say2ka+PcIZhSgA+sD3Nub21xMlbvSJBmnsTWYT/
         v7WR9LrlLpCZrtGPHh4yNfGoCoa1kJN81ivzHJJUWljUS/paieSptOZkEaEK77xpP0SS
         Z+Vn/lE1hb6TxEsv0pTGBCAcKWKSS2TQBk9gCyk9Ys2jQYggXHWcaEkoS+6eHPnqS1sg
         //Aj8LH16zRziBkcgYoGeT/zMoLjGtRGrrPohmogKROZPRyeXVoMZbs9JHEwuKfLtIbv
         N+nFM7rylwp2f+gZnbaPmTaMM9mXmUR1ihudS0o1KxW7uueneCBO2CWTMvnOTXEJNiJG
         6kYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457697; x=1798062497;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9vJWWPEYSZPCo+vMzTagZoadHS7yd0cgJz5yQIAxck=;
        b=PG5VNSjDQKgRubyg+YRXCSentawwJUa1k9eSDQNUkGieqAkuE0zTR3xr72GFyDyaKT
         UhpKysmNr5ZmUbEpvIWcVk/yB1QqGDDkk+ZrToUbhUP6m1W7EOQVIhyrI2GqfI4TzaUf
         fAXqqjWXWlV2eQ4pNSPk9KooPV9NITJmFedijhOkTgfIAeSaRidCLf3yAobdrPjaqHb6
         C0MR0f6hDHJR9cD+enPIlA2TkiwKTVmQFlgx4ytsuCwL8OknUJey8RjPFOF/96PUoyO4
         xrtsHln+RgRgK4MxXsBWJFOzFRi/nBmJBEyRkbaYv6bpqW3OWL5AMSl86MiY9SAadXGl
         ycfw==
X-Gm-Message-State: AB4q+uEI9mgBtzPEo8VNLlDf+NfAIGXe86ERqIxbvAgoumEp2E3Ed35Z
	y3q6BjRmYim5BblyS6fDkv81cwfksdcQ2YSGuXjpjrrrnjamaz3RPnzFChMmFu0Oey5W1wzZW9x
	Z/55zO242mIZKtlZmRq+Sc/EChYeysKAza1+vzW2NEmAF2fECEFBLTfNHCE4mt9FAYw==
X-Gm-Gg: AZFdTZe3lPMztHjq2o05Z2A3xxC5NoCAqwDy8LP4SMHNgv/NtguSpXkL6MV7n7+kl7E
	x+QbPLaDlPFbpo9mJ/D26NPSWk1CqaNDWPc0CcP4HQKI2J5jcdKyY9Jky8HlGtbRcXcprD4Bz8z
	FfU3HjMz4ncdc97/64T8vZ4oLtMaN4AxMCUlP/uoONCPqJe2Z1fSUncSbvlfhP2gw6xj8g2dMI+
	lt1bA8aawK1ozsWoXTVPIewFtmJQoAMcGNcJkn9YpmWSywDQLkrjF/4h6NMCbFTNigfs0IF7jmW
	5y3bI6CIsS/GPXrDtXa0Ou/1vxSFylaeCwotvPQmJBlCVdJauDseSJJAy4Lk5Rc24yVIDIYUSaM
	kEkZiQfB2/80QYxuNvgAb53tRqJTKykLKTRTzUwNq9gjOviPnE4MypsYyXMULlRK81tHddPx/Jz
	8KpwASZyiBoNn45XmtvKYbFiEZ6gmzgxtr+BNLOsB5f8DwESbjlDdQ8a55m47KjdNNMrturwNNM
	9Q7Cn163ABHTc79tTegwaWLa5F7O11DezJbqe+BoQs02ic2yIZEVQY=
X-Received: by 2002:a05:622a:8c6:b0:55f:e4d8:5b1a with SMTP id d75a77b69052e-5603ddb2f40mr74297621cf.28.1797457696560;
        Wed, 16 Dec 2026 13:48:16 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55f:e4d8:5b1a with SMTP id d75a77b69052e-5603ddb2f40mr74297251cf.28.1797457696034;
        Wed, 16 Dec 2026 13:48:16 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064da863sm2130372a12.35.2026.12.16.13.48.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 13:48:14 -0800 (PST)
Message-ID: <991101a5-68a8-4513-8f78-505b621db0ee@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:48:12 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 3/5] media: ov8856: Define system suspend and resume
 pm-ops
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org,
        Babis Danias <b.danias@tutamail.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Charles Drolet <linux@cdrolet.dev>
References: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
 <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX33rsvsTFlC7E
 E4ftV04UiFquV/Cil4/9GOZGmWqcPsGGDX6rEfJ3KmiqQi9H7Ij2I5hpNxssOh5PC/RUCzFKl5i
 Ot5ucv4h+ibjCkdvwKNEYm7k9cxKCubyHXCv/CnyFPKIN/om1thfr+zBgzcqmzd24Z0ANeHUDQ0
 HvmrsPPzL6nH+7Wy0clcoN6rAGq/qY4ms8ZdhzbPzAF0E1A4ywz3iU6OabuCfw05Q27oXXnS8ET
 /Rvmi2vFFlfj1hUZLk2JTqjmegT82IoAFYe9doMJer0eigyznZP5z4ctxTIA/wfRmVnbiHdOP5a
 IlTZs5GYuWLUsWb9v8zZRWOBnRq/j9fcuDYWoa24ors6/wyiYlLGIml1BAoSK4pTb4PGUidm0rs
 WMaQeLqGaRVWFssboH8xyglowGyXC+1Y/XIBje22PATc7lynON4t0GWW27YEaVdr43Sy2G8tVU0
 q+y+sCGZ4qmvTjAioYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX/cGVhHGN8zCb
 kqPeJ6jdsUNcB3b/Vvjsx2LM7inhwodFjdRsHciDvG9doldDqhaIwbqFHy7VCScQYwcrvo/iy0j
 CwvUjFihptuKdT5lxUsXqRc6cVJTR5A=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b230721 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=opkI-JdcAAAA:8 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=xPxvtHpGmEoG7l1Bo8IA:9
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=Ww8VKtPN2Pdc02dhIGwG:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: wg-L6B1FviRciof1NpP4xbVHbgKiYA7J
X-Proofpoint-GUID: wg-L6B1FviRciof1NpP4xbVHbgKiYA7J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Hi,

On 16-Dec-26 22:36, Hans de Goede wrote:
> Currently the ov8856 driver assumes that the sensor will always be runtime
> suspended before a system suspend.
> 
> But the sensor is not always (left) runtime suspended during system
> suspend:
> 
> a) On a x86/ACPI system with a VCM the VCM will have a runtime-pm link to
> the sensor device since the ACPI power-domain which also control the VCM to
> handled by the sensor. This leads to the following sequence on suspend:
> 
> 1. The VCM does not have a power-domain itself, nor a prepare pm-op
> so after prepare() its power.direct_complete flag is 0
> 
> 2. device_suspend() calls dpm_clear_superiors_direct_complete() for the VCM
> this clears power.direct_complete for the sensor
> 
> 3. The sensor's ACPI-power-domain suspend() method gets called because
> power.direct_complete is 0, this method runtime-resumes the sensor before
> calling the non-existing system suspend handler.
> 
> 4. The sensor is now left unsuspended (runtime-resumed) during the entire
> system suspend duration.
> 
> b) The sensor is runtime-resumed at system-suspend because the autosuspend
> timeout has not expired yet. In this case the sensor is kept powered-on
> during the system suspend due to there being no system suspend handler.
> This has been reproduced with a modified autosuspend timeout of 10 seconds.

This whole alinea starting with "b) ..." is a left over from me copy and
pasting the commit message from the similar ov5693 change. The ov5693 driver
actually uses auto-suspend while as this driver does not so this alinea
needs to be dropped.

> 
> Change to using DEFINE_RUNTIME_DEV_PM_OPS() so that there is a system
> suspend pm-op defined and the sensor is always suspended during system
> suspend. Note that in scenario a) the sensor is still briefly
> runtime-resumed before being system-suspended.
> 
> Note that if autosuspend support is ever added, the sensor being idle, but
> not yet auto-suspended at system-suspend time is another scenario where
> the missing system suspend pm-op is a problem.

And this was intended to replace it, this can be kept :)

Regards,

Hans


> Using DEFINE_RUNTIME_DEV_PM_OPS() should be paired with using pm_ptr() when
> setting driver.pm, this makes the compiler optimize out the pm_ops struct
> when CONFIG_PM is not set.
> 
> Fixes: 19ae6ba57f88 ("media: i2c: ov8856: Drop system suspend and resume handlers")
> Cc: stable@vger.kernel.org
> Reported-by: Babis Danias <b.danias@tutamail.com>
> Closes: https://lore.kernel.org/all/20261104-ov8856-pm-fixes-v1-3-1958b730ce66@tutamail.com/
> Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> Cc: Charles Drolet <linux@cdrolet.dev>
> Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
> ---
>  drivers/media/i2c/ov8856.c | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
> index 8e5fe1af47bb..f7a36c295c83 100644
> --- a/drivers/media/i2c/ov8856.c
> +++ b/drivers/media/i2c/ov8856.c
> @@ -2458,9 +2458,8 @@ static int ov8856_probe(struct i2c_client *client)
>  	return ret;
>  }
>  
> -static const struct dev_pm_ops ov8856_pm_ops = {
> -	SET_RUNTIME_PM_OPS(ov8856_power_off, ov8856_power_on, NULL)
> -};
> +static DEFINE_RUNTIME_DEV_PM_OPS(ov8856_pm_ops, ov8856_power_off,
> +				 ov8856_power_on, NULL);
>  
>  #ifdef CONFIG_ACPI
>  static const struct acpi_device_id ov8856_acpi_ids[] = {
> @@ -2480,7 +2479,7 @@ MODULE_DEVICE_TABLE(of, ov8856_of_match);
>  static struct i2c_driver ov8856_i2c_driver = {
>  	.driver = {
>  		.name = "ov8856",
> -		.pm = &ov8856_pm_ops,
> +		.pm = pm_ptr(&ov8856_pm_ops),
>  		.acpi_match_table = ACPI_PTR(ov8856_acpi_ids),
>  		.of_match_table = ov8856_of_match,
>  	},

