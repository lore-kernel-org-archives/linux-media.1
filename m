Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949162;
	b=pk8L3hjHIvdDHczwkPHo6r1qxPg00NVuMWKBzeVKOOiKSMSo0ZxFgmTtKOqWTKfF/1gi
	 ydEEUp7oOHWRbs8mjeeKZVcXTMIhxTzeBKpVfVs6JRJwfMyx4v/hxWf+tfL5bAmPsBzme
	 7d3+xQMQZHQvOMyxX8wE05i7Z1lLu9p2KLv3k809wDG97e3uEtkZmd5ZwRgnFSKuedDFc
	 Lohnq7Tjp0ruo3R8Xz9JTrKAMmHD3+ZVhxnN+IFVf478MUmqCk3/ARXpQM08I8h3INc88
	 8f8UJAU7BEEdhmKeI6hSRM+jm/dpPi5VjdewxPH0+jpxAdnD4P2Wm+Q6Vrm8xpEUi4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
	b=imhpXc6qcD8xJGNrjzpGsnRqBs8+gujzFXFi/eTQeXXO9Dqsb23Pw8XJOCYNVMRzX6hm
	 Ras8SQgNkHlBM5RokA06pNs/zrbXuEuWd51JKBfM1d/MDbRgxJss4P6I0V3YCzw5wKxbi
	 XLPZ1drEc4MDI5n3dcAjYRanPpPj9CUPVeTsib9fYeDrhZgcRhkG17jK3IUavTM/iZaSP
	 RPdFS2fEGMLLfGUX+IfRs53ulrdRt5IZfw/PLFMPrpTqK8Rfxh3MP2Nu2+GaE2E44Vo16
	 soTmifiIR/8ONGATfT7VgIpvKvqV03YbLHDDpflgKmdak7j1T1nSzMqDpFrb7y43y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83108606A325
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 00:32:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83108606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=PpD9FoGx
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2948c65dso1241125e9.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796949161; x=1797553961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=PpD9FoGxKCHZq4z29BL40a6UBBwQCEfl6iZZA3reGN1qUe0IV8OUq+eAOOV9qZpkq4
         fWapW2f8zcaxXapWi3wP2797iQKyYMQ4NoLFvZMTLZmfGgDH7oWCjS3ABldZQbs4TdVh
         jLb/NQGmaHGLrFEnpWmRC2zK9YHoXv5d2sgZwFVU0Us8iQ20qay5Um8OIG9yHX/nyNXD
         sgsJW9i7PC3nAN8alG1nckzrbKoj46t3wUB/eSrKcfzeXzw5/pegwR+APzJ+h3qXUe44
         /mR7mOzBm13V/Rw2inmAwsdU1BjQ/TlEF8nk+DCPgBKdydcNUPL0DIFRahowTNHJcaTL
         Ki3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796949161; x=1797553961;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KwH/tpvDViKMG8FgMo8Z9Q/n0xcZVdVyTpOP57vAfsA=;
        b=UGipVl4IZLCpdKs6g62EIT+QV0Q+yVdoXBxkZ2uFrbiOpHC4WqgH+B8RVdl9pHYAtg
         mZBSQ0avUKHuRI8khhAO1xOPIzckbOOKRQolAiTTZAlPlu6YAc/GypfgNILS7acO5n3O
         JZ9NH6AMQ7wD73bGTT2nuVmKM6etYvueRX7+8sjVByTrpSH8odTanJy1yDnQXeMGlX0F
         1yoJ8WBWAo6C70h+uzQMtJ3J1tY8DwIA4uhDeORUnurN4Efl2hOHwVuhbLtSiSQDgEHf
         yh94k6DGd4H1/qzhZUMrr2npk3seLY0bUFm0wkgE1jN7qkrMD+wmmtTrl6g2t2UKefCp
         xRFA==
X-Gm-Message-State: APuU4Z81RrJ4jizFUt/S4Xh634b0nRBnTXE0CjlAG3usRihTHOyHOiEV
	ifHlamlmlcNMVa6gfaPQoFlXCm1aUfM+hT3bqQjPp9LRqhEJqABAuAqoCHzqMUmfZSU=
X-Gm-Gg: AZFdTZd6vNukNdDjV77xlgAZ0+hKiwXU547oojSHLmxCTvaKLrFThjzaep1S71IESmN
	6lydpQdyOca9Ukz9eDPnYfZ4evKoqsVhQ4U/fVFlgJh4KVJEBUuS0BepqqFx3ukJHGeLPrCNYoW
	YyCu5nJ+oFcdzxQwHKqsIUuc5KL86Lz12WFpNBiYWZU1aUoyqunG1J5wrTpChlmWIZ4rOSRYZYU
	QyZQ1Z/FwHfCV0Ny/V/0r7tIqLbjsAbI3xs9AuPfI+rOttEPN6I/wm6v38Qvus70Hvveu4IWvnP
	C95AhdI0hjZPNNm9xfOz0zInEnGUZ08NKx44zQSiCdz7QsgvMiglMttHEi/eGdpkooOX+rugp2+
	/62P6wZdD40rVR+yZ9oBQ86V6c1/J9iOYR9I1OuF6eEByqgTufROco/STWEfuU5kqJWKjDqAASU
	jTSqujw32tbw9M2HXg3v36wI9a9t3WIEMIUCg4BuLcHkZCYXrS69TpwqdPXsGRbZ+QlqzajazZQ
	+QWGqI0Wlj2Z3S0/yIDdQvCNFdfeX2RroNWMTvjhUykJ+knNKLkcieIn0yDUmEXtln+ZH6eM1Iv
	IENxzAx0Clc6YOqO8pnCH3DW7mv/i40rAWzI+DMJ
X-Received: by 2002:a05:600d:11a:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bc279fd684mr12080785e9.11.1796949160838;
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Received: from [192.168.0.167] ([51.37.173.20])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a0e290sm13771185e9.0.2026.12.10.16.32.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:32:40 -0800 (PST)
Message-ID: <3f01185e-90d2-4dc7-8cd3-4db849a12a89@linaro.org>
Date: Fri, 11 Dec 2026 00:32:38 +0000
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
Subject: Re: [PATCH 3/4] media: iris: Return the real error when the m2m setup
 in iris_open fails
To: Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Vedang Nagar <quic_vnagar@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
 <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261203-iris-core-open-error-fixes-v1-3-c932ddcee73a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 03/12/2026 10:22, Gourav Kumar wrote:
> Creating the m2m device and context returns an ERR_PTR() carrying the
> reason for the failure, but open replaces it with -EINVAL. User space
> therefore cannot tell an out-of-memory condition from an invalid
> request, and may treat a transient failure as a programming error.
> 
> Neither function returns NULL, so use IS_ERR() instead of
> IS_ERR_OR_NULL() and return the error from the pointer.
> 
> Cc: stable@vger.kernel.org
> Fixes: fa186c97e3d2 ("media: iris: implement iris v4l2 file ops")
> Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
