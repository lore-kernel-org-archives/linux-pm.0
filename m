Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033049;
	b=zl9daWW+pVcs3kVsgRGii6oFk6sTz5CzdmUUN64+7pdjeuD9ztGt9sENIAUivvjRY2iT
	 BN6FGz4abum0TVMxOzPErUHd2HLLNjpE6cEfrqLNjKp98/Sj0TDGIVEK/WQgb6QO5ISgw
	 /6CfZSAjZ1ivUFjgbthLHPfYUC1BxX8zP7U6wxhn7SCzyByEI6LhU8U/OLehA+Ifyzwsn
	 auFULoeN7y6j951I4syAhBgRcbtOs0OsVLCJebFlHitN3pGwBDP3E7BYsJ6RK3DNm4SHp
	 7ZhYY0/FrMZj2gPd1CZHkdKT5hS1E2fnxcBFrza0SrZVc5AbBq9vUHp6Bw5uYelTWbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033049;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pJBI1TU8X2Yd6dT1Y316pE0csctQ95y6rByMRdzAMfM=;
	b=eY6lVN1+AXMTRA4jCyMF8xcHCv5efuz85+dGv4gNM8eCWVLShefaDWsdpEqC+MUH4xZZ
	 qP4bWUzjva1dMsjexNguKaUlu06gQHqzL/gMUQ4RUunsFNtWn7fHlTVlnmo4zHSLrhx7W
	 dhrhJ3bqjSZnO68NOeqLMJO0kDGPqmM20NG9cq2kSz+79Buw4x/4MyFdFZXesFV8EM6vS
	 LRjZwgUGURLaBNZUnqNXP7W9u5tvdczv4vC6gcno1R8Yd0Jo9XdmGaeci1bbU8paU/GXY
	 vWowmYAFta+YBEneo3sUCzCPkP1HXKQjw2p4gToxZURuAY5DQrQziXrdcvd4PdOea0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=C2Pj9FzU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PmORsWtW;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE0B606A320
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BE0B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=C2Pj9FzU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=PmORsWtW
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id B8EFE1303468
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:04:08 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 05:04:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796033043;
	 x=1796036643; bh=pJBI1TU8X2Yd6dT1Y316pE0csctQ95y6rByMRdzAMfM=; b=
	C2Pj9FzUDLYUOovXOBtpltg4qRBeX+QP8Fv4kVUaHqk9abD7UQkIDjamMI/8ut0Y
	QBMVCFAKLOzDUM+ZBWfxuiEN4pCxBfNp25UK+PjCo1f7icwOqo2Js8kqSMs2iy4e
	6gzqqbrsfZiXTUc0PoPQBfYiyi6OF6/YrVfIOeetzK6TB8exQKAjd1ons3zSXrPi
	D7YFHIjA3Iz+Gf2vgPLzWeticv4am2ruvnW/vFKWHa6ytgUYOIBYe+zbqZm21yME
	rGrcYryAPumjjeBNmupOZC4xUyXcIUyvbyn/cnkQDvCohQL7WuRYRyhjD+zIcfAj
	rtE2XUwR3kAqn7c13kzJUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796033043; x=
	1796036643; bh=pJBI1TU8X2Yd6dT1Y316pE0csctQ95y6rByMRdzAMfM=; b=P
	mORsWtWT8AdkmSkj/RIkvsBFSx0QWke3M9xk7UKFFlQ6aSx8LClF1er9Nsu9MYwy
	NQepoeZtVpGeQbd+7gzRHSP5j50uscLa1umuCcLd9VJZUvKXGxE3/qBvylRAyqpY
	Hbmjh/hiZOg9u2bR2W5wetHfnoKMu5p/wSQivJisGA6w4kvwemQ0DyYuOqXw0X6U
	8vOElXH0IA/mUrH9x2IFePIkegf5th0RTDbZtqvtsPXnrNGgeMco7v+icPQmTyE9
	ULtS7xXW8Z5vijY9flDs0l8l/EhK9Hkpc5whwIMeTruifx0ttnxQEWbx7bLrTMLC
	5QIp+C8LiufmBQpaMAoCw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796033043; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:pE1d89slqmLKX+inZ3qcQEW/wkVdFgbLxztuFCSRczf0HRq
	6SzsR2CEd0wIFaFf+TLFke2c2ezICspifZG40X2cTEeLkO8Tl6+XUodO1KC5NdOo
	71kZJ+g2/B/wf6Q7VYO6ffZpN+ZGuAnY2kz6d+I/RnEKVoVozMydNe8rNmiCDHbA
	yPQ2cQMfF21CENMVjwT7KK8rlugrFZZhggb+rpmp/DXUn8Q+pjaGSDy1DD23ibat
	EveOfoOoCNpBrPmdHODbib6+20BFBcHoyOuijGOxT7Hy53JjXXhvCHuUcTNXNMbY
	06BBjMF1g+cF/0Y0BB5yuKcrju8Ge23PNJ9HRGw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ZrLoqNZaPR0VESyp1670meQtKr5e69UMQd7+/DMfsXk=:x4qBuRA74+L65/l7vDx8dcCNH2734Uw4lFXUL/woo40=;
