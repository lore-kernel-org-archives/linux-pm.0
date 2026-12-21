Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857627;
	b=wa94NUCRvsuNxUY7xpMqP4b5n2UWdaJbPlxzSDQu3fyGHZ4H2FO0LYeyvXte0+qaXfnx
	 7xbdvmWEBY0077QpiSkPXT+++eiJGidwuKkNHtdYkqZB3qPts38MSnJ9o/rfrdEsdAZge
	 W9fxyEvC6E3ty6/zEdyqxtq6g7rT/puVBs2MVMNGxQi4MUaqS+Ewg25qbwH2UJtmCdqUB
	 b1YdIPGQzbA+n6C9g3Ynumn/xi+EwWlD8KA4C9txQ3IvGu7z2KnESJzl9BVKWhluS0XV8
	 a6MenRKesdzaZxGJF3RziPTvzWOGxWM1jDuacKmpRtXFS77hVI/nvVAHTUAwSerOHPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857627;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3SoIsFokdjwjFxSw8KhImDYertxDXqpPIEEn0GqBS4w=;
	b=H7lIsrdzEo1m7YAxV3RPJTvWMmPj0/Amfx/Scuzx064B7KKM2JbMaO4ueQ0Edx0cS7Nm
	 IbMm7iXmdPLwR0EZeSR2ecNYBX99yZLft06LxIwkuvNuJgbnAsTVw0LmFukqk+ULekPAM
	 1dEWr9hG/hdVrub10oYS55tIpyu3Ahe4yTMDsnDcIKVm6VVPLZKgbSbWm+kKLD/JuHYJF
	 kqL5nxpGNRylNNuFwHCHa6Tm6rPZG6E1o5+6CF+1TvIli+TfX8FsUfV2FTPcucF3K5TqY
	 xxqfVRE0XACALPTU6OTuxiT+Zg39TEXq9ol+DzBrxQbyN5TkHxtEAqgPagZ2GjbYzHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=N6zV1FbA;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78101606A333;
	Mon, 21 Dec 2026 12:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78101606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=N6zV1FbA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797857624;
	bh=OvGtB4KhBZWDwkx+HhhXpS7mjCdbuuu4R0brbyVJNJ0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=N6zV1FbA9BhHnAaneF5R9InB9Meec0atC2ZNZN/C5rSNH9lwoX/A+Z7hdAFh7SFz2
	 0/84p9JEUXIDlMv6DpKEHWYXuIVJ+xjZLjjmJ2TLsAOnoN4+pjdiXMTiTlEObjTlKQ
	 KvkMTKsA4jlDGEJijSN/YJmsGvJR2hpv8zeXyAFGagar+bqQ8rPkloZsDcsPctppgF
	 f/8pfEl6RbNadSro7O/JqnxJCsOx6tpXDwuI+B2rZDIRh5P/Is43sQdjfWrabxdCBd
	 SqJYT4jKdaF/6Bfss+fgMn6OmnD38YgfxFMGRzwvv7x+SXqAU3FooBvCVg/p3Ad1jM
	 zAsBOdemVRROw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4E52D17E0E6F;
	Mon, 21 Dec 2026 13:53:44 +0100 (CET)
Message-ID: <671dbe1d-4a27-4133-9e2f-eb7e4e845156@collabora.com>
Date: Mon, 21 Dec 2026 13:53:44 +0100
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
Subject: Re: [PATCH 3/3] pmdomain: mediatek: add mt6768 support
To: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>,
 Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 Matthias Brugger <mbrugger@suse.com>, linux-pm@vger.kernel.org
References: <20261216-6768-pd-v1-0-290fc3556bfb@protonmail.com>
 <20261216-6768-pd-v1-3-290fc3556bfb@protonmail.com>
 <9b703128-d239-40dc-89c8-6b979660106b@collabora.com>
 <CvvknyWU_lOe-UtlWPCs0RZiREBpCTSZ7pcuEDWfwe5Md4SVOLSPkji8ma8MSLIdtPvBZKysAMiz0CCaXIhb89ZqBd511qJxBvEkIKmd5sQ=@protonmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <CvvknyWU_lOe-UtlWPCs0RZiREBpCTSZ7pcuEDWfwe5Md4SVOLSPkji8ma8MSLIdtPvBZKysAMiz0CCaXIhb89ZqBd511qJxBvEkIKmd5sQ=@protonmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 12:43, Roman Vivchar wrote:
> Hi Angelo,
> 
> On Monday, December 21st, 2026 at 1:36 PM, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com> wrote:
> 
>> On 12/16/26 21:31, Roman Vivchar via B4 Relay wrote:
>>> From: Roman Vivchar <rva333@protonmail.com>
>>>
>>> Add support for mt6768 SoC power domains. IFR (INFRA) and DPY (DDRPHY)
>>> domains are not included since Linux must never touch them.
>>>
>>
>> Is INFRA just a power domain with MTK_SCPD_ALWAYS_ON cap?
> 
> No, as far as I remember, even adding this power domain with this flag
> or pd_ignore_unused would make the device hang. I think it's controlled
> by SPM anyway, so linux shouldn't know about it.
> 

