Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828998;
	b=AdBpjG6Mw0IHZqF9mk5ZriJWNLuamD+iIuUYq1Aj2Fc6Svniq/VB45/MfV3dO/CMHE5m
	 VIoWwBTG0v/GGRWDHDgXORMrjjjjO+oAY/yfE9r3M55p4/fqAdCfCSv80TgcibxZC/ZPI
	 uYDvzF9Ww14tZtGBL7NoV4VF7qYGitEGzSvsl7JrwcBAR1awmg3Z2cFHxFxA5osvgZXY1
	 ggoq8KJg92zgkQamAsN6zG1qp0MBmFSMiGzDwToiMYG6xR12hPmnaPMSSVTtKT0Uc4nw2
	 DsnbPxmcY0MGYwigDIjsHlxxdBXyhHjjPaa++lbgjCMDUc2iz9gua5b6fMkkQhrGlfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WKuYB4Tc5BZl+hvXcJUFWD2Ug8J+kL8rPSyEAPW/lKk=;
	b=apnTC5vj0h3Zad5wyjA8r34QFqxPRaAsniekRbWa2tuxWL77MEbUcmnje9FJUBavCsw8
	 wLZNc2EJtb0M4zF9BxaRz1Mb/TnfXUL6aSvgmV/P6aoz2mkCqgdzGb1Ax6lV7snGMdbWP
	 QizkjmJM3O9/gS8e73+Qm/4wq8CrLJVE/Pc8ig3w3lv21yt8UTgLdbMVx0FaHIyy9gMuJ
	 yNbh759lqLutk21AC2WFl+0o6IsFXDxZ+tmJHNGhW6585u124W5Ybt2SKafKH3F1LfgG9
	 YYD3ZODnwDB41CYnrh+6xezC4a9Cj34nqkSLrsz6ZdPHon6Tova1o0CTtE4jrbLOiYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZXXpPq;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C756606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C756606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZXXpPq
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so61977595e9.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828997; x=1799433797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WKuYB4Tc5BZl+hvXcJUFWD2Ug8J+kL8rPSyEAPW/lKk=;
        b=WWZXXpPq1YD72NIFUP/vM3NU69zCgvuC/YZTUWYXeolWXwpn2yZj8xi5ijrNTsO0/m
         epti5d8/Abw1faHd01aU0jWgECD2YUJnHwqvQ+h9PIvEobkUmfgxAZWOuVEkqMtqaE6v
         ahoeQm0/YPs2A2jOC1yY3vY0iSOuTDKYmESV/+8d6ZJ0CmEJtWOF9kKTpYgEXhghk46D
         s2Cve68al4yQNFeLD0I/w1aze+W7gVosOJIUpxcuQShEWrZkxqxLdbIUgaTqN1Di/7yk
         Sa6Rntbmf9KXk63NTVAhxNztKAEzbfFbiBsEbvg36pN0p8jPxxokzHJTGgFDGmt+ZSE2
         pkQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828997; x=1799433797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WKuYB4Tc5BZl+hvXcJUFWD2Ug8J+kL8rPSyEAPW/lKk=;
        b=SM6M1wGWki8ZLtTfIxHVYBOhuPKRbJL0NWkTk8GfAJ34l7tLPGSSW5gwEEw33WQs9g
         czxbT9K5hg4AGW++pq21KJG1XpZ5lkCyPhmrr7LY5LkhSugAkzC58id7OPLfsczTKrWS
         Vt2OLGnIuMOqVOET8S/OodUOojQIB3fSojCr3W+xORTyMz5/5WsJMZj7sNr0V1BoaoP/
         bsd2LgZYUj73FUfEUZFI5MFjROm0UGZM8uweuLCXts2oxI49OAXFH7xD3O72HQ4EjhJJ
         zfUDGKdP1GjlUUrnc/0XzVbjDzHZELneSgmBNEMPQUmMLHV8fky1LVXZzxgz/sxtO/Gb
         4hMQ==
