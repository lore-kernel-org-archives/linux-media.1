Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595111;
	b=gJd7XLqkWA4jPqCle5xsIrzU1DuoGMwJcFH7ht+jdCwZO/48eD+wYg1fMMxZd+nDEGJM
	 yWl9Xt5WmgyDJQk4ss5BNcmh7rR6bATue+0xLt5hXIPD+jNKInDBVXFo5iBaLAUol5tzG
	 jdq2bw5S6VQiosTvJNQ1G+RJ28/5opsactz9y3mK3kDbIY8Q7CGy1F1yq9gkZDBsjSTHs
	 0EGlDNUeY+M1MuVRdTEe6ssBCvf2z8wEz0lC5rMq2wN3/izLgH669F7YdzdDf8OA4MGKK
	 luPs3dGJ3lPry+q3hrzTEPQZUQJ5t4P3pXbu56tzVJ6nh2GzwJzL3kZPxMwrHUhjzPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595111;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
	b=UFVmBjJff4elUr5gRXfhLPsDeT1ZyYbyDxG6S9cqbSis2xKOmEzTexKszZtfrJMhcEWO
	 45ETzujm8SzmERgqWAQrLl8uZb+WaLH+ryu2wOYPLDW/PAZqzohokwttKdnEaXY0Ulc5E
	 gbEzFTbHevXbOw5GUWJvQHkNu0zoplt6E01LQOp7SciNSbZ4IuSSPWtDcnwb69KRJLR9a
	 sMCd+jBNaOixem+jJpx8zsBErlJmbiMVl5xGUoq3AIRjafJX+n972R2GEMRht10YylfMf
	 O5LP5O9PMcnFdBc7/htG4EVfv19R/25YQkl4G23oxV0l4VVIaaobEoUEb+r1+gqIiYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNi07IoE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DlEGswar;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E48606A32F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E48606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNi07IoE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DlEGswar
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsvN2075079
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:58:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LC8XQOjbC3HUw2y/Sw5R1F6l
	DoUVcy+OQ0qiQe/SKC0=; b=DNi07IoEhi7L7r+G2/rMQxb7ZWMMn0tu5gD6BMPx
	KFJtuWLXjvdA4uknsRPfPiQFYA22X93yIX7t2bjJdPAjwHaCoSTjLDC3S9IAMy9P
	MjXZkEC7KXQe0FAn7uxh6tqNcyHdxC0V0ho6KTzaUqgUfCk0aiTkMpeLYB041O0A
	yzWm3EuGIlV/XF3Re3SiNGh7Zc2l0puodwBQN7ViI8/3zAxRtlOwO9YQXALJTEr0
	9hDKntSP9UYhJrHY2arJSyNAuFW3RPg0g8ducrwfl3WJ93MpiZnL3RKSwKGWN0Uv
	NZjjgYsbnf3EMaI1FzJrybd1FjFRGZVVmTvIcfNh51bTcg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum5a6ta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:58:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-946038e22f5so455347685a.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595109; x=1798199909; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
        b=DlEGswarupTD573T0WQRUzB2sRvxkXWBtn8tV0pd/TD+AH2m7LPkWB7Ckl84jaigK1
         EdDrhN+YbOzwNLI4MwAZk6JricgmdW5cdtORuamCwh93LEAm50miE8TZwwnuvTdzOo35
         4rMxOwBryld4dXzd+36z6CzOD09BL/BlYRN8Ifr74Eofmmvck4FRSIO6q+0DyPHSbQez
         /ynKvZ79HQzdKYJj3zmvwwVXf/Bk4TjtgcSFPOmHrqtx/QEauozYvKb9hSLEiZbjSW0N
         xiRj316pQhrBnlL6hDLj/w/EeZX1SvrAq0iRUjInlx6cOxUuChKtL5sLKr3UUChHsRb/
         bSxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595109; x=1798199909;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LC8XQOjbC3HUw2y/Sw5R1F6lDoUVcy+OQ0qiQe/SKC0=;
        b=SS4XG44dzauy6FLUy9Rpth5FkrW64UCVhs0Zuf7ApUaba6ZXIcFyFB5I9CYR5q1Bgr
         PcJpMMYAjlNC0bKp/m5UFHXvjWwFOoTRZZVii4sLTWiSl/+sY3TXAl8XgBuh+w+CvNAW
         NOVYsB+pTIGtXtVCa5fW24v5zSusghtcAwXDs7fAAobVlI0tln7mRlAub/bhcSCcFPg3
         la2z8yBKUhbqU/sMqAdylk/ff50fiX1a2DQkDiGF5kXEhUavheTMXfl9QDiuCt3UNind
         3iNfBVcgvGha5vnk1EC1BKq/pQJDEAoIBc2QtCRJnMyrdXt/YBvQ2Y8AOwA+vAHjGTmn
         1Sqw==
X-Forwarded-Encrypted: i=1; AL+hErGqAPr/Vs+1nfJIyvIiTW8sqj30g8e5H4AXKXS8kUIHWijdzJRhh5w9bOO2GsxAM9xyx9eQ1hpfaHAJzA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJkYkpRvqpjR+eDuYIF3552ngsdtqjXQoVibg92zUla/L7l68q
	B5Owd5qNcP8IhT0qG7zrtxN19fzCZIYmYeqHPpS/MEwi7n1kXJogau9Ual5GHqv1LfWYXsbEmE+
	EReLYli4BNmqW34B7fRvFG6ZbegF+COdMQ/t78ZcV+TLvs5e0B3Oe8oRxWmcmRa6ZlA==
