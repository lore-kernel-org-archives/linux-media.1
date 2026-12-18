Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593030;
	b=seommrEOlZlN02V7CGlAydGNJR8lM9w1rCO6lIrxWcW10ryDIsnmUNU7ysKpNu9q/9xD
	 V/sKjjE1xHAI9tCU9VH4I2mKAk411qfZviy7Q4iLgPrO1UU8jUUgRVlitL9mWSOAGVu/H
	 nGlvBO/TT125TAjhq38dMGgiLPwobjmH0VZnEdLmYpKHzWVCNhvyfSzePpMapI7x1ymy0
	 5QlFnn7VrHg0AXxgOpDVBKYafYaZo9uM8PZDmgIPPdQw7eSDSuMWUA+stgodWHQIGzXhb
	 CI1t0xcH12b5nd+0768CrTPRFyG4i1ZEtrc0wpnHkCsxwGYeFTUAL5gr3fwnINvPiSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rSYlV5HKGneEb6ugDzXwlPS8xEsAWdrnThGfI3XMWK4=;
	b=zhC8Oc3y+udUO51KMdPsYg92DzAtli9yy9uCKDBDMxN//TGRDdZ6oJ2GPbDb7vlpOjFb
	 w1XSF4iIroYsr4PHUKv2xtIljbgNZO7h/xq2ulujNKiMe6dsKRMc8MGZVDXYtG4fRL5AJ
	 N8KGL/hepaPZCTNvXJUXUru0gWXq9r7GkKFIIyfvjfKRM6UNpFpRhVwUFbajHuZiXlSE0
	 zuL24zhthcxLhaorgpor2nBRztSN0zCfX64yGgGxY45rk9Mz107LAhGeQvbmXPhJiKGm3
	 0Qig6vLDKX5w90ZO21pD6s1vb+LyH+m5vSqxRxos8uLH0lICFmtG0i5WKCNC7ymKItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sPwvNMOf;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2D2606A32E
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C2D2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sPwvNMOf
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1435490f8f.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797593029; x=1798197829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSYlV5HKGneEb6ugDzXwlPS8xEsAWdrnThGfI3XMWK4=;
        b=sPwvNMOfmDYJDg+QU61qUBJg9JEIri21IkCfbNzUT6wmAD5k3n5ePeGW8ip1XFq0hg
         PTVkaWPzVk1odDGjMF+K4KNHdXbxgTs5/X5FtMui6spq3JJa6NMw6JNfFgrmFge8XVK9
         wxpecpgsLd1Zt8n7ZAPPXGLKtFoVxXX04AskEuXFYOPMxMplrjsjUuyUmOtACc//g+B+
         2xw0JVLHafKTSbTkAS6cBQ6ck6EJqzjH7fE2HG2OIEQAIhAod47KR7LWA9vb55GgK1D9
         296UO3c5m+Jp7vfTZ+nshD78me/CVnC9agmg2W48G6z0LjW6zLpBPuPXW/ibR5yJtuEF
         JU6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593029; x=1798197829;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSYlV5HKGneEb6ugDzXwlPS8xEsAWdrnThGfI3XMWK4=;
        b=lA3F2zVv72NkavQAkhTaUXt8dUbanxopC132i9IHJl3dcWSHoSpPkPj8sruk3Bvdp6
         jXQrQ1oCJJUP+fKFBs9Y8xHJ3yCHKP72H+ksOCsO/8cksL/QGar5fkEm8IS5yNzDYWMg
         4Q/3zO+uE5LD899wNKXI2iIZM8/170bBPQQFQD/jks58CjMZajY4aT/0kaq+pHl+rrcW
         D4/VcUXyaAQfNvEagOHslLjavWo0uQqY5OW3duPgBRAAOXB1SE2BOde7KZZm1JEb/dVs
         pfWzZIdG1Fg6QkqtPsxsplZ07peJyWGdFs2DSyBRnbrmVMKZDMfkukWe5nJlq4fyfq13
         5FMg==
