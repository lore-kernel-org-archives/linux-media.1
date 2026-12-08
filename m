Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756842;
	b=DHjYY9ZHwXmp+vQ/eKaLaR5XAAaTlaSKguszROKfvfYbcwt7ssn9vKTr9J01Y8xcaBIh
	 rLIlDxfu0Y1Xp9/VQKVWUyRh+ZnhXPmNznUQam2A9H5f+L0M/p7cez78LY2zkkvuWX1Ud
	 rNwrfKOWvqRu2kdlYOo26mkKozTqyTLBs0L7m79oPMsFTK5Eba4Ck7GCMdLxqyZiIy0EY
	 3vuF+M7Ckt4VaSGEEvKzqYyz+s+GZ2AN4tHeXh7fW4qe/IwfTQVG1pYyNsbZNjg44rA+G
	 GFIsb1BN8vC/bir5+qcLRp6G2iszn5fjm2y6LVT+MJ9aVij8b9zCt0Tzuv9NBqhBm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
	b=XNbDXSIDdhgF1mv08vObkj+cpNZMqxmauYB5vPl5hqcJhiKKNRkWEPWoTvKYw/GV13Wv
	 z82CWF37A87lGHZ7fsk3LFzP7gxlc5QUE0is0BqCunVelaVXlbStb1S6rm3YcWoyjhyD8
	 HEpwnoIA2UOfwhsZiXvELSROQbTi1QkzeNHQiTVgtk27KZ90pAXiSdoVfW1+ckmFPQmIE
	 e7z/4a0mfZwXE60EgyDoehSL6STfySZo/+AIBr0MtLkn7qXNWF8Po71Satg3T0qeAnJFB
	 Kmpimsq+36aJN9DVW5qOrguKztKsFm7SHRiTBlYgKyZeyK4vO6T/lB4VPL/L++P2LaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzWa9Jlr;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EE160A2621
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EE160A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AzWa9Jlr
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so7050966b.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756841; x=1797361641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=AzWa9Jlr9z1vAZhyzseZVJGa2vF0vZ7/xLpgoifqxUIyKXlHZ5q13/fwn7FjbkDsVO
         dAcZwTAB8NTxZ47jVQZfUpjSzmXXcFsrCMswA1ivg2tKYmwBkueJC2981mVfopX0qyaT
         vjfU7PoL1ycnrR5yxLPkdzEKEsQoBvKTjlnpMZJpxDuBd96eaySjrJNY2S37TnaV+anc
         2zFx+OstgssnCaZ/4ZzLv9zPcJgesuUgqvWJUjGmuREQEA28qLkdp0fvYbOaauWPt535
         W7Oy+gpaWnjvd/T2/D8weVXx1mJt+31G6d3/iZks5ruwHX/FG7vN5MMSyTB6MLPZlnjc
         ZNqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756841; x=1797361641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVaXq/t4U0fDpm0S7NB+zBoB6gWffMaMGIfge2L13oo=;
        b=1PGS0eaMS1W3//2FpjA5FY4bmnPxNLNinMZqP5cdEimypPO3nuh4xpigPNKidnsQr7
         jVVuax3M9DeQZzuOrDsBdS74EwrwCcUG6A5yNIMojrYwWNuQ6uKRhD7Cx980u72FCLR2
         JEaieEpIlBH9agAN+mSGgxbmY5l//hT06P2jaTDrBX7XHW/KoTX7LvoKgdnVi2a4JWYy
         z89VTZ6Ktqv+gmciijYywvvldyzF8S1ZvjlXPwKKiNo8bJsdtkTEksiOuqb/qcloM+VG
         TCq6wj9VHuQUnf7OHRlJIGK2zAlLle5NLMyZU/opqhzx2vCN6IgXlABTH7kp3egPOn4k
         MboA==
X-Forwarded-Encrypted: i=1; AL+hErHu1HpspOxKDJA3bkQSX/dJeikxmGYl1U4JIcw3TG6Nrc+WUJAP5IOnUkj3sNWqI902wyBP/V/TeHHUZA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/6MKLvl1/GyED3sRSV0wz6PoogAspdgJZK1IxzZiAAX6bhiGsP
	m8AuPskKE3t89qM8mnOg9E+Ba85eCXTE/nP9eOncg+GFNd594JATG991
