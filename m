Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798377115;
	b=YfVo78uy69AqzlUrh8AwHqxvXCD0l4cEBykHkaE1Y6u5babOm9ip1X7YXyKhb7DRqU3i
	 HfElnKQ9Fp/El0LA6FFp9Z68KB5VDialzAp+HzZP7TCEbPEvc11/Fj8OkaNwkWFZ6J19W
	 1pe9Nn+9GJApu/OXkKn32LK2bd4tI+qkVLnTjDUe44l/LBCgojJT2u5vzLB188oq2zeJ9
	 KVjKO96W888lsuEV9GTyy9J4UrMR5DKKQcL3grwRKE99ZHoS2J8FFByyvQMYJuMZOCWVW
	 AZHrToOpDyXtVHnNhPgIFjTP5tk3FBYMEDjv2KfVJ0jfBvxO6TfDHM7LKeHaZ08xsGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
	b=W6e31bdUugDrLxQV+dypzs2ErdCGka/R+A8x1lNph7kEE9jsq9ECvt8hVISgAwaCG15g
	 Ni+0kfoLWN8DPT0GNNQJBoDdrA0eCOGw9r3m4Dw/20zMHpHv/zlYCylbPYst4nvMYcud5
	 iDo0YhXpNastFZdHXtyP+KMU1y1Ro39LONxWp+oZaZQDn1HpLnw0EXnzihcA48c85BG9y
	 QOjYIYNZOojNHQ8FUZ5GrZSD+7dEG1Qet9e0B+sysKPf43lQD8+p8B7heyTLAp12HBj3O
	 XDM6V2uDF6N4eZ8BtZMUAPR2y+vLfp5THT7DF4hCpfLqebD3iryoxWBqwcBkCO409bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="YAlM/8ug";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FA6C606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 13:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FA6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YAlM/8ug
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38abd922fc3so7007128eec.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 05:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377114; x=1798981914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=YAlM/8ugJOGkDo9cpyDBBRveDYSv/xUCxXjRzDAXVAR0SsWGKcZ/SmIMeoDYlnlTeY
         WcRO5qKPHuFoFRhjEgFEKo1Frr4hbqaW+33uPS8LtEODXbOXdhxzhusYyCv9HVsmTfzN
         fQnbKuJat/hGX3lFv3aUbBCPmEArWglpVrcrGc3RfHLymqF7AsHa8Q8I++ZRKQyhVN7A
         kEa1R5YW6vQgelb0v8pc26rr3gVLkwmMc8XFHDEkl73lVT8mBAY3TnolOKkANrnOvHTj
         iGuWXKfmseiTY+uz0LLftKuCkD+6mYRauxfHaGrEyEsEICebwBESnOnFoCaWdca1GXNb
         Qb0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377114; x=1798981914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4dLoGLPpdMe3mE7WuKrf9OR0g2NBzwCrByNxxlpt1DA=;
        b=0MQ5oanPhGi1GJIsagm/F3kcT4MY7VmF6emANHzG9wb1FFTfaS802zA3ALbt/0XJO+
         NsCo9qHY/X5JDU7sqzp/sieSwCjrcEoba5YBId28NYvhYe1/H4LHIQpYMfLfuHWBHHJW
         exfdKkwmN9hAc730z//UpyyW+cVC6pa9eJRIR55FKTqr4okdUXu0hsIPwTrVOF2CgPkY
         42gJ7Zy2EENSxB4eWYpBgD4rrnh1nkM178vcZa7vI68zDf0pwWmx2Z8a30NLGgZcidhp
         VSGG4qam/FYV+RzNlw3vfMYfVz+O3PgIKQQ7/dYPn1vrtDjGFHme8ezWa+qyK0BIyHXs
         hOyg==
X-Forwarded-Encrypted: i=1; AL+hErERrXUFU8gnOccrAFBErz+Ed20Lu0P1JSGyerMV2mFf5ctqw6icSwH2EX+vJusWaBF4l5X39b8cpkCYGA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHGxMq/g2tn/ba/RN7Eecj7vmtBdEZjD3e7k6ZNMFjRMUIqhZ70
	GP9ncPv8ikcHoFZpZeIiYaq8H7cN+ppy+JWe4cjNh0+R6n4wW9xu+zB3
X-Gm-Gg: AZFdTZfM+PjfCmd2dZSrf/hshq/IvA7mZyA2xOcxG/+DoAp6dmUU625OPydinOdVGzK
	hFUUoII32sZI1uVNiLbEnsk9tqbNaoC18dpzqDw51s2aDBiMmpmzIsvQ69zA7XNqno3nLrnN5rw
	TyJOgV/MCHfUVV74l2JDo10SPFcSKM3W5ELE5Bbf1oqDSvGtgSueqFaFO+G8aZZ1rGX8C9kdiPw
	NXyS6rpNDfbj/ZomKRbWvZaQZPtvumBIFUdRLyTLFuvjzPw6lP7birabD80qNV3lPoiL/rnR9LD
	UnqPgYBSJR7MlNgpApFLrJQop12SySyt5mpifw6zyobnUy5Xan7EWMPPdmNesFKlssUanmKJjpO
	ixftfbnJ3PSGikdcJXYG7Wu0RNLsdvT8xeLyfDfFxzNhl/SfpwiAdoN26BJpCQO3Qa/4hOF9wvj
	WN9uae+K2nZyIgJxiZjArEkn8YKBavj8qRn1/cs6RFDndCjvxwUH6KA5uu41Uv1g1z/i5CwkXrG
	9QABFx7KW/mFh52znT84hFkYGWW0/ZKR+760/tG1GJ+RFzEkIVJTP5w8DvKo4nSmKuEp8MbdhFW
	RM+saoVkI3hn7h/Fhim0Paewbe64EDH9To9NSQCfaqKhXNrSljthQjeI91M6BOo8jh5H532unfy
	SvDb4Sayn8cN40Ctn5cH5bACrl6lwAqjHDsVIwgjeNRq7WMIqeYNewLp9H5OHoNHzhbpIBShb2W
	YZXZ65owSxpA==
X-Received: by 2002:a05:7300:6da4:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38b2783baf8mr22670265eec.6.1798377114192;
        Sun, 27 Dec 2026 05:11:54 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26402538eec.13.2026.12.27.05.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:53 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Gourav Kumar <gourav.kumar@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 2/3] media: iris: add mahua platform data and enable qcom,mahua-iris
Date: Sun, 27 Dec 2026 18:41:47 +0530
Message-ID: <20261227131147.320-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261224163612.294-1-theflyingrahul@gmail.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com> <20261216-mahua_iris_enable-v5-2-524f89fa4c91@oss.qualcomm.com> <20261224163612.294-1-theflyingrahul@gmail.com>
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

Hi Deepa,

Two more findings on the HP OmniBook 5 16 (Mahua, video-firmware.3.6 from
HP), both with local changes on top of qcom-next:

1. vcodec0 works from Linux if HFI_PROP_CORE_ID is 2 before
   HFI_CMD_START and 4 right after it, before any buffer is queued. The
   firmware checks the ID when the property arrives and again at START.
   H.264, HEVC, VP9 and AV1 then decode, with output identical to a
   software decoder. This only goes around the check, so a firmware fix
   would be better.

2. The encoder needs a larger ARP buffer. With HFI_BUFFER_ARP_ENC
   (204800) every encode fails with a session error when the second port
   starts. I tried sizes in between: up to 356352 bytes fail, 360448
   bytes work, for H.264 and HEVC up to 4K.

Does your board encode with 204800 bytes? If not, I can send the ARP
change as a patch on top of your series.

Thanks,
Rahul
