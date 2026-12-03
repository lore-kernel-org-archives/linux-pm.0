Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796323623;
	b=Gg9AD2ylV34Ml3vJWqee1s10EjoWo+XOI/90gsprFzGY5AyzElucqrDtO7z7qw4Cgfb5
	 FsXUqOL0p+BB+S1GbxXWN1F7fLwwD5h2l7y3LB+vDUinjNk7IUplXumIQqvliEZhTCDC8
	 +mmd3aWSN+R3fSXxHyKyq2AsSofmpaFMPwWsrtlhR36l22bY4apiXtarODQZ3l6tbbG/a
	 Bzglm76tXoBXPkaxEoG+4neuaeonWxqOIwuuQcFNUeCYbEmAl9Jw2MGMMexK4D679p5rU
	 FBDTeWUGkJ5a7dgtxgGWYjXdb9q14VVuC6tWzrhSENvAqUSarSkadvSLft4KTbbWvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796323623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
	b=CXF58Kt9t6subuQgWC/rG3dK8IIAKUbQnkIUDlEMoa96hLp8chGDq1VNppDgDaSElhc3
	 u2H9UpUuNpVYrfx4XZ7351Xb4rKUd0lCsTzVOUMHLmGKGZOTjqRhkNFovARFY3AcRv0WL
	 1yYkgyz+IsUxvz8x6FUKr1BxhIGK6f+xOI/35jSs2Igr397af/odsZSaDO6hnmx9++Mq5
	 iUVJtJirxJr7J8ieCETA8nakNAJwz7cTBHmxjRYY+igVRw60RIE/qYQnxZ0k912NbmBtv
	 VCBUQ13QOEB8+EByI9PikyNsSswg03xDliGfqlRqoM7yijAQovRuP7yFReCm8liHG3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjkGcvI5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5824606A32D
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 18:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5824606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AjkGcvI5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1010045e9.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 10:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796323621; x=1796928421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
        b=AjkGcvI5NWQUr36SDinQ1RoCL+m6vin5a/qSBqSjFckN68QpzbTM6pvjbB8CdQmpr4
         mbw7FdJKEaADDU+G+v0ZBW1Vh1zbhg5mk6BiGx7jGWEebh8EMlbUSc3z69me7FEHdCiM
         O0xfet4sRdgBUq381mtNe2ih/ZcEQ5Iqs5uPHE70YRtUCs4fGb/rZe22TfmVkX+6vpBm
         LYwyBpyV0IcLQBYMu5lMBHq4pnd0m/MNwfLqihqgb3NsZ0vPbSGoEOUtmq/Yh+IC8tJj
         a4/VQTj4R3vb6S6clq5WT5QyP84Xr1J1/JcnkpB7P8bem0yqgw7dv2Z62jnhIuCPDVD/
         fl+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796323621; x=1796928421;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5BLXVCYwTd33WJbs/9zqq0gexpMGDviI6X8++Z36bjc=;
        b=lyUGp6O6ecw2HqbcnTKJTAm1H+NQc8kz3qPy1SaQN1faEI/aJLMymR0zKR1KsxPHYC
         MVMxo7+s+Hv4Tc8vbZyUWOmZJwOur3ygs8ewgMx9ciy+k9F8NVpqYPtla2HpOFNzfUmw
         ajLV6za9t6zUWlXmD5quTJ01gc95QS+2AV6RDOOLRqbKA8tXgy1u1yEC5maOFaWoOA04
         BKR16MZb/DFvG74WYJSmyF+dmkc+t7vBEyUXLKaU+SI2giBqxYCOTtOr3p3jhjInJb0G
         gAi65gZ2DI4KQqPWeiVCKfIfZcVYtfoWUM9W9XgPLbBbTDwJO3yjEtgttOj/IyPMGeGB
         smng==
X-Forwarded-Encrypted: i=1; AL+hErHP5ToP2/HNzRSFtO+KsduyisucDNAtRs09BKed2J4GkEnR1bfL5ESCQ8Xv965zYnZ8wNDHSLPvMQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+si5EfIszf9rLDe0l9HMZJ8Y1odgtIFLXK1mpa14j+AaU7bTTD
	xc/4vZ3beiLukQRLchhmy0C2sPdhXea7ZC4TrthZjqF1kOSF3UxjZ4dpNCeK7syucfE=
X-Gm-Gg: AZFdTZc57teiRuKasLTBQw/krgTMGmb7YxLdFje/Zp1s59aVvx+qnI/8NPCmZzv25NL
	9kE2QQIw8/OWOostb3euxgVxqOd9J5/AIcuyo3OGChZrl4Xf9TyCg0jxGqze5Z7ZJGqjXRQUrrR
	VjdYCUixM8uxn3zOJ64Uc/pDpRtu6/OLgWrkLOYS7MfkpYNZ2X0wBzcR7aslWYkm+GiYN9UhQbR
	y7TN6k6HbPw0f6GgG7Rc8oa6CSAtj+fWhJm0cMPSNctk0K6amK5EWN5Yz/diFX9tplVReAukaJd
	ME5dBFCI/68UKYs2V5HfZYz+O2QFf5fqjw6ALTb4s1WdfEgzt/5N+Ulrm2ilQ0sU29QDKUGZZ/L
	hrF/TRej/M/KviuHW52962MlSTsaomhFW9VmSI+eox+8C+DrbWyfwxMoFO0XUJLlbZr6Mgl661H
	Pv1KazQQQAQkzbcWUYpJNW7c/9rdsvC/r2kLPzP3G2mZ9b7qfOHKwYd2z7w6i/p0Uzx2pI9zHaW
	SkqCnBlQpe6rqbecN99U25S6Yqq1hqt2S1JADB8ofykQbXZ1oQcyRysTRfmkUFwxyipr1na1KM/
	NdP79R6gB4oMBpG2eFd/tD+AnA564ANnzFFjPIQ7L/QjFtw8+i3guY+5X8XwewHI1f+G5hTNp+x
	tQhgeVIAG
