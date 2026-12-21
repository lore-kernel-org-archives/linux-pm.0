Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858030;
	b=sGX5PFCTE8kiiERPi98L0nhIjfuDbr2gOe86X+xrez+qNzFy56T4F4/WYertHd7LjYBB
	 YsWFc1erlrodS94PCQx2FfcJh8Kjy687rwI99HnZUX/bpdPf+/fquIdenZIo4LPl3SOCr
	 B89nuNHJn4JyNdJuZimRUhGV649HO8El+vjiHFJ806iMMDYn/Z2OsQFEetflWEgDIRNFy
	 B8mnbws/p5p92639TLcNV38z4Vumqier8dmoJY+gU7pBLNq/VE2nebU0NhOw925g6qs2h
	 VPNvHaGnXh0a73myUSpw/YU7mAdM3HCZBXZx229cgyNhb6F1eJi5xTAxFk8+XmNi8dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858030;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MNvavdSMk8qHag/o1thqUv+vpJSSuIdx/dUT4CN5emY=;
	b=sA0299kqHlt/beK9gdeDWa9h07m2I8FszBBmRVH2xtUV1jza1CLifYMo3TCGPibtncVz
	 vxJd4c7EkyoaQvFyY5tcKbtZtaDlWSjPaVWDVoc0WlxC9mDBUQHXih+6nS7NRbk6M4Mmx
	 N5wSe611TJEf/rlqWn8R3ODI7pm+f9sqxz7ra7qQMbYGt9vJFoLQ1s1Xx+EnSbnAg3wKR
	 81oPPoQYslhnh1+eTglT2yxqRKhL8U8xRMYFQdYBvyL8YqaigbIMNC3niN+54B/4XgOxK
	 b2HhgQN8rYL2BM5QQd+19yQNat7DmEOgszokzkAHgreJpA49nEecq232NqgbsSQHtLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XCnS1LIB;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92889606A33C;
	Mon, 21 Dec 2026 13:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92889606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=XCnS1LIB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797858028;
	bh=aGmA8DrVa9JhFOJwW2h2scsrT2S68R+I6datmfuOxxo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=XCnS1LIBG2q5uD5WkvimZenDbFAWT+fsbABB8BDmBX2ADbAR+NYxdFT/WSwo7qw2E
	 KfEeP+dJiNJMwXm1UqfCVr9J/PFOFi4ovagEKqVTPQZip43wE/sn7+gnk3m5KhZw+S
	 F4PuuMaYoNmDLiHni4XgV9Wg1GP3klgjARpOld4Vj2Mfjm+2vOIUimg6/BcrkIEWk2
	 QJFd1VDtzt0SOUDQVOmUu76WZSOpHu60rasOYtVyo7DGEnetwLdti7ftUpiT0OGd/v
	 MEWxyYnJxextZI/t60IyCNvXY3oCN6t36TMxXypanrOcMSMiKjpb1sQb1BYNfo9WNB
	 yl6Mk70dQTKmw==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FFD217E0F3F;
	Mon, 21 Dec 2026 14:00:27 +0100 (CET)
Message-ID: <1a557527-414e-4b41-a70b-2ad2e09a68ab@collabora.com>
Date: Mon, 21 Dec 2026 14:00:27 +0100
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
Subject: Re: [PATCH v2 2/5] thermal/drivers/mediatek: Add efuse calibration
 support for mobile SoCs
To: bengris32@protonmail.ch, "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Matthias Brugger
 <matthias.bgg@gmail.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Sascha Hauer <s.hauer@pengutronix.de>,
 Henry Yen <henry.yen@mediatek.com>
Cc: Roman Vivchar <rva333@protonmail.com>, linux-pm@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org
References: <20261221-mt6797-thermal-support-v2-0-3ba853f2f264@protonmail.ch>
 <20261221-mt6797-thermal-support-v2-2-3ba853f2f264@protonmail.ch>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261221-mt6797-thermal-support-v2-2-3ba853f2f264@protonmail.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 13:13, Ben Grisdale via B4 Relay wrote:
> From: Ben Grisdale <bengris32@protonmail.ch>
> 
> The efuse calibration layout on mobile MediaTek SoCs (MT67xx / MT68xx)
> seems to sit in between the V1 and V2 layout. Whilst it overall is
> mostly V1, it has additional entries for ADC_OE, which is otherwise
> only seen in the V2 efuse layout [1] [2] [3] [4].
> 
> The downstream driver's implementation for raw_to_mcelsius uses a modified
> version of the V2 calculations, with differences being: VTS value for each
> sensor and slightly adjusted constants / slope correction.

