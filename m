Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798565180;
	b=3Drfzsg9mJosnv2EX6g1qvVZP6IwSyksE9lYMbAam3FuD9tUk2eRiVBmqkFATTrt1y1i
	 12K9gw+6ps5WXtCnvDBXhJPMpq/jv08Ou3Ox4IWHWVBV5YbNF9+Nv5Z2VEQLdvUGrgoBU
	 MaIWZ9ju63nTwXsUDqAdNpcKe5EC0GKCam5CardPKW4j/7UMGOJzswKqXlCcoL/W1qZQ5
	 QM7KEHzHaigPpjLeHK8jJAsbBB6aHNcFyzrS8szP7rJS3pRBY1JjjnysaOqSATC2/TFJJ
	 j06RcnR3r0pyzZjficVH0+aU+UG+QW71EbG5LxApEZSv6afTLWWXtPKzKBeTXYND45w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565180;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
	b=ebOOeqln+/81h6K+T11+7sKwkg3r1UMh3DywwfJvxNjoLdSXx07OglQji7EU0akj3J39
	 pptGPhz06SY3MIIseyHeLY5crO8D9ar3f8XO/hGCp6I6S259dJBjrDHj/tkoE39AAquyH
	 ZtdIq110M56/bCb++fRaMuWvuaC+9vzdhnjuYAve1uDrUQAQEN+YHaLfpyvuBXy/RbROZ
	 erj22VG4xkcl6icwUh8e68Y5Wt1MP4inN5G52YGP0xnWag/FX4r6ljeFefriuxw5oDmrL
	 RxOgGl53K/I510xsgVO7D9M8+/vAaMWYKFcPIlz7TQwHOBP54BiiWPEd2Om05iSbdtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QQbIuqT5;
	arc=none smtp.remote-ip=209.85.214.225
