Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751425;
	b=eETF/lPAHCM3+emUqsTjXA+hTGPykVafdXOUlaw+l7Vfl9lBfIFuQV9ihiA8fqJy8Rwo
	 VZTewy3pP8lLAZAnYdTmmvBLFkdxS+a1gR6e/pQ0s0eP13QeBXG7kXS2hi7zFd2A9LYht
	 F0FeSxwRLKK48AfF1OLY5zIjezRBenrZRabTE4wFZSOEQFIXsiI9yuqRE6nCvYvvSluGb
	 KfG1FAEkbDWSLjLuYlupCqnQxrfKv6OAuKcUonSRBSM3jUwONKqkVK+BTjEG5roPgllHU
	 RRj8ot/gaDPFrNA9LCF1uhqigWHCafUNi8YofzWbQIYdduHYicUxVLTeb6Kat1T4kWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
	b=ymr2oFAO+ajMkmdmBTlU5n9jjimmNkKK939o+6FbtDgEAuRYX77I+j1m0v8h+FipTXEl
	 BQE93zMujNZgGzbQBxH/N/Fpgcvh118RklA0EN+isRRN7W+omhl7Kb1xIoTEmVw2ZQeUN
	 QUxf70ypr3zk0afbMkiR0Vi0ToOA3RTlyu8pzaPniHZ8nyqDM9QeSTBD3JbEDYa8mtypb
	 suVfRro95SamI3T/na3+LiInZYSbaD1BQ+QuBUDbrUTAde+GxsasCS37NkKNRvH8MN3rN
	 Hdp3ghCsAO7bV7uxWj81q7Ie3SaHZH+/qqlZOTDw7Ma0tCHYOnrQ/sTnZDX12OXGs/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AD2606A32F
	for <linux-pm@vger.kernel.org>; Sun, 20 Dec 2026 07:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AD2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MCpQX3g3
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b7d2817e9cso11567177b3.1
        for <linux-pm@vger.kernel.org>; Sat, 19 Dec 2026 23:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751424; cv=none;
        d=google.com; s=arc-20260327;
        b=fG1UvuQstARxO2k4JDhCOvIlJ94BrR5JSfz0rXgmAFMlDvsT1pnTqHP5lqd4m+lWpr
         Aljx3/zaO2TfsNQEi56yf9P4uaQSUgTZFiSb3DsBfvOv3G1ftxRYYP3aLsV4bsu/9FRL
         LHHXv5LJBvFHn0ylLzAGrw2B4FKnoVYTxpgsTR71TKDgY+bEnan4+ww7X6yzsSDRdOUm
         bygRP+/A85qXAZZbJC82gqCyL2mnJH/cIxV6rEFRK0WvYFMkk/lHOtFlnVvcGT/lCHJ4
         ev12gOS3Hfq39CtViZr7lGcThXd+xQB19TUfVV2jiAw5yg6yUmFo9Q8YAW2Jm7+ngYZf
         3xyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        fh=W457Mp5heTdcKmQ7l4zKyfDOqw56hC5dX6S3CvSzm9Q=;
        b=CKj6ugvz81g+WICqsuzLS775U/MUL5CpmmUb2Pv/mmqZhPCgQAj5H5wpmBSptbgP6K
         C3LiZeI6tqoErdXvEtX5jubGiMrbKN3WDrZve6YU40SAl68mKo8j+k3Vc+pq2bswoDKg
         rsI/ZR9LbDUT7kL8KCys2UBkg9s7Nq693L+LHZHRl5e/nWmkR4g0D+KzSwF0DgBYN/6y
         UrHmklca0EuC7zi8ZWeKGxiQUGIhUbUsbDDm/huM12JFQCTCnKiTEYruYAHCtVVfBoWB
         q4Qup21p2B3/H63qT0GMabXhNbj6F70tP05EhgCAFR7izENcbx7jADcbN/df1+CsIqnY
         KBsA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751424; x=1798356224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=MCpQX3g3Ay/dGM/soGmCbO8BQelFCCRRo+LERrkrs/7PCmfD9vtO0QbShPZvgdIEAE
         qRsK+BqqGNcB377JHKvZaRo4VjPZ/6C8CzZ2u6ADNz3vHAyyasYA0Zu3RlbyybyqF/FD
         UaBZcDoaY7kLKsZtMj0yXVlVKr/BwPXmGVv6ktsSgh/T5RnSYfj4JLefl/NoXP/rJbXG
         BmylIBYMqJ0iOVpDMoB5XMdBcEakSDaR+hJY0s9snscDCRdRuSk/WrTVu02/cR+GcQeJ
         SPrVCoY45XQYdmJUpD1YwoM55e0wkDbJSasjxVJ7cX8m72QiLlnZ211eHt+dDD6CRLmE
         CB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751424; x=1798356224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mjgR+VF8giJiS6aRRlAwco1+ttHdGEDSEeEgNPKCts=;
        b=j14tGFs8g7tLy9/KKLYtprKfgRxFWT3Osou5CxyrrQhXzcN7rAeOZ6Iz4WL3nkUZzt
         T4kcSKJyh0WnlbZZTy/3cZfV+CuwsBmbxAZ/+SwoDnnvbXdoYhUKHUgOOi1s/lZQh4Jv
         eRme12XCjx6xKlZTF4MgZlObmknCo6Vzj6zL1MPLvKPFp7lhrfgnd1lCHYZM2w7QltD2
         b53RJUf/fjJSm0vI/T/Z7qNYgxdhg1t++zoQiSdcYwWwvhZqFn7E5k7qZR5I4iu25Hc3
         JZsZr7s/URtgBvSp4UdGrc39F0wsPfJ0NEaapsIfoyMQP0FZvX7FPULYJ12LKYI/QLai
         XzeQ==
