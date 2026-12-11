Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990780;
	b=IPHxGm7f35UjCxKJRLbkxA/cJnmsPR5mm//8qmTUACVcwRMtCbLiwWo1yRTqp7CiN5Lf
	 kLoJSfB2X1gWD4E1IiFeYd8lNPCtlIK16oykuGHv7K9XixaB6+1xr7wl1mbwRuqT0tEUF
	 HDwi9PN6AU779/XBcSqflz46NYWS6uRUiv/K53A+r97b2vOutzO03i32QfonVPMmxU4K6
	 8BuQQI/SQUCzvh15Tb3sERIK6keEEz1dd1G5Qsia1hvFJVj7p6IOqhhkFAPfzm14XQJ2T
	 47r3WOs4SPrJc/hdvdiO1ELOtn/wwwrQQfOtSxjnOMQThsNkiYFghYGPC6YH0Y8YcJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
	b=YyQcGu+SZmqXOODZ3p/RyVM110xLzz2Q9IhWo/c+pJzynTwFB+8XTfwMgCq+dj4w3sw4
	 IZ56YwzrFmeFu9ApcVZTdW/KqH7MO2B4YQEo14w7QKYrsN9rBkJE0/c2AH3OGcBxC6KFa
	 C31ZV0rbY8QnU+dQIltHRWBxsESNy71UyKdbgBywPqIW8TxZuCzss3a7FvPdZ/nc8vwah
	 Q3VB2IWLLxKvGpu6TA6T9VEU42YLHJ93MgHfsOLh/PeQSDNjckRF8yDcY02mAuj1i75RA
	 KGb68S+wMDuV1nVY711Cx9UycCTtFMXWEC8ECacXsVjJlUmCYFQqDCtjm/K+y17HT/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDSTG+m6;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE91E606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:06:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE91E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LDSTG+m6
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso986429a12.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 04:06:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990778; x=1797595578; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
        b=LDSTG+m6SLUa/QhDDMhkxOdsOd6ygwyyExGvURWGyvaBJOQg2jEeYw+clbZ5yGjrz7
         IBGbNaOGUGNGHTgb6DEDSP4H6+oaMVmFU++3+O6w8roXNrFNUXeMzb1+WD0P6lv5r3hF
         zLChF3JBupKyghCKtS1DHHheVhF3+QxeeLjhZKpi1VTGbsJbXX/boLrWfUMCp7vJxQYN
         YUdSG6PmpvrwoVCtSVdu9bVGWnX24BWe2Se4Ygjn7rcsolXaogD5u5qMrvpNQzNOdEKk
         aIW34H6KI5DMnhOUdSJenInCG5VV9vzcAr9pEum67Y0Q095Szgx/DbAH2HSDcSd8Z9L9
         QuBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990778; x=1797595578;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIQgLhfZoRvYVxuQFJDjYrXvK4z6YcJEghZTjvJ+xrM=;
        b=GXV3LlFaJuEwuSMaxkCLswhkVR31eSzMICv7F9Kk0DoVRi+CP/nPntsFbm2P+VZciV
         PmY1pU1H7yCTlOI47/Y/wMmHniD/S0JJ7pvT9pxODY6BMwNvQ0V0/6QlOF/B8yQcCwf4
         PKvAr/yrqrvkgVgRfCfeqVbmgVL735+dFBZ2G0yKChgaYC3f+yD0SgTYXiyPR9+Rcau8
         mkM5acIrmHeRyvXJ899+VPCySJsRx9n19uoKn20g+NyQmWGYyABFyipYq3FP1dkWF2Ie
         cXrKSydCK0H1wPuXU+fhbAvtcYK163YQAT4bJRSj8T+9YmRyzvNx4+E+oNajSo8K5Tgi
         rSnA==
X-Gm-Message-State: AB4q+uEqgpE/mYxR71VH5Edi+j+SvCent64H2abnHSB+7HyGB5o4yt5Q
	EyvG9jE4gMsZXSw/TMGfAXdnRixM7q1uOVisnmfUhpNTyZLkEt7uzxrr
X-Gm-Gg: AZFdTZeofPAs1FxUMNs+XuOkdDl8mRguy8UafCtcpSlLD9bz+yQQ0OHvhIz02aKgvwd
	g3jx+AlGa1GXJSv79xHdd9W8duKDocIKwwgUeuhTDafwbQIVSUpdTS8tm1SqqvWpfo5lInOxoDE
	M8TqcGGbwyv0kZL7ZFZwBliaBYctrCWgpzE9XmYjM2ghMpLdSsQIGGVNZMv569q8Cmz++9L97NH
	pAnm/Zi+xPXoknxDURKLP2FGFSNOQLew5X3BA0mAfMtE/RTiysaABj0sS7pFO/epZdhYw1J66eJ
	X/noJZm5d92Du4PLeh3x5lqWCmktCk3LjTQ9mF3cGNHzLwX5fr6Yz7PLrdd7FlV1PGLqO03gaF6
	w48rFLPiv0q+y2p16QDzqyPzdLylcmsW5kbYFsI449rm+cGSs7L91rawYQZ5ZbwEeeQIw7XSHYE
	gEJ3gHJcofyOz39TR0GmwpTEZq3yP653HTaWGGnr6zAVhVrIMBzsnVjx7cWbU2bHqYV83l4eCLZ
	Ag9dkZh3/C6MC5ADTc65Kx2kTLKG+S0GXkqx7Vvg6GZrTKAMzg33ddhDabDkNq4xDJyj7cVOwfq
	+Y46UfgjgpAh7OCH8EeNwYsuTwMpn19qlpGCczvTgiBX/hbV8G4TR9OB3zpfCMCM1Bp1WAEeuDE
	h8KY0QRjhhw==
X-Received: by 2002:aa7:d34b:0:b0:6bb:2049:ca80 with SMTP id 4fb4d7f45d1cf-6c16be0ab11mr1027295a12.25.1796990778178;
        Fri, 11 Dec 2026 04:06:18 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:17 -0800 (PST)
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
Subject: [PATCH v1 0/2] staging: media: tegra-video: vi: fixes before moving to /media
Date: Fri, 11 Dec 2026 14:05:46 +0200
Message-ID: <20261211120548.152463-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Sashiko reported possible preexisting issues in my patchset that
converts Tegra Video from video-centric to media-centric. This
patchset fixes them before migration to media subsystem.

Svyatoslav Ryhel (2):
  staging: media: tegra-video: vi: Run channel_queue_setup() when
    *nplanes is non-zero
  staging: media: tegra-video: vi: Reject HFLIP/VFLIP changes while
    queue is busy

 drivers/staging/media/tegra-video/vi.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

-- 
2.53.0