X-Forwarded-Encrypted: i=1; AL+hErG82ExA0UVQ0szeg+O8CSFj1TYGeVndvpKJbUFyaqIxdP630wBvvN/oYLzSWJfaWeUu9/a1CYoZEiHmAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFkWajmh8raa9SLceCX1KENv1rHJ93l+xWjLjUnIE8z25BfTJ0V
	0fyyickaifGeLKVhYChtf52h39c7mhv2nXlEGKvMptunJkvu0FcVxaY=
X-Gm-Gg: AZFdTZc8ZqhI76xG+ldjMR5GODFVfegq84WZeIpfwsjv5tQf86k5WRLM5tnTRk2APV1
	sTBKlpXVE3hK4X73evn7QVv8oygoeSFBhR1zoLDHgTg9GT5nx4L3k39Bx63XI7JC/3p/HTjr7aw
	zYWML3T7SebjJ7DnwetWG/4pt/QxPZRKKHDCW01AkU3fGlkZ44eSra4c6a2ZuPuIwib9667gGef
	GDybQTuLFwivolh6BnbywTh0ovrWpiid6kjJZL3vV5SPqL+xXOs0oTONe5K6bW+vgjWjhg7gkEZ
	k6uNIY6Tc5rSI5jQTJVWxyoSm0Cg+b9VzXxtB6uMZP7fqaAjUhCk3KyMHG+REG0CAOVkL1pDeB/
	vf1BKy7dWlXn/ZznSDhfGb7nJTVuuphRX8wWtQumBlT9Ixs/2wW39+Wx6S6PAqEBW62tnkUgs+f
	xvGHTu+0YEz+c2xTRZidNOt/iSp6EF9ASmwdGqEX/tx/b/GIwp9zv9ppxB19xyUYDLdeMILCuRX
	Iz56pQDu66LROfYIUlU/UVTCku/UR99fCJRSe2LaGWmreMIxypv5G3/tpxA5Z6657N0UElu2IhC
	JafBPNMoxbTq0XLF3ObBvQZi6AXyDEHRBNSuDEHWuvrTi8NxsY8HwFkRxS/MqRvH1FO5iquX9S7
	DOFMvwP81xHDYiYJfiQ==
X-Received: by 2002:a05:600c:4688:b0:4bd:b787:3d6c with SMTP id 5b1f17b1804b1-4bdcf8c0d86mr539138745e9.12.1798828997057;
        Fri, 01 Jan 2027 10:43:17 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1062830215e9.6.2027.01.01.10.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:43:16 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 0/2] media: iris: fix sys_error recovery and disable_irq() deadlock
Date: Fri,  1 Jan 2027 19:43:04 +0100
Message-ID: <20270101184306.42173-1-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi,

This two-patch series fixes two concurrency and error-recovery bugs in
drivers/media/platform/qcom/iris observed on a Samsung Galaxy Book4 Edge
14" (X1E80100):

1) Reinitialise core->core_init_done before iris_hfi_core_init() and hold
   a runtime-PM reference across iris_core_init() in
   iris_sys_error_handler(), so recovery waits for the new init response
   and does not run powered down.

2) Fix an AB-BA deadlock between iris_vpu_power_off() calling blocking
   disable_irq(core->irq) under core->lock and iris_hfi_isr_handler()
   acquiring core->lock.  Track power/IRQ state with core->hw_powered,
   use disable_irq_nosync() before powering off, keep IRQ enable/disable
   depth balanced in iris_hfi_isr_handler() when !core->hw_powered, and
   synchronize_irq() outside core->lock.  Also preserve IRIS_CORE_ERROR
   on entry to iris_core_init(), update core->state under core->lock, and
   schedule sys_error_handler on iris_wait_for_system_response() timeout.

Intentionally omitted to avoid duplicating already-posted work:
- cancel_delayed_work_sync(&core->sys_error_handler) in iris_remove()
  (already posted by Vishnu Reddy in [v3,2/4] on 19 Nov 2026).
- Note related open series on linux-media: Gourav Kumar's
  [v2,1/5] "media: iris: Tear the core down when the firmware does not
  become ready" (22 Dec 2026) overlaps conceptually with the timeout path
  in patch 2 -- check coordination before sending.

Thanks,
Nicola Nicodemo


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
