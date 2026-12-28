Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456629;
	b=jSlFlUqhmy1KBs2J0+CsZtM20mgA2GqtpF3vZ0YraJV6da9s5uzOFppOB7W6k6Dr5gS3
	 wvJcbjGmeTnP6nN4koCKBRZt+mh5+cFQMPODowLSWSjob+JVE4FsoOa1NFE6rXfuzAh3h
	 JXfmMx3Z4ziTe7ECkdI2EJZzLfbZHD7YgfYy1TeCjIW69WtRiOyJUV8N2ss862sQrZFCt
	 XAwgRIDivg3qzj9NEzxcWl71GuXzc72oS+eaAizashPXhzbJUw9Cre5Ilo1uPuMmh/LbB
	 0jHnZ1Ox/jzJAzSlHCZC5OS+C1rBad7zgHquAq7hfEmueN8QIy5AeFf5gxvthbs554A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456629;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pvj2d9UIcbzWldNJHbVSp/pBy5Y7rqE5FM2fEqW4pVY=;
	b=x98TanctA1sqVa4yTGbrg7GhlgvFRozl47/us7mzMeneFhbl6+E29lzrkoMlMsvpXkgz
	 tsRFfV0Rl0ZyiOAl+G2jU2A+gzjgERJ38S+IVIcJgowGpzbePFcG6slRmMyh18J54O+0Q
	 ISfcZSk8rv4Tx2Mi+j6aTSQFBr1PaOGxlsLWoagIbB4hKK0485Yn8COiuVNKcBnQQm4tf
	 cb21JV3i8f9CDloHRIwrGCdFOUNFYvWDjOZWNIVX3pfORgwNZ1Xl1TTy53oE12p7Ey26z
	 BxX0Wf760Fgk7+M4Xt04CZacIb+53tSM0mtIH2A7DlYE5pdazVS+DtUCLS+sW7SEhmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyYeLUZR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68477606A31F;
	Mon, 28 Dec 2026 11:17:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oyYeLUZR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F6781F000D9;
	Mon, 28 Dec 2026 11:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456629;
	bh=Pvj2d9UIcbzWldNJHbVSp/pBy5Y7rqE5FM2fEqW4pVY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oyYeLUZR081840SXNE79djV9Lm4CNPYoKQqsWS4lqx6lRIgbOvTD3lOTkhEvFM3Sj
	 ypTi4lPESI71ON/smz5pXXYFOGm+7uzCjlLmqZrCchQ1NcPG2LUuuR4q44WkGqQRnj
	 Fyo+Xwuu6LOC9hmgGCON/r9y/Bc2tYIXv0tZOojYR87yk4+9Wk0dDfZhguNFC70H6y
	 MDRVQZMoAXbjsCNPQQ3XhOAjIEqg36fqZmGrIlNOPC1xvNxJ9tPrGoVoZdT7BK4NHn
	 mbi6u8BpfhNP3UNnGto7LZNFxPsw04eXitblrR2393WMne2xEYCRqQIR+5RpLUTzEv
	 d0LLGJYlnXSmQ==
Date: Mon, 28 Dec 2026 12:17:05 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Conor Dooley <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>, 
	Rob Herring <robh@kernel.org>, linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: interconnect: qcom,bwmon: document the Seca
 CPU BWMON
Message-ID: <20261228-proud-active-clam-3b30bc@quoll>
References: <20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com>


On Fri, 11 Dec 2026 15:30:42 +0100, Bartosz Golaszewski wrote:
> Document the CPU bandwidth monitors on the Qualcomm Seca platform.
> 
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




