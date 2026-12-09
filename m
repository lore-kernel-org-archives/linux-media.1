Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791400;
	b=UxCNpyd3HBVbzzx/vo3GrQ9jP5KNx2kz2FYj4C2AdZhiuih7aLivznk3MZUWgmLPCA6c
	 mIO1mgf6mGhYgBa5QPF012uOI1eo0asQtq3LYHI6mVbiB7pdqqhSl9qDmccNF7IWo5Atj
	 o71nW6KVzRCzP1mt3ieKuhS/66EkXoSlt2nXWjMQib6KxPm5MqzDltk1MFW+OrlQ7EQEm
	 OWaEXuupbQlfZTzUpjlg5kb935krAlbu0u2L5Yabx6CpSAyUqk729XoBHgDZ6jbEetrq7
	 1FJ0X/bXZY5/w+1kYtQCbVDU55qq7n4as8FH/t+9gydBz4R/QVvBZqY5Jx2qhWgcD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791400;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
	b=pfMZoaHxiXd3jW+VDYR/9uCEowkZ0XFLnN8Wn8jKQxLs0oqsQZROsMU2gr8OkYrlwx6+
	 1rB/oeGd/WwoET+3KCTaAzUn5ApW2fwrey6LwxnsGauyMsMdMA8451w2nwmZGVXYSiqfK
	 3vnrPN6YvmTy1zrZe/2DhnzP2GiksDVlVvKHDObJTBN6Zmb62cI7CLWi5d3mKwAGf3zn4
	 usSviAUVMNtF1eIZlM1PHxLfoxRQIZm91UugpDLCYTr8L2p/sHF4W/gAFqgLJLOni4bzV
	 eHdH1ut8eJGqpECbUHZ0cN3mUsNr4LBSueK1/Lz3ovY0W8B5A/Uu79/oH8QHJgD0yoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD391606A320
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 04:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD391606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XbXoYQtq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T9Gf4w44
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B90Ebsl2291770
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 04:43:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=; b=XbXoYQtq4n/ZnIY/
	VngfaaZ3gqXGcLwR00l4ln7/d0kXWuarIirGtuYzQTli4xZb2DGQ7mkPahDdFjSq
	Q5rz1FgSiUTxnrK54FyFIDoCTf1yKY4syWoVHmX5EiG6TUqJObZj2QMVYQyKC3Lq
	sWJIUFaeYYoEy2FLexzAboeSQnzT8h0IZIvd+vqA7HKXmT+W6uSWp2NXz5dr6k6C
	MlBxTyMEpVNT2qiRNREgaKadIOw5Bl+LyFFWnN5Ie+qilR5ImhNROe7VDnBgxN+s
	UzbwoEsZRRJ9uEzwr+AcNNou9T/xAbLeRbRAod7JwZ+QZoG96QFFl8pmlfnz2aX/
	bEp05g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9a8sum-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 04:43:18 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so221183a12.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 20:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796791397; x=1797396197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=T9Gf4w44v+sZyhVwQvyGFFrEC8N4/3l9p8c7tQfFn8jY5J0DnFr2mgdaSlOhlOCTK+
         mgrAxfJN84lxA1aK03aOjabQShZ5MS8+920SHLVaFp/NqAgoOAaqDuu0YsrDtN1ImD/H
         2vpp/VrTDHBPHtUvZ4HTdugGrEzHZpgtAGkYeV9uXZNfXcuZ/HX4ZiIn9CDjsziqFFbH
         /0mB9NN4hh9C0p/vixyoqQx5osJ8iOMsmk2x04BhJ6YQ0MSd7eQg4nbkIuRgOT8kY5bI
         smcDwWzaMdTGzt8lIT774Oku4HmUBVYSUpPEFS1EY4HV9vX9UJCryIYpjMO26bI9DWKY
         6bOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791397; x=1797396197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KFGMPRzaXcpp13gdtqtHRDVxE0L32aHaGJFETEltVxo=;
        b=2Oxy1akbkDBKwAg+KYcmnzkYbtV3u5Cv8ZpDQN6YW8K7JrOEUUPntMLk6av0G8B2cF
         rNyio8iq/cyGRjhG0ZsWWMu+Yy5oowYszc3EUiNBkVDc2Yw+/CwJHXPmggBUW2AYbVMp
         xANyj7QojYeIinl4inC5YlPTbMnOeVeHwQenfkbckcFC0dsD3Sqay3Sekcp9KvCgUGrh
         nmBW2XJiVxpSNHqqQxprC44J6g9JbgVe33VNBy8ICZTEqT2t3AtUBdEBQ3Ij9rJjGky1
         8E5cC3xLRt4mP+PrM4Ungv1zlklWZeZmd5JRv5qvRCbglHKZGkcgu91ndgGxXxOShdVY
         EOmA==
X-Forwarded-Encrypted: i=1; AL+hErGot/P7aNSCW/tcNovSXaC/S7HgnZgkEMeG9brBFBLHSV8hFI2+TgjtfTvItc3x8AZC+uiaesgdjF7gYA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGvCq+Y4PBpf3mibd2zcXKNsAnbEAYJuJhzHv/Rmdzdhf5q9yQ7
	S0xKD+1F/Iea/oVm4a/eDBleoqb7C3OUht1By/YyqDP45I0/x/z7IIrTp7HIA3XvNoJDkxyZpfC
	oIdG1IRPEhpBBIKj+70/hf5SIYNnw+6Bnj4ouKc/qkZyRswZ+D8B+AwLqV1gsxzsb4g==
