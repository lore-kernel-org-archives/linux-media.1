Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990785;
	b=pKgGiqbazs6Y8tMe94+WlZDujQPOsg8VU66RoS7oZU48qGAfF/QIsmpRUJA8JLTQI0iu
	 7I9A8wVY50e2Xz5kM+NI0CdyRLq2oIvVxHD9patDIFSqNS9pOFcpRVGdHj5OgQqEZHr4D
	 WvmJWvxJHBXkmflGw2hJg9+7oDB26s/XHY+lE+CsSVV3jOWabqLbanSQ5XEcYawdWAEYI
	 yXhukfbQG8qUCSgZxiWWSnUUjQqz9uUVYqSWTwhPitEc3UetrXD4UWWiIBa8yZAzajQqv
	 FRcJ9mPCE7btqi3Qskg40Me9BSFymDlZk1l3ervSpDMOXdLsoOjwMMaGS4Zga6DgyMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
	b=kch0BKjJ4cFgTHv58u37eUM4E8wRBrMMvw0T74YM2PdT+xWeW6ac8oVl/Jwp0fnxTxtF
	 phf/UtyySUVDBa5pzQktL2/r8mcD2YzwKF9PVK8jzlIKqVjitYp5o8ydalIHPQw94Bojq
	 /Mfdkb+tgOccaoCEpLVayEcdBvMkDRSwLcuCDOsxciWoiJ2yywLG/11/LiEQWlZaQSA6o
	 d4UytHxc2FhyKJG7vgi13kt1hcIuZK2uRznCZIe8Hh37p8b5G0zmaLa1lwr8BmQnNARiF
	 Zdv+kztyRrzqKQMPc3XiLTwozZJNoSIx5evqULrHoIm+JtI/zb4rlCV/5luwJhrprxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT9UHcFf;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771F2606A327
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 771F2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CT9UHcFf
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso848498a12.0
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 04:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990784; x=1797595584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
        b=CT9UHcFfJuj4KGlFqMzWk6885XrkQmBFEJLlrO6RXmuLzFr7gibJX+VqB7JFGXsNEO
         JpOX1FDOVC/wj5KV/VAaTQdObwonQ6y3fNVzYuIIuEk2cvAUdkx5mYryGvlPrQ4iyPkd
         e95EFb4bqA++kBO/NmrSQW9W+agogOU6EIt6It3pl2GO2x8+xMcUIRllytg7BgXolVEu
         sfGT/NFNcCra6CuFxAk6PFacut26ZZ6/CLt0Gs6444FwTzJHl4zYGhnoqTbF82I3AEZD
         oGjRlIHCl68a+F63cwdHh2RZglJ9R439mGtKn9Hx8v02ND3a7TAYg8IYrt7iQC8kBFDu
         wkhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990784; x=1797595584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F6CD2XmiFYQ0YK0BiadRCOkPXsr+s1McUSb/TBbDYbE=;
        b=11b89SQ2HNTY9pcz4VleB/1eVLcYm78BKSiuGbQpAYSlMDrRn0fRv6NS/g8ty4qvgx
         zTSGOTRggRMVYPS0uGWAe6/SOTenSH777m7m8NGphJTYsinvx5MIJI9X8MIYcGJmk8Bp
         L83bFW1jYgJR2idpFuXUJgA80QVYqxvsKJSZjRFlISHOC55ge5A4zGuyMSuvw5IqW6Qg
         U4d77o/zsU42CpytgD1QkgD4OI0szSKbmG/T8o9TiML0SHY26giKDVPh/0cp9qAMWkj4
         WhVDoyPkoxOZ71WAbtoFGsf13GcEmPKns/ns/9fPRoy5yFztImkRbQZKziyhukRANT/L
         Q/PQ==
X-Gm-Message-State: AB4q+uFObm4cE3GC22PXHj6A6Beirv/WrqbWv81mbL7NS3VhZyfpxnMi
	CUHr+gMarV0+OPqSmRk2pH7BZQbqN4KmRHu+uVTaCUx4sBMLvhrcALER
X-Gm-Gg: AZFdTZcXQL0AiTMUavObP4viFC4yGhSULxI3mlwgz6qxZNCxv6P+Usljma//SSlBrEg
	WJ2nM16jh83uEQ6Uta09afcBvMorS9pUcUWBXJizFUytjEVbrM0em0OAkWNyBNY4JjM76TzKUVy
	+I9Lr8QG9ihFSY7xZh5BIU++uTTDKzwZdqekUVDXsACsuD3jHgSQ8eK1AnLwofQqC+utclqbIQA
	xMNIokAAlNFSL4I9dT2ll3lrAARSPOsAOszvIO/X5dvXKnyquv9K4hmcx7DUVSStOntzB/EB+Ka
	23Jv/Rvu/3mxROLQQYPsdnzLYzkmjwxU/9+GaW6z9VF7jVxEfz/N2FTdcZQeGwmlur2DH2xnDoC
	vCrETVwfVo2anGGxqL0Ni30olfsH9lJp7KE/uF6brO7ajSiqV0xsMczqNBmNI6psJuY2MdIa+Fm
	MfIfWK4MYX8+KJxFWnIJEV7B2CnAoSzfcetxwttuGJ1Y5UbtsHHqdplCr7GsleNgRdtKvWsVw/T
	IVLaIm30Ld2mh3us8dsgHIufk1xVYZT6O9H6JcmiQr5F5NfkxAE9p4hxsQMts0IxmPY4Il+hN9P
	jftTyr79sWHxfxlinC8bW0cy0WA/FJmKREfDGmV9XaUHOds5iIIp8ktWVonXaEFQtv05zdkxfv+
	ZKfYmN1cBjQ==
X-Received: by 2002:a05:6402:cd8d:20b0:6c0:88bd:86a3 with SMTP id 4fb4d7f45d1cf-6c16d74bdf6mr1137587a12.38.1796990783635;
        Fri, 11 Dec 2026 04:06:23 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:22 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v1 2/2] staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while queue is busy
Date: Fri, 11 Dec 2026 14:05:48 +0200
Message-ID: <20261211120548.152463-3-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211120548.152463-1-clamor95@gmail.com>
References: <20261211120548.152463-1-clamor95@gmail.com>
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

In vi_s_ctrl(), V4L2_CID_HFLIP and V4L2_CID_VFLIP update chan->hflip and
chan->vflip unconditionally without checking whether the vb2 queue is
already busy.

On Tegra20 and Tegra30, buffer start offsets and U/V plane offsets are
derived from the active flip configuration during queue setup. If
userspace allocates buffers with flipping disabled (start_offset = 0) and
subsequently enables horizontal or vertical flip before starting
streaming, the VI/CSI hardware programs reverse DMA scan direction while
buffer DMA addresses still point to the base offset, causing the VI engine
to write backward outside the allocated buffer.

Return -EBUSY from vi_s_ctrl() when V4L2_CID_HFLIP or V4L2_CID_VFLIP is
modified while vb2_is_busy(&chan->queue) is true.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index 12b61ef5b071c..125be87deb7ba 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -916,9 +916,13 @@ static int vi_s_ctrl(struct v4l2_ctrl *ctrl)
 		chan->syncpt_timeout_retry = ctrl->val;
 		break;
 	case V4L2_CID_HFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->hflip = ctrl->val;
 		break;
 	case V4L2_CID_VFLIP:
+		if (vb2_is_busy(&chan->queue))
+			return -EBUSY;
 		chan->vflip = ctrl->val;
 		break;
 	default:
-- 
2.53.0

