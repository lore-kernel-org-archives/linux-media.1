Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111690;
	b=hLrRlAvaQocno/Y9Qhh2hm3VcCY1E/TE6NHLUxi1tvL/6Q/5tPh4VLqRRBufIS8Fd0Bs
	 tfTAbz1S4oxnsYSSLQ8wplaeXTLYJJbJp2vTqmXavfxGHyKxbjgsT9ueIbU2UP6EQ8VRq
	 zT5t6YtdRra/c3YzBM3u0uqDF2spoHxSvs8Upw/67yphiHBKNOYPkPVHMdwEzBphGsMnk
	 nyxFyVjh/AHTow3XIIEDsEory/T4eY6DpoDK8j0MrKCrn/cNrb/+OwA3uuQ1RNSB0gTdH
	 3OmzmRxA47TK1iEnzPMXCZ8CSbcBBr5XuGQy8r8PlGeo7NmwEcYIys4wqPzpQKUEqYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111690;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
	b=Hf65BEYGt7paaJdNHRilumCBe4k5uOrlAGYhbZKg2wvmYJgERU9YbB0llb6jTdxSAmq6
	 p5fXB2bT86nHwuABW1/UIKNaEVHzShHLSCqaIM7ToyM2vcsE8qSg4vjjxLiTmiBoV5vtP
	 P47aPKV2iQMUZloEoPMPbB6G+Jp410D0vyRS4fpgJQCVucaDdJOHlC7Ri8rcZ5R6b+WFC
	 9ZDlXZrAikg+bdRygy155LXRLQovZWWnZPLDBizYt1buGSGPtmu316KEyiBTYoJQwHakV
	 2qYyg2ihfzS7AG1WcRv2ry4p0BzCKq+9Ca318vz4Etvo2uSkE6Tjq1NLyA86ZW7X2Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg8rLb6q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A895606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A895606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1t7RQqG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg8rLb6q
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaaCW4138333
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=; b=Y1t7RQqG/dspTIbM
	ctNFNOR3KiAr8RS/mmqXMQNOILYdPrdt27Qg11Im+96ES0MnA5ttALhhtaK2m4hK
	28DjH6JH/vVpUDXXOeam2y8RALRoEmgqBouwM8vY+58bfaPWzrjaCDRTLrz+O6XM
	JxyExcqoNL4xGn9Xx7QZZnXk3xX2XbRrtqNs5dGSKnFrXYOw/Oyf/CHXTqi5UlPM
	JH6v2Q90YikzLPg3DH/3eJMZjcxgqQt1UmvK8IqHFlOizKU4Z6wAZMvwuMgeWlwn
	iYisat3B9/NVFYI27+nnM7fXAaA7r9cI++WRZHtzq6mPVjAJKoeaFst9a0QedFvJ
	w1abog==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31g65-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 21:41:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso3227443eec.1
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 13:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797111688; x=1797716488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
        b=Lg8rLb6q2TnX+ETqXgFo6u8WtKGkD9A5lUHN9DPs6Rkc1UUae4Vmo1qLqevE677Wb8
         jJ3XwHF5M+xm/NBgXDTcQSDEwLPOCxk2NGD0yZKx/zHDTWf3MkYbiCgeyRPQ2KM1gsmQ
         qYsejGA08S8xukgO179z3gKx9OjtQ8cEBaB1dry2WV3Q1UgEMV+ArLrCPL84kH6LBCBs
         /LMVfdQX/aVssNgS03UTqcL0LhUzHAZsl/3d31WtmoCAYFTEm5YYZlZlRhwHzjXIB8NA
         zNqYlByQwaAjxlberXHfvuJKJtrKpAbY0RDrXGOTtNaUCNY9oqrvD6UbBZ4SX/zYk0EK
         G9zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111688; x=1797716488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9/wB3CXrB6fldfc7nV+DEXps7rgjDUyHsD8PIBgpkKk=;
        b=s3Th6WPwm3xgP9wx03kzV4yd+qHUmqY1MfsxabobvBI6u+IfCd8W09IWdjkwbsTa2U
         lKK2pADW6lcGK5nhyOIpQo+tXaKtBRZgX49gdSBGnLja6EllDs78p4kpYuH2Kmj5tsuJ
         dvqky0SZBiVbIY0MDGSdjz+fknq3YeFcE0aeGSPRiyTQgZl5kXT/WUzAH4+h1JPh7E5k
         peLJqGRDuqpG0IdCt0o10ea3ULL7Vc5kEoGEFz5B2rpTaW+1LdF0QG9E91+bCXiwi6cU
         p5kwgAk1ucdAKRkjWzHXnm4OX7g07KHTXlRz7jgvTyf0LvgY/aTg6RXaFg4lR9vsK8xk
         u1Dg==
