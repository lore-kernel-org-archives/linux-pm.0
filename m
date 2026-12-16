Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415491;
	b=3kKARteDoB8a5IFwCtdfCdw7QoAdQiHvAPlVhitMSuGU2ZQvDU3P3Zzw/11ZkNH1O9/X
	 0+GtYsX46jdDN64eHBMki7Hrk2kcBZf/gmaO+pDg4iwSnuO5+klJ+nQjBqphElxtCKnwW
	 92bNSdrMVhJZ1fv+rw38lfv3MBoXXMD9GDcQaXIGIUga87Jr91ww7u1khsnzcqE4zhK/r
	 TMF99p/XJjgPtKU5j7oQT9ppZSVWkgXXGSigdS3iTLT+PVKQbQvXm4aU24BMt1DulknIZ
	 832NvL0yjhuCVVTSaKbF3dBuq1A0wa8VaXcojcPCVmowi0ugp0R/47nfK2iD58q5p5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415491;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=KxkiqOLVa3j6lIvkvBsotlJa1mBDiprrhvdw4v9W4bQ=;
	b=kuSgv/jObvuO86pc8FMN7UXAkb7Hl661HHB6eud9tBh+t5Ux40+GdCCgLqJrwzrpGoY6
	 LIekBRI87g+8Lkfh5H8e/EB3+lVaQfih8FyP9UDRKi/zxMlSyVov9qqbY9WLAdeQcd0dc
	 morGhS+qWMuk1QPXHgEtJ/sVSNrGIowiSFHLcj5B1Le20t5hVKx2HVu/ZRbCmL41dR1iL
	 Oi3nDX4MSnlRTSM8evGRpJ6RMl5ipQarMnIj+CDCABburQKx2q6s4XuL5HtuKKBmX3rhF
	 uuOR4w8KCaFgQ+wAcgicbtPHSDnOMvxXZu3yzLeAz6BTvV6X+pWzHSjDT1cSFi282FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F1MlL3/Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA12F606A69F;
	Wed, 16 Dec 2026 10:04:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1MlL3/Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8CFB1F01568;
	Wed, 16 Dec 2026 10:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415490;
	bh=KxkiqOLVa3j6lIvkvBsotlJa1mBDiprrhvdw4v9W4bQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=F1MlL3/ZckXFeRFJnU/x1eTNIVUwIjkggjmRjXqEZL856+dOaB1wv7ot0MB0nfl7F
	 D5M6/a9wljK4vqLlEDWsQrQ6AHOiFk3xFL2KrNibM1AfATPSP/39WiwRfT+btqXI+5
	 oXqVA75/aVDqqGI/p18gHHXzVq65wfsu8kWvRMgMaDIvY6JBpr1UtOF70uMNtpgrui
	 RCfVUMS+alodjwSO1QTv4c5Ux0thba1oD9o4UkeduIbH0RTLqJlAlryYK40UNndIkn
	 LdS22a/AFXZtQ1SbvXLrhNiCbJ38bZejt9q0g3bDM5pxEcpq+h5+y9MgTb6TbW6TjE
	 h5hFDQc8CRWow==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] pmdomain: qcom: rpmhpd: Add Camano power domains
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-pm@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
 <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
Date: Wed, 16 Dec 2026 11:04:46 +0100
Message-Id: <179741548699.18224.4040739550234276098.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 07:22 +0000, Aditya Choudhury wrote:
> Add the power domains exposed by RPMH in the Qualcomm Camano platform.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  drivers/pmdomain/qcom/rpmhpd.c | 21 +++++++++++++++++++++
>  1 file changed, 21 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
