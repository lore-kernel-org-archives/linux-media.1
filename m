Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628181;
	b=u6mz3tWoMTTTnQa4VBCi85mxJpapmGdarbR8W+xO0F40j4BnluE3FOoHRJl32E2ApnOs
	 vxD6u2O0S6wG06Q2tgrEAEz1l/kRlQLpDaalfA18PQIcLIGEGEVYnkHOUPCgjOHGjo7jj
	 VtYGhIQlLCirZpcRN4t8ZvU41b27D6AW7PoLGGKuTWds2axQurzo60e4BNbhPVhDsaT8O
	 soHz+eKVNv78gnirOn4y6NdnHkwaWkJl2QMK5QbwkoBoEg0sx8QBbJUTCzGOZJEj1EVIH
	 H27EAbCLbz8+pASBl2l+KRj/GZyCwZpqk0IEsai2n59lWGJ+1GZ1G1fguRMRdGuI22A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vQ91owcMt/zK15y7rbKFRrLOuw8xiIeKomYhZhn9PmY=;
	b=t4ixN/c4oIJ0FlCUYFnF0UaXuYzoPRDKv8kI9bB3yl0sV2EUCWMLlQk5zgeVjg/BbjDV
	 IPlrUCN3ls7oEQ+8mapizW1SL7SVvn5n5twybLvqy6YUZOt+VBibOOB4sRMl/qjuWbPYE
	 eXevcaqkuWRV9knwlCWlIT58p2fTmfEL+gKTFHLeKZOxBjvlRHgp4Gq8vYQJJHPE3U51m
	 RqmLOuNx2l1oAogqIvDlAR9ZGDXeqy49I+vnrz/NKG8Ov/wDnrEx+oQ5XF9XkXGqdP4QK
	 i4N5gHNkpXMih6kFyzAyMNjMGICgeNclWgwDsvrr68HtSMV+SticqgLGrSevoowjChg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFdXHcCz;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A713606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 10:56:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tFdXHcCz
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38af265f23cso15605554eec.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 02:56:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628180; x=1799232980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vQ91owcMt/zK15y7rbKFRrLOuw8xiIeKomYhZhn9PmY=;
        b=tFdXHcCzZpIBaVAIrBdnawrB4+04q5Q+QK9YemOQsR11pLeLlWjT/rS9OFHjiGtFbP
         opwgZUN0Lm24mgAlg7rFkiwmjF6E3kq2vASCeMQymTy9GSZsV8DwWYbRh/sxFI5lHVQZ
         djZagyQpRnR/KzbZckLMI5iGa5xkDhsjnJArmv4NOfd/Gu+jh+Z0IAKEwpQhkBpqxtpO
         Q4W4h+XQPQpda4NrGSj7+ox6xTDhNlpjpMOKE7P5eihfVFlCsHdykBYH0NY9gswS29sm
         5Ad6A+qpQOvuBodbyhF1WcVW/I83+Gnvi/rlS4p2xjXhv/duCeqORwA76J5ewkHRs7x5
         EO0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628180; x=1799232980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vQ91owcMt/zK15y7rbKFRrLOuw8xiIeKomYhZhn9PmY=;
        b=qHh+CMMI/tj3976fsVCouSQ30lTuKO7PR301bp3iT/Qbfvnoasow2tKYqO+oItOGGo
         wqk3YUI7bbwlTy6MuCzhrbWuX4nH94zBUoxYL0qiCpYcIoPSwHegpluUWhn2fNkGfTAW
         zXP4cjSW4smQXfmygzI/0I1czba9OXHuGeAjq5PJOMDKn1Om2OW/6sVMfkk3SbG4W+Vz
         BtX8kQ+6HYiLIgrEIB2RExob/o7if6TB7KRofMvg0b0M/jzMTHXktk+pqOURiAg5USuj
         2wdmGjQhlQZSSlvVvx7ny3u6PMbWmKF1aF63gKzrPU//gZ72GrJvpr4pWETiE/XxJpcx
         /tsA==
X-Forwarded-Encrypted: i=1; AL+hErFOaihExZG6BgUiGm2aCd0DcMTdOsUA/OU60UaGx0mWtwXDCv7mIhBZp6D74fNuTZS4emFP6z9FNa2++Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uHv/D/KGK6LvYGaX9ffNsdLzGS35FSCQ75j82UkXlxtpmb6sVaP
	hH1LFnx0yEhcAVVvDCdkdcKqp+jMTkdzatnEYErYlNGDsXL+7aaVddrW