Linux should know about everything - but okay this is one of those exceptions that
can be made. Let's leave it out.

>>
>>> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
>>> ---
>>>    drivers/pmdomain/mediatek/mt6768-pm-domains.h | 265 ++++++++++++++++++++++++++
>>>    drivers/pmdomain/mediatek/mtk-pm-domains.c    |   5 +
>>>    2 files changed, 270 insertions(+)
>>>
>>> diff --git a/drivers/pmdomain/mediatek/mt6768-pm-domains.h b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
>>> new file mode 100644
>>> index 000000000000..f147fc33d418
>>> --- /dev/null
>>> +++ b/drivers/pmdomain/mediatek/mt6768-pm-domains.h
>>> @@ -0,0 +1,265 @@
>>> +/* SPDX-License-Identifier: GPL-2.0-only */
>>> +
>>> +#ifndef __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
>>> +#define __SOC_MEDIATEK_MT6768_PM_DOMAINS_H
>>> +
>>> +#include <dt-bindings/power/mediatek,mt6768-power-controller.h>
>>> +#include <linux/soc/mediatek/infracfg.h>
>>> +#include "mtk-pm-domains.h"
>>> +
>>> +/* Bus protection masks */
>>> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP1	BIT(7)
>>> +#define MT6768_TOP_AXI_PROT_EN_MD1_STEP2	(BIT(3) | BIT(4))
>>> +#define MT6768_TOP_AXI_PROT_EN_1_MD1_STEP2	BIT(6)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP1	BIT(13)
>>> +#define MT6768_TOP_AXI_PROT_EN_1_CONN_STEP1	BIT(18)
>>> +#define MT6768_TOP_AXI_PROT_EN_CONN_STEP2	(BIT(14) | BIT(16))
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP1	(BIT(19) | BIT(20) | BIT(30) | BIT(31))
>>> +#define MT6768_TOP_AXI_PROT_EN_1_MM_STEP2	(BIT(16) | BIT(17))
>>> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP3		(BIT(10) | BIT(11))
>>> +#define MT6768_TOP_AXI_PROT_EN_MM_STEP4		(BIT(1) | BIT(2))
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP1	BIT(25)
>>> +#define MT6768_TOP_AXI_PROT_EN_MFG_STEP2	(BIT(21) | BIT(22))
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_ISP_STEP1	BIT(20)
>>> +#define MT6768_SMI_COMMON_CLAMP_ISP		BIT(2)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_CAM_STEP1	(BIT(19) | BIT(21))
>>> +#define MT6768_TOP_AXI_PROT_EN_CAM_STEP2	BIT(20)
>>> +#define MT6768_SMI_COMMON_CLAMP_CAM		BIT(3)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_VENC_STEP1	BIT(31)
>>> +#define MT6768_SMI_COMMON_CLAMP_VENC		BIT(4)
>>> +
>>> +#define MT6768_TOP_AXI_PROT_EN_1_VDEC_STEP1	BIT(30)
>>> +#define MT6768_SMI_COMMON_CLAMP_VDEC		BIT(1)
>>> +
>>> +static enum scpsys_bus_prot_block scpsys_bus_prot_blocks_mt6768[] = {
>>> +	BUS_PROT_BLOCK_INFRA, BUS_PROT_BLOCK_SMI
>>> +};
>>> +
>>> +static const struct scpsys_domain_data scpsys_domain_data_mt6768[] = {
>>> +	[MT6768_POWER_DOMAIN_MD1] = {
>>> +		.name = "md1",
>>> +		.sta_mask = PWR_STATUS_MD1,
>>> +		.ctl_offs = 0x320,
>>> +		.ext_buck_iso_offs = 0x398,
>>> +		.ext_buck_iso_mask = BIT(0),
>>> +		.pwr_sta_offs = 0x180,
>>> +		.pwr_sta2nd_offs = 0x184,
>>> +		.sram_pdn_bits = 0,
>>> +		.sram_pdn_ack_bits = 0,
>>
>> Those zero values can be simply omitted (so just remove both sram_pdn_bits,
>> sram_pdn_ack_bits).
>>
>> Now, if there is no SRAM power setting, are you sure that the MD1 and CONN domains
>> should really use the generic power sequence?
> 
> Conn.. I think so. It works fine here. Modem was correctly flagged by
> sashiko. I will fix it in v2.
> 
>> That's a bit strange... and also, this SoC is modern enough that *may* actually
>> enable the modem power domain through a secure call - are you sure that there's
>> no SMC for that?
> 
> mt6768 is kind of weird, it's not really modern, but they just keep
> recycling it. Please take a look at DT series [1], which says that all
> users must install custom TF-A (which has relaxed devapc) and U-Boot.
> This is the best approach to avoid in-kernel hacks with 4.14-era TF-A
> on these devices.
> 

I did, and I replied to you already on that one ;-)

Let's try to do things properly as much as possible.

Cheers,
Angelo
