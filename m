Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619515;
	b=HjsXNf4sIGg8lcUtB9r5zqQWRV+AP3njX5g/Hh6xYkrD/Q6IEBXqexzDHhkF2JrNRB0k
	 Hqm+PfsSY0LFo34khKsNtyweCkyTTHqK4kkq264838qC78TFh1r1X+eYqTXEDEZfpIT33
	 TDYnAX9WaM1HlKiF8OOccmXvoFrLMK/mNna+uGhbrlo7DaqteK1KBQ4sEOabHQiR7T+KB
	 UYkvnSDUayD3rgeB+7DwADkCsY4hIOTZsdUo/X35jhp4YDdwWpYZGvXmLUKSpdp01WQ6P
	 yscY/nto/0a6ZUyIIhSONequZ/3lvLdDExNHpXAPQzZdPZr5bO4usZZtbpXur0OhnyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619515;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=riKVIzjsc87003JAAdSrJQo+K0dK8TwKQgv9IQIopsI=;
	b=1djq3V3NvS8UnG2f3j22L8q6WnOJhChyL44Yxij+dkpuX2ai49+tGoBmWehwgRlROM4P
	 usYIAtCQAw7VbjxqkzpbzPPFo0K2acJUDO+C3x1gY26pZxlbAK+1CBtgGA0GHX8wqV7Gc
	 24Fthp25MyS72ts/sJpMT/1xwXsKXOi2O93SCWqTFzMR2+MnMyM2HrTahGsDAMPwiChOz
	 FZQCLnH6e8snOoFVp4w7j4VVVAvjhlQ5P8LN9Ty6+mVJeF5qy89ydblBQyGpDYqh2hn5z
	 8MxMNjBDL1DQcRzATUWF5qBQmFdj+sYHQ3nPGK+uOscs/C/GmAKACcMmPP7ZPDTqwmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZhmHgbc0;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BED0B606A68A;
	Wed, 30 Dec 2026 08:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BED0B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZhmHgbc0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=riKVIzjsc87003JAAdSrJQo+K0dK8TwKQgv9IQIopsI=;
	b=ZhmHgbc0Ka066uj+dvOHFF03+9DyO+2ymofu40Qr0SKBZsarKavgmP6GXBkG2L
	6CzXBhvZ0eSVbysDPw5As68DX3oy2fZ5Vokc2ILQIf/s2V51Eb2t8ZmlF2yDSNl8
	/rwiNXx98xTut+1gusqzlrhPdXszbQk3KUHJ5PdyY3xFA=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wAXHpdcwTRrBTOWRQ--.56097S2;
	Wed, 30 Dec 2026 16:31:25 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: j@metarealtyinc.ca, gregkh@linuxfoundation.org, hverkuil+cisco@kernel.org,
 arpith99@gmail.com, sakari.ailus@linux.intel.com,
 linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 0/3] [RFC PATCH 0/3] media: i2c: Y700 camera
 sensors and VCM (RFC)
Date: Wed, 30 Dec 2026 16:31:24 +0800
Message-ID: <179861948475.16680.16258945145640024116@163.com>
In-Reply-To: <river-v2-09-media-camera-cover-20261228@163.com>
References: <river-v2-09-media-camera-cover-20261228@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wAXHpdcwTRrBTOWRQ--.56097S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUY_MaUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6x1vc2s0wV20mwAA3G

Hi all,

I'm withdrawing this v2 media-camera series. The three patches are not a
consistent series: patch 1 is commit b91ce40a, while patches 2/3 are based
on a newer y700-camera.c state (parent cc6ba775), so patches 2/3 cannot apply
on top of patch 1. Patch 3's subject is also truncated.

I'll rework this into a self-contained series based on the current tree and
resend with complete subjects and commit messages.

Thanks,
River