X-Gm-Gg: AZFdTZd6VHyETtrqEdjKxBoxlTfZQEnhezxmPWxMbF1VHowFXIfPmrDS2zzO0WJV1lz
	Z0ZjavSzSv1fb+aB1P2erKLoUiUfhgB8YWwfNIJM+vAf4C5WndaDvdYhXqNTchtVozNKI1PNgFZ
	fgkCkuZWoGVI8GznMQof/qznpmP8CHMzAfqrncm4CUq+BsApn1EmZJQTxUHM1yVYYYqj2Uuc+wi
	vPve66Fb2U8NvlkXQSTN+T2LJAaBBwYGN+dNfnpd8MY3dvYxNDoE3L4E/jAeCTHHPD+xmIQAXgT
	CiqMnUyfic/U+sxn1J+RBf3LUhkfbiJMOZzy0AVOwoVsBkaksd4l6KCwXwGErHs7msU3hnTZQD3
	o6y89UwbHMD0cFgbqKflJ8vam+hKJimnPBDRBcNYzl0uShafYzucIzT+dUFkeeocKUbWvVxp7FG
	kjMxB9LjIkrCbox9HmPVEsAXWZ1E3ypKgyA3sq48myX45Sk9nCmEm/nWmt1vTHq7zeyjZAOCdw7
	wFcu/R7otUuokaXceNu5/F3WRLvcl1swQsHLI1havYYqYmnclhaq7/jBViwem0rxlsbAa+3tf2n
	eld8XolKmhitmvbVPBtA0/kZ9e8jBE44GpQVp91lYBmmacnfjizGJM7keqIYbAVq3NTvjUhc0FN
	zgpsrtpj4u4FT/Nsb96OmPHAy2bi1/CFs1x7HlbYRbwZ39nT9
X-Received: by 2002:a05:701a:cb8e:10b0:1b6:1ee8:4460 with SMTP id a92af1059eb24-1c9b75ff02fmr23502574c88.9.1798628180078;
        Wed, 30 Dec 2026 02:56:20 -0800 (PST)
Received: from usa.lan ([2407:8700:0:53bd:4fff:c95e:da86:7b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm108853279c88.8.2026.12.30.02.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:56:19 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: chris.bainbridge@canonical.com
Cc: ribalda@chromium.org,
	laurent.pinchart@ideasonboard.com,
	hansg@kernel.org,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 0/3] media: uvcvideo: fix control restore on reset_resume
Date: Wed, 30 Dec 2026 16:26:10 +0530
Message-ID: <20261230105610.111557-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261124100623.2227323-1-chris.bainbridge@canonical.com>
References: <20261124100623.2227323-1-chris.bainbridge@canonical.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Chris,

I tested this series on a second camera that has the same problem: the
built-in webcam of an MSI GF63 Thin 9SCXR (Bison/SunplusIT, 5986:211b).

I built uvcvideo from the v7.0.14 sources with and without the three
patches (they apply with offsets) and ran it on 7.0.0-56-generic (Linux
Mint 22.3). Before each S3 suspend I set white balance temperature to
5000 (default 4000) and power line frequency to 2 (default 1). "Camera"
is what is read back after reloading the driver to drop its cache.

Values are auto white balance / temperature / power line frequency:

              before      driver after  camera after  reset_resume
  unpatched   1/5000/2    0/4000/1      1/4000/1      error -5
  unpatched   0/5000/2    0/4000/1      1/4000/1      error -5
  patched     1/5000/2    1/4000/2      1/4000/2      no error
  patched     0/5000/2    0/5000/2      0/5000/2      no error

Without the series the settings are lost and the driver's cached values
do not match the camera. With it, all active settings are restored.

In the third row the inactive temperature (5000) is not kept, which I
understand is expected because inactive controls are skipped.

Each case was run once. I did not test streaming across suspend.
Claude Code (claude-opus-5-6) helped write the test script and this
report. I ran the tests on my laptop.

Tested-by: Alan Almeida <alan241093@gmail.com>