X-Forwarded-Encrypted: i=1; AL+hErHFbo286Zpn+kDnYyGz1BIWWrKQg0UzEe6bzkWo71fmshO0dMREa7w77+jy88feaAmZmPVxlSkqtbpfXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnmwSdWgAEPJRzSNkAABIz3NMoU6WyL3Eko1FXJbU1NmHu8K9j
	VlZpa8Mh+bAho1R1iOtZxbMIFGMTzLKt29mM5ycMcXqw1PkkxZT1f8vZThCGWgGvjCU=
X-Gm-Gg: AZFdTZfQNpe6KWQNV5tcekfPQE+wH9jsbGEoUDmQ9CxpE5ZZKykSQqsX0xMneGVoKAv
	8XTZqHm/cjIWPuQ31QetqLSMaV6fUhGQc8AmqJIWwaScB8+q1gRU1DVGRQfcmXSe5vsg8IRvcmy
	QaKdoX49P27GEx51A637wukizJ+fZ9AtWg0HLQ8TrH+Qgy5PZpxr7py55Zi61Qnjlpv4pit3u+b
	B07XWY7sDPpZWxIry7E+NIX5YT5BycobREyaV5GGzjZpPUH16d5fsdNHZTcOLedrC4M6PqQXxiw
	kuQo/LXqeuiTYC81QurD4KMrm4cg9F/LYGBK9FU2e93aBGKz3rQ8Wr9dWBrw7xeZrEya5YpuH6K
	PjrVEYvVnWhLFaCUzPlU0Cc7pLKXayKzB+Fovqmqe0xlYjX0jvF8hrzT0HcJXc3OnjcN0IrfPUL
	AaOBXiQQyly23yXjXqYfZshoFjnuTLqMZjf9xlyPYgzXhjVFuogylLbcdQ2JetfyAnxQarEBFEw
	U0UgSaKxhdcXlIkBieeehfHly4GRCnpi+Zbg02bCWvBWrGbYkEvvVdy/oCe3bTIF3IAzJTWsChJ
	vUa8+yWaU5ovbaqZMCINBcAuTY7YIUecRGPW6b6iK9HRhDiCzmWCaQRgRCmIqlz3QureJjzDTrx
	/SWAIwXo=
X-Received: by 2002:a5d:5947:0:b0:4ed:781b:6596 with SMTP id ffacd0b85a97d-4ed781b670bmr2049125f8f.34.1797593028860;
        Fri, 18 Dec 2026 03:23:48 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm14264776f8f.3.2026.12.18.03.23.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:23:47 -0800 (PST)
Message-ID: <7b8b55ab-2e62-40fb-b838-47783a91ce26@linaro.org>
Date: Fri, 18 Dec 2026 11:23:40 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/1] media: qcom: camss: csid: unwind the power-on path
 with one error label
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, loic.poulain@oss.qualcomm.com,
 vladimir.zapolskiy@linaro.org, vijay.tumati@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261216042310.3583631-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 16/12/2026 04:23, Qianhui Xu wrote:
> csid_set_power() repeats the same cleanup sequence in every error branch
> and gets it wrong in the first one: when pm_runtime_resume_and_get()
> fails, the parent device reference taken by parent_dev_ops->get() is
> never dropped, so a failing power-on leaks it and the matching VFE stays
> powered.
> 
> Replace the four open-coded unwind blocks with gotos to a shared label
> chain and route the pm_runtime failure through the parent put as well.
> No functional change on the success path.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
https://gitlab.freedesktop.org/linux-media/users/bodonoghue/-/tree/camss-next