Received: from mail-pl1-f225.google.com (mail-pl1-f225.google.com [209.85.214.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C16606A683
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 17:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C16606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=QQbIuqT5
Received: by mail-pl1-f225.google.com with SMTP id d9443c01a7336-2f743644693so36163675ad.3
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:26:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798565179; x=1799169979;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
        b=r5ukHdM5RTrBN0dB/b4QvOBE8ZYC6aS14ue19TrOEr/1szfslYN97rqbYKl6tqCON/
         1yCleaYDB0FnY0TTY6W2HQNFfO2y4wO7cCgC9oDYjge+qh8xn0edis0nd1MXj30nAh8B
         lKAnHxW0t8M9tzN6QMyTboBJ0Kly0EiUVzrANmKrox1yZ9o1ILD+J8kKYhoYx/ur+sgx
         79MUA2i35aRKbPCAHo5wrutwBnpfkf/B6B7tYJGkwGLPchtjh9kd5V8yURuai+hrVfX+
         LG6uWPzAJyL757h+++VtfImPJAfRjI/Ljy/wa6bHp2KEF33HM92axEVbiEaJ1OldZvff
         uucQ==
X-Forwarded-Encrypted: i=1; AL+hErHg+0bGTTAcUFCk80ExTW7gEfcbb5Sy8jF1qbC4lcmeBeWVClMi9hvZdZ2OANFI3ulXxPjbsf/Iqg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFIuMOABDS7cq1wF1sairGhJaLuPbCb8saZAfqUuF0KCS8O9MjA
	RXE/kZDcNvW3MqUPDdqbNuUWOk8DgtyV8jBuJ765sLg9OuRkjMn/FqHFeO2//JkdGyWLu4jczsD
	Wyqdehbr7buvzL75WjVIWGhitVvvDe72mcsDh/t+WDF5Z8aP6lmTY1kWWbCuiP7ScaTjfu2Hlm+
	qZl4riCy3MUVQzL7BXRMMEaNP2kYapbV/QNMvRr2As3IsEO8z8HexIGjQ4XtdIVn25Cs4TRwhO/
	vTdbNbdYWFVdegSi/0=
X-Gm-Gg: AZFdTZfVAYlI5WP/5d9btB4nYSg1SPxOh+ea+St65DIRIeX0D5S/h3PFSxwq+J5k+1/
	LpRmjo3+xG8wVgZ0jgvuxxZunKTtKzuwsnBNMtDV9LNfYSgTi1bAZOUkVMBvSyH5+R8Z+ZG8yAs
	8bfGUd83TenWRHKjOHNTy9PoRqlpc8kQSf98ouhVRFptpASF7X6ZhT76wRJe39ue+dNleBjSu8S
	im83r4g3RB9ZAcC3zI5RYQgRZ/JYoTJGZdZW5/h1Y9b6OLRA6GU2RWSJ4HB+GvzxRs93hYTREj2
	N59OOr8rbeURzN6vL7St9qXkNMs51YFCXOdfIOFxKQ5qdb8s9WF4zbSLWVIceTVoStKtf89baL9
	64MkIHcYT8F5t+3coJzi+nfWVBkcXAzcRHbtbr2T2VRoFstI4MsR8UQdS/geChV3O+Z6LgxviM9
	pOv60zY0/lTziqs1gbWg7OG/0o1t6kEqkGTVxMBpj5vO7SAMNDdVA=
X-Received: by 2002:a17:90b:568e:b0:3bb:fd09:9f30 with SMTP id 98e67ed59e1d1-3bbfd09a3ffmr12105999a91.44.1798565179000;
        Tue, 29 Dec 2026 09:26:19 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bb7046655csm9192141a91.1.2026.12.29.09.26.18
        for <linux-pm@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:18 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so9370174eec.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 09:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798565177; x=1799169977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GG5ZVs781ga5NbSFgPAvP1B7296CmRbvDsnmn9w0nx0=;
        b=QQbIuqT52eM73YCqggbLpp29X0qpoZMxzT8jwIEWoEfpO2+oBPJrqJZ89+82+5Tigx
         UwtxlFFlEfk1bjxIlKxKirGUxrzcGco8QVSnU/toyJoCuOkY8MLJdppqpGSGsb5T/+OJ
         QUzuLVFNCV0hGCgQA7cbkgpF0eB7XTyHypQso=
X-Forwarded-Encrypted: i=1; AL+hErF4WSuHBLnzrXuExG6j06Eo5bTIsYOY1nDl3IHQAygrfSIFTNstTw6Y4TBCgsuV4ZIDGCtcn19hAg==@vger.kernel.org
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr34480518eec.30.1798565176845;
        Tue, 29 Dec 2026 09:26:16 -0800 (PST)
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr34480473eec.30.1798565176187;
        Tue, 29 Dec 2026 09:26:16 -0800 (PST)
Received: from [192.168.10.3] (ip70-187-214-22.oc.oc.cox.net. [70.187.214.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm37612044eec.18.2026.12.29.09.26.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 09:26:15 -0800 (PST)
Message-ID: <75ee23e2-52a9-4779-914e-2572c9b7890c@broadcom.com>
Date: Tue, 29 Dec 2026 09:26:12 -0800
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
Subject: Re: [PATCH 3/7] pmdomain: bcm: bcmbca-pmb: Add BCM47622 support
To: Ho Jie Feng <hjf3108@gmail.com>, Lee Jones <lee@kernel.org>,
 Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 William Zhang <william.zhang@broadcom.com>,
 Anand Gore <anand.gore@broadcom.com>, Kursad Oney
 <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Guenter Roeck <linux@roeck-us.net>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-pm@vger.kernel.org
References: <20261224073316.285601-1-hjf3108@gmail.com>
 <20261224073316.285601-4-hjf3108@gmail.com>
Content-Language: en-US
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <20261224073316.285601-4-hjf3108@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e



On 12/23/2026 11:32 PM, Ho Jie Feng wrote:
> The BCM47622 uses the same zone control layout as the BCM6846.
> 
> Move the domain table to match data and add BCM47622 specific data.
> 
> Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
> ---
>   drivers/pmdomain/bcm/Kconfig      |  5 ++--
>   drivers/pmdomain/bcm/bcmbca-pmb.c | 42 +++++++++++++++++++++++++++----
>   2 files changed, 40 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/pmdomain/bcm/Kconfig b/drivers/pmdomain/bcm/Kconfig
> index fb0c2baea156..66b92e875490 100644
> --- a/drivers/pmdomain/bcm/Kconfig
> +++ b/drivers/pmdomain/bcm/Kconfig
> @@ -38,8 +38,9 @@ config BCMBCA_PMB_POWER
>   	default MFD_BCMBCA_PMB
>   	select PM_GENERIC_DOMAINS
>   	help
> -	  Provide power domains for BCM6846 blocks through the shared PMC3
> -	  Power Management Bus regmap, including the XRDP packet processor.
> +	  Provide power domains for BCM6846 and BCM47622 blocks through the
> +	  shared PMC3 Power Management Bus regmap, including the XRDP packet
> +	  processor of BCM6846 and the SPU crypto engine of BCM47622.
>   
>   config BCM63XX_POWER
>   	bool "BCM63xx power domain driver"
> diff --git a/drivers/pmdomain/bcm/bcmbca-pmb.c b/drivers/pmdomain/bcm/bcmbca-pmb.c
> index 9a631b7b0360..d95a4a52b265 100644
> --- a/drivers/pmdomain/bcm/bcmbca-pmb.c
> +++ b/drivers/pmdomain/bcm/bcmbca-pmb.c
> @@ -1,16 +1,18 @@
>   // SPDX-License-Identifier: GPL-2.0-only
> -/* Broadcom BCM6846 BPCM power zones, accessed through the PMC3 PMB regmap. */
> +/* Broadcom BCMBCA BPCM power zones, accessed through the PMC3 PMB regmap. */
>   
>   #include <linux/bits.h>
>   #include <linux/mfd/bcmbca-pmb.h>
>   #include <linux/module.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_domain.h>
> +#include <linux/property.h>
>   #include <linux/regmap.h>
>   
> +#include <dt-bindings/power/brcm,bcm47622-pmb.h>
>   #include <dt-bindings/power/brcm,bcm6846-pmb.h>
>   
> -/* BCM6846 BPCM zone control, in PMB words, with eight words per zone. */
> +/* BCM6846/BCM47622 BPCM zone control, in PMB words, with eight words per zone. */
>   #define BCM6846_ZONE_CONTROL(zone)	(32 + (zone) * 8)
>   #define BCM6846_ZONE_DPG_EN		BIT(8)
>   #define BCM6846_ZONE_POWER_DOWN		BIT(9)
> @@ -33,6 +35,11 @@ struct bcmbca_pmb_power_data {
>   	unsigned int flags;
>   };
>   
> +struct bcmbca_pmb_power_variant {
> +	const struct bcmbca_pmb_power_data *domains;
> +	unsigned int num_domains;
> +};
> +
>   struct bcmbca_pmb_power_domain {
>   	struct generic_pm_domain genpd;
>   	struct device *dev;
> @@ -86,6 +93,26 @@ static const struct bcmbca_pmb_power_data bcm6846_domains[] = {
>   	},
>   };
>   
> +static const struct bcmbca_pmb_power_variant bcm6846_power_variant = {
> +	.domains = bcm6846_domains,
> +	.num_domains = ARRAY_SIZE(bcm6846_domains),
> +};
> +
> +static const struct bcmbca_pmb_power_block bcm47622_crypto[] = { { 0, 1, 1 } };

I would use designated initializer names here to make it easier to 
review and understand how this gets assigned. Moving forward as more 
blocks get possibly added, it will be more maintainable IMHO. With that:

Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
-- 
Florian

