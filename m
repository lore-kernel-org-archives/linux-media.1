Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593584;
	b=JYze7Dl/JDVBebkS6OXLlO22ZYpE/X7507VYzr25IRmC11ABvzn8ZbBi6rXhERhKWgoh
	 gCHkWB4mtAaXjjQAjrr2oe8Xl30SbVKBW55lilDlP/Umt4pTurjoBfNCjcTW8fWalJCGj
	 bhDE8dKyDDtw9hT0aPqfPk2ftlTi1XbqBF3aht/zs9kZcVF0cuFEmarfpPCSOmNSMHlfg
	 T3XxG6mrnojVxTCIv/bS3FqzrCeI+O/OXqIbP3T79pHPbf3nIsKQXZWhkn3Kj67r6vslv
	 0R0xcT2W3QqRRsPB3/RlfZpmcQ1DUD//17KxAVOaVrCl0k3L0UmEmcxuaQAVyKzDYaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
	b=ilVy7P5aEa23UeK9/IVX7iiG0iU+A7A6Mz1gsy9KsNSheEL6Cxx3cF2iomUDwrjwja+g
	 zPRhfVK4afYD3VQt9FkImO5+Ord6IfMptN5+Z0XFTg8JhOQXgAhhPwunij28koes/k5G8
	 RBrhbdnuwSW3pq8ZpehesASybDF/xTnWyp8o+fg6boTXI4ZB0RxSnMvjqn9pDpjrG0iPA
	 SSgXnX1yGu8ftmw7+R7+XvA5SO9/SnyslCYa4un/dJuWbztPYGJCdLb2/C888GvsrgmBV
	 Mcn1fw0LiaY9mkcOtwmA2TT2OU2RqBsRi7c9a+V/QmqVw5OPZ+o/GfMS7U+z4tfRg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED09C606A6A1
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED09C606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X562lsvN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso409492f8f.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797593582; x=1798198382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=X562lsvNuA9b/5C8UJOwZRKDLPRLZ05tXyQSOPbr4+kx9Lk2teyi6+8WnJrmzKTeEP
         CeA5zzR+tN765MgxoQfLd6PAi3rKZddbGVBUE4ZeGd0HjKOwuNAvLOzi/7EPQ7avnyIG
         4DDoYPw/ECjgjoU4pk46mAOHbyezKUxltvsP8v22sCxK6hYNJkcSVEsn6Zi8+vZLXWal
         nxQ5mKd2Z8SOVHpCjVHa8hJUp8x/13ygSjZf/MV3++oZLxDTTB8NLx0lA+1Etp0OH2sN
         qsUANfleOLkf3aoDUNqiqPLz8OT9ltRSmLGMQwy8ZetXeeZND5Ho4WXFeGl9LtKeL2Wh
         lbSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593582; x=1798198382;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0N85l5NOTrehTH9kfxDwYvSdQKcWlgE42RmZKaP7pb4=;
        b=1jGy5h1wxmlNIkAKUPcmGJX8/LI92/4+If0hMqCSuh8AV7CrVSqSB3ZkFdur9/2tdN
         /c0jyQpBqkK88qfwzNvlDaB6MgzR9tr6ZdM603j5phufikYuvGreywAPuowCCbC5lcL4
         ueQW43FTx/vJwcf6tENZHOp8w+oyUD6zqPHUa9Dz1Tqf3qeaykHan34tlnuj7WCnMJAO
         uYdkCLoctxe7PzDcgROEhrq6DZZT6PFRrIJkl9h3If7hS76ZpTKLn9DSlIgBeHjGhXqr
         H2W5TIrcs+eVpjXSj5wd3KLN+LUTI6k6uoiJB7pQy2ebi7KdbV4ZlCbKRiO1K7sTyf/m
         8v5g==
X-Gm-Message-State: AB4q+uF8kvLruoK4rvIlnd5BPtWYdDK2BqfqrpWdTahcj7s3p+YPC7Id
	+zpn56fprSfd5kGB3nEuBeOZLIFh/Rwb6t7HapZ8CngC+XZ2CG7TdCaBi8+hNT7oXy4=
X-Gm-Gg: AZFdTZcSMwtzUDvgCNlm5S/8xa4pRf4VR2sH3enrkUYJ8KZf8PSD5bKzDQM7KWJGJ2b
	9PFQn9ELINBQCq5o31Mft4PZJc1tSc+bY9BxWtaGhScoCBqWYXnOiQb7q2YfwqDjIGwW7giCVsH
	BX0TGwPrwv/MjPL9RCRIx6zQaQjZi3n5WLKJ3KLnDaaNFaUpxmxAFR8VARg6z84wCv1uevYM+Ht
	uJZs3a4q+r2y7bAe7C2hDKpueufj35s5YtInl2agLydH2+ZFolsTQ+nYnhRtUXOVIT2Lzcof0dR
	iKD7tw3Hk4yxSxPezSwuXasG9NgqKVWr/427TezO4va32z+2EAf9D1MX1yGzXo7dM5IBkRP4etO
	9lwrl90cAugs7Y5job/GNRK8XkkXzAGI0z28RHgwmi+xBwNp6UcwwJLCGVFZlBE66A88BGhJeGh
	MXn0hIHg3pM6w6XUHx05FGgHYYW4DYQvgM2hN6tf6OwAuKU7y9f3Mjuie8QbeGkjUDq5H29WFTq
	63wSRfJYnGKd03uUPNX2CsGFpvO1JranAN5bUkQZPrviGCGgxTSaRQxRwpvX5MCmZb/bpfBSPua
	+QstMpHtEPANq3dw3PMSEaeQezW43kvhmlXu9wtB4Ldb5EbUbshPhmRj3A020g==
X-Received: by 2002:a05:600c:3f0b:b0:4bd:87f3:b2c9 with SMTP id 5b1f17b1804b1-4bd9e0f3097mr65421115e9.3.1797593582104;
        Fri, 18 Dec 2026 03:33:02 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb891csm261089145e9.3.2026.12.18.03.32.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:33:01 -0800 (PST)
Message-ID: <50a39b83-ba63-4037-accc-ffea6489af2f@linaro.org>
Date: Fri, 18 Dec 2026 11:32:53 +0000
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
Subject: Re: [PATCH v4 3/3] media: iris: Use firmware reported count for
 output buffers
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vedang Nagar <quic_vnagar@quicinc.com>, Hans Verkuil <hverkuil@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-fix_dec_seek-v4-3-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:57, Vishnu Reddy wrote:
> Once the firmware reports its minimum output buffer count, the driver
> caps it at 4 for VP9 and AV1. The firmware reported count can be
> greater than 4 after a seek. The driver then reports a lower minimum
> output buffer count than the firmware needs, the firmware reports
> insufficient output buffers and the seek fails.
> 
> Use the firmware reported minimum count without capping it.
> 
> Fixes: e1f5d32608ec ("media: iris: Add internal buffer calculation for HEVC and VP9 decoders")
> Cc: stable@vger.kernel.org
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
