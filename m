Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013252;
	b=fYTFx552IDD3E+cLBU90UhX4AXy0wpZi1qfC9bKLPYyEBFTZuA2mOzrRhXjeOXJcpqa1
	 PL8+tfx8WJistKVB1LtueB2sVhfQD2e9PIo4gBvFRhnxlc42x89n/9L6SnLPxH05SyBj8
	 uFh41dltwYQyR9fHZLHWuNlEi6Z0uq/MhDLT0uPY+bR/4Z5uVNV90FTjQ076eZM22AF8+
	 mzwPXYrsHlKxCZlJWNaaznHnwFBufp6oFeG5AxKsOr1ZerprI3BYy1XgnV9YXBQmMk9sk
	 22jBWmNfXbbSWm1OeAxIIPE7rw0uKzozafMhRasoSnpn9sJS4+I8IwsKPh5TWV0Cxzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013252;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=atBhMhdNcI/YikkIKZVfYfOF70sJoXxdIcMNtVFpkiw=;
	b=BzLwAuiTXEyuJIYWhZss+4CYFjvjAUOwrw9JNec9AT+yWT6+mw1qV7yIUNGQD/jLAzv0
	 oOT5Rl8kLdwE3aUjxoQzyi12rdkUS5kseQWRUXR+Ng1WPkGk/YLV08/VkASb1JXzTpwLR
	 O8w5TZoShe+4dPtDjtv5x9zwx9Zv3acv3p2eWF0K5OB7pXVyoby4LA9TcURUMhEucbRO0
	 oFP1/RND+KcB0u12iBv4huyFmETMAYqfaMPBmbQvtZP3TXnMNEl04ceVGQVNP8rfQrXgJ
	 F5TGtMvc0bRirBerr5b0vY24sQTrsbZJAX8Wk8BiJssvpHHE4VKFCczcyUV2KTV5j4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B/2mnunb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E703B606A31A;
	Wed, 23 Dec 2026 08:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/2mnunb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D1EC1F000D9;
	Wed, 23 Dec 2026 08:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013251;
	bh=atBhMhdNcI/YikkIKZVfYfOF70sJoXxdIcMNtVFpkiw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B/2mnunb2qxIu2HBLGkZhaCALYQkLnVfp/sZf8T1oNt9LfhKY0EMDEJtbXjYqw1Cg
	 yI/4YHZaeZbKZwg9zVg3lL3GcpDN+NSw6z71NNFVKU6hHJuu45we4oQwBGsBDJGV4q
	 6RaBNJlikUqVk6BW3rozCNg70ym9Ci+J1SrclH7Gq+9ONq8quHcLGGKR+aZ23VT/NB
	 CJZwo1jJKadzohkwf5cFGPfoZI8mgId2cx49uCGNto+HFKhmte2GVO2lD87AyT3zkW
	 XDXb0q1yoHPFgGMFkWKBSiMPACAUS5mJ6nt/MlMjInsO++8od56A1f613Y02PA1fsF
	 dKn7z1C2lo8yw==
Message-ID: <67db8941-b6a9-4b68-b8d9-8aa9d97f37db@kernel.org>
Date: Wed, 23 Dec 2026 09:07:24 +0100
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
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
 linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org,
 konradybcio@kernel.org, abelvesa@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
 <20261220-spicy-loyal-deer-236e2f@quoll>
 <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <16bd7c8f-31ee-4352-b47c-c93192df0151@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22/12/2026 13:13, Atanas Filipov wrote:
> On 12/20/2026 8:55 PM, Krzysztof Kozlowski wrote:
>> On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
>>> Add the Titan camera NoC of SC7280. It is an interconnect provider for
>>> the camera clients, with one node per camera NoC port and one node for
>>> the camera AHB path. Compared to SM8250, the camera NoC registers are at
>>> a different address.
>>>
>>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>>> ---
>>>   .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++
>>
>> What is exactly the difference against other file in patch #1?
>>
>> Best regards,
>> Krzysztof
> 
> The schema differs only in the second power domain. SC7280 uses CX
> for the camera NoC clock rate, SM8250 uses MMCX. The node IDs in the
> header are also different. SC7280 has IFE_PIXEL_WR and IFE2_PIXEL_WR,
> and it has no IFE_LINEAR_WR and no IFE_RDI_RD.

mmcx is the same as cx for this device.

Best regards,
Krzysztof