X-Gm-Gg: AZFdTZcvOvyO72ipc/SOb213H7nWkQ7PKdFGrvbI/ZBaSs7Uv3cTQRuilOCxeFQTlM1
	QjvUmB/RTG2AkrCKkUTwnxbJjzKoTcLyp/B5AEN060HaDveqcRx9J6HzSIhMuYFwCy+wGRU0J8P
	A4121RzbB/Cl31t87uzqckc0qvhvfbp0B4I8Aamb8WqCOMxUHq+e3ZM04vqstXXL94nIuUdVgiM
	Qz4gF8OddtQDAi6bMELucaTP3IXktae8RZDP8d3xWFL/xejdNCu6VgYYXXrClSgp/YDUl8hCwPM
	IYk2wrWG2OS1/ztwF2g3w4ksFziyGCp8+HtyQ0EZQ6hpqvn+XFlTcFHR/P6D6kyeJYYtLTMxVOh
	mJltL+QRXAaWFmVAjWIOK7IZCXuvsS8zlyogphBUION8WXyHQB5GwrvywFmDdX5ol5u6DmSAQvw
	lnSO4=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984689a91.32.1796791397517;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a797:4dbc with SMTP id 98e67ed59e1d1-3b86f6db0e1mr1984677a91.32.1796791397055;
        Tue, 08 Dec 2026 20:43:17 -0800 (PST)
Received: from [10.218.9.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm222542a91.4.2026.12.08.20.43.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 20:43:16 -0800 (PST)
Message-ID: <10557d9a-d36f-4b65-a41a-3a8485fcd9d9@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:13:08 +0530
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
Subject: Re: [PATCH 02/10] i2c: qcom-geni: Clear dma_buf pointer after
 releasing DMA buffer
To: Lee Jones <lee@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Roja Rani Yarubandi <rojay@codeaurora.org>,
        Akash Asthana <akashast@codeaurora.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linaro-mm-sig@lists.linaro.org
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-3-lee@kernel.org>
Content-Language: en-US
From: Mukesh Savaliya <mukesh.savaliya@oss.qualcomm.com>
In-Reply-To: <20261203183214.1939736-3-lee@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b18dc66 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VCuK1kI2h2WpsOX7V50A:9
 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10 a=bFCP_H2QrGi7Okbo017w:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: cmIXKZk3296WkFNKuLf3DtDpp8Ga5Qm2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfXz07jFN6oe9Nb
 CLatmbXtZGULiZkUndmmKGQLzs3qJahBXGSj21YY7KyILryQGuBinD964L/5adnOaRFMA6lwJyp
 v1HH0gx1uePNQUNHd3GIimLjWRltb4ydQH2RWm8OsUSK9cfyOIZwGPhQQG74E2X0DzR7h95W8iX
 dVbR1hXLl3dueNSni5mFfMBi0REgqInDuYJNbtr4IkD8ESp89ItyX+OIy29PjR0NV/oZwP1L8ZS
 4aNUe8diWc/y9JyyH6flJQctLFtuyp0r3UIBBarNSYVbhUUSSZUMBmYytAesHrNMCOlXUujA7PX
 /kvIdUdIDCIQsgeBtV2Hw4nh7EIUFSnZPpluqm/wPNVpfFOQEwZ374o5Niyi33znypO+B3H+azN
 jaHH145Yl91S47VvTBSWcRl+8HDkJhDhQD7P/reWy9D74R46j0G+dSoohOaFHcG27YquLWmPvwB
 Ju1DTw8SrXPRdgLryuQ==
X-Proofpoint-GUID: cmIXKZk3296WkFNKuLf3DtDpp8Ga5Qm2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxNSBTYWx0ZWRfX4VrKhJyVRrMM
 kdsNVMugw/JK1Ctz81mZg3L1vh7jS19xT2Xtx3MURN9a49SPBKjWrxdXPBAWzQiY8avIwlpJncj
 u905mWCPc+faEWFovYTMH8Q29Sd4kwY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090015



On 12/4/2026 12:01 AM, Lee Jones wrote:
> geni_i2c_rx_msg_cleanup() and geni_i2c_tx_msg_cleanup() release
> gi2c->dma_buf without setting it back to NULL.  If a subsequent
> transfer fails geni_se_{rx,tx}_dma_prep() and falls back to FIFO mode,
> gi2c->dma_buf retains the stale pointer from the previous transfer,
> causing the cleanup helper to unprepare and free the buffer a second
> time.
> 
> Set gi2c->dma_buf to NULL after releasing it in both cleanup functions.
> 
> Fixes: 357ee8841d0b ("i2c: qcom-geni: Store DMA mapping data in geni_i2c_dev struct")
> Closes: https://sashiko.dev/#/bug/linux-d60db3da-ca85-40ac-8a6c-62b1d80be7ac
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
