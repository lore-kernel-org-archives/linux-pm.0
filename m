Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167777;
	b=god7mSHhO8B5u8mcmxi6TfXxjRgh4WMqVpZ9xoo8OEOObvEdkG6c9+DKbHz9PkRMHtdC
	 4HBBv1IQ5Jc7BarkV3/1KoT3txT4lQVUbvyEhDEhcDmTBscamOhX+B0+c89tmgCIaPJZM
	 lL31LozyEksQ7dxnfuX2FESoo7UZaYcdwCEnu/PCIjI8ccY2YvPX+gSrsXc7STEibh592
	 ER08Itw6Ioy4Y14ZDkOSEEGNOMY/wQIxEhaUsfo+kcVTshDsyxjXgrAImGnbpgzNn+Rps
	 AV56Yzn9Q9QNIB7TGe2wAMm3pvampr6RtUCWN/ANPmSX6DgxKiEMTjWQE7vNILF4t9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167777;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=F0P7sAlqVo8vuuU2cfT7S4Il8O4wQfaaOv7/IAIHoRo=;
	b=nDmFjFX6efE7GXZfPs0dY16r0dlVWesnrGDllAup9ApOOAcPoAgxqle7ksYCDak8e+5C
	 Ja7FKNP7AG8iukTDSYqVuJ7bz7IcsAiqGwrZRS1G5gGzfLLzCL2pHOAH21dR62BFLk28P
	 1/DfYngvCY2zZOzSys/TsD5WuOZNnxw4ga27Kpfq84QlyGydUSQe5JLg4oj9rCSF5/QY6
	 WomQMpdybtjEqiSfNVyiTNlHkNukk+GO4yASSeYqSGeQMGn32MLlBMUUHNmlN2S5ujxfO
	 zDVsKe0czeXBdhn76ZasS/rQwK521vzLArHvDpaWuc6GeVDSZLZW8aALkDtVtbi5dTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2HEQHhc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CCC606A31A;
	Tue,  1 Dec 2026 23:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a2HEQHhc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0DB71F000C1;
	Tue,  1 Dec 2026 23:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796167777;
	bh=F0P7sAlqVo8vuuU2cfT7S4Il8O4wQfaaOv7/IAIHoRo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=a2HEQHhcyx2Uz5/hQIvTgyVLisynsZLu9SjqYrJ1RLwGnt6C+1O5KGBXRNJbfLyz7
	 aRh9vPEH8DntKg8uMUUo6DeWzeqcfdpaJl2UlPfPAX4H2lPMv/TdtSkEjRTv5AxnwT
	 +PXjOy30idw/V4MQiDp8TeSacJsb4ReBY2AlgSGElL+bXQea4nRJnwf64AvAQRSeE+
	 oPbQ9lhf3TWqq3tCKG0XbHBwoZ/hhWGVrUqFCsU5vE8YzfFgEaByndxZMMfGS7mVza
	 xPqgyFaXvbu96hBa1EnJGrcTuY4hxxbtv+w73WAbhNe8HuIfdipuiiM2447OTmbake
	 3W4JcoePLYKPg==
Date: Tue, 1 Dec 2026 17:29:34 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Patrick Fischer <admin@tsv-stahl-riesa.de>
Cc: Bruce Robertson <brucer42@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	devicetree@vger.kernel.org, David Heidelberg <david@ixit.cz>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Dmitry Osipenko <digetx@gmail.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mithil Bavishi <bavishimithil@gmail.com>,
	Martin =?iso-8859-1?Q?J=FCcker?= <martin.juecker@gmail.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Reichel <sre@kernel.org>
Subject: Re: [PATCH 1/3] dt-bindings: power: supply: summit,smb347: Clarify
 the USB current limit
Message-ID: <179616777391.766452.11732480502224212331.robh@kernel.org>
References: <20261121-upstream-smb347-apsd-v1-0-ca46b92bfd44@tsv-stahl-riesa.de>
 <20261121-upstream-smb347-apsd-v1-1-ca46b92bfd44@tsv-stahl-riesa.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121-upstream-smb347-apsd-v1-1-ca46b92bfd44@tsv-stahl-riesa.de>


On Sat, 21 Nov 2026 10:30:20 +0100, Patrick Fischer wrote:
> The SMB347 detects whether its USB input is connected to a standard
> downstream port, a charging downstream port or a dedicated charger.
> The input current limit then depends on the port type: a PC port must
> not be loaded with the current a dedicated charger can deliver.
> 
> Describe "summit,usb-current-limit-microamp" as the limit with a
> dedicated charger, which is what boards set it to today (1.8 A on
> exynos4412-p4note and omap4-samsung-espresso10).
> 
> Signed-off-by: Patrick Fischer <admin@tsv-stahl-riesa.de>
> ---
>  .../devicetree/bindings/power/supply/summit,smb347-charger.yaml      | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

