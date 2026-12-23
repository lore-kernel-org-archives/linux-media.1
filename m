Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010413;
	b=a9yLFSbpJmFzTGqhRgbhnRzauyxFPDakOx44IfBAsn27NwSx87gzLINsCc6+aqkYRs6N
	 yhh33C4jCElfUpAYUzTX0utYY6yh7NbHZSma9PqKD55vpwuH57JyQKVyNIBu+P6CEMtS2
	 hcTMM9pcKrwkXWbH9Q7+oO+qMxfZdhX5XRAf1o7bp0WKrdFfsyT3V4ubYuzeQ3u0UB3iN
	 xbj6WtEABjliltzn8KZmqLT6JKVCy/7IBJFkkDUQ/MAA0QO+FPcaGVfERcW9ROKhP97P/
	 fjX8I4zi9FJGs3amcqlKDuU/ILffnpD7SOjhAnWO0sgDmvUzUPuo/xQaT29/a+wFpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dc7MNWB+NVkTPqlUOX1WXPDka0/+OJ4i7+/3xgh2t84=;
	b=3qq826AcCQbbhdqFokmCfyJznDZyAgGXl7wczjXyWqSmbiOAkqOcBYnojV6dPBbn6xa8
	 v1xexeTj9JnLqYnV7JNdkQFrP7w6mAOiG1quiVORXSUfFOcYfcUgdc6vALcRX5hp7Xiua
	 u5xHNpwG+T5LePs7CTl9CM1oiOYIRN70wR6FoTg4OfDUfWHujWpbqNnNreNYaZNb705iE
	 URvt4GUklonfCdjDtNK/9b7uqSSSqhW3/Owxh7XUHm7DQMcaodJ8LVTshda+ZfBpqZ8gH
	 5pCSsy7W1AH+kYBIuoimzH7TEPpIsEY0TuzMuuh3C0Otce9NOgyuQZx4xtfz1eKpdFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MDTcAVM/";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5626A606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 07:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5626A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MDTcAVM/
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38aa42d64daso2646563eec.0
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 23:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798010412; x=1798615212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dc7MNWB+NVkTPqlUOX1WXPDka0/+OJ4i7+/3xgh2t84=;
        b=MDTcAVM/tlKtKRQtibZsZcv004ufglwwYlYw9b1mXFTTL34ifoKzJzcvWNm/Co225A
         Tm3c1IaHHE1fcoj7b7OMUsUTJiOFnY61hXnshHQJkJpSay5pSt+1Y5ickJvq4Njfqbuv
         8/9eFgw6XvFXimODauZMMp/kTcUrL8VDc2B11PUZo6oYc6PkH5Xe98RfCOIk5DtVQgcQ
         jByy++gM5FKS0KIQvMoGZ9CkE3/h2t+F9tXHFpZGEzqZFgUfZKM8aeaHT80sI+Ue7sop
         L2jS1RzApvy3rHak4eK8oF8v3ET68jcePjG9EQUvA2RN8Wx/QQG6m0SCanKJnwWV+bhI
         Uj0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010412; x=1798615212;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dc7MNWB+NVkTPqlUOX1WXPDka0/+OJ4i7+/3xgh2t84=;
        b=NAYMHt3TgK7lC5/t/RyzAw8aCKBM1cGyrtZ3C9KjdeFslZTXDwWqDpfPBZCPUy7hbH
         NcUSqGBgsRpJxwaZdDElYGEnoU8HU6NVwDP9y+MlsboKbQ3hBtOMs0GALx+XFxpErEFQ
         WMrzCjBqj4ufoUB7kJ5oox/cru/kQREwrOIFdvkoGAvY4Lc9fLDb46iohnk/hleYox/C
         vFnTVfoV5wEkQ7ON4oTMxunGKzwabspdLH2kfI00jE9m6GZdCzlNl2fvHZeBGBxEhzFS
         DrcmmFeG1+eQT3kZs4AOgWFgxbgSS50TgQ3y62xmvc5pfONR+nAejpP9qSMLNC9HhyIg
         Ed5Q==
