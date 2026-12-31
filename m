Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717763;
	b=EH0kwS8kx6KoGekdHgGOuHy1+98EXPxuaXin0nMOTyK1xPDuxYs04jmQupr46EhqNtEv
	 RXtNoviSs+YqfPu630ecSQTQmT+NUm6j1QhgjnGnTcva5nywwpMtUW7xAzFfrFRRpdRT5
	 9/bO4ZGJiPNeqgbMD+3/JjJizJGlFolcjOVfuGUlMO2umQxXxSr94SlXFDojMDlzDvpkz
	 66Wxaw/A48BytJxMpwEsvD5MTIMxJ36DOuj8U5StoAGrbSHCskUQaCIHNCUsS0T3YjDtA
	 2L4v6bAMXxVkHHejZXSqDyZQ7Ioy3jHjpVhHjqaSN0XQ0Xtn3zS9J8Sq2gXL8z38PAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717763;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=P81DMMwRAIN+orA+3v5rud3BVhE6R71QNBOx6A45TzI=;
	b=ogVL2tGXgT9NOZ+8xC/wz8SEgiMBMPAhTHpSwwpSs6suOG2L9sD5BQG8hDvUVzCyST2w
	 +4NRmEsV8eLJ0mxj9i4gY1zdvKlChbSWZQCpOk3K4lwCR8eHG8bK76/BbfU+xh6aSjHnw
	 jkleODyFmGo3+JIENDxWr2W/6sJMEAgjYWaTBrl8JGH+o3N3RFEr/FAclzH+PktEZb6vV
	 BixntR9lbYh8Lhj68LKhKvjmKiKASm8HQxOHl5T2/UZMWXoEW1FInmmvtQ4qDQ0AvoHIZ
	 YL+guxFk8RDS3hV9MSK5h9aLAZ2VI+NWdLuB7ne9H44J7dSBpmUnibeZQWLdpiTgmxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOVUSy1w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90D7606A31F;
	Thu, 31 Dec 2026 11:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOVUSy1w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABC161F000DA;
	Thu, 31 Dec 2026 11:49:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717763;
	bh=P81DMMwRAIN+orA+3v5rud3BVhE6R71QNBOx6A45TzI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oOVUSy1w7n3PoWFR83SlB7VOFO6/4zy9Fgfnxu0ZUxVBWt3OhgdEdXZy3iGyckv/K
	 1qqLBSj6xNC3YEzh+rNDgcl9tmJ8VQvyl1A8RCPEq55JS+nWhphraoR38to1VPyvZB
	 loP+VCv1znnPGSVn+l06675YLw0u/DgTKSWb8PJMPJBojZdsbc+F+ih2tv06FXljDU
	 CW2QO3EVtxutAtvkqAIeWJ/vktunryEf0E6iD2g1upULTS0N7feQe+izuhEY/LPiNB
	 eBKp9hkmhin2VzlhzsyE2TZI+mUxvvsaDJ9Lsyo2mMwKqUnAGpbF7PKs6x/O8mv7KE
	 zl5GZT3I7Tkpw==
Date: Thu, 31 Dec 2026 11:49:11 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Cc: David Lechner <dlechner@baylibre.com>, Nuno =?UTF-8?B?U8Oh?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>, Thara Gopinath
 <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, Daniel
 Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, Kamal Wadhwa
 <kamal.wadhwa@oss.qualcomm.com>, Anjelique Melendez
 <anjelique.melendez@oss.qualcomm.com>, Manaf Meethalavalappu Pallikunhi
 <manaf.pallikunhi@oss.qualcomm.com>, Priyansh Jain
 <priyansh.jain@oss.qualcomm.com>
Subject: Re: [PATCH v3 03/10] iio: adc: qcom-vadc-common: refactor code to
 limit code duplication
Message-ID: <20261231114911.7aa39363@jic23-hlaptop>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
	<20261231-pmic5_gen4_adc-v3-3-e0a9dd66e52a@oss.qualcomm.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 31 Dec 2026 15:07:33 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> Add new helper function adc_code_to_resistance() as well as new
> full_scale_code_raw parameter to adc5_data struct to limit code
> duplication when converting adc_code values to resistance/temperature.
> 
> Also add a default_decimation parameter to adc5_data, so that each
> adc5_data instance carries its own default decimation ratio index.
> This avoids having to pick between generation-specific default
> decimation values in the caller.
> 
> These are needed for the upcoming Gen4 ADC support.
> 
> Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
> Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Applied but note that you may need to change the dt-binding to reflect
the value being different for the new devices. See sashiko comments on patch 6.


