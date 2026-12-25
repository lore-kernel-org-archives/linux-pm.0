Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187834;
	b=q9reOrV4XaAe37iz2VptXmLuVbrMZhuT29BtBU00HD7sciSLKdxtwnx4binZ+y4iIK+Y
	 oGwrZbMvWAgqJQxmzcB2YImwea08Lxqv4lIYEUpHg4octbN+F/PSJvfxLQi4Pbe8emP5B
	 Atw1UZXg+D3ruYo9FjFRRX/sTPqqQGH+QmjKe/FhLfQz6k2ddXrfqWoLkgmIDgasRg2N2
	 a2n8H3bp3JOBj8MhUh3kB2RFUkiqHBC9pLS5Rf2wxl0MPS3iTRkqyoeWiwTQxCOQg52uI
	 2o3LXnBQMw1UnfcyqvPsuu2rwanYpVNf8osxCkcYvEyyJb003TBjnRJYl3shJqHBXDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187834;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=vn0C8s1n8XxYQiJebY6O//QnR5pZlqYZTHIjjWY71dk=;
	b=g29AAPmNsxxHHoLoziNqbIR20xWXpg92liwbC0AWuf1m1y93Cjt91O4zQsmn0k8swVnw
	 XAWA2F4M986IvQitPuwTzHmWE/0jZ3IF0HeoOS14O2hqKIwdVwILPoRj3OLQW3VYHsoUk
	 1bdchPohdSvA/f5xmD7FjYsRtvFdkbbjsMP8BHbc5LgW7/zigKzF+zIoV0FAftO8/fl5g
	 5Y0U0Q/43fTXUYCG0o0oGdJXmgwNDqzskfX16o8n8NoPDr/ZYHYsxcevhT9EK8SRIerrV
	 Qerr93tRsm2AxKohER8uLi0KLmYAq8Md+s9drxjTAuRwx14lrU5SdEnbJjDXL0ihtTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOrTqaDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D9B606A31A;
	Fri, 25 Dec 2026 08:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOrTqaDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D96A1F000D9;
	Fri, 25 Dec 2026 08:37:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187834;
	bh=vn0C8s1n8XxYQiJebY6O//QnR5pZlqYZTHIjjWY71dk=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=kOrTqaDr/Mf50NPDeQboEyoUuMaT/Nfy8STtzbqSefhGFyg0zzUDdOIULf0cz3A2f
	 q0DKJFgrQl2vyV/SzX4RrNZi2iLwBQqhM/M/RBkgdzTA3fcBz8YwXbBrLwdt44+jyT
	 YPcfzU4RDlksHk/L3eoB8MxvwMjnm6EFNGN9/vGpoVtWCTfsT1Xe1+xJ9HnCJJHM4/
	 99qslMGtaKUW8WsRBQhfbj8+LrRxETLLVy9q3WnpN2TlMjQSLLN2Td3oaE5xBSAvFE
	 YsW3Exqw5YpazY+AsLGR6fLxbxaaujAcxDyVWgbIBeo3RUzF2KHEGQcW5QFBbgwzjy
	 HgaJNEs4H/bhQ==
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
Subject: Re: [PATCH 1/3] dt-bindings: power: supply: qcom,pmi8998-charger:
 Add DCIN plugin interrupt
From: Krzysztof Kozlowski <krzk@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261225-smbx-dcin-v1-1-c20bc0c253cd@ixit.cz>
References: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
 <20261225-smbx-dcin-v1-1-c20bc0c253cd@ixit.cz>
Date: Fri, 25 Dec 2026 09:37:11 +0100
Message-Id: <179818783113.33409.4286109571757908554.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-25 06:07 +0100, David Heidelberg wrote:
> The SMB2 charger has a second DCIN input, which boards with a wireless
> power receiver use. Allow describing its plug-in interrupt so the
> driver can react to it.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../devicetree/bindings/power/supply/qcom,pmi8998-charger.yaml         | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
