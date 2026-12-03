Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307465;
	b=S1c7Ud4XXc+xmAYJ6u8wOV+ZvXHauRR4mc8tJAGkrrRrKf8Hpey6nGCAsBUjRF6IplCf
	 fsbfK6ybpeVwZA/dnM5uBHtLUfJqhIDqHaqEGtUa19Vya6DYQHcUFUlfihAQHF4SYfFKV
	 J8QgsibvZEbOv3busVYOslMqCSe3eOFfaJdm+Bz5UTsrD9spBiKSTiWBMM/ZJsySEfveO
	 OT/3BvMxDTWpB+5sxqJeXbzVcEUH//Xiz73R+pR0pUMeoXHVXLCCax4vsJeBxx/iSNQYw
	 7JP7/n3lKS/hM+VbBVqeEuFluaB53NKG3wfWigTLBj2EO9Jhvnf/6yODplzkmPd4Mrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
	b=Q39ezBNnY+1CbXHolvtm2TmsxdCwnyZQDbH3aXziqXqFjZaJ6b2Ce/sZB5cg3qDz5qCe
	 dgLXCYkUj6ITOr3Gda/9hTMzfq0ryxFW3zcz4vEf9iNAIo2606q1AehLAqiS+UEGmly06
	 T9U6SgV9OzBobN6sN9JesKwdTEZzigahw59zNPXMsZl41iExt0nO5jrcBqo7YeOO46XnR
	 gZtBciWFDFDB4EO0znK6uT/HMQIzvH3hux5N1nRFYndPS+L0knmkVNM1Ge1u0j6y7nP3P
	 sWeooXDB6fR3jDsLWE1Trbn4OOUvPVw0JUMiwtu/By4jAq9t6/BqP5Ub1fiSSPoBg7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDC4606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwoPu6JT
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51c294cef6so851209466b.3
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796307463; x=1796912263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=rwoPu6JTxuEFsIsefoQnLEf8ltkb3Z7eciPEidaEZ6UyRHTCxqXDvj2j4pvW9jJrm0
         9QYfV1Kh0HUZukZFDE+h9bFwPSS+gjtmjkIzGtuWALhP9hAoz3k8aS9pbws6xnKOu/8+
         RKfeX4yHD0AAzHt61wgE7wSoHLqS1l0IR9gbUMF8dJXhUZe9ncukkB1UPo5ih13MjXI2
         Kzk+LXEGOtVvll7ni39kaSWqgLki0VUI9W6ef77kJvusejXOmQ1nEUdq0FzH3ocjHzmP
         nR0oCKPwT99xF4RpNDWscR7WsiCVvduvHfFjZybFPuOR4vAQN/KqyNesOXAvOXS9zg7+
         wQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796307463; x=1796912263;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXsStPoMb3luc6/v5d2+f3Q2SjIHYPU7tbbu3Srqnuo=;
        b=jnlFFD2KhcRFM3twuID6zoatzJAM/uVt5avMHLZk0Bwul11Fkg3w7MOI0R3yfMcSfI
         /67O0Tez8DWMQZZ7wS/Bt9X8ays1VN1PusOKufNbjMbB5+AC3F8+lBSkirkLptLy9W3H
         VLWnCxXOf9YJNBrtl7ejZ4ld24tYifJrrIjHzSvc0oTWF8plls5L83aCIABDDN7sh+cc
         oveHgE7+0vXOI5zZjBTv7Ho5lVftGDaar6XF/2yfvQaqGolBfj5REV9zvm1DtvZp+C84
         BI9xKlJcrSImTFF8g0if5QsendkemLmjOUJtW8Sh86zIr9uFGfN4BOwTRfdJAaiZ136H
         Ebqw==
X-Forwarded-Encrypted: i=1; AL+hErHaVqPgy4JyAlUMoGmztsqHzvccCXZxpkthO/n8ptaAYzeyWGt3wbxjCSoPGO7BitrcRzj+TwNcPg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+OWM+8sNzEnvnPM4r8g0t8JSVKcCVywNIm5qhTa7gfoTiAkc8c
	iWuE8cnnvZ5BEjnzOkmIPxcoQEJZ6Up4aUE2haqgUCZBb9Bw0F8h9dcs
