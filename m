Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798171736;
	b=SejLTg9MMe2scSvzlHXikClIBw689913dDXGDV2MmIWeSfqO3TcV0Tm8/WeJ40KxNSyK
	 aV+dV8s0CruYbrfdwEOJ/6p0mRaT27o7CPoOLJnpTD5Vm3n+HB14GFBkpp3UWI2J8gWg7
	 Dfrcl14SlLkXVcglLSsvMEoPzgqiQShxjqKe9r6dE4Sm2laIaegkKfMzuGRTSSONXdwtE
	 9BySRqvz55eFQTry4muhFe/gR3QCE03WF/4v7bbYqKbdgmY4gJJgO7i7/eVu0LoO7yD+Y
	 TK6pOZpSpr0lv7JmoWg8PmKaK9McycM+9XJZBR9j7tjrxMhijs8EiJXDolzdv5dGuQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171736;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
	b=1jMRXObrOo7BXBU0GfzIh//uMRgjlTBrzl2xrDaprx8D0qAK/EZJWzqHjtPC98ZydKo0
	 tPuEkJdjg267X1jnl/X+8eAu5gXlNNY5cPeSSgjK5mh2lKn4HsGjNlSRqQ4/8ea1UbIli
	 1OrsRwHbQCZKK6mQFVPvkmLtlcwzhZam96zg9DtEQyhUe9OvDWll2xf+C8ywbyQbOR16T
	 9o3LMJM9Y1sIyxQU4ty3vdRLhneg5X8rYhtBxyb+a/krTHawJXF8NdxiT21ZAJiTkSk+J
	 HvKMu4Hm4RJ6RkSmz2YSKpicLngjIrvnIgYxHiUdQycSFXSxzkQHDAsr7eywnEfFKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3mLVMqY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NncZ8Ypt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9987D606A31A
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 04:08:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9987D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3mLVMqY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NncZ8Ypt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41Xjf3195090
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 04:08:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=; b=B3
	mLVMqYE+UaiIku0nZmol8t6l1eToPgmIyUTMYaT+mkxhHaJqkNVZHHjNddeYr9nO
	wgWriv89RgliE6POyKsLt7hiLmLbzX2Jknk76K+DrBWMqttEwNNSWVYia2vzpS6k
	jKGfVhgU/d1Lr34OLyj+CP3jgGxfH7AuXjs6tVO7u6GjhkVg4cZ+0KIce5KQONAD
	YdegWnVp6E6V2UvJzbvI3dzI+9zvYQNze+WDE4GPJZaOGzVql5Zv9eEHRZdu8wX9
	mPrbrBR93GYmX0QWMIka7fPU7swQjwjmgfUiMCvpthr94xEsEsiUdZpkdtNwI+oK
	CODqDmM9PznHEztUu/4A==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wa669-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 04:08:54 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7c13ed6a6so43844237b3.1
        for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 20:08:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798171733; x=1798776533; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
        b=NncZ8YptrHQEajXqugxhLp+SX5OKHXz0kYAsaO12KXzEIjcvYQHmT4HdGueXWfmiCR
         3Fs1A6JG2aL+BQutUihJ+jbL2AMyJfXFaFOvaQcwhg70CZy24r1Sm2KvffehlBb4RVlk
         bAjBDv05oQkrM34AcJ1nLKPKMseNQkdmd0VN3Q/MrvGK+z4TUPf6C9ciIZGW0iEVE/Nq
         kSlGg4Wr5FfkBC/roPFNq8o62vahMmNz/HZcsVFqc62+wTcXKoyxmjBCF2BKz0ZskXSh
         VP6Yli4Hk4jYu+ZunRwOhKLMpExOIFv5qpbWYh3pxd+Woum6+a+SY5AHOQTJ77KxtmHT
         T0lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171733; x=1798776533;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W2+xHbKS6KNJETDOJSilvRSB8AyDJYeDCmrftdMNzg4=;
        b=L8G00wsqqZVHbQXqmZYx94vUHHeUNuX9zFZWJ2BRuWib8u7izntE0mkHI3xcGwnoZ8
         xPaiBWONIDZ9FX0lh4c8D6Uwj4sCCBge2iPTtuVqMkQW6S8aQGY6VfR+54eTmHDQByLU
         XyReVEAqwcbcrkByqyzxF7m9MMjcAG2YqLTvy2MCiCc2+xx3wXx1+QdYoTL/jWJ5Loiw
         z1Jjjg1pF5UlIbR7AFQWlXZE7oAaIj5S10zr5SId/cXv68j4OxgzMW5hFqtnlo5MSltF
         XPMKTc2MICyQZV+1ooY6mkGsosXMpp9XqCwEVGBBAEzmYNDXjX5thbCfqYXtqotg6WV3
         SM/A==
