Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718081;
	b=negjexcTtvgQKNMyo1K0V1D+B6UbzJjy+OSSm1Ex8nLeCoJCM0W+45vpWkAqcOSq/Y1k
	 u8xRXq1uOpr0B7WqKhtp2MD60Rt15RxPEJgL0k0f0hBdgXQO4/wwcqz9UgD66eHl0/FU4
	 i0xeeYS5jqromYAv0mK1qBXR/NM994fpWAXaCZDCUvTkVZaGOe8F0FH7fqRwDs7wg32J5
	 HEchaeyt/NUq0QZ4QEIZPo1pjd/obs7701rEzdo4+II748WDOFLbL7mua1IO6b0TXNkU2
	 vwU1VomQzYjIndQg2OQkMZkQ58+kHadVUsoCIpt7kSQvw24Ayhng4dAFdE1qfSRYULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718081;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZUyDj7TWCoUoXt1hK0Qd9Jy5VesYKe9XMW0BZ2CbvKg=;
	b=hHK0Fg9yLzGvfwGuJ/7NhFF/Y6W90WaGBvJHrT3QwBArZp1X0lNivu+2ve4v9KP1Q8ey
	 4ZwAvfLj9Jfer1WOk/hf1RIGFC91Ul22uC9nP0X1WMpyk9eMroPIujXyplgVUEthtu1fx
	 /CPUgL0DUQJcC2qZ2u2BT0XbS2pZAdDEirmdOrrEEhKAI3qDaoIgJ6NHFnucchz//P72m
	 O+mNdl9khrKyeyK8ummOREwpm4o30x3OyRHF8XxNPVLdO5KY1Pq9kOMilHYaQtaTILH0X
	 g6KGpGAp5Ony+74Zs9HiPFTtZGh2giMEXV8ydhVaOHsXsOflBTR4LEcoJPfHbCAnxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3zahaaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76117606A31F;
	Thu, 31 Dec 2026 11:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3zahaaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025981F000DA;
	Thu, 31 Dec 2026 11:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718081;
	bh=ZUyDj7TWCoUoXt1hK0Qd9Jy5VesYKe9XMW0BZ2CbvKg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=E3zahaaRqCAxJvEJOQG0aFKG7ys+YHE/renavAebodRB6Z56p/TLA7xP2rySgYk8E
	 DZfgzTwNuH4lk5TNt5ZgDkliD7lCntsk/NjdHPIzWPrPXcXJAbJI/8MNoCe6lMBDqs
	 0skVsUa5HQqZm4EpP2xHq4LnWbgQhlTr4Var2rhcf99MyASJ0DyyGbPCOpiGus7BSs
	 06tSTEH4OnNwieTUbqnUE77yjvL5un9xjZsdEeW9Jqb4LgQ/FcYkN1EJvMyHJ83ax9
	 jAKbCiHX6tx2r/xp/NNo03cI8hUycFscDpyQMXOVGBJLdBuwz7JZYTXrAHVo0evUiU
	 a8lCXF3BYwglw==
Date: Thu, 31 Dec 2026 11:54:28 +0000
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
Subject: Re: [PATCH v3 06/10] iio: adc: qcom-spmi-adc5-gen3: Add support for
 QCOM PMIC5 Gen4 ADC
Message-ID: <20261231115428.3d1ce9ed@jic23-hlaptop>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-6-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
	<20261231-pmic5_gen4_adc-v3-6-e0a9dd66e52a@oss.qualcomm.com>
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

