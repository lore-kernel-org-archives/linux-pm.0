Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482851;
	b=D2BgmQd2+YTyOC0YL7YF9jYaVvElWexBqv0PFzgDf18AwMAzPSzATaJruwee5GQ0N1uL
	 ysddQaCY6BcK2gKJT3uCkwS+8KcFOW09sQApDTFKz0E9A2DqQrPzA/wz+iAKFaDGRuZNi
	 m5aqut87EZpTvg+A9H+f+TZ/C0KUS6lLjoIRjNJkB+wtfxGjuxbot/NXDqrbi0X7CeOo2
	 vVYLuUwfR2kCSXX2t1rlGcSd8JyjmPOPuoaEKVK6W92aOWbsnY0YAl+efFmrCe/Qi7qqn
	 Mze1nPijftIIadAlkd+9hgfRD/V0rPSSfbK36UMVfNM3qIgb5xT4/OqsSiHV9YMqdTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
	b=R2RUb6KOkM/3YLOtDiKGrHv6hPmLzf1AqmQk27vr9wTqkYETgxMlz7HrnJpbFZnTGjo/
	 GkEIn5V3tmjEAaGtyLBuG51sYxu7iOt8SqkLEKmujOWXPd+i5sXOzMqCYiDdEuc/7Sz2M
	 NkbLPZsUpvDz6A5Y8z4kMv37SpLwUzEv2Vk34KM5KASbi+AQJk0f2N/rfQTTiBzX4AEIP
	 MnePNgLRINGCD6dxvnZNn7Y8AUBYt4X37iD6hz5VasuIMa/aP2EnlAlSfrH1hvvqUUdhq
	 uUAJDblGrhc9jYB/ycMgXKdah02VNcrmjwBLb0j/2sbgKfd3v0E6cD+KK5grZZXXmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80569606A333
	for <linux-pm@vger.kernel.org>; Sat,  5 Dec 2026 15:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80569606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=WrqhxBKM
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c553eed3da8so35216866b.1
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 07:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796482850; x=1797087650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=WrqhxBKMMrSgiPIeqJRsUAQcRfU/Xnnh2mgNFfDr6FC+8/yISSvoB8vjI4SkvvHI8t
         wuR15/oOWZP+n6/hoJfx1DCYpeJDG6rvehiNnu2vp62hhDHnRUNh2fje9n3xfpbbrOeu
         033VIg6z0cSHUtNK45j0Msk4FHPzSC7+Tv/hic9pt9N3YlX0kHVMcaOKocEwobbUIJte
         cE4j76lEseXRKBY6xXe0BIAl7ApQIJz2e/51DG9v4bN9lMAxDy5Fd1KeczDXiC5pGSZz
         jUKurUff9SadDkKvnmqMQ8J7f6g7hG9B12+q475lkurvdUtM7xM3Jjwo9YprtBTmO+ej
         77AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482850; x=1797087650;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8R3jjxupx5dQDylhgsWSkoFRXyLPHxdqUSZ71k81PKU=;
        b=oDJfl4tU6K85DWC/ewux1XUY9yUxzKoBNeGjvcYJ2cYYjFoGXJwdiZEEEDTMh4XTkK
         rzS9pMPJm/baFCW+6OGUezQdZzlswfEVfvv7joImwSlluTIyCfrpOziMPKsbFb/Unz4x
         xAB+pP4141aZt5rFE5FiDJrnBQ4mtEBqBwWlxRH5HZylApo83UFhHTecUS82FZNKBuOV
         EBL6oy0fYj4XyQ0x2BnB50pDsWfYSEAUCvKotU/4Y/61OApKgzvV0Z1lqendAhVSH5VN
         Fah31XkISy0sU1SKNiboPjAKPzX8B3gQlCvGJ2AOes4+iWNWoxMf454XBgo55wiosU5M
         ZI8Q==
X-Forwarded-Encrypted: i=1; AL+hErFCExugZNZdk2X+DPbfsJsYCdxAx6VfqaUkZRUow+Nyr+WgR17xz8cPCBx+RKboiy3giMqd0xOxVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWR7o65UKoayHkDm7yfBqP0CGf1NWEvbx93VkzWNDwI1ADPehJ
	fRALLwUaZ5pzYgnF9qPVCrDXx7WUoTtpH6adTGSe/HIB4p60p9ay6Tbu5yDyVbYTzw==