X-Gm-Gg: AZFdTZdUDjhnx48B150FpYVxTPGp3wgLTly7lBkYCyXAloPw/Cr3zl1+r3GaFt8iEpm
	dnZGUf3rWX9ktdQe6DbIu8j9CnxpD4KRh8ys5CzUNlM0K92DfKmI12xrsZMgEPibAuEaAV3kf6Z
	NJSPzkhccbnX3IPql3NzbZIXQk/zRfkqJAidL3+kgvmEgCBr6OpY6foWJh71w1kmRcze5d9bcAO
	IRSsHu+FEAv8FAEhUc+NmiyeGaQxrBlmUWH+vsN8xWez0p1F/YXiPjvxupWbL1jRnjBTrr+ehw4
	YZBTgP64n9LuGAwg2KCaX7P/lEvQM/L+VMr+vqllby/fgn7nxe1gRPc3MBU3Wkrb0L42ajwfcn8
	6JVf5y4/5dpeJq8JW7lGKpTPVP65Fi8Xehgf/4FstUWX3U2edSGChxD64rlZwTrb1pAmtE51RHG
	mHJoN0vpNOSxD+bhvRJwrBY1oazGHDjqS5CFTqyrq9EKPRVFQqv7ptS9P4ht6OQRSVl0YVRFgP3
	DCmaBwOjdX+D26iNh+fHJgXoSSVKzlu+xLBpZcmJjso2dM0ykdTjvmXAxG36/kgilcf+byHE+6u
	4O7Pe+Nddkjky/MdXcrm1IwlVJKfzGIQO7Xmf+ZZrlM/3t3e4SBbgY4SM3+CS7dTRRSQ7jcQFMg
	bTjkDrW7cyA==
X-Received: by 2002:a17:907:6092:b0:c52:5bab:7470 with SMTP id a640c23a62f3a-c5596438669mr35098966b.30.1796756840938;
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:20 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 09/16] media: tegra-video: vi: Report stepwise frame sizes instead of querying subdev
Date: Tue,  8 Dec 2026 21:06:38 +0200
Message-ID: <20261208190645.69219-10-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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

Update tegra_channel_enum_framesizes() to return frame sizes supported by
VI instead of forwarding enum_frame_size to the remote source subdevice.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../media/platform/nvidia/tegra-video/vi.c    | 22 +++++--------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
index b8fd5e3633c41..cc5904a577caa 100644
--- a/drivers/media/platform/nvidia/tegra-video/vi.c
+++ b/drivers/media/platform/nvidia/tegra-video/vi.c
@@ -319,29 +319,19 @@ static int tegra_channel_querycap(struct file *file, void *fh,
 static int tegra_channel_enum_framesizes(struct file *file, void *fh,
 					 struct v4l2_frmsizeenum *sizes)
 {
-	int ret;
 	struct tegra_vi_channel *chan = video_drvdata(file);
-	struct v4l2_subdev *subdev;
 	const struct tegra_video_format *fmtinfo;
-	struct v4l2_subdev_frame_size_enum fse = {
-		.index = sizes->index,
-		.which = V4L2_SUBDEV_FORMAT_ACTIVE,
-	};
+	struct tegra_vi *vi = chan->vi;
+
+	if (sizes->index != 0)
+		return -EINVAL;
 
 	fmtinfo = tegra_get_format_by_fourcc(chan, sizes->pixel_format);
 	if (!fmtinfo)
 		return -EINVAL;
 
-	fse.code = fmtinfo->code;
-
-	subdev = tegra_channel_get_remote_source_subdev(chan);
-	ret = v4l2_subdev_call(subdev, pad, enum_frame_size, NULL, &fse);
-	if (ret)
-		return ret;
-
-	sizes->type = V4L2_FRMSIZE_TYPE_DISCRETE;
-	sizes->discrete.width = fse.max_width;
-	sizes->discrete.height = fse.max_height;
+	sizes->type = V4L2_FRMSIZE_TYPE_STEPWISE;
+	memcpy(&sizes->stepwise, vi->soc->framesize, sizeof(sizes->stepwise));
 
 	return 0;
 }
-- 
2.53.0