On Thu, 31 Dec 2026 15:07:36 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> PMIC5 Gen4 ADC is similar to PMIC5 Gen3 ADC, with several changes made
> for improved performance, mostly at the hardware level.
> 
> One significant software change is that ratiometric conversion resolution
> has been increased from 14 bits to 16 bits, so the maximum value of
> these measurements needs to be updated for Gen4. This value is held in the
> full_scale_code_raw parameter for thermistor channels which use this type
> of conversion.
> 
> It is possible that the master PMIC has ADC of one generation and it needs
> to communicate with another PMIC with ADC of a different generation. For
> example, on SM8750, PMK8550 is the master PMIC with Gen3 ADC and it
> communicates with PMIH0108, which has Gen4 ADC. Add a new DT property
> "qcom,adc5-gen4" to distinguish Gen4 channels under a Gen3 master, to
> ensure that their conversions are handled correctly.
> 
> In the latest PMIC arbiter version (v8), there can be up to 4 buses
> under the PMIC arbiter and 32 PMICs under each bus. In order to
> support communication between ADC on the master PMIC and ADCs on any
> of the other PMICs, a field of width 2 bits is added for bus index
> and the bits for SID are extended from 4 to 5 bits, in the SID
> register. Add support for this.
> 
> Co-developed-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
> Signed-off-by: Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> ---
>  drivers/iio/adc/qcom-spmi-adc5-gen3.c         | 98 ++++++++++++++++++++-------
>  include/linux/iio/adc/qcom-adc5-gen3-common.h | 35 ++++++++++
>  2 files changed, 109 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> index ce21d8215b26..24937648776a 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c

Note I'm stopping applying patches from here. So for next version to get sashiko cover
you'll have to get the dependencies right. I'd use b4 prep but that can also be done
by hand.

> @@ -433,6 +439,27 @@ static const struct adc5_channels adc5_gen3_chans_pmic[ADC5_MAX_CHANNEL] = {
>  					SCALE_HW_CALIB_THERM_100K_PU_PM7)
>  };
>  
> +static const struct adc5_channels adc5_gen4_chans_pmic[ADC5_MAX_CHANNEL] = {
> +	[ADC5_GEN4_OFFSET_REF]		= ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_1P25VREF]		= ADC5_CHAN_VOLT(0, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_VPH_PWR]		= ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_VBAT_SNS_QBG]	= ADC5_CHAN_VOLT(1, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_USB_SNS_DIV20]	= ADC5_CHAN_TEMP(4, SCALE_HW_CALIB_DEFAULT)
> +	[ADC5_GEN4_VIN_DIV20_MUX]	= ADC5_CHAN_TEMP(4, SCALE_HW_CALIB_DEFAULT)

Sashiko raised what looks to be perhaps an obvious thing. Are these actually temperature
channels?

> +	[ADC5_GEN4_DIE_TEMP]		= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_PMIC_THERM_PM7)
> +	[ADC5_GEN4_AMUX1_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX2_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX3_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX4_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX5_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX6_THM_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX1_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX2_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX3_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX4_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +	[ADC5_GEN4_AMUX5_GPIO_100K_PU]	= ADC5_CHAN_TEMP(0, SCALE_HW_CALIB_THERM_100K_PU_PM7)
> +};
> +
>  static const struct adc5_data adc5_gen3_data_pmic = {
>  	.full_scale_code_volt = 0x70e4,
>  	.full_scale_code_raw = 0x4000,
> @@ -448,15 +475,30 @@ static const struct adc5_data adc5_gen3_data_pmic = {
>  			     16000, 32000, 64000, 128000 },
>  };
>  
> +static const struct adc5_data adc5_gen4_data_pmic = {
> +	.full_scale_code_volt = 0x70e4,
> +	.full_scale_code_raw = 0xffff,
> +	.default_decimation = ADC5_GEN4_DECIMATION_DEFAULT,

The sashiko feedback on this is interesting.  The dt binding indeed has a default
of '2' rather than this which is defined as '1'.

If that is intentional you need to update the dt-binding to reflect that.

> +	.adc_chans = adc5_gen4_chans_pmic,
> +	.info = &adc5_gen3_info,
> +	.decimation = (unsigned int [ADC5_DECIMATION_SAMPLES_MAX])
> +			   { 85, 340, 1360 },
> +	.hw_settle_1 = (unsigned int [VADC_HW_SETTLE_SAMPLES_MAX])
> +			   { 15, 100, 200, 300,
> +			     400, 500, 600, 700,
> +			     1000, 2000, 4000, 8000,
> +			     16000, 32000, 64000, 128000 },
> +};

