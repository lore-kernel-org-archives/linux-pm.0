Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805525;
	b=GDeBW9LwNknpRHheHHONm2hQnPNna3rpkg5prSMXqjA1gDu7iZs3S47Cf7Frfs5fhpq3
	 nbaD2Kw/VUBVDzfn/Rj7hTCblgRexPtuR5okWaSs2oJq8LUCPSp42JNfde1TQXOi9o4Oa
	 cHzUPNaWANIWNF4RvDemhjSa780a6duexW8iPqPzi7RnVJTpk1l3J0O2hM+LKz+Lr4hkf
	 5mJudQkw0nwlICDuY63ms/qMdixYprez8C+BfS1vGE8Bg1FhOazSBFeWgbnsGN/To2K//
	 6lu0Dv4YQywVgBpVF1XDjU4+aB3EFD9W34iIIJL+SqornK0eFJCqPkbAR0e+S9hJO/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805525;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=slMpFFdAAMunVnZDFhH3gxaZKzLLJVGFzW/jJ8btY/8=;
	b=2eSaXwBnBznRAWI5quDiIu/WSFeopWcS20fBTL229aji5QrhE5BV9G0UQGpo62IafiuN
	 PxVuyY0L+K/T5X7Zar1is9edOGEaXQfo8jk4gpVDsUzcov11DxjSLPlWGr47EulFPbhcH
	 ZsVyI2mbW/ssrPD8ZOvz8XXGbFVkBGPlPcgOa+JE9bkRXRnOiAN6B9TKvLJK4F7VZlDu6
	 z3AAC2AoiZ7z7UOOdSm/tFa3nEXXWvgHtq4TRkRwytO8kM/y+FsS+O8EfOP4L9+MfBctO
	 jTReqk8MUovph1b19rKHDB7oPG2Fvx8zWGKptJrjPfznVWVpDS1Px/KOF9S1teeL3QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8KWU3PF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC17606A31D;
	Wed,  9 Dec 2026 08:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8KWU3PF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F7811F00936;
	Wed,  9 Dec 2026 08:38:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805525;
	bh=slMpFFdAAMunVnZDFhH3gxaZKzLLJVGFzW/jJ8btY/8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T8KWU3PFdOPpv5xOV+N0E65FiIpGjv7KJTC6IRuHPNNVliCL3XmnfpGKTM+IoqSZ7
	 dPq+uaGh8ulDew7IpVjatVE1TUYaLik4h2s6lmzKFajh80qjIFa5fkD71+P65DZVOQ
	 68v3vetrw5wae2cu+Nsg3O6ezYXwZ6K5q4jxsRTTqXqPbkH91oEryS+i8BpooUByat
	 c6808p36Gw0kgEO9yQDpkZ0gVLJfEeLWx1KXwgxZqHm8z5s59Kow5E10Lk5zacxMmo
	 WQp8LYpHiloBcCSdPYDT2FimGetg5VawBG1/0SUlgcmHlMNXdRM9a3EpkU/4DQaIMD
	 KFCWMUp6q7alg==
Date: Wed, 9 Dec 2026 09:38:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: interconnect: qcom: document the
 RPMh Network-On-Chip interconnect for Seca
Message-ID: <20261209-mastodon-of-eternal-acceptance-e4e0d9@quoll>
References: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
 <20261202-seca-interconnects-v2-1-627c7b0cc232@oss.qualcomm.com>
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
In-Reply-To: <20261202-seca-interconnects-v2-1-627c7b0cc232@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 03:16:48PM +0100, Bartosz Golaszewski wrote:
> Document the RPMh Network-On-Chip Interconnect of the Qualcomm Seca
> platform.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---
>  .../bindings/interconnect/qcom,seca-rpmh.yaml      | 164 ++++++++++++++++++
>  include/dt-bindings/interconnect/qcom,seca-rpmh.h  | 191 +++++++++++++++++++++
>  2 files changed, 355 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

