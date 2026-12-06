Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796549347;
	b=e5r9SJh633TlKA/9YYtxrrwujb2bz5o+lRpckjJ3pA6xlV2IQ+qvsRVd01SFgSbFAav8
	 Abl9GwChEVHJsZNTLQnFMO7ci0hOB/E6xCy1mCU38BNFZ7fW5sroY2MPuG/QG0kBXoRmM
	 Dh/xSp2SC+uacGMGkFUomXRSozdIni/M+fg7H/zAE8+vUesZsTJe0a+4WCT5w3bBvbxIJ
	 Mgb/X8RbiQ9L3GeaX7CLIjvKSCXtJgK2Oo932Wz2D/ftAvWg0PWD7cawzPbTL4aarZJCS
	 obXJte7q+XNlQCDPJiZggWf6za24w85ja81WxER0e3n1jYyomyj3ejdoWSQbqdHGmuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796549347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
	b=dgVuleQOI4COdRnw6MV2bh3u+HqgKG06ZhlY08y+G3Ku1ywXXvVvXYxWJXFqzxcegY43
	 IO3Q8sKMfFyi0poZhYnFyd9rEzVLUGtRlMVKEhjkRZHy6183DjbMdbrt7ZhStqRMNkQt8
	 gKjc4bkjO1vmJVoBfxC+TXLwxyJd2oBR1KhdcOalNHt2zZuW8XvZFUnnYCugUmNDReBRe
	 1AaleqdAI7DGzh5Tba27PTHHjO8IhnCy5uvyLM3qKGTNWP6rozaXrmiWIXtyCKFL19s7d
	 TPYCDjTqHqbhHno/bqpVOlOs7mm/E4GZeHV7NVHo0mGeW9DIx6oPBkH9XXLw7PEdjsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKn2352a;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3814B606A321
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 09:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3814B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wKn2352a
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48df4f7ccf4so212927f8f.1
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 01:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796549346; x=1797154146; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
        b=wKn2352a8O0OnHq+WdSGwCBPglmAw2APqsWAGaOaFzR2Dxw7eMIV8guD/+eke6uzva
         Ku5ct2qIr1c7/VoB0+RsIcrmMHuniJFN0SkHugBn1KaSBdSHC+YDhhY29mjgezEZLO7T
         9RojTMMt2jLGD6o7PJxmbUfT2wh7vHLoGFulhJE/iVIruYn0vVaELlyyD3JsrDszwkBa
         8Wxyfpb5if4BCSCMiCfG/VW9Q7r0gl0cGyehC4IDK7a7CGEUH8+1St526Ig5ol35JJpG
         tNYdpoarINWQTDJyPmgWnW9UXxkAU+qN1JwY8Z0fG061ajU6u8NSqi1UV33UysESBknS
         wdYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796549346; x=1797154146;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CapZqSOv695UbBLoxK6tFBhfCcAiWBX9bfewsPslVZ8=;
        b=hAR4L2ZZD6S29xdEMhdd/TJI4qSVzG1OR9XApISkuFXj8R56PUJ4FuMqxHD7ms4GgK
         J2S4lAytHmNprd2xOAFc7Zbz3l0rqbQKC6fBvw7G2jCyQ7cwYJ7IlrBMIIDgi/ldFhgO
         2Rl2bjdw6F1jf2Zu8DaSHskQuQuc2Fl7NgvWv5TA5U928ha9I7jCCQ1UQK2ZePsNNKTz
         GOFANgWxJgbXdOmlzmoifIt44MYixjcFaY/O+oBf+efh6sIb8MMkcZk5C2VE3+k6das7
         XzPnhgusWdI4n/IiZJxbGmuL4VlBBXkhIKqP272p1Wzk0Rb45j5Vsp1R/Xk8NMozVk49
         o8Tg==
X-Forwarded-Encrypted: i=1; AL+hErFp90xdz4Id8FqCqJs8aFtD6OhnWdNCpRd+V8Phe3vCxpoAMhskCA9NoOQoomc4Wq4/VoClban4ANDYrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uExJaQ3v0Ep6VzMg8MhM1DtEUEOKC/a7uNbsNQCbBdSwcpX3BFR
	OdohcrvHr4+WJt0wLNmGSEFE6kGFYqsGLHCYtsOdMRel+VwaWwSLeGXa
