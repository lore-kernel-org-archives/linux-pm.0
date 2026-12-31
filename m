Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717404;
	b=YdV4AVIF/8Fuzu8nVK5kFZ0lqkN8oPvKJDhcNKoSToghFhfjmbrHKAn4SS4dOpWv63BA
	 Ni6e3YD/qLnZXh4mky5nJQFRtpWI/hwT+gkKAZeKE6/4Oryj6l5KcpHZti3fi6YmAQRiA
	 2qOnlAJJezp/qoFLZg9VbikCEMNfCh2zRhyDs2GAdd8pL1095ctEESycOZJa2Osk9sSSM
	 DoxH3A6qzYkzZok3fMO/cfN7s6I8bgBt46L5rY5bzgoO14Apy17zceCV9w33eXzCN+fGy
	 R7kpijtN2EYFU6j1Lj5eVD7jn1GVT+XbmqsHyIUdOjUSGpdpB9lKrwLT3cQ1MpVYn8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717404;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cGPogJZSI79rqZa4D/wnKKtYLhyOxL3DfbfTyGfHt0w=;
	b=1OSzjteJCsm2WF69JJXnblciQoED6PId8amVsXT9eqc2yAVkuOcC2vCJXKPW+RR2Hh61
	 p+tMMI3l4LGvU8QsYkKneX5O2w2GVWYQVQK75h7D/jcskd4J3T8PEUfP+RXDzvBtMb9kS
	 k7lhx9YhqMmFLEbyKhdTadr8bz+WOje8q8shuHGw7lXI5YK+gZ/rEv4h7+RMzNLOrYQov
	 N6ARdmb8v0LzO1MttUuKbpxRVEEjOQ4H3UFiEcUQFDdlXXUBWijs2u8FXd9KheKBUVseh
	 QD0L+0Q7TZqgHuHgA9RXLtsNzKwYcigxWA2ibAtYSPuz+LCtPwgnnVl3qK5/ZBLwVUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaOy675S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8112F606A31F;
	Thu, 31 Dec 2026 11:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oaOy675S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2EC81F000DA;
	Thu, 31 Dec 2026 11:43:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717404;
	bh=cGPogJZSI79rqZa4D/wnKKtYLhyOxL3DfbfTyGfHt0w=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=oaOy675SfGizYlBIQoS6CjfM7Oo+AKIb0G/v8n+0odaHzPGWBdnv/xs70E+jM4FX/
	 PRwQjaPNcZXxWT0hH101+kCsAb60HiQsLHDxTj+tlZGlFBOIKDKealJSIRFyKhwL5W
	 ehDY4NAjoLCzHbm7yqpjza5m7KXCGwklTn+iTfquv3aZyokTGjMQMhDQnroOagla9r
	 FKwaSu+jVaHWQ4YnnJO7gLjZBiVnqyZMe0MnBOT0YalOw2KgRVjickjNTfbYdUJEe5
	 Y5BU14SE115U2pZBzHdb/LzgjhzD4tRzCDxmU0PSBLKBC3BTKKVMNXzyfeyTDG+Cvk
	 qS6vmBa3oVAMg==
Date: Thu, 31 Dec 2026 11:43:10 +0000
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
 <priyansh.jain@oss.qualcomm.com>, Andy Shevchenko
 <andriy.shevchenko@intel.com>
Subject: Re: [PATCH v3 05/10] iio: adc: qcom-spmi-adc5-gen3: Move
 adc5_gen3_data_pmic definition
Message-ID: <20261231114310.4916a8d8@jic23-hlaptop>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-5-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
	<20261231-pmic5_gen4_adc-v3-5-e0a9dd66e52a@oss.qualcomm.com>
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

On Thu, 31 Dec 2026 15:07:35 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> Move adc5_gen3_data_pmic earlier in the file, to just before
> adc5_gen3_get_fw_channel_data(). This is a prerequisite for the upcoming
> Gen4 ADC support, which needs to pick between a Gen3 and a Gen4 adc5_data
> instance inside adc5_gen3_get_fw_channel_data().
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Applied to the testing branch of iio.git.

I'll be rebasing that on rc1 sometime next week. Until then easy
to apply any additional feedback if anyone else has time to look at this.

Thanks,

Jonathan
> ---
>  drivers/iio/adc/qcom-spmi-adc5-gen3.c | 30 +++++++++++++++---------------
>  1 file changed, 15 insertions(+), 15 deletions(-)
> 
> diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> index 7c3ec914f0d1..ce21d8215b26 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> @@ -433,6 +433,21 @@ static const struct adc5_channels adc5_gen3_chans_pmic[ADC5_MAX_CHANNEL] = {
>  					SCALE_HW_CALIB_THERM_100K_PU_PM7)
>  };
>  
> +static const struct adc5_data adc5_gen3_data_pmic = {
> +	.full_scale_code_volt = 0x70e4,
> +	.full_scale_code_raw = 0x4000,
> +	.default_decimation = ADC5_DECIMATION_DEFAULT,
> +	.adc_chans = adc5_gen3_chans_pmic,
> +	.info = &adc5_gen3_info,
> +	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> +			   { 85, 340, 1360 },
> +	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
> +			   { 15, 100, 200, 300,
> +			     400, 500, 600, 700,
> +			     1000, 2000, 4000, 8000,
> +			     16000, 32000, 64000, 128000 },
> +};
> +
>  static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
>  					 struct adc5_channel_prop *prop,
>  					 struct fwnode_handle *fwnode)
> @@ -526,21 +541,6 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
>  	return 0;
>  }
>  
> -static const struct adc5_data adc5_gen3_data_pmic = {
> -	.full_scale_code_volt = 0x70e4,
> -	.full_scale_code_raw = 0x4000,
> -	.default_decimation = ADC5_DECIMATION_DEFAULT,
> -	.adc_chans = adc5_gen3_chans_pmic,
> -	.info = &adc5_gen3_info,
> -	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> -			   { 85, 340, 1360 },
> -	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
> -			   { 15, 100, 200, 300,
> -			     400, 500, 600, 700,
> -			     1000, 2000, 4000, 8000,
> -			     16000, 32000, 64000, 128000 },
> -};
> -
>  static const struct of_device_id adc5_match_table[] = {
>  	{
>  		.compatible = "qcom,spmi-adc5-gen3",
> 