X-Forwarded-Encrypted: i=1; AL+hErH6GbQl7qfXkEybA0g1u/xn7ugfY3hrnFEDl7vrZgvpYvPMYxcZ2Bc5ZJ2Ai0LKTk4xLTmU77WG81rwOQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrYQ0iLMjQJbsAO+aCQ9CjozDeS/XTQ3wlmMOR3FL5dOdRnNWS
	UvxouqbqpYSW7D5Q3hrSZ+7cD9KfQpHuCGALkC6Aq5WMsY5keH52x3nf
X-Gm-Gg: AZFdTZf4GBk1lcyaRG6KwRpZXvrDN/DWaIFdJjfWCuPG3Mee52jWGXWIrRdr4OfZJ9M
	sArOY4fRNB9XJpofEVJIORRilD0TAIlZJjB7pypnBwUgLFVlW7Yyng4ZQYK/214BNIgbuR3Go/u
	Hq+cyqCnAGMWs/9YwkPD0e0KmUBVGQ8OIdk/XdiQ4HaCkx0QgwWnwauBGk/bwIkmj012mw3TiOI
	max9uDrzGGzmEVH5m5Yr/0Icg0ndQ31ACBqUDnOHXp3t0sdS1zVSftsxAuo0AtAgCo0PlHhqCq+
	a5pV1BoUfe0eZuRxYUwuAgZZKkDO+vtxEeZItPnVYfd1ZyndyXllBAw0ce8qDX1+icjW3zN8fov
	hhrRbaxic/7daGsCcTNs6CFQvoMZ9+pOuI91Yg6AdImWUi579qVDkeRmZZ2fKqRp/sdg9bRFrJs
	0+ckRwxdQF9kHXOrZGZWgZPeHzo5AXyeqAGJdQ3E4qG5vtSopq504NWo+Gtn++QerqANdcKIhnO
	BwTwpU6pueb4jlHsTRbrOF3yPlMSN3/EaOLNPvAGodyy+3p2L1Q3801FAV0n3g/bMbpb3JJnI1P
	s3aYfjs7SCZ9nq5+v09peXEAjEqePZebQTs8av3ib3pw6R5gvpKVruvR9K0qDZfkmNMU/GCs5Ua
	BFkJQDVYItkay+o5YvcYIo8YWbJENOQVjtxg=
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr6962781eec.5.1798010412179;
        Tue, 22 Dec 2026 23:20:12 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm49784062eec.24.2026.12.22.23.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:20:11 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Prapti Patra <prpatra1782@gmail.com>
Cc: dwlsalmeida@gmail.com,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH] media: vidtv: treat mux_buf_sz_pkts as a number of packets
Date: Wed, 23 Dec 2026 16:19:43 +0900
Message-Id: <20261223071943.1748316-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261219181427.140798-1-prpatra1782@gmail.com>
References: <20261219181427.140798-1-prpatra1782@gmail.com>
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

Hi Prapti,

Thank you for the patch.

On Sat, Dec 19, 2026 at 06:14:27PM +0000, Prapti Patra wrote:
> Multiply the parameter by TS_PACKET_LEN, and fail with -EINVAL if that
> does not fit in the u32 size the mux takes.

I tested it in QEMU (virtme-ng, KASAN enabled) with vidtv built as
modules, tuning DVB-T to 474 MHz and reading PID 0x2000 from the demux
for 3 seconds:

  mux_buf_sz_pkts  before                    after
  (unset)          about 30000 packets       about 30000 packets
  2000             1180 packets, overflows   about 32000 packets, no errors
  22845571         -                         -EINVAL

The parameter now behaves as documented, and the change looks correct
to me.

One small remark, which is not new with this patch and need not be
addressed here: small values such as 100 still log overflows, because
this path has no lower limit like MUX_BUF_MIN_SZ.

Tested-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Reviewed-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>

Best regards,
Hyeonjun
