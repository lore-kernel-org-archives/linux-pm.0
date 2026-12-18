Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607307;
	b=kbBt9KNiw6AtQkVohlEg1PHhb4K7p6i9odnCN3FzDYDEy+KZfKqsXJsdOhrAmhGXJEGV
	 KPZC+Q8Op4B9W1hsweCCpBNbVpHnK8ENN87DlQGSPtaNmO2uoe/v3CmMKzx7xD4/p6idB
	 9AiSp+jeN8nS5g4tPEvTTh0xk1JHHZrKODkcFcjnErgv5+0Jfhbsus0jLfeCB04MiXYEU
	 t2rDURqPZ3cPcHjE9wgotLd5EsULkjN0MLOvaM5O4cfRq5G64wxZVt0TwuflXnefxg5h6
	 uKykLLiuwJF86uA7nTtywMjUQj2K514/lA3AHSYvsARDdnD51bF/2m6h+EGXg2DUtpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
	b=N9bMJbEoji/IpLEjl8Lu/BfoXkHue3ICabtrwgEzqdNnMWpJ6PwrYgh5nqookhnxwszl
	 BS6fIf0A9KysUChu2hVI3nkYfnFbbACJl2tNQpXjSqOejUPtg+c9AHiAdqvFbXOY9ZN6K
	 Yv8LOJdtLvxElg3LgYwTqRTdAW0AfGd83XozxAr5dBSRBgVN2EwU8qCOdbbXNnb3ZGtjM
	 MGjdc1vfg/2TZzzRSUqYKBzdnm683JX9i6+o/+3RHnG8ZFXrMey2ZPh0Lkg/SXFpsWQ4r
	 t6/EZuPmsrYZBilwqqN9APxLu9hPVGrIg5Jojei7OZ2wNc6P+rsD0kF5TFggg4o4OBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FfpVWyZx;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B69606A692
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1B69606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FfpVWyZx
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1583636f8f.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797607305; x=1798212105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=FfpVWyZx9GdvFYRHo0ra6t+1wzEFdqekUh+X9a6K9PMJBJzZjiv0zm6oZ4LbBCZwwf
         TkiLL1WpJDyJUIAqcevW2XG61jA8t24PNOS4rAklgvMtsixIHJgzbUNmRloY/WPNNzXB
         paohWp27VsBE1K9aF7/M4ymAUg9vghcHfBzM4Q9+fC+uh5Pe7tsYA4YDb3kicFwuCz8p
         RE7unmmFVuxKL8/qPvgdeyt02y8l/EJMS2hzi54gwu8dmb6reF7ufsO4x7bpHyo61eaZ
         jAvSToiU9n2kyUW1xXaP1zar4kIInGPM2Qde+eV0JCFkcVZh0y/+R9lAIekZ3dljVzpW
         46kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607305; x=1798212105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=NYixOcipAZ785sHyUi6tvNiyWi1uKogBGPFYfHKQeu49lyPlX3shaCE4hPWT0+FFgp
         R57ZJYHXf4FS3ZglBaz67ll4IO5FOEqgKCAPVCO+dm6LpcGPxWYl5JwVrKGKnmCfyuaN
         nVqcl+I86DRXf9dkPezYg77IT+UF8ZExJ11aqnathbKE5rDV0oNqLvF9Q6/tb0FP+t+D
         TmvrnBZ/jTL/3/IeldXrHBYeu0rtlSptsbt4+hreowUQJRlkueXCJtOeUe5937wLolT/
         hhgw0M9ahuWj1JY80nBbwrfR3HNgCS/x0s2cx4+nP7YhBqmmD0X5hDPLy3q2eXurc4Nn
         rOEw==
X-Forwarded-Encrypted: i=1; AL+hErFVpgvnX6atMieSMhp9ExtwQ8YKNupSFmruqWWUkVZ3qnPUOVZPjAF+KA4Hppjzz93h4vc2lFk8bQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGZF4FJUJgI4NCB0F+8IH8/QQckQeWlN5d8Q9u0ELHygvU9FgYy
	sgaqKGxHXSmMvnevmdQSh/Cq/fMfgzpqUQ+knyxWrqcjXZ6lr6KX2ZTvlmWfM7/28l0=
X-Gm-Gg: AZFdTZfLFU7g1NaB1O6dT/1x63rdsty8bqZEwapoRvGbEb+FVifZ0CxPO5uEMcF7QGZ
	2/VvjYG+RvToAR37TpK63/MSFMz6hCP2m0dRnnweUv9Kh1cwPBwVoyvjJD5NooSiDRAmOnmKfeK
	5ibag7p8uorpJNQLqJzkZEIx9wwTyiLrExvsEt30L89v1D5jyhuNNtslgYr3Gasg2y+ddiVSqYQ
	Ephbu9gGZpQkqKYYYMxlfDZ9PZFJWXc0GPq8weLbEgROu4CQ3dE5pzQ80MGr3LTfnV32BmTE/Jq
	LTp5zD+gHtFzKVwhskIUVLITbmxs/vMvcHP4vcLg1MOsfFla7FOd3xXP81otwgzKLrkrgejBb23
	q+gohyqyTo56uaysGdRJTTbH1KWRLX4Uh5C3oSCDgIzgww9x/DPt7XPboSuDS2fdyl6JAvzKpN+
	WQSu02hwHFUqtvh14UaYkglGHMKwCtFyFIIAgBEDs7Fg2hKj8uNQH+JOe5hkC/NuPus5/OSDMEW
	FkQB2FCSrQBapCR1gVFfmSCcSeCIAl5nPxqGcytVkUKDiH7loGc4Tjx45GyS/VI/b1kNhIyTB3o
	AIKvttzcs8Tz2DopleKyjr1L2SvkgCUgAYnieGCAlfn7ivnao6y8Noq4rgoQ
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr79732975e9.28.1797607305138;
        Fri, 18 Dec 2026 07:21:45 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm1731265e9.3.2026.12.18.07.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:21:44 -0800 (PST)
Message-ID: <6528ab06-81d4-4970-863c-726b53faaa63@linaro.org>
Date: Fri, 18 Dec 2026 17:21:42 +0200
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
 <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 3:57 PM, André Draszik wrote:
> I'd like to keep patch 7 simple with FALL[0] armed for v5.

sounds good.
