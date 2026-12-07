Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634359;
	b=haCwbv9n7F1YJWCrDWgXX4n29Mvo9KmKtrUO5bl0f1xxsfwKkV/p1rghh4sWbHWQ2/+J
	 J+lxQVbW9ltWqlIaoZug9BGJ43ae3bm96btnpGLx+LFIGCzTMVP4sCjocrtglo2p0ddmo
	 btcXoDZNX/LLPHJ4lq4E9Z91THLlTnY+lrAaqnQlHNAAHijriKml/LgRBpPN/+JP4zv0L
	 /XCziqoRjBt4Ubg5I1j5s8/zawOdyU7/u0zw2ryXBRvt9cTeP5C/TYfZQPAM3QYeSyYvw
	 uVRoDLHM+lqrla5Iw1FX37+nkEOixGq2i6bjI6XJ2ZViciRMz0fJuepVOdERtH/tYhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GcFY6NzsH8bWrIgPgvWW4be0uE/7jFVi+y17NYYM4Lk=;
	b=jtzPjs4ojK0DuB+QFHHL0DLEJE7Phkd0n6/791LBD7teRE5ZYuqbOQOIeF52y/5OTbhx
	 q9qPw6M0hZgVgCZ5KDNQhb7c4Zc2YBc13psDgkpLP0Ysgdgqcsd0vceIFmojguXHzEiuh
	 lTJVRuz7Y3crATdINqFaR55ebnCTTtCnjjmBrZTzS3rI48L0oWANSt9OuGp5QH3ZdLw4h
	 4NOytOaFbnONSlZprziRvUwjKkzhe5W+x/AfTLUrNlVvlvrZll8c7hN6wx59s37rTtJRl
	 sZFSB6CSa4st5ubF2j1waqjDmBIcv7R5ihwa9mZoErqfXpo6WkaBeyaCilCTX3yfzAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CJblstjW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="kNGS15+/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBE1E606A31F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 09:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBE1E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CJblstjW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kNGS15+/
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jujM2933041
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 09:05:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GcFY6NzsH8bWrIgPgvWW4be0uE/7jFVi+y17NYYM4Lk=; b=CJblstjWj9LJgpW6
	2W7B2XouVJa/GoTxCiDA1eqrDolIJcwEi/AxZMkkEsZpfVxMFadRbglCTCjPAFGZ
	38AbmEhxgXhw5NMrAKmL0j9e9e4ZlwtxIQIf6EX2oC3cNMoPwMG08U5utbeCnX3k
	7GKEKnDuG4J5AdAFv7/uLJQA4on9bUgCu3G0e08LPepvaQTCSAXwAlp2B9by8EZu
	umoy6ZwnR3LZkwsgsuSrVUenL6wFC76CGMETQhC6BmmGMaqjvR26nLv3+VUPEN79
	iWtS8ZRlBwIO03BpEnjj/AE3Hc9/j72cKbCsiT2CNGlpManE+ZULhds0IGbA5Z5l
	ynT03w==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6r4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 09:05:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9460411fce4so47519885a.2
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 01:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634357; x=1797239157; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcFY6NzsH8bWrIgPgvWW4be0uE/7jFVi+y17NYYM4Lk=;
        b=kNGS15+/Te7lodXr1mHUszDdA+IhEH2GjSp3RZJFJyyYlbVOYeMjlr2IPVw4GXA12A
         DPJg2vhmJxB0FWZ+EZf1g7asrDnV6B9Ev1GKpqCMFnQowML5zsx2nBk1/h/Jzy99YexS
         2LPyAwYxrJDQKfh9HaC0ztmTQbXNZJeOs5A7T2qH42yG7AqOe2dSypkIAcQN6/WDAjv3
         ZazA/aysz7sM5x7U8Dtae5su9FZ5fCpD3f+yJe3NzELWY2pa2ZPeZOKCakOM5BzMkPyj
         8tmdQHQ3+/8P0m9inQR0Aun8AZgiE/qCypJUoN1fPUIeYFISV4bNVIRra5X4jj5yOCAP
         DqhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634357; x=1797239157;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcFY6NzsH8bWrIgPgvWW4be0uE/7jFVi+y17NYYM4Lk=;
        b=wUcUOHE/yoWJzirWXGi+lgTOdgS0KL3uWP7p1akdZPV9/I/H4mqUHDPO03Z3g7sOi1
         EGCdy/uWpLvgLEO95qBOp4fgwvOk8M8Bi2/dZpidUT/OZd53rm7WqWhzW+INfvdOGyNC
         JCdUV4iJdvBFyFp3T/nSMmpjomCdW0Gedwt18kANzbUOhl5FeiAPdJsQJJJ+r0a2is/L
         NNrAF1bLFMC7uK4YqWgNgTGuNiK+RtWnTOfvpnc2RCu551bPGUH1lKLxkg+jsCPaZGfP
         K6L99zcVkdT7xtK0HW/afqSUaMN1sJzsW6eu2EPsXhsT4XssPSUsMm/QYa8BEhYBSTcY
         WWWA==
X-Forwarded-Encrypted: i=1; AL+hErH6Dh/Vx2xwOpqJhi5CfOJDWu3O7jozltu6/Fv5BjVGVyqh6nmNxvJxGGj0I5ioerCELAdYnRNaIjaFpw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+fnNd6/nSFC1VYCGHNL4+aQEQ1KYPHdvcF0oQzB9UE59QDWRTZ
	j21JvtFKd9Pi6YqelKk4YbAJp5VRdv6IbqwcOZGORr5bypGta9NzrCo9Tjgd/WblnC+SD7CGqBt
	qEVr8ws9EzPKezQ0hTQQs7G/VzqNn/06HBofX1igPDWbmneglNtTnWfCdi2SLpEnF6g==
