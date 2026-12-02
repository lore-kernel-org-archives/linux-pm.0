Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199049;
	b=YDcaNCcZqH91T2hqr8bpy3uqnf7401BTft1sO/go1jpl1hDaAJff162hT7WAls5DZIQo
	 TFrKhK5+MSHib4Z+Cz9RvkAzIvkMesCjEjAr6Eq7ygv4JuSj3Ru9XP43mOlHDv8sZbddi
	 /U81Hw+PX+vOkuh+1n1lMTL+gBruiMIIga3LQMf8cWCoLc+3VrYWQ0HqywC+Tpei2nUHH
	 qYCIVChk5Eg5MO4Zc8u1lzpxNwlTrhVVqj4UQGQ7VIWFNMs5NFlVEFOaDVvNllO+ga2r/
	 BlJ4RmKZPKgJMq7kxAIiKqoFsybcF+gCVmwh+d/P5NoE5oBSszJrxYFKZkeq7SQYdsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
	b=l4d47ytxvfvZiXNvMnixhaOAo6mciJzGW2Em5jiE1MebyD2fbZOnvmiGXQH8UaKo+WMe
	 DavEDzKZojOreAzUeL5zj+UqSRpwkIhLBxmJjmMZszfXqvM2r9mSOJbPFpK+lU7MNGv7L
	 nakCcB2YZ0P5KuYvwcJOoYE8Wb12YoLwpZkNg92a6bR2vr7YzMkaYWfSIu/EUyJmlBYFY
	 lA5Nl9N4utxduSMkincBaO5FgUPGwSe/VvHjT6VbJKwCB+ibtrBET6uJMg4Tw4M6v5Gf0
	 n8P8TEGwlCWcYMmLzXEbLS4/DPzZ/mYSMSc2gX0magB4yCl68/GBLrYZwTZKl0NhyPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l0XzqGXC;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF18606A337
	for <linux-pm@vger.kernel.org>; Wed,  2 Dec 2026 08:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAF18606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l0XzqGXC
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2284182f8f.0
        for <linux-pm@vger.kernel.org>; Wed, 02 Dec 2026 00:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796199047; x=1796803847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
        b=l0XzqGXCuJXLylNBV3YbNQnrkZvRI66wgBh4e2wRaPUeSWqHUXxoZCZOMCjXbKAlTl
         fsP5LaM8+lM6jYpiN5KznLcz3ifR2XMyIvh+0hPd+sur7UVqg+4dtTjAFt0+omN+EmeH
         A9/ZztVYsrmMDxrEDvCsN3y7/EidyzrqgYg/7U0YAblxG2pfoh4jjR1Fz3kzQkFFs+9Q
         iKaGGtwOIVdHBn9fNxvFOsToNkRxhGmgez3XNxumWeRKb7sAyM4zKuK/hmz/ciZ4+3kW
         COwcepECTIsKUaPX53F2y9pbvucbQOvRCm2AeE5sPDfBGUjKLztMvXSF+qaY/XOqFrgQ
         wgnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199047; x=1796803847;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i9qcbuQtYt0xPlnxCKIYAvqC1v9Q5FMpsx5ecglja+I=;
        b=eAhhLw+qH5suC2jy+7uaGZ87Qo3OjhHs+/GCufHi+DBhmoMV8q+L2Zh4QXQ7QYERF8
         6RMzqC61MznsErAxTp2+ynyDzNg+b/Xbt5zYBhI/6qR2HDMtbJFm1Jd17x3euYI8c8VV
         hO332alt7qSO6nJg3XeHeo4F+k6YMwU1c9jp1MbV8u3EJmsXqfLnl87EGwJP8dEbiET3
         GByzXLRySE/jk7RFHC+63eQFyuNT1WfiimG5QeMdPhC9hVyyHZNFLLCDkAj9gC0mRX1d
         Oc/4ix6Edh/zBVKICj0d4lBLnLRpsKrsElhYJ3CQZsDf3V+xb3Wtc755hnevFJRsY7Vm
         vRJw==
X-Forwarded-Encrypted: i=1; AL+hErE2B5CRYVvV4bpZtkOdARoKak9lAre1TdnYeZ0aquxBQKR19Lfv7N5of/f4WodYMCBdYMbAYrZDOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8IpE+1o4rNvBdyr8h1hEsJwdswbVulLiehcZsrqQzB48+VfKqr
	YnYkQbjhu2Ws2th9SjED0x/kY5kI6VfZIAKTg9WoLH0nI5oOOTDwgvUxT52TVXix1d8=
