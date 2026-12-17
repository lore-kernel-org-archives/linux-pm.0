Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501296;
	b=xcnZakRgjTM1Ap6ZVYWvpFLpa+DK38lvzwz0B9hrtiWkoPMm87RgCelWfl7gy3p0XqTG
	 WGf9j/hWHkOUgk7h3IV7Am+2DpibLNyy9ru/Sgo4Udvfblr+7UoxAfTgxt7dFdMhrOJ6b
	 JCiEib9+7dTG9WVgOtlFxun68mBfWPxW+urXPZjQSXv2aU3M429LKCQ1ZCZx9SFxpWbvc
	 nhPxtx4zFp574yofVoggB68gcuSgF6E9G5tZ/fwCVPeTwvxW3xE83D05vjzUh2YDed/li
	 c3mUcMe96Jwd0XfjdiYrLrk2bQhasyMa2aCVFW/u07Npymi1x4alf/O2HdfoHV/tWpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501296;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=z7kLHRDkKeR5C6z7cB2lWghPBl4ZOB1CQE343GC8OY0=;
	b=AiF94DkRkRQ1zQC5mP4B8DSWsnQ6xn4seE+8eQbaDnk1xfWR7iuIMHazGCKXFNK4E6uv
	 EJSttmQ+Sc1a/JeoFNGgkERXoyCGnb7R0KfctTFf0q/7I3nCJpkvXqoMBfVpvztIn2PRL
	 ThmVPenrz1baHogpvTNw4EiY0O6AF4YKSR0pV6YLTKR/CBjDGyOdeStK/+NzlwZQI4hcH
	 oas3V/Bgv2fAEHxE5Jcjo4/oxyA8Cppu7fBYjO7ufrGO8/IkOoEgXy02WwikHT+r6rYO+
	 u8XfYTSwm43nBO++K7sKD9nFwK9OpML5YPA7Au/vwfNEZAGHUxPJ1ZOCu26IIIKY5aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmq4xJe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4757F606A31D;
	Thu, 17 Dec 2026 09:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nmq4xJe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B111F00936;
	Thu, 17 Dec 2026 09:54:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797501296;
	bh=z7kLHRDkKeR5C6z7cB2lWghPBl4ZOB1CQE343GC8OY0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=nmq4xJe9kwxizTsE0YT9yeqGHRpXQv7mlBcy9wjPXYnbl8KoQLmIjSl1jeOxSt/7X
	 ZoWF9A6FnMACfeKhsjKO0npHVAgDDnukcTI/WPQavki8QJRi/y25/1M5tij0bxpLrF
	 XMpQXsCccfqPzqD8fPA1NdQz7oTa/6Dt5yE6SHA/+GeB6P8lfosn1mxF2O21NlsSKR
	 ZqDIDt0UNg3yWUWZTPQCogx65RsyS3ntLQzJBNWc1ymB4ZPya0C+Lx0njYm2qg1BNU
	 10ItudWbVo3PYd3x3hzmP9+dmBZ0HGp74a0rwLwoyw0yKIZIgJMDvbFg8ye/Sfh4gj
	 xx84vivv5BomQ==
Message-ID: <eee1b68b-2612-4f49-b081-a470b2905633@kernel.org>
Date: Thu, 17 Dec 2026 10:54:47 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: soc: qcom: Describe Qualcomm SPEL
 hardware
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 Troels Vognbjerg <hekatombe@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261215-qcom_spel_driver_upstream-v6-0-ba9d6842bd2c@oss.qualcomm.com>
 <20261215-qcom_spel_driver_upstream-v6-1-ba9d6842bd2c@oss.qualcomm.com>
 <eeb7dc40-d73b-4291-b635-032461832447@kernel.org>
 <4a844159-3d2e-49be-a834-af210e955d7b@oss.qualcomm.com>
 <e671314c-10f3-4f91-8cb2-63e509f9addb@oss.qualcomm.com>
 <bfa390b0-025c-49ee-9b02-70b8f3123ed1@oss.qualcomm.com>
Content-Language: en-US
From: Krzysztof Kozlowski <krzk@kernel.org>
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <bfa390b0-025c-49ee-9b02-70b8f3123ed1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 17/12/2026 09:46, Daniel Lezcano wrote:
> On 12/17/26 07:37, Krzysztof Kozlowski wrote:

>>>>>
>>>>> The hardware supports multiple power domains including system (SYS), SoC,
>>>>> CPU clusters, GPU, memory, and peripheral subsystems, each with independent
>>>>> energy monitoring. Configurable power limits are currently supported on the
>>>>> SYS and SoC domains.
>>>>>
>>>>> Add a DeviceTree binding to describe the SPEL block on Qualcomm's SoC.
>>>>>
>>>>> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
>>>>> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
>>>>> Tested-by: Abel Vesa <abel.vesa@oss.qualcomm.com> # ThinkPad T14s Gen 7
>>>>> Tested-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com> # Asus ZenBook A16
>>>>
>>>> Drop both.
>>>>
>>>> Please drop the tag, this did not happen.
>>>
>>> make ARCH=arm64 -s -j 32 dtbs_check
>>> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
>>>
>>> make dt_binding_check
>>> DT_SCHEMA_FILES=Documentation/devicetree/bindings/soc/qcom/qcom,glymur-spel.yaml
>>>
>>> They are not applicable for the Tested-by ?
>>
>> That's a build command, just like running 'make CC=llvm W=1
>> allyesconfig'. We do not add tested-by for compiler stuff, which is the
>> same here. We credit tested by for people who actually test on hardware.
> That is precisely what I find confusing. When I provide a Tested-by tag 
> on a cover letter, I mean that I have tested the series as a whole on a 
> specific hardware platform. This includes the bindings on which the DTS 
> is based.
> 
> The definition of a Tested-by tag simply states that the patch has been 
> successfully tested "in some environment". From my perspective, running 

No. Tested-by is crediting people doing some work. Just like RB tag is
for doing honest review resulting in reviewer's statement of oversight.
Running some standard build commands, like compiling the code, does not
fit that need. Otherwise me building patches would also result in
tested-by? How, really how, this would ever encourage anyone to test on
hardware if compiling code or other make/build command would be credited
with the same?

> a binding check satisfies this definition, as it is arguably the most 
> relevant test we can perform on a standalone binding patch.

Well, then your test is not even complete, because you did not test the
binding with above command, and then, please add credits for every
bindings patch being tested by Rob:

Tested-by : Rob Herring  ....


> 
> If I understand your reasoning correctly, does that mean that all tools 
> propagating Tested-by tags from the cover letter to individual patches 
> when applying a series should explicitly exclude binding patches?

Yes. I sent a patch for that for b4, unfortunately was not applied.


Best regards,
Krzysztof