X-Gm-Gg: AZFdTZcW1mcDHGaO2JikPr4VoOg5gpAUgajV60CYtTINVTTd5eWfFTJRXQOnXOK4r9D
	O8yGkEsK2NiRAXr+f3PXeAlYzVQpWRt7hP8NLaxOEO72bs9E/Fj8zz07qsZeiMQxuSEaJMzc8fJ
	mCUqtgd9NrGsgaX5cfl92FrQ+JVPYZuABEwT6XKuMvgnnnD4sudS5qmaXPQfCSfG0/MNrMjmYev
	sAt2UVXhSeb10Yir9cnLmTtXS/T00I2822unkSwIFUlM7leV+AY1/PlV7uxlzMv2M2KajyP6d7Y
	Rlah18Unv8NeEKXBD4uT3v98e9nBxwiOvTGe/6fcKOqgorJuO2s9dpHamv7JCti3gGg2XPBoigA
	sOAifPTmhjXj0NE3HhyhLc0ASMzGO9C8id1uvToIYalAjQRxA7+upQsz359mzq2sLKQEsgA==
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1202304285a.2.1796634356902;
        Mon, 07 Dec 2026 01:05:56 -0800 (PST)
X-Received: by 2002:a05:620a:1207:b0:949:7642:6de7 with SMTP id af79cd13be357-94a8e256de7mr1202301085a.2.1796634356310;
        Mon, 07 Dec 2026 01:05:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm406667666b.59.2026.12.07.01.05.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 01:05:55 -0800 (PST)
Message-ID: <3f3072bb-04ca-4be5-8b7a-7008581396e5@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:05:53 +0100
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
Subject: Re: [PATCH v2] media: venus: venc: avoid modulo by zero when
 computing B-frames
To: Shirong Zhao <shxzhaosr@163.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>
References: <20261205012440.140-1-shxzhaosr@163.com>
 <20261205014537.19-1-shxzhaosr@163.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205014537.19-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXyWzibsBMEr7E
 qYjRJDL4EeNbneyS2B6zLWD4v+fCtDnRWQwkBniIvHv6bo0oGmAMNK9yWmc29Q7jWaOtTHE2UKZ
 FZPwF4oZ9wgbnNYBPEzf70LGJnSZ4+o=
X-Proofpoint-ORIG-GUID: 8vHOOMtG0Hk7tIZHHWJ7NvJXhuCFOGW7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXz3K00wj242QW
 H65K6l6CCqQza9/fhL9WUZpz9EnZvWxU1k+ZM5ouuyl1oYl3itmyhry9NbdTz7RZ384LctH3k08
 pqu5BEjUeIe1Ar62fQqXRO/zEk2pHxubFKpZcqjSiowMHn1Bx/r+PdXq5XpTh3AADO7Wybhekjv
 jttFFfN0EIaW0sE5urkSXVRtI7sgbJ7J+XUQ9sqXNVY8GmXfGxq3Rq/At9wky6GPoAThl/ghsGW
 pIHEYpZPZs3ekEVlXOyfIqNb/1kjnxrrkvHENdI1ZRPEq52ylkPKzKDgcyePE7ZmIuI0Kr+59Yc
 YPOdQGBGEPC604aHnzjni4fdeYBH7M6xd+ZIUFl4nlHMxiGg6KuQ6FxElNkG2RdHz/fl1gNyLB6
 j4lTjWuupbp1B3EexODPCMYqgt9w3eY0IbQCe0ov5O5AQCe9KTki4N4id41ZVXKngvhJVa17Cyb
 fmxzps+F9zplYQNW3og==
X-Proofpoint-GUID: 8vHOOMtG0Hk7tIZHHWJ7NvJXhuCFOGW7
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1676f5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=Byx-y9mGAAAA:8 a=d53mB6Oces3aX97BgXQA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025

On 12/5/26 2:45 AM, Shirong Zhao wrote:
> venc_calc_bpframes() computes half = (gop_size - 1) >> 1, then starts
> b = p = half and runs
> 
> 	for (; b <= gop_size - 1; b++, p--) {
> 		if (b % p)
> 			...
> 
> p decreases by one per iteration while b increases.  For small GOP sizes
> p reaches 0 before the loop bound is hit, so b % p becomes b % 0 and the
> kernel raises a divide error.  This happens for gop_size 1..6 (e.g. gop 3
> with conseq_b >= 2: b=1,p=1 passes, then b=2,p=0 -> 2 % 0).  Both
> V4L2_CID_MPEG_VIDEO_GOP_SIZE (0..65535) and
> V4L2_CID_MPEG_VIDEO_B_FRAMES (0..4) are user controls, so userspace can
> trigger it through the V4L2 control API.
> 
> Stop the loop once p reaches 0; no valid B/P split can have p == 0, and
> the existing !found path then rejects the configuration.
> 
> Fixes: 8fc58186bb41 ("media: venus: venc: set correctly GOP size and number of B-frames")
> Cc: stable@vger.kernel.org
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---

For future submissions, please send new versions as a new thread,
do not --in-reply-to the previous revision

Konrad