X-Gm-Gg: AZFdTZe6r6RICzUsmqCtb3gGrIaTDsmcDWE8++GLZ9uh01q/G9p3zvynAMgnxbS7Cg6
	J2oahZU6Zngz98ZkgpD0GXEsANZ0aSzp+xlEY9pFlbuLLvcQAk/v0KJKQLaprDzEJuftAdo1iHh
	MdAd5XWzoAc5KdBaI+OUnijO75NyJGPhyFFe7529gW/OBg8S1CjYtWoM4bbTHeRfmLaI7DHApgD
	5dGvrAr4WE4vth5Cuy/9JTY/yO/dy0y7VTTUXYS4+Xzir7nZvTkE/Uzr6xQ+x6jUKxitVyinekp
	v+DF9XU2h2GQ0QNG0f22/UGbYovcGY0LN+aXg8BuoQq5ggAmnwwspq+PhffSCRRr3k/VI1UQ+4a
	zabFxguFUX0Aze4tFWFmEfSf6KYroowhp3msDtRvEyCg3PU34kt1DDmK5VmXduLp8MdRQUkb+QW
	292LvA91XcqQcR4FNXMrgORxtffirJSHBzJqksYKhZoE1scplD2RqbZ5rcL9S68ahDxGHIkfmgM
	muB7WZCI6Va8nTn6ebZz56zzWRdX0eGgl/uLDC+UcJFK+FgjEB+e+MaFCYttrtdcBEN4rbBzCC1
	c6QZ77IsErUH2VhJzDXfbePr4cocyIUDH9f4ux3Kj/Uu6g==
X-Received: by 2002:a05:6000:230e:b0:4c8:1a8:1fb4 with SMTP id ffacd0b85a97d-4d42db336eemr10296817f8f.4.1796549345569;
        Sun, 06 Dec 2026 01:29:05 -0800 (PST)
Received: from Termis-ROG-FLOW-Z13 ([5.156.12.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm17925421f8f.57.2026.12.06.01.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 01:29:05 -0800 (PST)
From: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Seifelden Abdelmonem <saif.elden.hatim@gmail.com>,
	Mario Limonciello <superm1@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Bin Du <bin.du@amd.com>,
	Nirujogi Pratap <pratap.nirujogi@amd.com>,
	Benjamin Chan <benjamin.chan@amd.com>,
	King Li <King.Li@amd.com>,
	Caspar Adriani <caspar.adriani@proton.me>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Arec Kao <arec.kao@intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	platform-driver-x86@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 2/3] platform/x86: amd_isp4: add the OV13B10 (OMNI13B1) board configuration
Date: Sun,  6 Dec 2026 12:28:57 +0300
Message-ID: <20261206092859.29516-1-saif.elden.hatim@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <aw84eTXIVXvRtVKy@kekkonen.localdomain>
References: <20261103155313.114347-1-saif.elden.hatim@gmail.com> <20261103155313.114347-3-saif.elden.hatim@gmail.com> <aw84eTXIVXvRtVKy@kekkonen.localdomain>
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

Hi Sakari,

On Tue, Dec 01, 2026 at 11:13:29PM +0200, Sakari Ailus wrote:
> Just a question about the cameras with AMD ISP4 -- the isp4 driver in
> upstream doesn't use sensor drivers, which would be consumers of this
> information, at all. Is there an intention to change this?

That is AMD's decision and I don't know their plans, so I'll leave the
answer to Bin and Pratap. What I can say from the code and from this
machine:

- Upstream, nothing reads the endpoint properties: the capture driver
  does not parse the graph, and the ISP firmware sets up the sensor.
  amd_isp4 registers the nodes and creates the sensor's I2C client,
  and amdgpu looks up the "isp4" node for the capture device, so the
  nodes themselves are what patch 3 depends on.
- The clock, lane and link-frequency values only matter if a host
  sensor driver binds. That is how my out-of-tree setup starts the
  OV13B10, since the linux-firmware ISP image does not support it.
- Pratap wrote in the GZ302 thread [1] that the sensor-agnostic driver
  will still describe sensors in the amdgpu and amd_isp4 tables. If
  that driver stays firmware-only, patch 1 can be dropped, and whether
  the endpoint values in patch 2 are still wanted is up to you and AMD.
  I am happy to respin either way.

Bin, Pratap: could you say which model the sensor-agnostic driver will
use for sensors like this one?

[1] https://lore.kernel.org/all/lWYl1YJwDSh-q2Ew2f8b0BweQ4V-SUnPMSMurU5gT1LkqVdrmWFunj0sSgjC7m66bORBAD_jRCFTt1_ZOkotOMukY46rI4ayYbIfPQq4E9U=@proton.me/

Regards,
Seifelden