> ---
>  drivers/iio/adc/qcom-spmi-adc5-gen3.c    |  2 ++
>  drivers/iio/adc/qcom-spmi-adc5.c         |  6 ++++++
>  drivers/iio/adc/qcom-vadc-common.c       | 19 ++++++++++++++-----
>  include/linux/iio/adc/qcom-vadc-common.h |  2 ++
>  4 files changed, 24 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> index 308d431e6217..7c3ec914f0d1 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> @@ -528,6 +528,8 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
>  
>  static const struct adc5_data adc5_gen3_data_pmic = {
>  	.full_scale_code_volt = 0x70e4,
> +	.full_scale_code_raw = 0x4000,
> +	.default_decimation = ADC5_DECIMATION_DEFAULT,
>  	.adc_chans = adc5_gen3_chans_pmic,
>  	.info = &adc5_gen3_info,
>  	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> diff --git a/drivers/iio/adc/qcom-spmi-adc5.c b/drivers/iio/adc/qcom-spmi-adc5.c
> index d57ba8526e0c..6608e09028b2 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5.c
> @@ -763,6 +763,8 @@ static int adc5_get_fw_channel_data(struct adc5_chip *adc,
>  static const struct adc5_data adc5_data_pmic = {
>  	.full_scale_code_volt = 0x70e4,
>  	.full_scale_code_cur = 0x2710,
> +	.full_scale_code_raw = 0x4000,
> +	.default_decimation = ADC5_DECIMATION_DEFAULT,
>  	.adc_chans = adc5_chans_pmic,
>  	.info = &adc5_info,
>  	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> @@ -777,6 +779,8 @@ static const struct adc5_data adc5_data_pmic = {
>  
>  static const struct adc5_data adc7_data_pmic = {
>  	.full_scale_code_volt = 0x70e4,
> +	.full_scale_code_raw = 0x4000,
> +	.default_decimation = ADC5_DECIMATION_DEFAULT,
>  	.adc_chans = adc7_chans_pmic,
>  	.info = &adc7_info,
>  	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> @@ -790,6 +794,8 @@ static const struct adc5_data adc7_data_pmic = {
>  static const struct adc5_data adc5_data_pmic_rev2 = {
>  	.full_scale_code_volt = 0x4000,
>  	.full_scale_code_cur = 0x1800,
> +	.full_scale_code_raw = 0x4000,
> +	.default_decimation = ADC5_DECIMATION_DEFAULT,
>  	.adc_chans = adc5_chans_rev2,
>  	.info = &adc5_info,
>  	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
> index b03cf584b165..14843b41d64c 100644
> --- a/drivers/iio/adc/qcom-vadc-common.c
> +++ b/drivers/iio/adc/qcom-vadc-common.c
> @@ -530,20 +530,29 @@ static int qcom_vadc_scale_code_voltage_factor(u16 adc_code,
>  	return (int) voltage;
>  }
>  
> +static s64 adc_code_to_resistance(u16 adc_code, int pull_up, u16 full_scale_code)
> +{
> +	/* Resistance = (ADC code * R_PULLUP) / (full_scale_code - ADC code) */
> +	s64 resistance = div64_s64((s64)adc_code * pull_up, full_scale_code - adc_code);
> +
> +	if (resistance > INT_MAX)
> +		resistance = INT_MAX;
> +
> +	return resistance;
> +}
> +
>  static int qcom_vadc7_scale_hw_calib_therm(
>  				const struct u32_fract *prescale,
>  				const struct adc5_data *data,
>  				u16 adc_code, int *result_mdec)
>  {
> -	s64 resistance = adc_code;
> +	s64 resistance;
>  	int ret, result;
>  
> -	if (adc_code >= RATIO_MAX_ADC7)
> +	if (adc_code >= data->full_scale_code_raw)
>  		return -EINVAL;
>  
> -	/* (ADC code * R_PULLUP (100Kohm)) / (full_scale_code - ADC code)*/
> -	resistance *= R_PU_100K;
> -	resistance = div64_s64(resistance, RATIO_MAX_ADC7 - adc_code);
> +	resistance = adc_code_to_resistance(adc_code, R_PU_100K, data->full_scale_code_raw);
>  
>  	ret = qcom_vadc_map_voltage_temp(adcmap7_100k,
>  				 ARRAY_SIZE(adcmap7_100k),
> diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
> index 3bf4c49726a7..81e2f77ad6d8 100644
> --- a/include/linux/iio/adc/qcom-vadc-common.h
> +++ b/include/linux/iio/adc/qcom-vadc-common.h
> @@ -127,6 +127,8 @@ enum vadc_scale_fn_type {
>  struct adc5_data {
>  	const u32	full_scale_code_volt;
>  	const u32	full_scale_code_cur;
> +	const u32	full_scale_code_raw;
> +	const unsigned int default_decimation;
>  	const struct adc5_channels *adc_chans;
>  	const struct iio_info *info;
>  	unsigned int	*decimation;
> 