X-Forwarded-Encrypted: i=1; AL+hErEYc7fvH7+80AYR7ebIyGfFLcOqYbmn/fdvWR2vV6z220Lx9obMLuZ8PQEV5/30UZJrVfuFjJ4+xFR+ug==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4Dkor7VVirocffLP50g8glUhx4VsQqxSsnAEBRsF4qWBSEEoK
	PilfPv9sabaCPkq6UFBmf6evchV2yFA4KuYeA2yggHJMM2rDXey2tMVdVMahu++B0W+MGbszoLM
	L+f8/WsGjwSUugyIExIRHEVTgzSAozf17xeQGDeDIyVPyx1qfW4sbe9OehMM5nBlCIw==
X-Gm-Gg: AZFdTZdgeXtyYFeOu0MKv58DizUPyir5VgdCCNzmVYaaUqQdEgwbN/kRr1sO4hmB1zX
	FeSJNCieBA0FfYLuCodmcJv+acZJMZTY/PIK7AWk5kCVzvKe66EBlb+ue7Nb8Ebl2L9mkkxgO2E
	PXi3Jt4UTngvUNQmO21NkH6NOMlTHly+jhNMCu8y/D7T7ClyiSno91/9vo/3Png7sTBwYt9HbHS
	8Q92eg2htMbNS01b4KMglFHsjK3B3SEHE+l+mXnDZeUlaF1VdQSSpOBLCZgy6WrlNCmbQXTJOMW
	dFJPje5y/V0wJe+a7mSSWU9E6pTfF6dWp6Vnbt+by7cuCvizrJBcJlTn3qb0Ohhf5/cCpDgMPeX
	Qg/AgEUpDfBRGPBR0stoTrEUq5pBe/Fycv5j2tY5j7+xf2L/M/CRDhBUdU9BVeFZ22qcZRmB3IP
	6w9QasBnoISGKTHtSOOPFij0HOgT002Rdx8QHEAHP/Kaz+HgjnXXkuAfw=
X-Received: by 2002:a05:690c:c504:b0:8b9:22d8:5c73 with SMTP id 00721157ae682-8b922d85f98mr31919957b3.12.1798171732812;
        Thu, 24 Dec 2026 20:08:52 -0800 (PST)
X-Received: by 2002:a05:690c:c504:b0:8b9:22d8:5c73 with SMTP id 00721157ae682-8b922d85f98mr31919847b3.12.1798171732270;
        Thu, 24 Dec 2026 20:08:52 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2ed0864sm84996307b3.26.2026.12.24.20.08.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 20:08:51 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line lookup in buf_done
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com> <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:08:49 -0500
Message-ID: <179817172957.40631.18136805511450976821@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: lHKXQAJZUEeOixwHuhcZ8B-wop74OTDj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxNiBTYWx0ZWRfX0UpkXsHk7ZwE
 lalJL1LBI9yb0+4qahKUaMLy0uPADCt8uBt20G3XsAMDATMUpOk511ZssCZ/liLe2E3NaFBk8O5
 Z9RpzzuCnQKDxnrPLKcxvxnspj4genE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxNiBTYWx0ZWRfX3Yi+hm1qyVDB
 aMGPjbBqmkxD96dfD0WZxKlIp9Jo7E8h/42aEqAFvv32MwZIzbxQIaAL36P9MFM5eVY41Xh8lMN
 bcDf/NW7yecwaJKK+HQnyIlQV4lV9CER3xR031KCGCjyf572fn+5L8FaTECTPtwmFUCeS1Gg8K+
 sIujuxfuj+7PJ/IicE6K2WVtNZaDsdTMA3HQmoCaALawQ82DmrL7qMCbEw0elA/HtVFYroUaRxd
 H5uVGczfEjeuvvoXl8Zc+uJNkG4s3dsgRVwqNW/4fNmsPjqNcFbYI46MmlpX/3NMOtQnKXwmYMg
 rIIUaUcPNhqGqkTzLgyR811xbL4CClX5HBaKWWH9VmyQSF4k9vWBbICNqycBXISCC/gCoU4Ttxu
 xX2d18ImYCzOuIcOPtXQROI2JisIyWLZr7n0QO5DjFp9oQZ7T1YZPJHMqYZBmx/nYGFc5n5FEOk
 /uafDhV5loTZn6PbnXA==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2dec56 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=9tXNMWR2cBkxS_csEIwA:9 a=kA6IBgd4cpdPkAWqgNAz:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-GUID: lHKXQAJZUEeOixwHuhcZ8B-wop74OTDj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250016
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

On Fri, Dec 18, 2026 at 05:14:38PM +0800, Wenmeng Liu wrote:
> [...]
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.

Stopping a stream in a loop on the Lemans EVK crashes next-20261221
within 300 stops [1]. With this patch it survives 20000 [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com>

[1] https://lava.infra.foundries.io/scheduler/job/750517#L7291
[2] https://lava.infra.foundries.io/scheduler/job/750488#L7409