X-Received: by 2002:a05:600c:8b11:b0:4a1:df52:3e36 with SMTP id 5b1f17b1804b1-4bb8881d194mr915343365e9.27.1796323620697;
        Thu, 03 Dec 2026 10:47:00 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b? ([2a01:e0a:106d:1080:7de3:fcb2:e184:4e7b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb90655f5asm870082355e9.1.2026.12.03.10.46.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 10:47:00 -0800 (PST)
Message-ID: <16a5430d-592f-48f7-9625-12ae53d75450@linaro.org>
Date: Thu, 3 Dec 2026 19:46:58 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 02/13] dt-bindings: soc: amlogic: meson-gx-hhi-sysctrl:
 Add #phy-cells
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: linux-kernel-dev@aliel.fr, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-2-5ccdf57a6cf5@aliel.fr>
 <07f3e282-f83b-4c89-9ec0-6887f63c1882@linaro.org>
 <20261202-rough-furry-bird-6bae58@quoll>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <20261202-rough-furry-bird-6bae58@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 15:30, Krzysztof Kozlowski wrote:
> On Wed, Dec 02, 2026 at 08:57:33AM +0100, Neil Armstrong wrote:
>> Hi,
>>
>> On 12/1/26 21:12, Ronald Claveau via B4 Relay wrote:
>>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>>
>>> The HDMI TX PHY found on GXBB, GXL, GXM and G12A SoCs is controlled
>>> through registers of the HHI system controller and has no resources of
>>> its own. Instead of describing it as a child node, let the HHI system
>>> controller act as the PHY provider, so that the HDMI TX controller can
>>> reference it with "phys = <&sysctrl>". The PHY itself is instantiated
>>> by the meson-gx-hhi-sysctrl driver as an auxiliary device.
>>>
>>> Add the "#phy-cells" property (const 0) and forbid it for the other
>>> system controller variants. Add it to the example.
>>>
>>> The HDMI TX PHY registers differ between SoC families, so the driver
>>> needs to know which family it is running on. Add SoC-specific
>>> compatibles (amlogic,meson-gxbb-hhi-sysctrl, amlogic,meson-gxl-hhi-sysctrl,
>>> amlogic,meson-g12a-hhi-sysctrl) to select the PHY variant.
>>
>> There's multiple PHYs in the HHI register zone, you can't consider the HHI zone
>> exposes an HDMI PHY and keep the dsi phy subnodes.
> 
> Heh, bindings should be rather complete so we see entire picture... but
> there is a phy already, so what is that for? DSI phys you speak of?

HDMI, DSI and CSI phy

> 
> 
>>
>> I disagree with Rob, the HDMI phy subnode is a continuity of the
>> actual bindings design, the current solution is wrong.
> 
> The existing phy subnode is wrong, because it has no resources.

Well, it's here already

> 
>>
>> In subtance, HHI is a "system configuration register zone" which is
>> mix of registers for core system functions like clocks, power domains,
> 
> And mix of registers means it is not a separate, dedicated and re-usable
> device. If it was a device re-usable among different blocks/SoCs, then
> it would have a fixed/constrained reosurces like reg. There is plenty of
> such examples in case of PMICs (which are also modelled as MFD): they
> consist of main regulator function and RTC/32khz clocks often on their
> own I2C address.
> 
> If your addressing is mixed up with parent and you have no single other
> resource, then IT IS the parent device.
> 
> 
>> DSI analog PHY, HDMI phy (and plenty of other core registers).
>>
>> As of today, the bindings is:
>>
>> hhi: system-controller@0 {
>> 	compatible = "amlogic,meson-gx-hhi-sysctrl", "simple-mfd", "syscon";
>> 	reg = <0 0 0 0x400>;
>>
>> 	clkc: clock-controller {
>> 		compatible = "amlogic,g12a-clkc";
>> 		#clock-cells = <1>;
>> 		...
>> 	};
>>
>> 	pwrc: power-controller {
>> 		compatible = "amlogic,meson-g12a-pwrc";
>> 		#power-domain-cells = <1>;
>> 		...
>> 	};
>>
>> 	mipi_analog_dphy: phy {
>> 		compatible = "amlogic,g12a-mipi-dphy-analog";
>> 		#phy-cells = <0>;
>> 		...
> 
> Nothing more for the phy, at least according to DTS example.

Can you elaborate ?

> 
> Best regards,
> Krzysztof

