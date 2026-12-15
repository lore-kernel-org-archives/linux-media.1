Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338178;
	b=HdNYJelojGuvS0SGi5mSQep9qaYv6qL+tGcrHvfQj40NX9+tRES0yDqeIr7SjhqeM69G
	 kdNvBoH/bLAFR2wWwCMQTDwsiY4Mb32lpw1mgbnADYezyY05FgI5DSixOdExmoMK9NiX9
	 bK6PbjdW+tWwSucAujr/iV0zHtyY0sIO4tyaMpyH7MevyMHpIkSO6uNrTAe6Gw3Gyx8Wf
	 2ohY2GZ1L6RSjSJPdyFxi9F4ClDXDRhkSylZtlK/eeR3trPyLLi+qvOGCIXm0SIq3IJIE
	 nUUzoG9/e2SgF6FPkCHzrunM1Ap4XUjKq4oYXNmht/CxRzH12etPfe49fyEvvt6TX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
	b=X95TpoenhLZeNtiFYi9+1z0MBDbJ+h+MdAinj5teXKuFeHFj9LG2Ql3DXCAhQdA7yjgW
	 Idj3aLsNikdiEbMe8hZNPJZtYsqvRrU7FR/OKaN3T2tlt0GXEBLTDc89iSlrv7wT0vn8X
	 1ir9JdtsLR09XJnNiVTKkuYbAITiVJHpA3LFyRyHuHgKIVy0Qc8UjDvViHq+l3M9/Mg71
	 50Qzu/Ae7Id79XDstM6MxlUCAiIz3wsiYnHMZiimH7MzREn20nSXhkwUpKldjzGbClr42
	 uBNgYJIZAeu/85tyrFGpWQexRKZeJVNw2HUGLbfzhGG+sq4ZP8EJhC44QRBZ1ftoVZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=pardini.net;
	spf=pass smtp.mailfrom=pardini.net;
	dkim=pass header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=K+ceuBLP;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2330F606A329
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2330F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pardini.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pardini.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pardini.net header.i=@pardini.net header.a=rsa-sha256 header.s=google header.b=K+ceuBLP
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ee895fc8so105305266b.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pardini.net; s=google; t=1797338176; x=1797942976; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=K+ceuBLPhVUZ6CImK6EjaUscZKrbNvgtrFc/KHJrPK2mCiBhLlX5mqPp1oXCI7vVWy
         8UqVFPvUE44ZgXzDVJpmsdKiHs6i/N5KCQLsvDicIbGQlmrCbNxieLzW/IMyoU7QX17t
         JB/Hc34TPUaEzC5oJuaDFcsgDne3EmsNfekKIfbrNXqiKHhSLgQblX2TGjemkoqHmrG0
         tzT2V0npirF9G7z56XTD+p8RnfTgJt/FSc1BSkGdneslBjd+9LREUpCUhpv/c563i3rI
         no+AdSs+ahQU7F2h7Uw9PHoG/0V4OJ871BB38wefMW9UO8HkV24dnOs5XTCwJD0XoSVL
         GpPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338176; x=1797942976;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9rLrRDjsWhXM30qk7QrEv6sbEzTQXa8bWrloTWPleKU=;
        b=ANbk1FUHTKMzxhcEzlYGwnpjXzL4YuNNi/Kc+bggYvWlMbbyax+apuVJi8mgvpCpcM
         hPVqa+09yRGRDzUbB9BvqG6eC6TsCupD3O5+qhyxZ+F9RoV53HimRGrU0o0juTI8Mz7h
         5TAd/iel1+3Il9DqR6YBCOVFNozLLcTTOC06nBsrgUVUy5kw6oHmNU/JW50I2C3JPv2Q
         zbT85/0oCQG9P+wKipTl3P6eXJUiX+jogmG1DrYdhgui8eaxmJZvCD4rNFCr5cfYwjGN
         1NjVmJI0ePgXvD3NbDOIgfcjtlrX8pgNbq6TGeB0nqPeHCdzBf597HARB/5LzIPSKi1K
         eHqw==
X-Forwarded-Encrypted: i=1; AL+hErGEoThBHIU9tQnv5hsAPiAPwnyu2PJ4lbygkohc0DsEVDbEckekoH2Jx8hW2HuPP1RTOnKJf0S0L544ew==@vger.kernel.org
X-Gm-Message-State: APuU4Z/jEArNLKqgwecaLEOphk0sg+o7/zR3rie/2Pv15LHN0qJektrP
	zCKLg+8h5gYfftsJtI7KY7PYQ6pJVyCwG0VssXnP2SxkrE7TIjVHe4nXn+zTuHIfQw==