128 camss-next % git diff
diff --cc drivers/media/platform/qcom/camss/camss-csid.c
index 123c097ee54bf,592c1dfc97775..0000000000000
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@@ -696,20 -696,20 +696,36 @@@ static int csid_set_power(struct v4l2_s

                 ret = pm_runtime_resume_and_get(dev);
                 if (ret < 0)
++<<<<<<< HEAD
  +                      goto err_parent_put;
++=======
+                       goto put_parent;
++>>>>>>> media: qcom: camss: csid: unwind the power-on path with one 
error label

                 ret = regulator_bulk_enable(csid->num_supplies,
                                             csid->supplies);
                 if (ret < 0)
++<<<<<<< HEAD
  +                      goto err_pm_put;
  +
  +              ret = csid_set_clock_rates(csid);
  +              if (ret < 0)
  +                      goto err_regulators_disable;
  +
  +              ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
  +              if (ret < 0)
  +                      goto err_regulators_disable;
++=======
+                       goto put_pm;
+
+               ret = csid_set_clock_rates(csid);
+               if (ret < 0)
+                       goto disable_regulators;
+
+               ret = camss_enable_clocks(csid->nclocks, csid->clock, dev);
+               if (ret < 0)
+                       goto disable_regulators;
++>>>>>>> media: qcom: camss: csid: unwind the power-on path with one 
error label

                 csid->phy.need_vc_update = true;

@@@ -717,7 -717,7 +733,11 @@@

                 ret = csid->res->hw_ops->reset(csid);
                 if (ret < 0)
++<<<<<<< HEAD
  +                      goto err_reset;
++=======
+                       goto disable_clocks;
++>>>>>>> media: qcom: camss: csid: unwind the power-on path with one 
error label

                 csid->res->hw_ops->hw_version(csid);
         } else {
@@@ -726,22 -726,21 +746,33 @@@
                 regulator_bulk_disable(csid->num_supplies,
                                        csid->supplies);
                 pm_runtime_put_sync(dev);
  -              csid->res->parent_dev_ops->put(camss, csid->id);
  +              csid->res->parent_dev_ops->put(camss, csid_index(csid));
         }

  +      return 0;
  +
  +err_reset:
  +      disable_irq(csid->irq);
  +      camss_disable_clocks(csid->nclocks, csid->clock);
  +err_regulators_disable:
  +      regulator_bulk_disable(csid->num_supplies, csid->supplies);
  +err_pm_put:
  +      pm_runtime_put_sync(dev);
  +err_parent_put:
  +      csid->res->parent_dev_ops->put(camss, csid_index(csid));
  +
         return ret;
+
+ disable_clocks:
+       disable_irq(csid->irq);
+       camss_disable_clocks(csid->nclocks, csid->clock);
+ disable_regulators:
+       regulator_bulk_disable(csid->num_supplies, csid->supplies);
+ put_pm:
+       pm_runtime_put_sync(dev);
+ put_parent:
+       csid->res->parent_dev_ops->put(camss, csid->id);
+       return ret;
   }


0 camss-next % git show e7c03fedf123a
commit e7c03fedf123a1c36d3bf031cfdac5f5442f9d85
Author: Robert Ijtsma <robertijtsma@gmail.com>
Date:   Tue Nov 24 00:43:55 2026 +0100

     media: qcom: camss: csid: release parent device on power-on failure

     csid_set_power() acquires a reference on the parent device via
     parent_dev_ops->get() before resuming runtime PM, enabling regulators
     and clocks, and resetting the CSID hardware. If any of these subsequent
     steps fail, the function returns without calling parent_dev_ops->put(),
     leaking the parent VFE power reference.

     Consolidate the power-on error paths using goto labels and release the
     parent device reference on all failure paths.

     Fixes: c5af8db84c01 ("media: camss: Do vfe_get/vfe_put for csid on 
sm8250")
     Cc: stable@vger.kernel.org
     Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
     Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
     Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
     Signed-off-by: Bryan O'Donoghue <bod@kernel.org>

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c 
b/drivers/media/platform/qcom/camss/camss-csid.c
index a00791b00feb7..eaaf5e9d1d01e 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -682,7 +682,7 @@ static int csid_set_power(struct v4l2_subdev *sd, 
int on)
         struct csid_device *csid = v4l2_get_subdevdata(sd);
         struct camss *camss = csid->camss;
         struct device *dev = camss->dev;
-       int ret = 0;
+       int ret;

         if (on) {
                 /*
@@ -696,44 +696,28 @@ static int csid_set_power(struct v4l2_subdev *sd, 
int on)

                 ret = pm_runtime_resume_and_get(dev);
                 if (ret < 0)
-                       return ret;
+                       goto err_parent_put;

---
bod