X-Gm-Gg: AZFdTZddINZxQsXoCosjFtSOxGsG7nxewLQtDMXKhvti8ZHvjlfHjKFEIaTvTicxOlS
	SILFvVR0oSyuM7WwEKSdQJW7QTBIRgThSgFf3NqBKtA9h1UTWaoEOlyMaQ+x83Y4HPB8JmrSgD7
	w0blKbdEOeycEfO/7hH+G1OFJ0mQF6QkgX44rHdraPBDHRkJhNMLR0qqxWQrDTa/gR0h1D66Pjf
	5gZNywz0tdv5xSUCnvRY7EgnyjRiyeRA13itcKzm4Ff5mXSfWiWVNk+dhb5bqXkJZ4OCorX0Zwz
	7LTgdDnFSCMcXqL6ThBiT5K1bObvy/1+UqFKV0sL+Y5CKUMwBlXKo8ste+6935ROC+blCs1Y+Cs
	GDOri6CJZnNDj1pxGYuhWZM0ZDafgILdg5+BCPbmkLV0cr+04ixsP/bC+8pyH9GbSto48926NtW
	2vvUIC6SGYq+zo107AgC3l8ygJUJHGZ4DFLs9okGye+EW+3uRhyB1AUoOCQ6azdMDyKz9L5D0W
X-Received: by 2002:a05:620a:c42:b0:944:2e2e:69cc with SMTP id af79cd13be357-94f12b9fbb8mr932610785a.49.1797595108976;
        Fri, 18 Dec 2026 03:58:28 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:944:2e2e:69cc with SMTP id af79cd13be357-94f12b9fbb8mr932607385a.49.1797595108529;
        Fri, 18 Dec 2026 03:58:28 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb95f581e7sm10464501fa.9.2026.12.18.03.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:58:27 -0800 (PST)
Date: Fri, 18 Dec 2026 13:58:25 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 08/11] media: iris: boot the firmware without TrustZone
Message-ID: <7w7bsfi7hkghrnfjksjk5rx6eas2l2xjzt3dehdlagrxpqacfu@niarv5bbdxrh>
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-8-2600d5dd35b2@oss.qualcomm.com>
 <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b1a6ab31-2cbd-4edf-828e-648c63741e92@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX5PPyfwwvRhFG
 wBIa3eS2XjZoCD0L8wvXT7T1h0Vc8MCMuL6nwld08Xr6p9xNcKB2J1iz1KO02D7LhuO7y9Jv/gS
 VMtDadKA7onkjRvzGWbNoAHQuRhGwrr6RkFXloUOVB7QgPt9zDrnFdYmACPJLu29Q6qSol8zvKl
 oblGOQotPcCvzwuxBRpKYbzUY1d/xAmtN6YMozFP7UfCQwXGnCTsatLS0vdBDfrVHqV2Zcxjjjk
 2HI0B5NEY3H2zEHuA8fCOMXayFZkH+7F+l8Erhl179z3uEla2bSGGfWCRTlQ5GHSAvx0FzmxIdV
 k+XzuNhGFmMp/pirg++qYrNogtfi+y8qJJD2XJjdYAmAUQuAHTZi9w4688hphwfYRZUbOXq30w6
 KwM/dM7NprlS5KBRho6/j/GPbT8mhbQM6WUtG2FxSUIN85qBRycdELJu/ujY9yieJwoONbT98vA
 mkpXf0D+nK+KXXYRSJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfXwSAIknn402YE
 e9ZNuf6d9pYfVohxLuqbKSyfeO+RmKIhH6ft/w7vZMEendfVv5VdjUuB6Yq/MLVSAa+rjlWpVA8
 CZx80VC63gQT4ssJ1Nj7J/kFwrmez1k=
X-Proofpoint-ORIG-GUID: GxmnWBKkUWHYPguSnAg3-qVz0HSu5Xwz
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b251fe6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=7xvfk6xIyVwDMuB2cygA:9
 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: GxmnWBKkUWHYPguSnAg3-qVz0HSu5Xwz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On Fri, Dec 18, 2026 at 12:35:11PM +0100, Konrad Dybcio wrote:
> On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> > On Chromebooks (the SC7180 trogdor boards among them) TrustZone does not
> > authenticate and start the video firmware: there is no PAS service for
> > it, and the DT describes the firmware's own IOMMU stream in a
> > "video-firmware" child node instead. Iris always loads the firmware
> > through PAS, so on these boards the firmware never starts. The Venus
> > driver handles them by loading the image itself, mapping it into an
> > IOMMU domain of its own and releasing the firmware CPU from reset.
> 
> subject: without trustzone involvement, perhaps.. or without PAS
> more generically speaking
> 
> Also, this one should be placed before p7 which changes the default
> driver

Indeed. I'll reorder the patches for the next revision.

-- 
With best wishes
Dmitry