X-Gm-Gg: AZFdTZfVbFEJkBwkLJJDbVJrJQRiQ6FyLyGg9kL1Uy7hu/EibDLAtZYEjrKnPDr5QL8
	TBtcUlnlCNyRKYq+XFKDPT594I8vVrA7KaZaQW9itjO19bYJdkdAsqlkJs6AqeZ/HB5UlV2tgGO
	bjdMPN3eRKWwB2RIedj9SS07H0W+tvxxWM2Eiyt9/8jJ5ciDrLpJjB4fZC0ScgLNZF+e9GaXQMD
	jrBBFmVCopht1fvMDEZAxQ/MMcQFd2SsvmPPcOB+phSwSm/vr9+jN6qVuUCnuhSTQ6dTrq03VtP
	p0baZryQH2WcGz2YLNJi5PJ9GphlU6oLnZnQfDVkveT6w51ulV/rVvrtDfSIK5Hoa0qUh6Z26QG
	4E6WaWK2Vsg82l+I/AoAdzW55IakvE9dqR5oBvv9ML/P14dpxTLk7MtLuWQWvlOyV2sQ2c8NmJk
	yNE88lHDx3/srd2AS2/pKzC588y44mDAuswQHiYAu65VI5aQ3OaIIrsnSLusncrrN9m9OSKlHJ5
	g/aDNufweO9O2/dGhCF1fu1qBc5siuWsi8u+XG/2lbjUY1BwmPp4/W29vS1/lubkvQPGaDM4HTS
	0T3FVPyKzsEjlp+4pMjjPaPJH5RCK4Dzr+RO7TUJqPB5cptbPcDKeAoRnmgQ/VLIJvLMrJEZNmY
	ql6mXEOQ+TOHEG0zYK3U342SdrpFk8kx0qRbro9OzoYbrC4uEB1iBc49HJz+trIwEPRa+drTDlj
	OUkxpkHr3N3K9GDtogszWtmw==
X-Received: by 2002:a17:907:6091:b0:c55:7351:eedb with SMTP id a640c23a62f3a-c55f384cf92mr689233966b.22.1797338176307;
        Tue, 15 Dec 2026 04:36:16 -0800 (PST)
Received: from ?IPV6:2a02:a466:4d7a:0:708b:b0b8:18f7:2be9? (2a02-a466-4d7a-0-708b-b0b8-18f7-2be9.fixed6.kpn.net. [2a02:a466:4d7a:0:708b:b0b8:18f7:2be9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783ee46sm54009466b.44.2026.12.15.04.36.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:36:15 -0800 (PST)
Message-ID: <2fad34e7-5731-434f-aca0-2c7811d9418d@pardini.net>
Date: Tue, 15 Dec 2026 13:36:15 +0100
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
To: Igor Paunovic <royalnet026@gmail.com>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
 linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20260721064115.64809-1-royalnet026@gmail.com>
 <20260721064115.64809-4-royalnet026@gmail.com>
Content-Language: en-US
From: Ricardo Pardini <ricardo@pardini.net>
In-Reply-To: <20260721064115.64809-4-royalnet026@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/07/2026 08:41, Igor Paunovic wrote:
> Add a shared simple-audio-card routing the receiver I2S DAI to
> i2s7_8ch, the receive-only I2S interface dedicated to HDMI RX, with
> the receiver as bitclock and frame master.

Tested on a Mekotronics R58X-Pro (RK3588), on 7.4-rc6 with this patch
and a board DT that enables &hdmi_receiver_sound and &i2s7_8ch. The
board's HDMI0 output is looped back into its HDMI input (3840x2160@30,
default EDID). A 440 Hz / 1 kHz L/R tone played on HDMI0 comes back
on the "RK3588 HDMI-IN" card with the right frequencies and level, at
48 kHz and 44.1 kHz; 60s at 48 kHz without xruns or dropouts.

Tested-by: Ricardo Pardini <ricardo@pardini.net> # Mekotronics R58X-Pro (RK3588)

About the cold-start issue from your v3 testing note (EIO until a
video stream has been started once): the driver sets AUDIO_ENABLE but
never resets the audio domain, while the vendor driver writes
AUDIO_SWRESETREQ right after it. Doing the same in
hdmirx_audio_setup() fixes it here: capture works right after boot
and after each replug, without any video stream. I'm sending that as
a separate fix to linux-media eventually.

Heiko: the binding (ee6a964dca65) and the driver (d667a3c4d003) are
in mainline since v7.4-rc1, so 3/4 and 4/4 left behind, do you need
anything else for those? Sorry for pestering, let me know.

Thanks,
Ricardo