Commit title: don't state that this is for all mobile SoCs, because you can't
possibly know that.

"thermal/drivers/mediatek: Support eFuse calibration for some mobile SoCs"
looks a bit better.

The code is correct though, so, after fixing the title

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


> 
> Link: https://github.com/helio-x20/linux/blob/helio-x20/drivers/misc/mediatek/thermal/mt6797/src/mtk_tc.c#L326-L659 [1]
> Link: https://github.com/NotKit/kernel-4.4-alps/blob/master/drivers/misc/mediatek/thermal/mt6757/src/mtk_tc.c#L257-L570 [2]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/lineage-24.0/drivers/misc/mediatek/thermal/mt6768/src/mtk_tc.c#L280-L643 [3]
> Link: https://github.com/LineageOS/android_kernel_xiaomi_mt6768/blob/lineage-24.0/drivers/misc/mediatek/thermal/mt6873/src/mtk_tc.c#L212-L584 [4]
> [rva333: select calibration value from the struct field instead]
> Signed-off-by: Roman Vivchar <rva333@protonmail.com>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>
> ---
>   drivers/thermal/mediatek/auxadc_thermal.c | 78 +++++++++++++++++++++++++++++--
>   1 file changed, 75 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/thermal/mediatek/auxadc_thermal.c b/drivers/thermal/mediatek/auxadc_thermal.c
> index 57a067dc4a94..4c8f155c8a50 100644
> --- a/drivers/thermal/mediatek/auxadc_thermal.c
> +++ b/drivers/thermal/mediatek/auxadc_thermal.c
> @@ -140,6 +140,12 @@
>   #define CALIB_BUF0_O_SLOPE_SIGN_V1(x)	(((x) >> 7) & 0x1)
>   #define CALIB_BUF1_ID_V1(x)		(((x) >> 9) & 0x1)
>   
> +/*
> + * Layout of the fuses providing the calibration data
> + * These macros could be used for MT67XX and MT68XX.
> + */
> +#define CALIB_BUF1_ADC_OE_V1_5(x)	(((x) >> 12) & 0x3ff)
> +
>   /*
>    * Layout of the fuses providing the calibration data
>    * These macros could be used for MT7622.
> @@ -180,6 +186,7 @@ enum {
>   
>   enum mtk_thermal_version {
>   	MTK_THERMAL_V1 = 1,
> +	MTK_THERMAL_V1_5,
>   	MTK_THERMAL_V2,
>   	MTK_THERMAL_V3,
>   };
> @@ -724,6 +731,36 @@ static int raw_to_mcelsius_v1(struct mtk_thermal *mt, int sensno, s32 raw)
>   	return mt->degc_cali * 500 - tmp;
>   }
>   
> +static int raw_to_mcelsius_v1_5(struct mtk_thermal *mt, int sensno, s32 raw)
> +{
> +	s32 format_1;
> +	s32 format_2;
> +	s32 g_oe;
> +	s32 g_gain;
> +	s32 g_x_roomt;
> +	s32 tmp;
> +
> +	if (raw == 0)
> +		return THERMAL_TEMP_INVALID;
> +
> +	raw &= 0xfff;
> +	g_gain = 10000 + (((mt->adc_ge - 512) * 10000) >> 12);
> +	g_oe = mt->adc_oe - 512;
> +	format_1 = mt->vts[sensno] + 3350 - g_oe;
> +	format_2 = (mt->degc_cali * 10) >> 1;
> +	g_x_roomt = (((format_1 * 10000) >> 12) * 10000) / g_gain;
> +
> +	tmp = (((((raw - g_oe) * 10000) >> 12) * 10000) / g_gain) - g_x_roomt;
> +	tmp = tmp * 15 / 18;
> +
> +	if (mt->o_slope_sign == 0)
> +		tmp = (tmp * 1000) / (mt->conf->cali_val + mt->o_slope * 10);
> +	else
> +		tmp = (tmp * 1000) / (mt->conf->cali_val - mt->o_slope * 10);
> +
> +	return (format_2 - tmp) * 100;
> +}
> +
>   static int raw_to_mcelsius_v2(struct mtk_thermal *mt, int sensno, s32 raw)
>   {
>   	s32 format_1;
> @@ -930,7 +967,8 @@ static void mtk_thermal_init_bank(struct mtk_thermal *mt, int num,
>   	writel(auxadc_phys_base + AUXADC_CON1_CLR_V,
>   	       controller_base + TEMP_ADCMUXADDR);
>   
> -	if (mt->conf->version == MTK_THERMAL_V1) {
> +	if (mt->conf->version == MTK_THERMAL_V1 ||
> +	    mt->conf->version == MTK_THERMAL_V1_5) {
>   		/* AHB address for pnp sensor mux selection */
>   		writel(apmixed_phys_base + APMIXED_SYS_TS_CON1,
>   		       controller_base + TEMP_PNPMUXADDR);
> @@ -989,7 +1027,7 @@ static u64 of_get_phys_base(struct device_node *np)
>   	return res.start;
>   }
>   
> -static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
> +static int mtk_thermal_extract_efuse_v1_common(struct mtk_thermal *mt, u32 *buf)
>   {
>   	int i;
>   
> @@ -1025,6 +1063,18 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
>   	}
>   
>   	mt->degc_cali = CALIB_BUF0_DEGC_CALI_V1(buf[0]);
> +
> +	return 0;
> +}
> +
> +static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
> +{
> +	int ret;
> +
> +	ret = mtk_thermal_extract_efuse_v1_common(mt, buf);
> +	if (ret)
> +		return ret;
> +
>   	if (CALIB_BUF1_ID_V1(buf[1]) &
>   	    CALIB_BUF0_O_SLOPE_SIGN_V1(buf[0]))
>   		mt->o_slope = -CALIB_BUF0_O_SLOPE_V1(buf[0]);
> @@ -1034,6 +1084,22 @@ static int mtk_thermal_extract_efuse_v1(struct mtk_thermal *mt, u32 *buf)
>   	return 0;
>   }
>   
> +static int mtk_thermal_extract_efuse_v1_5(struct mtk_thermal *mt, u32 *buf)
> +{
> +	int ret;
> +
> +	ret = mtk_thermal_extract_efuse_v1_common(mt, buf);
> +	if (ret)
> +		return ret;
> +
> +	mt->adc_oe = CALIB_BUF1_ADC_OE_V1_5(buf[1]);
> +	mt->o_slope_sign = CALIB_BUF0_O_SLOPE_SIGN_V1(buf[0]);
> +	if (CALIB_BUF1_ID_V1(buf[1]))
> +		mt->o_slope = CALIB_BUF0_O_SLOPE_V1(buf[0]);
> +
> +	return 0;
> +}
> +
>   static int mtk_thermal_extract_efuse_v2(struct mtk_thermal *mt, u32 *buf)
>   {
>   	if (!CALIB_BUF1_VALID_V2(buf[1]))
> @@ -1110,6 +1176,9 @@ static int mtk_thermal_get_calibration_data(struct device *dev,
>   	case MTK_THERMAL_V1:
>   		ret = mtk_thermal_extract_efuse_v1(mt, buf);
>   		break;
> +	case MTK_THERMAL_V1_5:
> +		ret = mtk_thermal_extract_efuse_v1_5(mt, buf);
> +		break;
>   	case MTK_THERMAL_V2:
>   		ret = mtk_thermal_extract_efuse_v2(mt, buf);
>   		break;
> @@ -1270,11 +1339,14 @@ static int mtk_thermal_probe(struct platform_device *pdev)
>   
>   	mtk_thermal_turn_on_buffer(mt, apmixed_base);
>   
> -	if (mt->conf->version != MTK_THERMAL_V1)
> +	if (mt->conf->version != MTK_THERMAL_V1 &&
> +	    mt->conf->version != MTK_THERMAL_V1_5)
>   		mtk_thermal_release_periodic_ts(mt, auxadc_base);
>   
>   	if (mt->conf->version == MTK_THERMAL_V1)
>   		mt->raw_to_mcelsius = raw_to_mcelsius_v1;
> +	else if (mt->conf->version == MTK_THERMAL_V1_5)
> +		mt->raw_to_mcelsius = raw_to_mcelsius_v1_5;
>   	else if (mt->conf->version == MTK_THERMAL_V2)
>   		mt->raw_to_mcelsius = raw_to_mcelsius_v2;
>   	else
> 

