Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798384255;
	b=yTjW/w4j1KeXP2waU/sA9QQYt1XdhpW9uL3PmsIPThm4EnCyboGWE/DUQVaqO54yCYAf
	 44K/pYSWhDKAcXhv0U44FHIXT1ebyO2OzsDxou70S6cwcKjyCE+1LeU5wld2NEK/eNIy7
	 b4g5HAkCrF3Hg14sme24VRiS8RBOH6lAqQjguqP2suDUl7cY3ujucSvEjb5+K/h3lqZVm
	 sk6H1TRAIA8VEKS3iXlSvLjPuZCVtpvylDvKVheEDd7JQKDf48d86iTeEFfDRkmwgiVes
	 Cg6xug1nDYLtq+fpX8A2URKQT3Ythh5b2nb0TsZwTEOju6TUWrpznf+x2Je+rrlEMPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798384255;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=RPu/a0rsjG0bQ6IO6XYewmQUP8BlHusrdZXhCHgfAdk=;
	b=rDQTn4kDdLca/q3J374s5gN1qTt8+D/7ENod0PX3D9JJcWZ3x+gAtmck3KMKkkP1Gpqq
	 TTIX1TbjpUAuRwEFz8hUMjr+UIj8qWufo/Rm6Nju5PPTXj0LmtetX8SfPh3umz7MCNC3l
	 FCnBVMYRUzIRH5Sj/4pkwURk+xknh2lF4l5c142d9Bl/BmXEg9JdhZ+g8MbM2RWU22tJ9
	 qlNimUcqMHVSnFNAjHqWDnCirYoXJRVOELRpiSwDWVx9Bg5HCUlSClOrE1KKGyIA0v33X
	 6F3LWOZYhKliPtCeNRkjjoNcWMmpFRRqboKS5gYgh04ZYzEfEj/3eGJMXZHoBKm+/GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RWDwi2nA;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3539606A322;
	Sun, 27 Dec 2026 15:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3539606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=RWDwi2nA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=RPu/a0rsjG0bQ6IO6XYewmQUP8BlHusrdZXhCHgfAdk=;
	b=RWDwi2nAwV6v7ahLzQn1G1KG5PTqd06ajbJuCckyAEjx9ks13QmyIeTDnUaGWk
	KGmyn53FFqABuStMMhnH1jY5sL6SGMsHawMvlCzraU230cvftvDCbS39yo+VnzdX
	VOSD4rwaS0ItngmQHYGbpdoQ10tRZbU93sNZCdprCsxNE=
Received: from 163.com (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgDnMKBkKjFr0EHoOA--.31701S2;
	Sun, 27 Dec 2026 23:10:29 +0800 (CST)
From: Zeknes <zeknes@163.com>
To: Wangao Wang <wangao.wang@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Stanimir Varbanov <stanimir.k.varbanov@gmail.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/8] media: iris: add AV1 decode buffer size support for vpu4x
Date: Sun, 27 Dec 2026 23:10:28 +0800
Message-ID: <20261227151028.1259928-1-zeknes@163.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261118-add_iris_for_hawi-v3-1-51786f6d4057@oss.qualcomm.com>
References: <20261118-add_iris_for_hawi-v3-0-51786f6d4057@oss.qualcomm.com> <20261118-add_iris_for_hawi-v3-1-51786f6d4057@oss.qualcomm.com>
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
X-CM-TRANSID:QCgvCgDnMKBkKjFr0EHoOA--.31701S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uryDZr13tr1xXr13Kr18uFg_yoW8AF1kpr
	s2kFyUArykAFyIkrZ8C3yfZa9Yg3yDWr1UGFWFkry5Aw15Zr1Ygayvkw47KrW8AF9F9asI
	qFnFv348Gr15CFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UI2NNUUUUU=
X-CM-SenderInfo: x2hn0vrv6rljoofrz/xtbC7QXKRmsxKmUragAA3w

Hi Wangao,

On Wed, 18 Nov 2026, Wangao Wang wrote:
> Add necessary buffer size calculation to support AV1 decode for vpu4x
>
> - wire AV1 into iris_vpu4x_dec_line_size() via hfi_buffer_line_av1d()

Small commit-message nit: v3 switched iris_vpu4x_dec_line_size() from
hfi_buffer_line_av1d() to the new hfi_vpu4x_buffer_line_av1() LUT helper,
so this bullet is now stale.

On the technical side, switching away from the legacy VPU3x
hfi_buffer_line_av1d() formula is essential on Kaanapali (Iris4 / VPU4x):
with v2's hfi_buffer_line_av1d() fallback, 10-bit AV1 bitstreams using
128x128 superblocks under-allocated HFI_BUFFER_LINE and failed firmware
START/decode on Lenovo Legion Tab Y700 5th Gen (TB323FU). Switching
iris_vpu4x_dec_line_size() to the Iris4 resolution-bucket LUT (same
lut_left values; v3's lut_top entries add small Iris4/5 headroom over the
Iris4-only table) fixed all failures — 34/34 bit-exact decode runs across
720p/1080p/1440p/4K, portrait, P010 and QC10C (UBWC), and Film Grain +
Loop Restoration + 2x2 tiles with 0 Iris errors in dmesg.

> - add BUF_PARTIAL to the vpu4x decoder dispatch table, which AV1D
>   requires

Related note: because sm8550_dec_ip_int_buf_tbl includes BUF_PARTIAL for
all codecs and iris_vpu_dec_partial_size() currently calls
hfi_buffer_ibc_av1d() unconditionally, adding BUF_PARTIAL to
iris_vpu4x_buf_size() also allocates the AV1 IBC surface for H.264, HEVC,
and VP9 sessions (up to 66,670,592 bytes per set at 7680x4320). I am
sending a separate fix against media-committers/next ("media: iris: only
allocate the IBC buffer for AV1 decode") to return 0 from
iris_vpu_dec_partial_size() for non-AV1 codecs.

Best regards,
Zeknes

