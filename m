Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041643;
	b=maMLnBWazn51DVyTO5vi6SUewE5lfdX1b/HctbxAP7Dp2C330Q49VC3BsA/OEB0znQIj
	 dgdnHnidEcrxXH2u6mwaJbh2zQopElQIq9kEnKgwzbfFNNpUbHxFgUg9msgalQ/rQii/7
	 pPXrkyw6eMZsf6x345ozIxmWPF+aN84+32reMrWaoD2rYEKv7OzDSl724qgF5TtCLW7Z+
	 A9IQ1UFET6NlS/vwdipry/WzTaRfmLxVoRz0dSaUxI53mESiYlHQsGXqTj2MQHTTX8mgV
	 yMJnhcSSJpnCXcnXZnKv08s7INXOPy6XB6Q7ipNI/7Ty8xe0diBGdkP58S6cKk3jRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041643;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LldLrWDj1Qy6qukAKX7LKWe2jlKN+03huiGSHjfjMMw=;
	b=I5L8kZPn3R8wBOVJ9iULqeJN35cERb9UR3Dc3Ta3cGIRvHgqsHIlvg1HHorU+ySUV7wX
	 WVIMxjspczOdRyy3zUyrs71AkOng+9WTUGWAZZgd7v2TE0OA92dJp0Yf6SzGpa7E1813b
	 ZNKUu6V3x2qyGQBkrToAVmm5iuLCIOKYTiulCt/1AnCZfycMJXk+3iAYg17AUCZbk4rh7
	 7WNJAlpuDrPCjjicLtH2EPqF5tozYV+kVKynhyYZWYLZBTUuaJij3RmSoRdWt8aPMHtTu
	 U9gmuofH7mBswdxpGHuJVRnWcF1YlzUEvn2oU6bKjwegjnnP/kJkYS/cxYdagyn7lYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ77GDXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785C6606A31C;
	Mon, 30 Nov 2026 12:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aQ77GDXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38C21F00897;
	Mon, 30 Nov 2026 12:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796041643;
	bh=LldLrWDj1Qy6qukAKX7LKWe2jlKN+03huiGSHjfjMMw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=aQ77GDXTha6aBBH5Y/AWjSlTNjyC8aKZEkP5NE8djY/FML9idVxR7RAVuOJPzNZa4
	 8SweMooFutMcDvhjhVi/wkqDkaaTLbb4cd0TsZCMXNT30+82T8npWVh6zjquCy3LvV
	 AECOv8qt/q8G7ZZD2nQnIjS3N9i9YSQT+EuBVtrFV7JZQ0tl2coWbRwtyJ69QH9WcJ
	 nYl79liUejGTHErqZHcpGF030OgWi7iFDnLrXz+cTvHg0vpA/WWCFGzSaAtCKsp552
	 ljiQynUhPVWGvX2iO4CC5qtyJV1jzSkCtTbGxXZYUl5K7WMlNRMAgR73YkVFvZF7sf
	 LK1NCajq5PJTQ==
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] media: qcom: iris: venc: keep the crop
 rectangle in visible resolution space
From: bod@kernel.org
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Wangao Wang <wangao.wang@oss.qualcomm.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261117-iris-fixes-v2-1-0b21201ab137@oss.qualcomm.com>
References: <20261117-iris-fixes-v2-0-0b21201ab137@oss.qualcomm.com>
 <20261117-iris-fixes-v2-1-0b21201ab137@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:27:17 +0000
Message-Id: <179604163782.1329975.7480083687803430039.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1615; i=bod@kernel.org;
 h=from:subject:message-id; bh=HCfHLxIvLTgf5vbccwyAR+vkImrBd7qMuTbyrUCLi+I=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDWum6/b22KQBXuI+tKAmHV/eNBCUf0wJYFOku
 Hln9caL8tWJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw1rpgAKCRAicTuzoY3I
 OqxQD/9ruxclxCYLIMEXDW3YjBk4Edvkmru5g3IURw9/ZgUdGV6kH1C/LvztWe8yjgSG0HmyAoz
 JT97QNhLwXCFdopqOLM0w3sSPb1AUeBTRfSEJTGfmib+5q7jlGk7tbDcjfg0IeNGCR+Il45MOTm
 UuLPECIL6jGUdhWWhZDrfQliK2w531gPGpTwjfE2wulwstGU/lXWCNTaFKSQ4PTBMxC2fDWG0BF
 la73LQOObiYjyjP5nvDxGikHbMgWi2KWJEDre2HXqiJJQ3F0ciGHTzm3eUwlrnKO/vLB/Vvi7/Y
 qk++akAiOM3i2qY9rSLeyLdZP7dd1e7V8F3EElTVVyD2BFMPB4MWlN2pFHjHjH0vNGsO0G0o5Xi
 7dAasj8qIvLohlNy9bPRVPUuA8rIxVyzfZ2S+l434cdncVBoEqGn1MipUqsnZBolNYp1OhUiGCS
 cjHA+6rZ9uy5+IEMV9PACgSWodJeCxeYl4uHWWHQCYOucWfUcMzqDHHGggzy/q36KpP69veLDVK
 Ic9RITW5xXcNB/BgIlaaeOkGTW0NkRjBvAsNZcytZsco2cC1pSaonV6ccXvdHKIJ0Zj1n20atFB
 BntfhCvDogtRzS+HGAbGgIaojsAw9yoU1PyUmNU5pGnxjwBcXS/Rkl7ARuB8BLsuHqd9ZX+R6HO
 GBAiiwEchc66q4w==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-17 11:46 +0100, Loic Poulain wrote:
> The encoder keeps two source resolutions. inst->fmt_src holds the padded
> buffer geometry handed to userspace, with width aligned to 128 and height
> to 32. enc_raw_width and enc_raw_height hold the visible resolution sent
> to the firmware as HFI_PROP_RAW_RESOLUTION.
> 
> inst->crop must use the visible resolution, because
> iris_hfi_gen2_set_crop_offsets() computes
> 
> 	bottom_offset = inst->enc_raw_height - inst->crop.height;
> 
> iris_venc_s_fmt_input() seeded inst->crop from the padded fmt_src instead,
> so any height that is not a multiple of 32 underflows. Both offsets share
> one payload word, so the right offset is corrupted too.
> 
> Seed inst->crop from the requested visible size, and report CROP_BOUNDS
> and CROP_DEFAULT from enc_raw_*, so the bounds match the real source frame.
> 
> G_FMT is left as is. For contiguous NV12 pix_mp.height is the only way to
> report the vertical luma padding, and the hardware is programmed with
> scanline_y = ALIGN(h, 32).
> 
>   v4l2-ctl -d /dev/video1 \
>       --set-fmt-video-out=width=1280,height=720,pixelformat=NV12 \
>       --get-selection-output=target=crop
> 
> Before:
> 
>   Selection Video Output: crop, Left 0, Top 0, Width 1280, Height 736
> 
> After:
> 
>   Selection Video Output: crop, Left 0, Top 0, Width 1280, Height 720
> 
> Fixes: d9967fa37ca9 ("media: qcom: iris: Improve format alignment for encoder")
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