X-Forwarded-Encrypted: i=1; AL+hErHkRClEsayIdB3ExtPQpSNnkT4d4xk8TE/mQHNN8Kg1u5id6sUZm7hCtbm7lDdXBPhQYYcFy0mgWT8W6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQZYOM1yWIvj2l3gX3cvALyEajzS83l6OoNuenifYjoGOc+hzp
	1Fs0vC++yiMxHVZtDQVKiU9vZGXnQkHyQVOUrxL99t5b6otUlF8pMnVZJxDW+W3zGIRbX8r3jzn
	XVh4KAPEvi8HHkqF3sykWDBC4+J3rNaKK0UTjlDTM439CwMy2fu3waJdEnJ3vYNJj/g==
X-Gm-Gg: AZFdTZeFLZRtDG7bRlHW1ggc+qzZUwgMkHCTY5ER/Qxl97VOlB2wdp1I1RRRnDeiofs
	ufRdhO1a+Y3XT9DtaoIXwoLQHTtWIXAumxINU348BGXEUKBnFwV/CXL25fSGgb/cd8fyf5BEc6o
	zJu8WVGRedYEKqhpGAXJZ+WTGqCeBrGME1KeislcrASSgpe2CmnY35oEk7TpnaR1BE7Grad5wTu
	FDDnmlcLhm8gDyYZBbzl8LlC6ublZnnulKs1q/pofsMm4slXKw6iYdi/DjFpZS+X8MXy5RBzv9Z
	8XAIPiNzKHmNkxhs709yJFYzcfKdIbrQgymuapyw32EMtSBxIhIIBZU9Bp5te+/Wz6AV9EJNOPp
	cr5GYJxVAFirzvga6ic8FyDz0l/uiMXH0ap5gZnYWbsdbcX6gYTWipgjajzQ7Iga+d8SXN5O/EI
	+Xx2mqRIduyQ8oqP+U6ZmBZFI=
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr2915699eec.30.1797111688397;
        Sat, 12 Dec 2026 13:41:28 -0800 (PST)
X-Received: by 2002:a05:7300:80ce:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-389f6452f4dmr2915682eec.30.1797111687875;
        Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm10787237eec.22.2026.12.12.13.41.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:41:27 -0800 (PST)
Message-ID: <cefb3816-c935-44d6-81c1-4c0c73bc1a27@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:41:26 -0700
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
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
        Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
        linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: X7MjpCSu9Gx6M_o8n2RS_ufCVpXDZ32c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX/kZnMDNUOPXa
 jkLKu4Y/pQgtVV1/OM6D6TXnMT3CY/hqPiR2WNRRueLnPTRFIwxgmiditV8dlmv5HFNhmPn4DAI
 EXB3JkcV8w2gr8+OgU6b6FJZZzENFHOpMTtWRAhxSkXfadK/HDN9AvpG28k6s9A9VBjL1QkGb3P
 5GPgt0/4PCOlLHdNdEVjKFCXVXg1wJjhWO8IdZMRffjx6EyyBS46PLyUWKZkNVSRI193WZ5MD3E
 KW23iynMlYSFyjZ7uWc89fTMFfv2aEAos/BLFIn+P2mIV70QMA8lRf0M6rXPU2wPVzC1o0TqAW3
 4hOJ3+zN2rlwwHwLg0fNdTvKWXhZHHW415Ik/wq/mbjPpeKOQk5vggZyfyv+2uWXdOofTkcVbuE
 ErBg5VCG4heX2uxv4HpDLinALJCHUvxbyqsUW2RJGo174D5bmXWHsyTr3L+bSkVse74o76ZnZXc
 KO13mh1civ9AfdJxiLg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dbf89 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=8oOGF9vb3mp8QmWEN_QA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NiBTYWx0ZWRfX6bQgZxNgMl1K
 f/cWarGvw5H1fzvMoL2ewnU3QvzKHb/PBa0PmTOFpNLN5IblFDnwl+p2kcB1xTH2vxFD3AYe5+c
 TsmoPfJuag4obf7Zs9NToCxgv9XEK0g=
X-Proofpoint-ORIG-GUID: X7MjpCSu9Gx6M_o8n2RS_ufCVpXDZ32c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120086

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Applied to drm-misc-fixes

-Jeff