X-Gm-Gg: AZFdTZd2TRXPoiX2KD53KYOef0mKvSCkyXJfE1u3iMjnekITv9dCpn6yDx9cYBAK1Yx
	GZs0s+YouwA11qdp6WlOiHIFSC/e0SGAJGtMyNlr58sVsoqfmnnvDw3y8MUsZfcTnUf2qRmFtf3
	oXahEGjkXh9qWoWL7P8cMc8IaeCbhdbEd02Egs3voTDJpX8pB/ZyEWLkgk71tfxj+6LlEht1nKo
	vhTYvrN6J0MgTSwryNCoaFeMWWhj5FXrWR1e4LRtCrmFuOKuOaF+FKKBLvPoHI24FClPWcmA6dQ
	8/H3K3B2aAXrnjhNMt2a8z8VnXp2Ddv4nYd11dsQ+KhIL3c4xR2i3OKdwj6FmcG35sXaaLnUaag
	U8mOwo/2A3YXJlkJwY+tUWg72eO15Ie0vJe4nIT3bDsQ22ybApH1a5ZwUNTTqsi+uwz9DElV3F3
	y5aZQD3n6UToMi09kK6tCP4/taaEZlWDBxIdzLqaBHvCuIX7E+qSa90zL67dl7QVha06top2JNP
	8qE9qYYk1zBGmRPqEkfjTJo60j+/+V9SWs7FZUcrLC95ekgHeDuphXWAnRDZCzBk2kFaF7O9Cc2
	pIl5FZ9JKhRhsnnmOI3O1P8oGDBhh383XARlnk3DvF8K3VJADuZkzxrstPPpdjthdccXtuL2Eev
	hy4iOTOK7elDar5OflqbsiSmFjB9HDYYmc5YCp4/0ZPens/eyIKhP51GFn6qogp8NNT++YMhbTb
	vwhJdWrmADlscdmOjVMGH+Oel1pbxGBkF+dOM93Miykjgssv4vBPdKcquTqDMhGnZo991MobIZ4
	dxEr3FiBtnht4nP0TNCNlr1sI8I5pV9b79bL6S9MRdRVJeQFVlMh5XJuGy5qDr6UbX7fK1XP/Sn
	e4JoRNurnZd3kf0bViw8SlTRRSdAZBRWcshOOHfDixQZox7IUKmW2ZZH3QvgLQs=
X-Received: by 2002:a17:906:9f8a:b0:c4d:31cd:9dec with SMTP id a640c23a62f3a-c526246ae20mr328645666b.30.1796482849852;
        Sat, 05 Dec 2026 07:00:49 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513575.dip0.t-ipconnect.de. [217.81.53.117])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3805a6sm252900266b.28.2026.12.05.07.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 07:00:48 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: robimarko@gmail.com
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	konrad.dybcio@linaro.org
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
Date: Sat,  5 Dec 2026 16:00:47 +0100
Message-ID: <20261205140000.cpr4-unbind.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201213534.343361-3-robimarko@gmail.com>
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Tue, Dec 01, 2026 at 10:34:15PM +0100, Robert Marko wrote:
> +unreg_genpd:
> +	/* Clean up genpds */
> +	for (i = desc->num_threads - 1; i >= 0; i--)
> +		pm_genpd_remove(&drv->threads[i].pd);

i is an unsigned int in cpr_probe(), so this loop does not end: once i
wraps it indexes past drv->threads. Any error from cpr4_init_parameters(),
cpr_configure() or of_genpd_add_provider_onecell() lands here. An int, or
"while (i--)" from num_threads, fixes it.

> +static void cpr_remove(struct platform_device *pdev)
> +{
> +	struct cpr_drv *drv = platform_get_drvdata(pdev);
> +	int i;
> +
> +	of_genpd_del_provider(pdev->dev.of_node);
> +
> +	for (i = 0; i < drv->desc->num_threads; i++) {
> +		cpr_ctl_disable(&drv->threads[i]);
> +		cpr_irq_set(&drv->threads[i], 0);
> +		pm_genpd_remove(&drv->threads[i].pd);
> +	}

An unbind through /sys/bus/platform/drivers/qcom-cpr4/unbind, or rmmod,
runs this while qcom-cpufreq-nvmem has the CPUs attached. pm_genpd_remove()
returns -EBUSY because device_count is not zero, the error is dropped, and
devres frees drv->threads with the still registered domain in it, drv,
the MMIO mapping and the vdd regulator. The next frequency change runs
cpr_set_performance_state() on the freed domain.

> +static struct platform_driver cpr4_driver = {
> +	.probe		= cpr_probe,
> +	.remove		= cpr_remove,
> +	.driver		= {
> +		.name	= "qcom-cpr4",
> +		.of_match_table = cpr4_match_table,
> +	},
> +};
> +module_platform_driver(cpr4_driver)

remove() cannot refuse and the CPUs never detach, so drop cpr_remove()
and do what rpmpd and rpmhpd do: set .suppress_bind_attrs = true and
register with builtin_platform_driver(cpr4_driver), which has no module
exit. The platform_set_drvdata() in probe then has no reader.

The APCS device link added in probe is a managed link, so unbinding
qcom-apcs-ipc still unbinds this device. That driver's remove() also
unregisters the CPU clock device, so the fix for that path goes in the
mailbox driver.
