Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343511;
	b=4Wtm9TYwHMTXKimQY5XNXZXEMa8NDQlywcBHmEJ1PetsjObM/eNJ3DeBeRjrc4VAYJbp
	 WLkRncvFLCW38J89bcp5ZCNs6uX1Asovg9QEEeIPxxhKSuoyK9/W1OJ/MLCk9PbLGrK2h
	 fs1yWMqNig5t2yenvdEHwCbe6SRQk10VbmsQvEl8jt7Fv/m4sO9+oE9tdFATWqSbzMAt9
	 CI6WU9o2nBEZsPuYa6SiHvVHr0L9FxAju6iAPPBjLw4BVBy6GUfoYeCEqggJ3Ul8dstwS
	 Db7CMwR4LSjsF/wpe4FQQ3y5mOwRyyiSNE8YyhjmRf9u5oTWeWeEYvtPjUDXPQDJ3ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343511;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=Pgu90TejOfRIEyS+bGcECkW38y0aYmyRaE2lpLixy2w=;
	b=1pbIAuM+TUhythcaXBZrAP4GiQMYVOk4T9numFtZgnanWAbbHBwmLmBYWLpPuAJXhn3S
	 7guw/LnvKSuvt9JkIFZo97YF06BkMnmfsM2eGdrXCedfIwmigzxCldJj6i6UpZy24kdhB
	 eh2bUIv7QU1xuFFZaREEiv/4PPY3aUrselui20kc3pBz4nDqaF0pQfNY3D203XwFRSjsQ
	 jWaEOyyXk0XdMPbOCGZZerrItjwURXSPXXDn6EEG9sQYhsJB4/ZcRMt0i2Djp6y2muy3w
	 hBTE0pLi0OK/2W/ZYnbnrCxYVBZJjQsBmxKnv+ncfy61VMEudsrK+X7cPNYX4x1Ur1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AXYACpzI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C69606A31F;
	Tue, 15 Dec 2026 14:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=AXYACpzI
ARC-Seal: i=1; a=rsa-sha256; t=1797343444; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=NxzAmvw7NOis1AIGQGuR+QpRw+nzjrajeUD7u4to8ISZl9lQ5ErG7uHcVq1DVY3vWJNPZQXLU5vbsyaUFcmP2OMXQfptxctZUvxVNzsjwZ3S+wal/vY6vIrB1wP+lT3BJpGWQseG15OiH4myc/ZikLB7GR338hF9hZ2V7F4cstk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797343444; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Pgu90TejOfRIEyS+bGcECkW38y0aYmyRaE2lpLixy2w=; 
	b=Mh/yqMJ14jjMT2IOxFiG+OHfnpc90XZF5NfoxFGQRBw/fMSbUubhdMWXCVWUOfV2i4dYX5r3ed7VdGTEzvV08RTrjfqeHEu73kHEbA+HXLGGOpgZVEN2l/KcPcH8yafEIxnorgAxuNBUWF55kRiyEWup+C0aKYP+wyX09tyuKWY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=dmitry.osipenko@collabora.com;
	dmarc=pass header.from=<dmitry.osipenko@collabora.com>
DKIM-Signature: a=rsa-sha256; b=AXYACpzIF+j06xPvGWtO81tZ90tSYlydEeU6CYKoi0p/tiTw4T0W8Y/rovCU8hoULcU9bmiUL16O16+sVNUP3Hlma+FkNRDdyEp+oJUllBVfnEzJYwNrt1j5J5xb6oRN+cJkDC5s+yJa5oa/vnLArkLDW9HpPP8K43dfPcmqe6k=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=Pgu90TejOfRIEyS+bGcECkW38y0aYmyRaE2lpLixy2w=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797343437238210.03193804655336;
	Tue, 15 Dec 2026 06:03:57 -0800 (PST)
Message-ID: <798cef54-e6c0-4e79-bfb4-9101fde716af@collabora.com>
Date: Tue, 15 Dec 2026 17:03:50 +0300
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
To: Ricardo Pardini <ricardo@pardini.net>,
 Igor Paunovic <royalnet026@gmail.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Heiko Stuebner <heiko@sntech.de>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 kernel@collabora.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
 <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Content-Language: en-US
From: Dmitry Osipenko <dmitry.osipenko@collabora.com>
In-Reply-To: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

On 12/15/26 15:36, Ricardo Pardini wrote:
> On 21/07/2026 08:41, Igor Paunovic wrote:
>> Add a shared simple-audio-card routing the receiver I2S DAI to
>> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
>> the receiver as bitclock and frame master.
> 
> Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
> and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
> board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
> default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
> on the "RK3588 HDMI-IN" card with the right frequencies and level, at
> 48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.
> 
> Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)
> 
> About the cold-start issue from your v3 testing note (EIO until a
> video stream has been started once): the driver sets AUDIO_ENABLE but
> never resets the audio domain, while the vendor driver writes
> AUDIO_SWRESETREQ right after it. Doing the same in
> hdmirx_audio_setup() fixes it here: capture works right after boot
> and after each replug, without any video stream. I'm sending that as
> a separate fix to linux-media eventually.
> 
> Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
> in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
> anything else for those? Sorry for pestering, let me know.

Thanks for the testing. Feel free to send fixes.

Heiko, could you please apply the device-tree patches?

-- 
Best regards,
Dmitry