X-Gm-Gg: AZFdTZcMehm5S6eb4xvJviH+bhVclJ+o3do3RSLFM7ilA5POGn3J8pkesZndMeES+SI
	kfdrL2Ku9NFOcGMqmo/ph+RKA7nDzoptkHd7cnj8F7k8lpYyQTKqvdzPDHKTTdKI7Tymk3lOPjZ
	1s5rE8vrfXSvY56a/xrbQiolyoqDLNmsucbfeTu70gQR0/gYJ42Vl5ncOyJ9sD6U1xIyrw6Omge
	SalZtGCZWPNhxCDyIX5+BLT1ejv2wYxG24IXVnXOieoEev8GAo67SeERLLBunZo4T/O93+YOnWM
	Haf75H3MBpyfE3OLm1VubrpFF0DyWgmLiqlYwJUEAwyYJrnbjQ92Cjx//tuDTgc/nkUXCEV+iLn
	vWu+st3SNudKsz60BBpmQnTGkvR4BYaHgdN/hxrBe3NOW4p5lXUYJlWDBhwFrtu9RjXkUtTD08C
	sEatOKX/V/xJRyK4r2eu1MDCQjiUt48ZryWQW6AkxSPB4d7bHl1+utkgMsIQ/JT+tnodJCdE3Az
	M4Tw4eUehtBZkpF69t5vhqOFZVKNAWTokhsAJCrUa9uuSt6QUmrNZFL/tidJ299BW3YTBW1mQuM
	/J2CSqejI+9J8nlAdWkYDaRzFwVFz/fVLtRLTsoGM8bmX1jJvpUMuNfSRKOFSX91/0ztoKMxA/J
	MvOqlDBErV4wE14iKZmvzO09t
X-Received: by 2002:a17:907:3e06:b0:c2e:2944:d6cb with SMTP id a640c23a62f3a-c513aace994mr3384393966b.13.1796307463192;
        Thu, 03 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.1.30] (23-239-166-62.ftth.glasoperator.nl. [62.166.239.23])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c524df5499fsm57666766b.24.2026.12.03.06.17.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <7ca4fea0-f4f0-4cc9-8fb2-bac4aeea3e37@gmail.com>
Date: Thu, 3 Dec 2026 15:17:41 +0100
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
Subject: Re: [PATCH v5 0/3] Add Xiaomi 12 Lite 5G (taoyao) battery support
To: Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Language: en-US
From: Stanislav Zaikin <zstaseg@gmail.com>
In-Reply-To: <20261005164303.1208127-1-zstaseg@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/5/26 6:43 PM, Stanislav Zaikin wrote:
> Xiaomi 12 Lite 5G (taoyao) has an additional property with ID 12 that
> breaks the parsing in qcom_battmgr. Fix that by introducing separate
> maps for lookups properties in both directions.
> 
> The other approach that I tried is manual shifting properties:
> 
> +	if (battmgr->variant == QCOM_BATTMGR_TAOYAO && prop > BATT_CHG_CTRL_LIM_MAX)
> +		prop++;
> ...
> +		if (battmgr->variant == QCOM_BATTMGR_TAOYAO && property > BATT_CHG_CTRL_LIM_MAX + 1)
> +			property--;
> 
> But I found that more obscure.
> 
> Will be happy to switch if the maintainers prefer this one.
> 
> Changed in v5:
> - Fixed the commit message (patch #1)
> 
> Changes in v4:
> - Added Konrad's r-b (patch #2)
> - Dropped RFC tag
> 
> Changes in v3:
> - Fix QCOM_BATTMGR_TAOYAO enum ordering (patch #2)
> - Order in qcom_battmgr_of_variants[] is already right (no change)
> - Revert the qcom,sm7325-pmic-glink SoC fallback (patch #1 and #3)
> - Rephrased commit message (patch #3)
> - Design question from v1/v2 still open: lookup tables vs. inline shift
> 
> Changes in v2:
> - Keep the qcom,sm7325-pmic-glink SoC fallback in the compatible chain
>    of the taoyao pmic-glink node (review feedback, patch #1 and #3)
> 
> Stanislav Zaikin (3):
>    dt-bindings: soc: qcom: qcom,pmic-glink: Document Xiaomi taoyao
>      compatible
>    power: supply: qcom_battmgr: add Xiaomi taoyao support
>    arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific
>      pmic-glink compatible
> 
>   .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  1 +
>   .../boot/dts/qcom/sm7325-xiaomi-taoyao.dts    |  2 +-
>   drivers/power/supply/qcom_battmgr.c           | 86 ++++++++++++++++++-
>   3 files changed, 84 insertions(+), 5 deletions(-)
> 

Hello Bjorn, Konrad,

A friendly ping on the remaining patch. The binding and driver were
applied to the power-supply tree on Nov 9.

-- 
Best regards,
Stanislav

