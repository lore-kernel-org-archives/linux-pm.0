Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416999;
	b=D7VgwpegIcG/w3nshhpEIH08iLdMWfFb+7+nd9CWoA5oRXs0PrfLgXXn3IyorEqEyFff
	 vn3IIy60rNB3GjjvERAi0LJ74c0gm3DU/HBGRmuLgh30nYPv36hDaQthWFef0gT0Y8xFO
	 yQTJtxFEDWHF/ZDJSXGdXGpbvOsusdJEdDvlF1z2E+xz+jiKFcN59CFcRLvNSEDNKRfT+
	 o7cCXvifpTp0+RjZ4ocYjHIUqirR4dLfw8V+27hD7eYg8bLVtRrKym2fwsshxqHw0Ushj
	 uio0ZPrb7ftMpoPw8pIpdkTDG2qltzUHS6OI061uahMnkTxK3sZrfItiaug3YzuKK0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416999;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=5nMn0T74Tr3xclDik7bwEIHt1SlhmNfhITQgAMyYDrM=;
	b=nhR76/AUliD6QLRkjTBIWkdAVMkeNiic6IBXdt0XyMYJqHfVfLjWfYBx0Gu7S7u5fQok
	 A4CGuddCeoHPerHgnOj6NYl6dDLtl+1WtE138cxJ/oCayGNGx37j/oerqq7WGXVxaBo3a
	 VH9OrxjGjfxEJWG6RP9RZ8B8z2oCjTjQ0X9RsNsfO5YQDUbJGWnrjoPmfB0B5X2eZVWtP
	 AGUfoDP6cpCincHUvohkt3xDnBNiofxteCilkec0wc1Kk3c8ZhvEsYto8P96x17kblZD3
	 uJOkkOCcDosZ2ZaBoObZlCMn0M9A9kvVw+qs5rEfWCdb+W4gOUyJKY71Xol2BhQnT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSTsZG4d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B82606A321;
	Wed, 16 Dec 2026 10:29:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DSTsZG4d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C7651F00936;
	Wed, 16 Dec 2026 10:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416998;
	bh=5nMn0T74Tr3xclDik7bwEIHt1SlhmNfhITQgAMyYDrM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=DSTsZG4dYeb0Dw5FRi5CMdwrzkWZADbqU1B4tLh8w17m5kwDR4WDifxXpDwvQqY8e
	 ljU9ybZYQ2zIOHZS5z8yaGVZNgSilDBsGywMRbdG4JDQ3ICqKiUwKwPVkmwRmfsFDU
	 Bi231ZSVYODvdKlmkXLYG4ks4fyvaLD/Mbn8h9uJqdpxspRET4+l7/JrqMvRh4nA79
	 aJuTOMKrpCRi76fguFeD2NGzmtv0iz1ouH7ZIAet5dvqPDnDvOp0HsVxKCMFgv48zM
	 UDBStc0i0MpUbJ+O0D2FzPtbiW36zlAmmncqQ+Xp7cJXG7Cbp5UwgE/0Go6R2Fwo72
	 QqNAcQs1u3gww==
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
Subject: Re: [PATCH v2 1/2] dt-bindings: interconnect: document the RPMh
 Network-On-Chip Interconnect in Qualcomm Camano SoC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-icc-v2-1-50874871a9c4@inferno0230.in>
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
 <20261214-camano-icc-v2-1-50874871a9c4@inferno0230.in>
Date: Wed, 16 Dec 2026 11:29:55 +0100
Message-Id: <179741699532.18224.5880669645319389113.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 17:36 +0000, Aditya Choudhury wrote:
> Document the RPMh Network-On-Chip Interconnect of the Camano (e.g.
> SM7550) SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  .../bindings/interconnect/qcom,camano-rpmh.yaml    | 133 +++++++++++++++++++
>  .../dt-bindings/interconnect/qcom,camano-rpmh.h    | 143 +++++++++++++++++++++
>  2 files changed, 276 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
