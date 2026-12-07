Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643137;
	b=AIgdTTJPem/TzmaJFcdoF7nmTbRwbnf8MR1WJYrL5jpy8Hrbv4z0NczNpAW+LdSKl3mL
	 f7Btti3pT+VLEVztkfdnWrthl7ld4AwfUHnV5PMnUVhGbgmOcymUObSmTgbrv163Om+um
	 z5sUQr1OmdAnX2EwJjyvkVCcQiUWmQipqZXL/KU8feAEFg4VSYdbiJV4xbsAA0Q6jizhv
	 /F7vhZjiZTy31gTVdqwNloF+lpObhVo8+BlfAI+z/gHd58T8myxfFvTU/76GebQ12xyCt
	 E2jF5U1eRVmYBBhip5E77tb9tzLHpXX0hENWNgiYND2Rjr1zcFEoCfPbErTFnghgC0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643137;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=816et6b0yAThrddrbXljbg9lFnHqgxuSMMtq6rSr9ms=;
	b=RsSRsyYSnKcSZNz52vfsPdR40jClKcR5/xF3IGtY6ThIxVZ/8S2aTCLMM83CjVbzJSnK
	 tnxXl0FCnzMIzt5RcvtU08XbNqjFDLDvq07ZWA2waP4g65Fn4xUL5kVgiZe23C4zlbRZ+
	 5oMUoPUrVcABDqw/orLEk3RoeP3s84mUgHHzUCX+8g+UaQkG7J1i+fdCvbv+n9T58lUE4
	 c/evTwG2r0fo9yF67gTMTNMEUMvBPqlPY3CM1RuxBaqZoSEglBXoyi9tGmyZBXL+l0lj8
	 k3afVUzYcW7RWnYa+NSBR+7ge802jlg1D7pk2g8Edzz+GSiDcnBt22TZAJof03x6jxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=awM+FJMi;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA45606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 11:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=awM+FJMi
Received: from killaraus.ideasonboard.com (p7838222-ipoefx.ipoe.ocn.ne.jp [123.225.39.221])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 8FE661E4;
	Mon,  7 Dec 2026 12:29:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796642972;
	bh=IVXt4qJa9VNmtWeBrMolKOvZ8i8hszgAj8MxHcZabzg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=awM+FJMihK7jEemVq3UlZUHjpUW0qMmhXVpnOeXi/kdk7AivK+5xllhLVP0gJ4UUP
	 NZBWOlLUMFAy27dBK2FdkegNswOgL3PK7bkh0wBXyzzlzN17R7abBAqbXvgpD5f5B7
	 kCepbL8S6x1iCUk5tbX2TAWSDBWywtc39xt4Zak4=
Date: Mon, 7 Dec 2026 20:32:09 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, hans@jjverkuil.nl
Subject: Re: [PATCH 1/1] media: Documentation: Fix reference to
 pm_runtime_get_if_active()
Message-ID: <20261207113209.GE535199@killaraus.ideasonboard.com>
References: <20261207105714.78145-1-sakari.ailus@linux.intel.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261207105714.78145-1-sakari.ailus@linux.intel.com>

On Mon, Dec 07, 2026 at 12:57:14PM +0200, Sakari Ailus wrote:
> The intention in camera sensor documentation is to refer to
> pm_runtime_get_if_active(), not document the function in media
> documentation. Fix it.
> 
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>

> ---
>  Documentation/driver-api/media/camera-sensor.rst | 7 +++----
>  1 file changed, 3 insertions(+), 4 deletions(-)
> 
> diff --git a/Documentation/driver-api/media/camera-sensor.rst b/Documentation/driver-api/media/camera-sensor.rst
> index c8552f70f496..b35fa4f37350 100644
> --- a/Documentation/driver-api/media/camera-sensor.rst
> +++ b/Documentation/driver-api/media/camera-sensor.rst
> @@ -111,10 +111,9 @@ Control framework
>  ``v4l2_ctrl_handler_setup()`` function may not be used in the device's runtime
>  PM ``runtime_resume`` callback, as it has no way to figure out the power state
>  of the device. This is because the power state of the device is only changed
> -after the power state transition has taken place. The ``s_ctrl`` callback can be
> -used to obtain device's power state after the power state transition:
> -
> -.. c:function:: int pm_runtime_get_if_active(struct device *dev);
> +after the power state transition has taken place. The ``s_ctrl`` callback can
> +obtain device's power state after the power state transition using e.g.
> +pm_runtime_get_if_active().
>  
>  The function returns a non-zero value if it succeeded getting the power count or
>  runtime PM was disabled, in either of which cases the driver may proceed to

-- 
Regards,

Laurent Pinchart
