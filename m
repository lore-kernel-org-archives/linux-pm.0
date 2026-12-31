Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718279;
	b=HSbIWLocHOqzgqMWYgfcslzBGR+cE+wZwEGpWE0EDgYp4TdMEzWQ4TdxyDVw7idcpqvu
	 kLARUrQmk10PY4AdS0SwqmLBBytJYfYrTgYrqHrdqPBg9Phy2TbGJ7LvNDStDlA0+ESGp
	 vew7ZUsEYY2Os/gJ8gOYb9t3LrmUOibCXk11K8RH9WXZj/ZEhIwj4pCsRiA+g37qQXPJg
	 ixLX1w6hrmfiLhjo3jyc5JqwJLNAMkNqPofjPnqsvlVr7PMFjaelQKKPI4XuV+HbmaxwK
	 mOj5triZAy42xo9ZI1wlEwVyJKcqGQ4YSZbUy3z/wQCcoC+TKMUx5byO5TuiShpAjrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qdrIt1EIvKZUk4naxzz1wkgZp6ZU0LwphmTuUeX6OA4=;
	b=OVFn+9Etag+qNaVQptPEbO3pzfOZ/eGzt+ePdTqEn9NlzULoxuJujAWU5d1213DqzN97
	 UJj6rjgXcDQFfR+Gzs8qKGSr2LNEzJ/16qo1v4vakqP3aWo6a/z4KJc56heRW1ATqJ5j6
	 rvcAglJk7w8+Af/HJ4l69FBi492srwe8i3wyZ2Jxx/NfcHsWnDVTOCsULd94ALbR0+GRu
	 XvggTHecHLscKwdTQgMMuRgTrO1YoU1lKqSpqo3c040fDmJmMXYmq6PP4avuL+eEU/PvP
	 KxBnqesBxD2dwvGRavkusqXLNA7a4NY7N9qC+nMxcHeYkgLSoCX5WdRrp+oVbwvYU+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp5GOhae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D203606A31F;
	Thu, 31 Dec 2026 11:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lp5GOhae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4747F1F000DA;
	Thu, 31 Dec 2026 11:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718279;
	bh=qdrIt1EIvKZUk4naxzz1wkgZp6ZU0LwphmTuUeX6OA4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lp5GOhaejX9i7IxaIrK3dAgzToR814ev2nAA+cCKeDfBw6iYYQN3ybKiD0gUjIkOO
	 5HAUawvjpo7ID82cX9qAcUvP4CeeaLULPnVCg4d6kLeU/XG4rFz+WmV9xhc3quK0X3
	 42a/jyNZ2A3trHTFPZuFnZ9iV/bERsV1sEsDsq8hEmbUqlSxVTdLA0NE7Jf4hocP+s
	 RsUr1UcH5ITZ1ECXYQKBeBSzhdkh33PUzHwBZV+bhCjIrJzPdtifuXvToOyAv3R3lf
	 bk4BVzVudB/8WSwlpPddRlkUwQHzVa7m+jeLp7bX3USLMrhrkp0FKaYOh9QCdoKSp2
	 EvuRa8n0fvwlQ==
Date: Thu, 31 Dec 2026 11:57:47 +0000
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
Subject: Re: [PATCH v3 10/10] iio: adc: qcom-spmi-adc5-gen3: Add support for
 Gen4 ADC master PMICs
Message-ID: <20261231115747.587e8533@jic23-hlaptop>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-10-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
	<20261231-pmic5_gen4_adc-v3-10-e0a9dd66e52a@oss.qualcomm.com>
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

On Thu, 31 Dec 2026 15:07:40 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> At present, support is present for Gen4 ADC channels under a master PMIC
> with Gen3 ADC, through the ADC channel property "qcom,adc5-gen4". Add a
> compatible string "qcom,spmi-adc5-gen4" to support a master PMIC with Gen4
> ADC.
> 
> For Gen4 master PMIC, add a new DT property "qcom,adc5-gen3" to distinguish
> Gen3 channels under a Gen4 master, similar to the channel property
> "qcom,adc5-gen4". A channel without either of these properties is
> considered to be of the same type indicated by the top-level compatible
> string.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Another thing sashiko picked up on that I missed entirely is that
the name indio_dev->name is suppose to reflect the part number.
To do that you'd have to add the name string to the adc5_genX_data_pmic.

If there is a strong reason to keep the device identifying as gen3 then
add a note on it here.

Thanks,

Jonathan

> ---
>  drivers/iio/adc/qcom-spmi-adc5-gen3.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/adc/qcom-spmi-adc5-gen3.c b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> index 24937648776a..a2dcb7cdf77e 100644
> --- a/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> +++ b/drivers/iio/adc/qcom-spmi-adc5-gen3.c
> @@ -527,8 +527,10 @@ static int adc5_gen3_get_fw_channel_data(struct adc5_chip *adc,
>  
>  	if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen4"))
>  		data = &adc5_gen4_data_pmic;
> -	else
> +	else if (fwnode_property_read_bool(fwnode, "qcom,adc5-gen3"))
>  		data = &adc5_gen3_data_pmic;
> +	else
> +		data = adc->data;
>  	prop->common_props.data = data;
>  
>  	if (!data->adc_chans[chan].info_mask)
> @@ -597,6 +599,10 @@ static const struct of_device_id adc5_match_table[] = {
>  		.compatible = "qcom,spmi-adc5-gen3",
>  		.data = &adc5_gen3_data_pmic,
>  	},
> +	{
> +		.compatible = "qcom,spmi-adc5-gen4",
> +		.data = &adc5_gen4_data_pmic,
> +	},
>  	{ }
>  };
>  MODULE_DEVICE_TABLE(of, adc5_match_table);
> 

