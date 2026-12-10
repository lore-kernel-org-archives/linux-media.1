Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941643;
	b=OfSaBEDYmZ42ZwLPoUZm+QIhOYTlsPhhpbEoaIesZ2w9aamtmsakgnu3g0AEIIo7vVkk
	 gW5w8LMi/Hlvk4dBE0ZNsPD/nVnI0KeoHS1Y2RgjnDWShX9bToDujIx7kuiLb7TmfhDj1
	 kIiHSjL5mPR4D1S+JK759y4V5zohg3V8MTNJuokkrvrEpCCsE9El5S1EiRlKxaLERhkbK
	 cSVzb7EsGmal3Ap/Q1MB2EHjnjv98UlYJVxHg6xDjbv85AIXDbUYQT6ldGNk0cHs8H5Y3
	 bcsmZr57wcs3gixQL2VWGvxOMzTFibPKTcA/c9izQaZERGnHuKuNGn1gitnZqlMOepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
	b=PV8Ggvp+KeorPq53Y99TfHiwU5RkrvztUmkXVW88+t+JVZo3iR+K2qd1plBrNpXcqvIk
	 5Hco2e2P3/IMYWB/fJyyts5U+zjEIUBFCz70ixnseN6gVoT0Lp96YRWNqIp1G38BHPa7Y
	 hHYXB4wUA4SpH9a2YC40aKnEIeFZMjk1r+DKD5f7KMqJltkQt0+sjA5490X8mWcZUDr9W
	 MMtHAFBYDp/3CQsYX0Y46jbqhIswVU/c/aHWIpMXYDJowTjhnK+ZCMzbbvdWT5yh7/Ufs
	 LXRd3k5oEQuM+QIamjJtDENvMpuMpLAvmCcxju7sEUaZE1wD0hi8e/iYNBlfK4Q/mpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eXT5hbOw;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C888606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C888606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eXT5hbOw
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so170076f8f.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:27:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796941642; x=1797546442; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
        b=eXT5hbOwRRd2N/bQpuBCsLYtMQs1kejpyrk+QqSlh1k82b4wCTDPNuHVzKbW8HsHuD
         RpIJq+V4vN7+OHyzmvI79cseUSmvRXDF1S08gmcG91SfpZFG8+d1ZS58KWxdjhYGWKCr
         FdsRJ5B+ULEa3m/0/mhB83JYCYdmAMeat8tZYIMawa7VNyBfyufexR4UvB0swrUgpnpz
         BtD6srjpCBL16fRhXPWdblisnfQn9d3m2l6W6+bb1+JGVRas71EQLAbpV5XJTZyaeYd8
         qEiTa+XkjLlS/wIEaxeV5WviH9WRs4e3hlWQFieqvaIKkVwUlWOOQ7RhFqppCK9s4R84
         ZluQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941642; x=1797546442;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hATiFZIj+C8M0qgpU8VUCh4n5o64b7Vrh6hRYLLTzN8=;
        b=2PJwKMTu0Lo7p28Z/3Hn0xn7JIUZME43jaP4yvFud90Y6TaIuFueZO2oUtKiP5nKfv
         TjKvJF7UzGf8tGHwYS35R9A4RcZ1Rtn9LiJUnJDEzpQVyvFSyBOk1CrPqYiOXreH6Yq7
         ol2G5/0v42MklC38UE16Q4wBscDHQj+8CpfjQxT0Lny+dAyfajiswDeH2YcSGNPQfnra
         RphkNMW/GZS5TOTynbwmEfBEx36JcrA1cm6LlHe9iLY95Pm0bUGtwEtBmKqbZXSTLs5G
         u+9xFveEJ0oRkfJRztTrSjdvbNP5jhb3kIUBoWDDi/H+pQl9wfscWgZ6StEmCOqSeZuU
         XRtg==
X-Gm-Message-State: AB4q+uGNPx7fjBDotoWqiuJZfquwzRXpI4ItYLRBDuymyLitOjWz5FLi
	zDryNmfslyT4MfDTFOW/3WB3WiDkoLhs4EymHQFwbEgrg7ZvvcAVD8kpGcEkhydfN4s=
X-Gm-Gg: AZFdTZfip50l35UD9PeVwRq0BZi+OfcDC44fz4fwAJon8xrj6xoJS6weS2pOvLRQKxK
	ywa0T3WlAfeYhiwvDRmBwIMzmzWLv4RJIESwGoF7vuYk0UyFSxDScGMQqh1jcVnsAMNBp3Lnz72
	XVjmB4SnUMFoJSs5jxikpLL0tnSdnj0sNv5nIyd+G/Mu0onhyfpOAxedGtACeLrCjDob2irTRib
	arNAuxMhz3+wS187l5eMMMhJXH1UzTJb2ehVbnjsjHfXSrzj/RoGltEnUq/pXPfw1+ttVSaqhQM
	9Zfu0WWsTIOO8rxA4wGlWzIP1ZgD4cihVs6Uc9v864Bzy8sMsP6s41996oMvregvGOptqhSsm7v
	ojNSwZypvobxDZzC6J4YjHzRUb+5U358FdwHzFxpFWTybmJhp+ICpDbGAGUup2sT4b+WOGFS3U3
	9paoZ1hYAF2tB1sBDxN61/QN/jkawQXfPSloI/aHRmWeLfAGOny2o7kR33Q2dfjH2QwxQg58xIB
	9fb2160OwKgbX1R53/zncVjuB+R+QVMzUix+NdxlYrYh4bMLF7DV2nXTvw5VSR+ZeVsz+pTp9gr
	pSZEBzMny8TIRwCv3VZKvPPB2tVxrtIlIVuQs1wthpq8/hHDwAS4IUs/vpVwKkI=
X-Received: by 2002:adf:e002:0:10b0:4a7:ed95:7c9f with SMTP id ffacd0b85a97d-4e33f8db6damr687031f8f.22.1796941641800;
        Thu, 10 Dec 2026 14:27:21 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cae4sm1410275f8f.36.2026.12.10.14.27.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 14:27:21 -0800 (PST)
Message-ID: <244e5656-b761-45f1-9fc2-8f595f59ba0e@linaro.org>
Date: Thu, 10 Dec 2026 22:27:20 +0000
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
Subject: Re: [PATCH v4 09/14] media: qcom: camss: Tell userspace we're using
 start-of-frame timestamps
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-camss-hw-ts-v4-9-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:53, Loic Poulain wrote:
> On the SoCs whose CSID can track the start of frame, the buffer
> timestamp is taken when the reception of the frame begins, not once it
> has been written out to memory. Show this to userspace with the
> V4L2_BUF_FLAG_TSTAMP_SRC_SOE buffer flag, the closest the API has to
> offer, it is defined as the start of the exposure, which on a rolling
> shutter sensor precedes the start of the readout by the exposure time
> of the first row.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
