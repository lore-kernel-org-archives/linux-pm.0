Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531550;
	b=nRr2B4gSNOukQTU68Ymb2OSnZpB0B9Tsn8laaep6NGOjjuTrt55YBwe/Juqbvx/L3qEt
	 4iXlkWrIqbOCv0qnB8z/X+sEjgAmdVVKEmIXPCuTr5pIxcIBvXRCDLmacKUE76xasdgpK
	 0k4gdPVNCVlHOoVf6RUkRUeSR28EzIoDChUkRpdT0dgcsl20mAef0MjfVUW/sMqnybpRQ
	 F/2ioSptsjSrKqsfY6wXpLgIwmrUL3KuFZqYVN7xdrI1YjO65sQL+RdK0x7aUetYiXyKL
	 bl1oGeSfV6nJaXupYwmWqzs3Jk96TwDfAaXq4qcUR0HSQrsZJMgWe5VoBPWfgTRmzSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
	b=vIIT/B4bUVRbQUSCHWk0AL0U9jLb4jNRiubIbR7CHU7kP95Mwu8xFfO+cBLrX8PJugnD
	 gFg01gCF3+JMTfy0a7a6mGW+D8NNHra8lN8H0zwyfJcqFXHTJtCObjEYoblQ7TziVmxkW
	 Chug4vLzRG35ZcoWtuElYCIW8DJI0Ebr8CBHqZPX8ycWiikucux58JymLiKJfhJ0hKXcR
	 UvLSAKmxiCC0LzBsioYZ3bN2HYKtlRuIaSoV7wzA/l3UZzPiHVsNd+RmD6svJTn4JpijZ
	 2cQSs9H4GLs6hK32BqbTCsSfMGS/yHt9r/aQ+OzKpqtqmK1R80HtuIfTaGdi6hYp6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b91rqals;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31DB9606A323
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 18:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31DB9606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b91rqals
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so9323165e9.1
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 10:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797531547; x=1798136347; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=b91rqalsPnYj5zgBG3e42eQocaGfLna/CR/m3NUBa5JWgLgusso3fH36Odwn7M+OL6
         S52NBCxSMms065dWsI5Rk5ILL0E9PeCDscKhm800yIsK5LX4O9OxsCjpF6l1IAUK8KYt
         JpynMtGbMqDFt0DzhjrH6t+s47Ngx5CMJH/m/IqmLbYqVrakyR8Ra99A4PFc01knTsjB
         +oOv8r2KopJwuWgidw6XdRwZqm891cUfZxk1pnlW8Rvw2wBcCbBq32uPwtOuKnouCf1Y
         lYb42CbTRAEk4DW2u0MM0vbB8Ed5BTUCadJeyknc9k859ZcuJ1xsAQYNff0CvbcjpKkM
         7n0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531547; x=1798136347;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zOnUnzpsTg/sTBfJjz4AtU7vOg9gnqqJ9qJx9qMv3g=;
        b=DVHzyazQWwk2orDsRRFs7jSlL//aVJLbNFJ7kOjt0ImrumCLEy5iHVK50pxrLWaobD
         a7UO0T0Zhera10vaRBG7NPOBsDoNEPmL94d/wZOJI/WY3FAkmtx/qMzP6eGVaFF4CzGu
         7kzvNepCcxKaD7xYiZa8XeadhG7V2HTUq5YT90JFCkgZm7vOFsb+OMLHqhp75n0b4c1t
         xAMle5J4Bjgjwh6LoWqBy57pJ7d9+F9Z4fOiqdjFZNE1vnTJU8kxwgmbp56grzhFb/wI
         BiruMSzQTRNQFcom1RYqUT9vXQtg/tnEz7SzO5wJ5umlxKwBSzC4d9CPzLyBWimbAoQZ
         8s9g==
X-Forwarded-Encrypted: i=1; AL+hErGwGG8Q1m7W1BgaWOFWeARrjvJgNsXeqgwi83QWA8+bu2CVenGXBle4lbJwPG1pZl59GDX5hSyu0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uE6izD1VULCxYNW5jfld7XGDgEfY+k7etnSgP9yjVYaehORcTC3
	tIZS+FIrRSTkomilP3uyopZa1TqPcZRbvAgKjkPkinW0DRXENiHkTFNIEdnW/j+yUak=
X-Gm-Gg: AZFdTZeq35N+cPyvp5D3cE/7Sxdifk/JzIKgHBKzCLG1bbtAayisM1YgASv4yB+1BtO
	Z3MRTytldz6kStYQDvk4hKY0Ha3l6MiIrq6AkyUHa6/2MyOvso6xuyEmi7o6dJe5RNyZ0yIOmoZ
	UcSTfyUDutMYXSVzg4Air8FjG/lbcEZMsYcTcaM4N4D8FnXrbeUmcE1CWg2EQmVi3Em9ZKWwdeN
	zL3BFe4qCCH5j2OAutirx84Uxv5p5gwm7Qa/2XBynyW4d5z9lJV9QmKo2qw2Uo0vGPgWxfelvYE
	3IwMtyl57fi9BQT9ey+6Y2jH5i+k+8WzVjS/idspKDSC45f1C0lMs1ocRDYFqJREefXwymgp7fd
	iZSxl8C+k+Osts2AKNENU7DiGQ56LyoPegzL9OpaWvUsR2geUH9YRvYIOunB8hCfV27PNdyilg3
	i0MxluKMtxF4XKZIVfvrzF5Zd/EVhbvdDTrZPqzmL9CSxo7U+mjCVnaOeTjupYO0T55QUCd898O
	IaM0ljIqxFTJUqMErrfk/fqXV8k7E7N46OOBPU63IHmuno/WaMBXClxndwD7tyQc9G3VEThAmem
	7TwFilAnyKa2yM2yCTRci+r4k2OEkbRoRhy3oL5fxopjxFDc13VFHG9KfekI5tRx61b5Uso8T+k
	l
X-Received: by 2002:a05:600c:19c6:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd9e10c927mr44490875e9.10.1797531547644;
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb84ef5ae2sm8881945f8f.34.2026.12.17.10.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:19:07 -0800 (PST)
Message-ID: <f86acd36859ffc7d5c7d1fa4464eaf8b08713986.camel@linaro.org>
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, Krzysztof Kozlowski	
 <krzk@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar	
 <alim.akhtar@samsung.com>, Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki"	 <rafael@kernel.org>, Daniel Lezcano
 <daniel.lezcano@kernel.org>, Zhang Rui	 <rui.zhang@intel.com>, Lukasz Luba
 <lukasz.luba@arm.com>, Alexey Klimov	 <alexey.klimov@linaro.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, Juan Yescas
	 <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
Date: Thu, 17 Dec 2026 18:19:46 +0000
In-Reply-To: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
	 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
	 <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Tudor,

Thanks for the review!

On Wed, 2026-12-16 at 13:16 +0200, Tudor Ambarus wrote:
> > +    bool enabled;
>
> nit: unrelated change

Since this patch adds 'temp' and updates the comment to
"Protected by the thermal zone lock", leaving 'enabled' below it
would make it look as if it was also protected by the thermal zone
lock rather than 'sensor->lock' (which is what actually protects it,
e.g. during suspend/resume in acpm_tmu_control()). That's why I moved
it up here.

> > +    if (sensor->temp =3D=3D THERMAL_TEMP_INVALID)
> > +        return -EINVAL;
>
> nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
> runs after a successful .get_temp() in the same tz->lock section. Fine
> to keep as a guard.

True. I'll keep it in case another caller or ordering ever invokes
.get_trend() before a successful .get_temp().

> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thank you,
Andre'