X-ME-Sender: <xms:D0oNa7aoEjT0fsWRh8IpW1Yg34WkXFayxD6Urg6TSLNbA8zUkk7Ziw>
    <xme:D0oNa1Mt3Ca_Z1WSh-P8IKAXG0SEGaVZjK4mPHzIijBcxeH5b0ZcHJ-MO22nBMo_w
    cn3OtIOHoOJ1JM4bLKgo0TtqL5l7f1_2ovPdiQ5RfzRbb4HY8G9V5Q>
X-ME-Proxy-Cause: dmFkZTE63Xyw7nA/9VUVUDV0XuQkxdQhei826S6XbepIIHrq9cioWVi7BUT0hzeRvF2EGo
    cRsbWptCQv+xZVglQG52H+IiQ8DsCL0F9CQgZIQlZVNYv7X+9GOuXeR1c2S/fS3kJBUN10
    gz6dKfzlW05CSe6r539xv/ZuUGYau5KRMF/+OlQwlrZH+DirzcX0LlGNxwuNUb6/N5hEm9
    dh5n98OfelU2qKuOuBJyBpV1H9aRi6HSb4/e/Nd69DGpf9/q7ioKZBuJmev09IciuwdJKt
    P3X0sWkpRCTwZ9rjIAM/oZHmF6iAczRfq6DZm2OlTXwhUgXpCCw81QRpfRJV3y1omj3tW7
    O4b4ArPrMOEdJKwLd21mgmiwsYbC2VADPWsI4Ejx1QvvovvCstuLnKn7RJIO9iH8nnjDTL
    jDDT3Jx+UUZ+RSKXOKxtr2Khg6EQTp41MPLJyzlZO0FrR65JXW03aKkLIzmZV9ptonSQEY
    YEPIr7l/ueQ1kGNuYFKwzPBsJxmyRlMTUV9fQb0BGBizNrPQxCgm9Ubp29S8VkKRbCQRYP
    TheQiZJ29m+eWhWPWxj9I9KrL4A7EwetstV1VQNX37B/2mAWauxgJz3i/oSrW1QlSEpBkY
    NQVo3B5RlwW93mixlKr4vLXI7OoKQj5J3s0naOrdj21pfl/RdzG4XCp/Fwfg
X-ME-Proxy: <xmx:EEoNa0-EUIVAiSEHd8KSxPmdRpSaraew4ejcX627Bi3wqtw55fK_eg>
    <xmx:EEoNa05gbVdkW9rnD0jCWy0aY2fUOgWGgApN7apcOjb1dLu7dV48mw>
    <xmx:EEoNa1nXenMsiRebeO5KtMNy_Y0twYjLgynKhfED97TRGlbrS2CGaQ>
    <xmx:EEoNa_EsTJ-mMCD_r9OgMV_8RVpd2BD-9IZfnzRbrXQgTQ6c5l6hcg>
    <xmx:EkoNawdTsGI_9nWsVABto4ajNAv0EA_LFmPMB5C_y6T6kJcVsYcoIO-T>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EB842F8009C; Mon, 30 Nov 2026 05:03:58 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ALqTCW52J4gV
Date: Mon, 30 Nov 2026 11:03:38 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Jiawen Liu" <1298662399@qq.com>,
 =?UTF-8?Q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
 "Rafael J . Wysocki" <rafael@kernel.org>,
 "Daniel Lezcano" <daniel.lezcano@kernel.org>,
 "Magnus Damm" <magnus.damm@gmail.com>
Cc: "Zhang Rui" <rui.zhang@intel.com>, "Lukasz Luba" <lukasz.luba@arm.com>,
 linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <09e5486d-b13a-4e26-85f4-a0436d117d52@app.fastmail.com>
In-Reply-To: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com>
References: <tencent_1232B47EAD6812F24557C6090AF0E457A805@qq.com>
Subject: Re: [PATCH] thermal: rcar: handle runtime resume failures during probe
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Jiawen,

Thanks for your patch!

On Sun, Nov 29, 2026, at 14:02, Jiawen Liu wrote:
> rcar_thermal_probe() ignores the synchronous runtime resume result and
> continues to sensor MMIO and thermal-zone registration after the PM core
> reports failure.

This sounds like the failure does happen, followed by Bad Things.
In practice, pm_runtime_get_sync() cannot fail on R-Car systems.
So please write "If it fails...".

>
> Use pm_runtime_resume_and_get(), which retains a usage reference only
> after a successful resume. On failure, disable runtime PM and return the
> original error before hardware initialization.
>
> Fixes: 51d45d25948b ("thermal: rcar: add pm_runtime_xxx() support")
> Signed-off-by: Jiawen Liu <1298662399@qq.com>
> ---
>  drivers/thermal/renesas/rcar_thermal.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/thermal/renesas/rcar_thermal.c 
> b/drivers/thermal/renesas/rcar_thermal.c
> index af6d09a75bb61..c6535b9cdd0fe 100644
> --- a/drivers/thermal/renesas/rcar_thermal.c
> +++ b/drivers/thermal/renesas/rcar_thermal.c
> @@ -414,7 +414,11 @@ static int rcar_thermal_probe(struct 
> platform_device *pdev)
>  	common->dev = dev;
> 
>  	pm_runtime_enable(dev);
> -	pm_runtime_get_sync(dev);
> +	ret = pm_runtime_resume_and_get(dev);
> +	if (ret) {
> +		pm_runtime_disable(dev);
> +		return ret;
> +	}
> 
>  	for (i = 0; i < chip->nirqs; i++) {
>  		int irq;

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
