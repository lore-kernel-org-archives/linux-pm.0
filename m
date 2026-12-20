Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792935;
	b=a5kUhl7V5nojvJIPIl1s+a873ehimpyqAx2tIoXDBXmNQbcImrkQbIfJskmKg1c6ATAA
	 2u4uTD75jJ+NzaTXcr37Fq2SUkRzQllIUGQwWPIZO+1lRuAEQECimg/CFfy4J+FAjxRJh
	 cC2gbV0U0xGoTm29ta13VvhMyxK79FNyAls7FQM3Z87XuxD+DxC49lTsF3CEJCOTSHuOG
	 G7o/Ztls6SQLOoQGnVn1YSu/8vTmOeqyCWZ0NIqO3yy6tmaHD2d2pEyqU9BTyqqW040fN
	 ceyhnt3oT/BIbqgq/V7/OfkxSBL/yXFvylKHQAUtN12fWOvD+yl42I8OFboB7GwuzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792935;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LxBBwFtCMmM0/O1OAOwM0nmNUxz8wkreaKgrVyWviMU=;
	b=kdqscyC5rPaLCRpVOV4cCU64qb6zhfV1tl64kMy6ucZXSS6O84P6fHG5fGzIpXyfx8WD
	 4spQ/hQsLvJQkKO0cEcLB/g9ZUjwRyXlewLIYSmRWN6WcZ7TUHzhcN8HUbkEBNG/ROe6G
	 lwzQQPr6xgN1Zl/SgTyG83cfBDyJ3eCgqKuYCqgWW9jQYirACgnrGH+Ho32PCfCC0jCID
	 fsNvOmMMBag0BCjPsApCnDJNJdYehNqfcHVaSKWTedcwNCIb799VgT51MV34bNyBBBHjD
	 KbYLimm6M4iof9Q6SWMU1L1/xGSroJXUvKH6Tj1x0t3Q4AkAGX0sCXPGIPUcwE9669g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0anOBhl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E66606A31A;
	Sun, 20 Dec 2026 18:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0anOBhl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9171F000D9;
	Sun, 20 Dec 2026 18:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792935;
	bh=LxBBwFtCMmM0/O1OAOwM0nmNUxz8wkreaKgrVyWviMU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K0anOBhl59xsG6kGCMRzOwADG4LWP2/OQqVqEN1a0+JbVTnBylEd4pU2xxzaqPPxR
	 9Fo1ghOYpxFDt3lw4tL7dadBCo6hlwvfVHgbKfLV9E0WdAUJ9FcaKP9WZ2PW9F6MQy
	 6ibXm8lIl5qezpuoz3dOYbKVofKfKIWnsNRnGGkky93ix0aTdABvnwIjAALhXS6KXT
	 fD00qj/TL1FUxIZrmeOazgy68nKWrFGTQd43Y5h5dh1Y2qIKDpOx8Zwp0uH146c9Il
	 htnhTy3rU9Sqnl0o6kwuYvzdTXuq4ZNv5BEe+CAoCjXPivnp6j0EWwXuC5h2v61wua
	 up/0S/L4WBT7g==
Date: Sun, 20 Dec 2026 19:55:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Cc: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org, 
	linux-media@vger.kernel.org, mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	loic.poulain@oss.qualcomm.com, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Prashant Shrotriya <pshrotri@qti.qualcomm.com>, Vikram Sharma <vikram.sharma@oss.qualcomm.com>, 
	Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Subject: Re: [PATCH v3 02/10] dt-bindings: interconnect: add the Qualcomm
 SC7280 Titan camera NoC
Message-ID: <20261220-spicy-loyal-deer-236e2f@quoll>
References: <20261218141704.3506896-1-atanas.filipov@oss.qualcomm.com>
 <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>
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
In-Reply-To: <20261218141704.3506896-3-atanas.filipov@oss.qualcomm.com>

On Fri, Dec 18, 2026 at 04:16:56PM +0200, Atanas Filipov wrote:
> Add the Titan camera NoC of SC7280. It is an interconnect provider for
> the camera clients, with one node per camera NoC port and one node for
> the camera AHB path. Compared to SM8250, the camera NoC registers are at
> a different address.
> 
> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
> ---
>  .../interconnect/qcom,sc7280-camicc.yaml      | 147 ++++++++++++++++++

What is exactly the difference against other file in patch #1?

Best regards,
Krzysztof

