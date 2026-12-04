Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382877;
	b=4tM0ybCo6yZo5B8ro/ZRvDpADaiaeX0BKyP1SKptM/yKE9bGkX1ZeAuhqMEG2GrMi8L8
	 vqTTsmxWYFamhPSlXZK9PSgzyrGk84mPALhEYnKQg1tz+pDIYYX2Kl3MuyplZHoYFmajk
	 ZbTDUXPp0bObOJb03ZI2iaDoGpnt19n7NcDjEZk+ir6QFN9kyhmillaWF7MgbfYPyXRzZ
	 p6ZQwhu08aWBLLD6R7c7NG7ejLMtvgdsXjAN2bcssoO6A0dq9lPVi/dOux2jp0kwcE6gD
	 3LN1ZBBFdpQB0h3UZxidE4yZipIDRUCmhCAyC6qCqEuEVOfB6gZ9VL2jWFbYjoKteqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382877;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=nz3UXv9SOP1rw18IMztFpQ/EwXfNE1LkjPX4lFYkQ00=;
	b=xWEeko+w2xj480pJCQZ9nS0U2BcOiK05+p2YSkFrP+zqqmaeNgXQXE9gYJtwZvOorBeX
	 ia+r5lx1eFeRtScfT/KbrwFq1nVayDV97Ec/gPRk83HLaq9sTEdX4KTn3lCDP0W2tjCcs
	 iFcPCS5HJyz/erKmrsrY+0TnnSW0gek39na67lB+QFhX1hXkNA3BZn8NdJoAg4xiLqiG1
	 ZO1Oj1uppyzZxDuKmRw9o5vC2FEq/gYGfBbmqhBCIQJTXd9IQMH7m2E3ZVgYD3vhL5r+6
	 MZTN5SAyUxj9JzNvQZI57Iq2gxfd6GXfMPlHorvtkkvNPP5TRad50ykoATwiwVzb2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OICN6MtZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4697B606A334;
	Fri,  4 Dec 2026 11:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OICN6MtZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44D831F000CE;
	Fri,  4 Dec 2026 11:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382877;
	bh=nz3UXv9SOP1rw18IMztFpQ/EwXfNE1LkjPX4lFYkQ00=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OICN6MtZPJuyat4pvvp5y2ivhGyBLzcxFArsgWRkU0FutISJCwVn0aQEUYFPQHu8b
	 U7nVpJ3kRF5l8H7/vTcTJHvNfiTso/Qc5VWhPvuJ4+kxq7LH/3WEJBcsANB8A52sOg
	 +WTloohWOBj891Oe72wG2dRlfmd+5UglhXAs9in8N/h3PTpsl1fPx8A1DtgnKibM9d
	 +K04SpDHVT2r1ZpEBucc6onoBTinxXVJ55T7DUgIZF0gbhnSke3AZMDpeTWFOJTdNy
	 4CQ4itEbanyn6yMJDhTbiw/qbn1xBftaDqZ7aQSR/6abH4iHMdKypcFOtGjq8bhUGU
	 1pX8M/oM3u8bQ==
Message-ID: <ad6bde39-fe0e-4c02-b41c-3d75797396c5@kernel.org>
Date: Fri, 4 Dec 2026 11:14:31 +0000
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
Subject: Re: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm
 SA8775P Titan camera NoC
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
 linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
 abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <aQxahBTYfnNKvb-vJJhSHhtPre8fdTAfRXAjhtQPqITsNUsf3qAdqn1sAxnufb3NxKpltXZ0D582JnXzOR9mQA==@protonmail.internalid>
 <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 04/12/2026 07:53, Atanas Filipov wrote:
> +  clocks:
> +    items:
> +      - description: GCC camera AHB clock
> +      - description: GCC camera HF AXI clock
> +      - description: GCC camera SF AXI clock
> +      - description: CPAS AHB clock
> +      - description: camera core AHB clock
> +      - description: CPAS fast AHB clock
> +      - description: camera NoC AXI clock
> +
> +  clock-names:
> +    items:
> +      - const: iface
> +      - const: gcc_axi_hf
> +      - const: gcc_axi_sf
> +      - const: cpas_ahb
> +      - const: core_ahb
> +      - const: cpas_fast_ahb
> +      - const: camnoc_axi

Right so this maps back to the comment I just gave. I think one of these 
clocks is the core ahb/axi confusingly core_ahb is missing from sc7280.

So, I think you should have an ahb, axi and cpas_ahb clock in 7280 then, 
based on this list and I suggest core_ahb and camnoc_axi become "ahb" 
and "axi" here.

---
bod