X-Gm-Gg: AZFdTZfj6zXde6g3y/MC8FEMaH9K+GyzhTjI6sG+7TH8H3AV5334D0TO6FsHAzL7u7w
	DwAjq07uPSMlHZeQjn/8saNPzAk+xlidFQBr24syL9JU3qTHO4KanDBeADqUKzyCE5drcSXFIR4
	rYLWxUPye3WSmU3bUEvKP7la/3cjpLF9CLmmdOzppOees1W05Fgr8OlMrbhIwcWMyMPKxKlsHkU
	4KvK+w4qQmpnhN2X1G5NlDZPqxlfGDyiOygT0dMYMzTx197lx5T9svb5F1jY3P7WBHXbzSnX5+P
	5Thvse/5Qxoj49IPiYKT32HJZVdx8FwhWTllAcszlqpU90t9hlk4gQR+XhsrCIEmeMacr+Ev0+T
	WPNaAqv3mehCF+8Cen3X7pbSE+VaaFmDaiDB/73PFpuS3YEkK3slHkAyxVBkgww4PujxSZjUsF2
	bsTVgb6qu3qnXNTmgsQJuL1261bWzlAMhiR93I+Er8h+uDd5VTPbkjfl7QjgUM0WQvVGP+lff9z
	81Aopm/IJH26TBXaLsRxlPibsn/n8oJ51Ycy1zGuqdjYeEFe8dpF/7qYt2St27piU5DVOUUY8uR
	KETYxJxsp7usxNq3I3U/OMljEERf++mvhUt2bHAGe0U09H3sd8r/lwUgNVmjq+4H2SUsxuaNi4E
	mkpsr3TMT
X-Received: by 2002:a05:6000:2385:b0:497:9e2a:b1e with SMTP id ffacd0b85a97d-4abb36787a4mr78754079f8f.9.1796199047053;
        Wed, 02 Dec 2026 00:10:47 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:70ee:b799:4e14:5156? ([2a01:e0a:106d:1080:70ee:b799:4e14:5156])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm85901416f8f.55.2026.12.02.00.10.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:10:46 -0800 (PST)
Message-ID: <fd93b20d-36ec-4105-8e99-6f0e9f528cc4@linaro.org>
Date: Wed, 2 Dec 2026 09:10:45 +0100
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
Subject: Re: [PATCH v5 02/12] dt-bindings: phy: amlogic: document the Amlogic
 Meson HDMI TX PHY
To: Rob Herring <robh@kernel.org>, Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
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
References: <20261127-meson-drm-create-hdmitx-phy-v5-0-88c43eb95468@aliel.fr>
 <20261127-meson-drm-create-hdmitx-phy-v5-2-88c43eb95468@aliel.fr>
 <20261130143715.GA412731-robh@kernel.org>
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
In-Reply-To: <20261130143715.GA412731-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 15:37, Rob Herring wrote:
> On Fri, Nov 27, 2026 at 04:27:03PM +0100, Ronald Claveau wrote:
>> Add a YAML binding for the HDMI TX PHY found on Amlogic Meson SoCs.
>> It covers the GXBB, GXL and G12A variants, which are described by
>> their own compatible strings:
>>
>>    - amlogic,meson-gxbb-hdmi-tx-phy
>>    - amlogic,meson-gxl-hdmi-tx-phy
>>    - amlogic,meson-g12a-hdmi-tx-phy
>>
>> The PHY is a child of the HHI system controller.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
>> ---
>>   .../bindings/phy/amlogic,meson-hdmi-tx-phy.yaml    | 33 ++++++++++++++++++++++
>>   1 file changed, 33 insertions(+)
>>
>> diff --git a/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> new file mode 100644
>> index 000000000000..c5dd1036c375
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/phy/amlogic,meson-hdmi-tx-phy.yaml
>> @@ -0,0 +1,33 @@
>> +# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/phy/amlogic,meson-hdmi-tx-phy.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Amlogic HDMI TX PHY
>> +
>> +maintainers:
>> +  - Ronald Claveau <linux-kernel-dev@aliel.fr>
>> +
>> +properties:
>> +  compatible:
>> +    enum:
>> +      - amlogic,meson-gxbb-hdmi-tx-phy
>> +      - amlogic,meson-gxl-hdmi-tx-phy
>> +      - amlogic,meson-g12a-hdmi-tx-phy
>> +
>> +  "#phy-cells":
>> +    const: 0
> 
> You have no resources here. Make the parent node the phy provider. You
> can use a auxillary device if you need a separate driver.

There's already an analog DSI PHY phy provided by HHI as a subnode.

> 
> Rob

