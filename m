Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797370994;
	b=KCOi/HqN/m7dXj/x42PrIz9K15k9vXsx4EBh/E6hVLJ1dYpZQpLhKzmQJpVBR9rtnLMz
	 HretizG8HCzWr7ITPflms4J1KtqV81Zhc4214nrzpwuuYtAUBPZYN5Xf51LuKS7sjkeEy
	 +HJHrLDCDeLQbfAEN2Q+6txnredeGAA0a/dC69ki9+FrOX9FfM9jzxVCKQXsIZpz8TWlb
	 AnjD2vhW8PoGae0drIRMvoqo5F6PLKAfyHZLHRwZa3rUq9uME9FcawV0dW4jet2f4f2AI
	 /D6mEWI4TKQVQEfIC2dLaoA0gzjtqPqlLTpTLNy/Z764449O3xHXaL0+J51o6aPeLug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797370994;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=4+in3mqGVu/K/FWLPUw36jvTAvnmQBMIgVnxbZfsPQQ=;
	b=Vo8DaF4QAEyTMbUw3i+WRtXZrN1srrQXNX/+XvDzdScGA1auycHAw95VWgfbakiO/xEV
	 2hO9UDqEcyEzsqigw8TCFi3KmQLC1SwGHKqHefNMAaSTIDwtEFr8+m63rebmIX9JXpiIJ
	 aQGk/AA7TMMM46RjiSR+GRRKRj1c7+ifXsNK/4VfmDcR69EM36rYjLA/PagnON892USd8
	 wIe27S0V425fPxnIKR7Yvl5iZiSWFOZU1Ao1VS3+36Td2CzDzL1qywF4K9a4SjqceyQKu
	 5tsfuW+xfRykvrfnCiu/3n1rJEojMoSIt6Ikv0i1YCvt+45hcGB7sANeHoOJ2sHD2Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=H5507HHp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45B2606A31D;
	Tue, 15 Dec 2026 21:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=H5507HHp
ARC-Seal: i=1; a=rsa-sha256; t=1797370963; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=kCFxxtZNXO6dHCq7LRlELG7MgJqLysLGUOnwCGm4XMaVARVs2agw+xrei8WC37Iri2ruimB4D9+qRjpgQvjpFA38fmJT/6VDbUblASnBZ730gF21lRI7kKyI0beoJySNkzJpA8zwjUwtw2YHDjZ1vEZhbIa1RIUEbwMNAyNwxOo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797370963; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=4+in3mqGVu/K/FWLPUw36jvTAvnmQBMIgVnxbZfsPQQ=; 
	b=PEX8tBWCGaoteYDrewu7Q4pSvPdz3Xzk++j0Ceezu7dp2eIr2B0L3k7FwBLgTMANnFREzJlvsuxmHJ09CRJI6oqilkWq1gEJFdS7CzmYmEQDj99NJT3jFPKydbUxiuU3KWFVIjGjF53gGwOFgUSW8Az0Lq5vve81jp0adOrCgo0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=dmitry.osipenko@collabora.com;
	dmarc=pass header.from=<dmitry.osipenko@collabora.com>
DKIM-Signature: a=rsa-sha256; b=H5507HHp88TdSBR6u5cOpyiwgdUMJ71mso+pHBnk3zgUWQt4IQpYrQd47F4L8ZpZrW6os669LWGi+AMhtF8R18NkC8wmu/VobEbCoEkICrVPNjASXbCsL4vJLf/PcdVc3aPVKMJe6sCaV/00B7+ClnJAEzTNl1YUoHJBW7FWB8E=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=4+in3mqGVu/K/FWLPUw36jvTAvnmQBMIgVnxbZfsPQQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797370962270286.3021505352307;
	Tue, 15 Dec 2026 13:42:42 -0800 (PST)
Message-ID: <897c85e3-c7e2-4173-b2d3-e11a8a3e245d@collabora.com>
Date: Wed, 16 Dec 2026 00:42:36 +0300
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
Subject: Re: [PATCH v4 3/4] arm64: dts: rockchip: add HDMI RX audio on RK3588
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>,
 Ricardo Pardini <ricardo@pardini.net>, Igor Paunovic
 <royalnet026@gmail.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
 <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
 <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
Content-Language: en-US
From: Dmitry Osipenko <dmitry.osipenko@collabora.com>
In-Reply-To: <CS85QZpsSnSzhI_U2uHIiQ@sntech.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

On 12/15/26 20:11, Heiko Stübner wrote:
> Am Dienstag, 15. Dezember 2026, 15:03:50 Mitteleuropäische Normalzeit schrieb Dmitry Osipenko:
>> On 12/15/26 15:36, Ricardo Pardini wrote:
>>> On 21/07/2026 08:41, Igor Paunovic wrote:
>>>> Add a shared simple-audio-card routing the receiver I2S DAI to
>>>> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
>>>> the receiver as bitclock and frame master.
>>>
>>> Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
>>> and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
>>> board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
>>> default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
>>> on the "RK3588 HDMI-IN" card with the right frequencies and level, at
>>> 48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.
>>>
>>> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
>>>
>>> About the cold-start issue from your v3 testing note (EIO until a
>>> video stream has been started once): the driver sets AUDIO_ENABLE but
>>> never resets the audio domain, while the vendor driver writes
>>> AUDIO_SWRESETREQ right after it. Doing the same in
>>> hdmirx_audio_setup() fixes it here: capture works right after boot
>>> and after each replug, without any video stream. I'm sending that as
>>> a separate fix to linux-media eventually.
>>>
>>> Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
>>> in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
>>> anything else for those? Sorry for pestering, let me know.
>>
>> Thanks for the testing. Feel free to send fixes.
>>
>> Heiko, could you please apply the device-tree patches?
> 
> I assume the media parts got merged, right?
> Because there (as always) was no public mention of that.

Media patches were merged

> Anyway, we're past -rc7 now, so I haven't yet made up my mind if I'll
> wait till after the merge-window or do a temporary branch meanwhile.
Ack, thanks

-- 
Best regards,
Dmitry