X-Forwarded-Encrypted: i=1; AL+hErG0K9jRmD9GYv3r5rDo/7zJn26FYxjhlaa0peECZ9a0lyXgQmjjVtY2aySsNK/wx4U2TxUsfBEGpw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVZyU8kNaybnD5KCdjx25hIFg4pWs71D9fIUixHjSLqsw3bQlD
	0K6c4lY9MkI5LiyYWjreNK8YnHBQ3yN1HV3RtKUZo83dgXFluvJ8EDvSAXmX/0hy0S62UKUFO2/
	6mbeMsoZYHn4tzZF6I+DLPgRhLdA5Xio=
X-Gm-Gg: AZFdTZegAzLenfdOc91OS8bJ7xr4izdND1cKBQ4v6jdd/A/t5NDV8NAs8fBCW8FXlRm
	3E2xSTkzOaM7XixI3O75gx4vJAi24HUuiboSmJ1sKn6rinkOCYeaACTVxAQA7F8Q0hcXggHHWwH
	IX6xmqea/c226p2dOWjjQBssxQdPW+ViNhN1eS+xON7dJyiKaXBhIwjJkalWmqNNoRnFZbkxc3l
	5OeAJBlfRRGguZ0mESNQGWTjU4CsdSeF78ElO1YeyQKtHsZL5XfdqPU+1XrSdDTZM7Dra8KLc56
	cjHMt9nMPhbgiOBB1I+jXBKgMZyyUpRWMgaA3s/jEviaooN9snISjGxIOOyAILHSFQR0deAi7eB
	V3in0nC4Jnmy0C2WBZgvt+VXJfaNODnLid9zUh9o1H3+Klg1su7rkOGk/29rmuz1nDdr39bMyU9
	RAhOts
X-Received: by 2002:a05:690c:a845:10b0:8b4:e6b0:920b with SMTP id
 00721157ae682-8b8e327839fmr8710807b3.6.1797751424120; Sat, 19 Dec 2026
 23:23:44 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218164128.4065204-1-l1za0.sec@gmail.com>
In-Reply-To: <20261218164128.4065204-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:23:31 +0800
X-Gm-Features: Aa3M54rZ_4OJjVSw9nebCSB97piJooMNq4QFTTzVIM865G1qwSPcv0cD-8bOc5s
Message-ID: <CAAwbnpeGFU19q+ZeyXYVRTv7bspq9c7=kYFSZO0QX7op4rbgnQ@mail.gmail.com>
Subject: Re: [PATCH] interconnect: exynos: register QoS request before adding node
To: s.nawrocki@samsung.com, a.swigon@samsung.com, djakov@kernel.org, 
	krzk@kernel.org, peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com, johan+linaro@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-pm@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:41=E2=80=AFAM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> icc_node_add() can invoke the provider's set callback to synchronize the
> initial bandwidth. The Exynos callback updates priv->qos_req, but the
> request is currently registered only after the node is added. This makes
> the update fail and triggers a warning about an inactive PM QoS request
> when the provider is probed.
>
> Register the request before adding the node. If registration fails,
> destroy the newly created node directly, since it has not yet been added
> to the provider. Keep the existing cleanup for failures after node
> registration.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS=
 error path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
>  drivers/interconnect/samsung/exynos.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect=
/samsung/exynos.c
> index 00c81b7..107f5a9 100644
> --- a/drivers/interconnect/samsung/exynos.c
> +++ b/drivers/interconnect/samsung/exynos.c
> @@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>                 priv->bus_clk_ratio =3D EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
>
>         icc_node->data =3D priv;
> -       icc_node_add(icc_node, provider);
>
>         /*
>          * Register a PM QoS request for the parent (devfreq) device.
> @@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_d=
evice *pdev)
>         ret =3D dev_pm_qos_add_request(bus_dev, &priv->qos_req,
>                                      DEV_PM_QOS_MIN_FREQUENCY, 0);
>         if (ret < 0)
> -               goto err_node_del;
> +               goto err_node_destroy;
> +
> +       icc_node_add(icc_node, provider);
>
>         icc_parent_node =3D exynos_icc_get_parent(bus_dev->of_node);
>         if (IS_ERR(icc_parent_node)) {
> @@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_=
device *pdev)
>
>  err_pmqos_del:
>         dev_pm_qos_remove_request(&priv->qos_req);
> -err_node_del:
>         icc_nodes_remove(provider);
> +       return ret;
>
> +err_node_destroy:
> +       icc_node_destroy(pdev->id);
>         return ret;
>  }
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
