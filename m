Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717301;
	b=loKaNdtOJ6AZ7zXSuzpNamn8X53wmDI8Do5R1NozGb3NaHn9GSoOAagmN4Yu5LMxAm/j
	 gxY908JHJVmhNpHUegB8jbfC5cg7pxt3AXotb/2M5tG6osEtiH0/RHNowQMuZLhTXhFqU
	 C91hqSN2M9gtzxTtQ/qP06F+mAc7HwG60tc87MH1AESoI4oj6f9N3HV2jZ38nx0hH6pMV
	 AshEMcdWUVozTsdGBzp05byWqeHLDezs46mbqBiHVl8XWUuUUD0I0JIjo/p4TXv90cA0t
	 hU/aWMfrmEmHY979FbLiTr/7fq1CsigjOB3OdnnAclilTXC6xAvtT1wuABg7zzFF3HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717301;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HsljzYmmjGaEj7ZQD5yt5tHhQxmx3y1ywd+PYVGojaU=;
	b=Nqa/34rn9kdeiQkYDZocpQ2NmIG/gTAFma8JkBPwGlWYZXmnb4ENBaCQSTw4uaiKZaKt
	 Y4rjRZ5r8lPzL0dH/gXlkIkVTohgr14URRNcWR5bnSbA+Z3IJSLKOZ0KxFmLM457QFb35
	 JDqGmdmieDQYFJ6g/Lg1GujS1zbG8XNoGa9n/TsXVtm8AJf0FraUp2WquA8byE2asDigs
	 TTcN1GaKEA41J5MMst4YbFQZ+ANK2gQc4989olmqPfSv/eNEhwdleof3pQ5MNVwODXinQ
	 Pq1CJTPvmDrgQlJWYP3fx7v9TDw+ZxcDXJRFx2TEuzINF5fUl++DVZAmHOq9PfyKSTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DdeBl/c5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F35A606A31F;
	Thu, 31 Dec 2026 11:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdeBl/c5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE80A1F000DB;
	Thu, 31 Dec 2026 11:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717301;
	bh=HsljzYmmjGaEj7ZQD5yt5tHhQxmx3y1ywd+PYVGojaU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DdeBl/c5wyXrVZDdh8boQPaZJ5yzIICLNVa9LS2vXEi+XKpiAAjaZEBVOYGFyzG0D
	 4BO9n5VF2uCmwss1o6cXUI0bvAo097B9c076YQs7RftQpJ59PYY19/e5vaFOHTwlYA
	 zphjgjsiDa3AE+bRlhTP5FC3hCJO3GIaHbv+r3M1fyn67l78zi/evw1/OoKYsVJWiX
	 MPaaieTtdIkF0ZKShM9Vqpcw/fN6KqFn0AWR6Z0SlfQ1eEaidiiyk07TJjn67T0DxC
	 NFY/A/ryPKncCKsSq+mmQ/WNNcxZxF2oEdmp6E41/qlPh+LOR+SC8iP2z2NbSoRqJt
	 +dKZWaqZU/AdQ==
Date: Thu, 31 Dec 2026 11:41:28 +0000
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
Subject: Re: [PATCH v3 04/10] iio: adc: qcom-vadc-common: add a parameter to
 qcom_adc_tm5_gen2_temp_res_scale()
Message-ID: <20261231114128.2d086238@jic23-hlaptop>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-4-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
	<20261231-pmic5_gen4_adc-v3-4-e0a9dd66e52a@oss.qualcomm.com>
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

On Thu, 31 Dec 2026 15:07:34 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> qcom_adc_tm5_gen2_temp_res_scale() hardcodes RATIO_MAX_ADC7 as the
> full-scale code used to convert a temperature threshold into an ADC
> raw code. This value is specific to ADC5 Gen2 and Gen3 and does not
> apply for later ADC generations.
> 
> Add a scal_code parameter so that the caller can supply the right
> full-scale code for its ADC generation. Update the only existing
> call of this function in qcom-spmi-adc-tm5.c to pass RATIO_MAX_ADC7
> explicitly. With this patch, there is no behavior change.
Unlike me sashiko always reads patch descriptions.  This now updates
a bunch of locations. Rather than list them all (which was pointless
anyway given the code is right here) I just removed the second to last
sentence and applied

Thanks,

Jonathan

> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> ---
>  drivers/iio/adc/qcom-vadc-common.c            | 4 ++--
>  drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c | 4 ++--
>  drivers/thermal/qcom/qcom-spmi-adc-tm5.c      | 4 ++--
>  include/linux/iio/adc/qcom-vadc-common.h      | 2 +-
>  4 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iio/adc/qcom-vadc-common.c b/drivers/iio/adc/qcom-vadc-common.c
> index 14843b41d64c..65f5343ebca1 100644
> --- a/drivers/iio/adc/qcom-vadc-common.c
> +++ b/drivers/iio/adc/qcom-vadc-common.c
> @@ -686,14 +686,14 @@ u16 qcom_adc_tm5_temp_volt_scale(unsigned int prescale_ratio,
>  }
>  EXPORT_SYMBOL(qcom_adc_tm5_temp_volt_scale);
>  
> -u16 qcom_adc_tm5_gen2_temp_res_scale(int temp)
> +u16 qcom_adc_tm5_gen2_temp_res_scale(int temp, const u32 scal_code)
>  {
>  	int64_t resistance;
>  
>  	resistance = qcom_vadc_map_temp_voltage(adcmap7_100k,
>  		ARRAY_SIZE(adcmap7_100k), temp);
>  
> -	return div64_s64(resistance * RATIO_MAX_ADC7, resistance + R_PU_100K);
> +	return div64_s64(resistance * scal_code, resistance + R_PU_100K);
>  }
>  EXPORT_SYMBOL(qcom_adc_tm5_gen2_temp_res_scale);
>  
> diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
> index 910b241fa94d..6ff116541ff3 100644
> --- a/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
> +++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5-gen3.c
> @@ -252,7 +252,7 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
>  	/* High temperature corresponds to low voltage threshold */
>  	prop->low_thr_en = (high_temp != INT_MAX);
>  	if (prop->low_thr_en) {
> -		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high_temp);
> +		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high_temp, RATIO_MAX_ADC7);
>  		put_unaligned_le16(adc_code, &buf[8]);
>  		buf[7] |= ADC5_GEN3_LOW_THR_INT_EN;
>  	}
> @@ -260,7 +260,7 @@ static int adc_tm5_gen3_configure(struct adc_tm5_gen3_channel_props *prop,
>  	/* Low temperature corresponds to high voltage threshold */
>  	prop->high_thr_en = (low_temp != -INT_MAX);
>  	if (prop->high_thr_en) {
> -		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low_temp);
> +		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low_temp, RATIO_MAX_ADC7);
>  		put_unaligned_le16(adc_code, &buf[10]);
>  		buf[7] |= ADC5_GEN3_HIGH_THR_INT_EN;
>  	}
> diff --git a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> index 12d30affcc5d..d26b8a8aa408 100644
> --- a/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> +++ b/drivers/thermal/qcom/qcom-spmi-adc-tm5.c
> @@ -600,7 +600,7 @@ static int adc_tm5_gen2_configure(struct adc_tm5_channel *channel, int low, int
>  	/* High temperature corresponds to low voltage threshold */
>  	if (high != INT_MAX) {
>  		channel->low_thr_en = true;
> -		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high);
> +		adc_code = qcom_adc_tm5_gen2_temp_res_scale(high, RATIO_MAX_ADC7);
>  		put_unaligned_le16(adc_code, &buf[9]);
>  	} else {
>  		channel->low_thr_en = false;
> @@ -609,7 +609,7 @@ static int adc_tm5_gen2_configure(struct adc_tm5_channel *channel, int low, int
>  	/* Low temperature corresponds to high voltage threshold */
>  	if (low != -INT_MAX) {
>  		channel->high_thr_en = true;
> -		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low);
> +		adc_code = qcom_adc_tm5_gen2_temp_res_scale(low, RATIO_MAX_ADC7);
>  		put_unaligned_le16(adc_code, &buf[11]);
>  	} else {
>  		channel->high_thr_en = false;
> diff --git a/include/linux/iio/adc/qcom-vadc-common.h b/include/linux/iio/adc/qcom-vadc-common.h
> index 81e2f77ad6d8..908a18db437f 100644
> --- a/include/linux/iio/adc/qcom-vadc-common.h
> +++ b/include/linux/iio/adc/qcom-vadc-common.h
> @@ -155,7 +155,7 @@ int qcom_adc5_hw_scale(enum vadc_scale_fn_type scaletype,
>  u16 qcom_adc_tm5_temp_volt_scale(unsigned int prescale_ratio,
>  				 u32 full_scale_code_volt, int temp);
>  
> -u16 qcom_adc_tm5_gen2_temp_res_scale(int temp);
> +u16 qcom_adc_tm5_gen2_temp_res_scale(int temp, const u32 scal_code);
>  
>  int qcom_adc5_prescaling_from_dt(u32 num, u32 den);
>  
> 

