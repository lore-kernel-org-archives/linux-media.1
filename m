Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592411;
	b=sTH7oZkLVG5HbAR6eXsP207Nk6L0iIbk0D8EX2v5GnD0CHDYyR5wFSbvaBZbxknehoNB
	 GTioaRQeQVv4wCUHHI9C2NHOk8tY9jHoh/oc6q+8IbUwEY6Oxo6zHaEWZsI2e7Y+d8x/d
	 h/11Ssww8bcH8OoSgDEIF7H+Um4NvrNxzQeJ7RE55EbzSJVUVdgQDb27L1EbNmPWJut9r
	 xeVt7XgC0ibmG3DCzALPEvWiUa5aPBZxKx/JZIDna8n1oJ5S/ip69gW5PbmWxJbiMvxsX
	 8wAwpzka6ppwwhlQBHWlHcKMEeGPJInjwFnR2snwbeh5E3btJaHtz/i032Cd+lQ4aLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
	b=g0MxBcoS6VcMq8idO8n5T6XfRV4E4/sKky1MAw//hbAp/b5ppZX6WavKkhdQyEIHJNy9
	 PFD4WNv3tfdi5X7ilxIVHdR1AfpAmbcvrIhnXnGD3S263Osu4vB+Hc/UrtChlNKTDA1w8
	 /G7mMW2eeLTVXfhZlLAOEYYBXy/yoUSh3pwh7+hHD/2w3OTvpGtAjqKFwwOlm04JIo7Oi
	 VR1uPVKZX2qYeZX+freYrbjFCRI7aXiHlAwCGZrBgyIpgbDMDd8oUya5BLXBa4srD9R9r
	 Y1v41HVrieWBOkfEjslwHJoNsK4Dc1PpgwZPy4KzRxdRIwajb1quwrwulxI67LEsBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zP7Gg0Iq;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 095E5606A682
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 095E5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zP7Gg0Iq
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so5345665e9.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:13:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592409; x=1798197209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
        b=zP7Gg0Iqs4AWWsXvIRL3+0/sPbEvn8IMp2vs4N2cxpKejUlZdoQlqYXHuef224PwqW
         WM3t1kpd8We+TOH6dChStELXG0E67znnSJuokLjnhF42ESm5pc8d9+Sjk848ZOlJvcQ+
         S2MuwURqh+3HQBpIPvgLRAm7kso+YNorxsbyq+90Is96KG1543YUDf+MJk4UHI2RtaWz
         NU3akykDPf7DiR74CexzPUM0Eiqc+tPKwR43rEynO17iNamJyhSCENgeOX4KpUI6OKKd
         BctGPfXFcSYpT4lCEebqBoJE+wfv4FjftJiIM0dyGctX/vBI5OR+M0tabyNv4UXD/JAx
         RsIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592409; x=1798197209;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcZuc8P0vO9G8bdX54uC63Vhg5hNv9OZ8rslleRqqI4=;
        b=XQw3bnyQlmK0sgS7pO23Jeu1RChVb22esXX0NnbVCB9qHT0usYI5R9jtqeVobLoS+2
         0rzHcrBtKG/v6TPBlji84EBgXkIFgoBrq0G6cgin6brlIyl4yV5VZbWDU1ADeThjF8hd
         EW/sulcUodKNCQ7frNNzsLe/v0WYNd1c6SoPnsw41Mhwl7bSm0txHBdETxSRWWqr3/We
         wCn9jkl01ZQMLrYJidbtP7KVa5KoDEIcSFRyKL/AfYg3oIQaH7EUri42RTTLQIH1XnTk
         c24lSoZ9F4LBl4g2DREB9oQFpxzGeo21/QkQ/MJFhxx8GzJKtEFR52qwDZxiDi7yVsA8
         gfrA==
X-Gm-Message-State: AB4q+uGnk9f2f0Veeappaz7v7sBnKgMbJ72rGPhnfBTJ6qPgWktzLDVN
	LpWXs1RGZBu44zR8AbyJ4KVoH7eOszdBmwUkBS16vK4mqeWxdyqziUjtVF/goRxLDP8=
X-Gm-Gg: AZFdTZc2RviW5n5X/fKIv729qgGnetom6Y+QmDtrPhxMM7hkTtcNtHGGEriDlHx9VGH
	L2KGhD+urkSKBEhUfph1FiMatlb6Kp+lFA6gMyH4JXm/MsN+narftcv4mAzydfE+ql/4pqcQX4I
	iYd1+c/xOiiNNG2TTiNA9GgHLIaQdtP/FRB0gdTn37dhjHrn80FnjinMHfV5zhOZhB6PWoxGaPR
	z7U13/35QANoxlVfhJP8Iwp1wkaPo2F+7KQ1QYua+Eot40dPGyTrgOzO/Ymb6wGvBVusu1CZ+I7
	v7caFh+dWamCqlBrCSlVaDpqqpjxtGawaQpWcQgTAarIjmm/gNwoZaEF4tJRuGK9bo4pOPKH/xf
	73GNXg7jLVnqyO21azXhxuDfi5VTARdWAozbqDf2JRKciPEur4lpmMbR8Z0rv1SPCp4dIJ3xlXU
	0Qu8rIsybFvHUaOo6De8TsZuPk0x9i4QI81oJfG77s+3ucUMsaQV7gBjyaOCv/ji3lPrIN17Of9
	W76Bq4CFtSQpogv3F6PYGagAYpOZGUVgKNx+axwq9W3uVCEWIa78/RtnR7an9zdxWDoe4drsCdb
	oATJuMbcvAtTUPqJ1UCEofk0KHSptm6/nX52UgyXCbCSAvtaUMK8tX/FkBsYwg==
X-Received: by 2002:a05:600c:4c17:b0:4bd:8d60:42e0 with SMTP id 5b1f17b1804b1-4bd9900e904mr86327365e9.11.1797592409268;
        Fri, 18 Dec 2026 03:13:29 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14210228f8f.3.2026.12.18.03.13.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:13:28 -0800 (PST)
Message-ID: <b2e9692e-2849-448f-b977-edb6b26e772e@linaro.org>
Date: Fri, 18 Dec 2026 11:13:27 +0000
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
Subject: Re: [PATCH 2/2] media: qcom: camss: vfe-17x: Fix out-of-bounds line
 lookup in wm_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Depeng Shao <quic_depengs@quicinc.com>,
 Robert Foss <rfoss@kernel.org>,
 Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-vfe-fix-v1-2-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:14, Wenmeng Liu wrote:
> vfe_isr_wm_done() has the same bug as vfe_buf_done(): it reads
> wm_output_map[wm] into "line" before taking vfe->output_lock, while
> vfe_put_output() clears that field to VFE_LINE_NONE under the lock on
> stream-off. A wm_done IRQ racing a stream-off can therefore see -1 and
> index vfe->line[-1].
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 7319cdf189bb ("media: camss: Add support for VFE hardware version Titan 170")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
