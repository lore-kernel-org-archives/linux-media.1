Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945775;
	b=lrhx5RLmkMdAwvmX+QzUWtOL5IdB8WN46Duy2vximLZyHD0FNcXi5EUsrDERWzGvhfgH
	 Dppp+PLEhN+TQj+htfO1iEysVfPypsiQbhSnVJYFOV/2c/mxlNV3e8+h3dBNihIEu29kB
	 SgQwVkBrpkTBcoXnckTHuItoTlF6avmG5UT41oo7cpE9E/Lv03MkEH+L9+b79L/AZQFT0
	 gULayLE322AX0zXfM2Sdr2J/lllnqJj9ta07tNvsWXiYcnznz7fKuF6GxBviWLTwDhgUF
	 66MP9Gbzyaw8iGMo3YKw8URpaz24TaWBpwyBuLY/zAzWNvysDT3dU/saY0iuftQAm1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
	b=Nk7vxqw48DpQk/Pg29R6vFgfGThG7qutLmjJmRgvOZV6X9RZ9CHyQzpg3gqqdeayJuv5
	 FHoFmvhToP3V7cqCzytElnHB7YhbEJHuBqQ6hGw5ERD0NoKg5VwE7tqxoe0YbaibYoipf
	 5ElpkH6SnXI/4TQ4bTiqTyDQMbF8e9LjYeVvHCNPrnd944CHnlstQmnpkAVtiKAjdEuv6
	 9gQeYi2/b0vWMcT4f5o75AJAsDu+nR1xyFNc3afVOwvN5a5XzUxO8HlSDnVuid/3qh+8m
	 TTcK7uBJ8I7vmbNlkWz7opi3eV93HPiHpRAHl0a5FiDslxPFJi5dHrJjkT6q4/EOiYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+w6HrH0;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0048606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 13:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0048606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+w6HrH0
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so6519135e9.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945773; x=1798550573; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=T+w6HrH0zfA82lA+15V/LOW7N7mkQI3lTT8ZfO1yppZy/+qgCPZJOWQodgRQ2vz/m3
         SlRmE3Gj6Lv5FvafQe3WvqXRizhQwApBq5uPnPcKlJ00YY39t5pM65/SMlsz7EVRQ05y
         dyzwPA8lRfY+TKxZMnfHyWkRABMjy3Z7lFVyGtYVSm78R+9u8ZOH5GO9ELRrIQKn4ySb
         xK/bs87e7Dqt3zHVKO8UwLNFwHdeEWmDxkidK3VCfIg2Zq7SHEmbbO2UwvweSY1SSX4W
         YKn+r5GddFUlhoLLC15nG2jyVvnCfCERh+UlJ9NCmCaazd2w11MaabCyfrEmtR8li5+v
         l+hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945773; x=1798550573;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L0P7ORqZNBHQqZ0HChTo5hTL0guWcumPuKNzUlGTKYM=;
        b=bRDrZMMZWZr0AsxSkqDOdJ/1MEi/Sr0QZxjZpuG435J1mm78PnYRlmEP0cwV7L5WpO
         xJmyRF9YVI9APJHS+cJ2Qj+2yQBEPFLc2dEFl6fchtO+dvKjSO/tfhof7MuviAX9MebZ
         dleSPP4UoaBhhCCiHU4MTK7alt7ZyDFsAe7mtGMHAfpktCEODPraitbh5B/6GLda5hDL
         odBndO37d/oFwrft1HcJxFLDyYvY18W379U7mqQ5fY+mg2YkJfexcvsQlVS6Jb6yepuX
         Oz/9cSsahwvJudIhPL29Im1wyrSVrg9HlkpfzU337QqsJs9zPsM0iGbkwyLfmdzZ23r+
         nslg==
X-Forwarded-Encrypted: i=1; AL+hErFzoh6sLlYJ+JuJwNb2o9zK/FyEnF6LahJavitYV46M2cnSQB8tk1cWBE5Kp4U86ldGXUXfwiR5PR69bg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqGixkdTYmwpIL83j7Dc3KkvhLqyqKyitvqfuPcgiY2oEeOzsA
	8FcvC0zawPkg7WIxZ0GSqnr20LFiPcqPTrxebHpG43KcnrnNVFJ5hnKy
X-Gm-Gg: AZFdTZeW6D/T6Oew/J2VIbUTlqg1YAiVzn6Bw7SDvVZz1cm7DG1CJV3OfUDSSgzFDph
	ERmbl/U3kCOrQW65QYlOCW8rrTAIW8zMv9jDiKfTz1h4CX+aa6PnSU93rKP5YuTNp1zHjoS2ZYg
	TaTtgWigEezKz2s0VTqc2b4D9XmlWGaC5K7uxpAHtDYUHIBUbZ/sabgiCjQNjXjJ6Ytc87W2Par
	Chu1LS/8NegW3SQEaLBnGumZKEGrUTYAb5RYW7WxuYoKITy0tCLNnsFm1FHckiXjpgcI/K4la8Y
	OyPSL/1jYtLMMCpmN5mScfGArkat7jdF07OIexLDxcNhz1iJryimkkQb+lpW9sQ7CXjtUZn0HQy
	SoZuiIZPvxgWCZfunN/8zqkfKuAik7JFC5mouBazGbOXr21eISZjmOgCyjSvrUnwiQRuGOFZLfV
	WkwOYCMUEEapV+00GkDrCstDDXho4e/W8GFi0DJZD8mzk0F4qMVLVo75I8XqeVxIPl/xTtyuvTC
	fdK8n8AColczbYUAFimojZ+DlUtLdMRylxe+ALfnh8wJdiwCISrHFcufzFCy+Ux5L32CxsjuME+
	s4WaIUccbINMbHLgsviMaXik3+bq2mYT+FAW303pz75izPVVQjy5PHqaZObpzGj94sfWr6MxAjF
	AUgG5OT3qMmhLCU+gEALlIs6bfC75WtATYQ==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bdcf8bd431mr33852955e9.9.1797945773013;
        Tue, 22 Dec 2026 05:22:53 -0800 (PST)
Received: from lorenzcoder.home (217-149-165-214.nat.highway.telekom.at. [217.149.165.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm270141115e9.15.2026.12.22.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:22:52 -0800 (PST)
From: Lorenz Barta <lorenz.b.barta@gmail.com>
To: error27@gmail.com
Cc: gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev,
	mchehab@kernel.org,
	mripard@kernel.org,
	paulk@sys-base.io,
	samuel@sholland.org,
	wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open parenthesis
Date: Tue, 22 Dec 2026 14:22:43 +0100
Message-ID: <20261222132249.54344-1-lorenz.b.barta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayp0xSla3hptcnmS@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > Align multi-line function call arguments with the opening parenthesis in
> > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > exceed 100 columns due to long V4L2 control macro names.
>
> So, you're just exchanging one checkpatch warning for another...  The
> original was better.

Hi Dan,

Thanks for the review and the explanation. That makes sense — I will
drop this patch and avoid trading checkpatch warnings in the future.

Best regards,
Lorenz
