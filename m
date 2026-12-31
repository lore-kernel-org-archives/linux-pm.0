Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717046;
	b=2scGypvLmYj5M11r/7ax2K5iyoRwHS5DFAKvCYF9JVc4trUVfIT10NlgC6ZgN8elQ0bp
	 wsYqQXeBqpwG+I2JjEgO0plIrL/E2wUjL99ZsSmXZP8BtPWZGmHgcKXBs+W7TiD8ro8+G
	 rI//VPzgxKcnhyy1D8RMKJs857j1f6x3Sx4TPgkuBImo0soQei1Vk+qeQFUrE9+2rg5S3
	 hBpvYIj+HZT0u7+PB6Jc4Ndcuum3hLTx7kBZM9/FMepeW2y/pnDiH6EC53HlDBKBhzTSV
	 9f6wjYJIV3dEYJ5bf9mTjdUdvNvuTPBbKJd7juGPA08yCZ1LOuMHXybR9DkZtAjrHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717046;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wJb/WVCDeMcuSVIcyAUORsxo5Z2r4izuVD6zdn0fBo0=;
	b=Sp35hCq0be7lDRuJ3f3Yej5tBGnP2rez4zQfxlPqsrLW4S2bKLJU9rNL/yLDaF+PEWJc
	 +ihKjQt+83YQ77dQvhSqSKyM6zoPhBF3ywKLWCdtTA78NtGoVyeKMHj8rR+uBAZaAuibD
	 3JbPF3SaWSUzHZWIYG6WRAkrph+eBdCUZdPD+j9eQgRi+ScBPax0vb0jUSACuq8M/bwPC
	 dgy72amCnprByadfuC3dsFiIsLnedHCsQzzJem3kl1WRr0kEXvX0wGHfmB39XuQM9AkUf
	 4RChPoQXbZ4A6EQrfsaPsIBLZQdYPiuPiEO8w1G+pkHa8i9xKxqVttNN/ibykZ2kOqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DVojq/hR";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF4A606A31F;
	Thu, 31 Dec 2026 11:37:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVojq/hR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED69A1F000DA;
	Thu, 31 Dec 2026 11:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798717046;
	bh=wJb/WVCDeMcuSVIcyAUORsxo5Z2r4izuVD6zdn0fBo0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=DVojq/hRASGmCZeC+cWIFVaOWjTS4AVt9GcJ2kVt6nAJeILVYRJEwqepppu0bZ26G
	 p93g44ZvKGvRu79X2aMLGbdqy/TqvmK3CPhiAovpKtFz4qrH7IooKON2Nd1jGvScot
	 Fem14KRCSuZESSg+TJ2myXCp1dVGo6bZcqXGyzCvUM2+UBw8HEmcvamGaf31jldBPt
	 A88Z22Vb6gRsmHujysPrHnbwzRMaw1yuFQeG29R9qD6EIBeYrW0KtnJV9HeohffSV1
	 o5VuUgPWauyOYKYNE7NY8Qv4RtSRGhFsnXpRlVZMYpaq4U1BXjHcg+BDFfv42xzbZ+
	 LzGgM2ZcZFUtw==
Date: Thu, 31 Dec 2026 11:37:13 +0000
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
Subject: Re: [PATCH v3 02/10] iio: adc: qcom-adc5-gen3: Explicitly assign
 enum values used in hardware
Message-ID: <20261231113637.076802a9@jic23-hlaptop>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-2-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
	<20261231-pmic5_gen4_adc-v3-2-e0a9dd66e52a@oss.qualcomm.com>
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

On Thu, 31 Dec 2026 15:07:32 +0530
Jishnu Prakash <jishnu.prakash@oss.qualcomm.com> wrote:

> Give explicit assignments for enum values meant to be written into hardware
> registers to avoid errors due to later additions in the middle of the
> enums.
> 
> Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
This stands on its own and I'm keen to reduce the sheer volume of patches
under review, so applied to the testing branch of iio.git.

Other parts of the set will need to wait a little longer for dt-review
etc.  You might speed that up by replying to the sashiko review feedback

> ---
>  include/linux/iio/adc/qcom-adc5-gen3-common.h | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
> index b3e2c2f50e8f..ec7238e93396 100644
> --- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
> +++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
> @@ -104,16 +104,16 @@
>  
>  enum adc5_cal_method {
>  	ADC5_NO_CAL = 0,
> -	ADC5_RATIOMETRIC_CAL,
> -	ADC5_ABSOLUTE_CAL,
> +	ADC5_RATIOMETRIC_CAL = 1,
> +	ADC5_ABSOLUTE_CAL = 2,
>  };
>  
>  enum adc5_time_select {
>  	MEAS_INT_DISABLE = 0,
> -	MEAS_INT_IMMEDIATE,
> -	MEAS_INT_50MS,
> -	MEAS_INT_100MS,
> -	MEAS_INT_1S,
> +	MEAS_INT_IMMEDIATE = 1,
> +	MEAS_INT_50MS = 2,
> +	MEAS_INT_100MS = 3,
> +	MEAS_INT_1S = 4,
>  	MEAS_INT_NONE,
>  };
>  
> 

