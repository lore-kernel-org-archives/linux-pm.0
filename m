Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685562;
	b=Qn1KEmDj5d6TX535EKC+oNXazm+HTVKMkDrJZct9cO2ildmQHPw9hFNNJfv9Rw/u2kjn
	 5qFJYvddceOp1ygKeADGHK54rmn6+Y8zmO5O5mdIim2kJLZUtjFEFuVzZci9niI5lkxfD
	 aVnJ033h4VQp4z9i/ynczioyPmBHZXaGUgocnN/M8DB11Fjvz7eTT1rw4/mDsKka9+91I
	 i8uZhi6UFlDqsUcW7yqA0oplQ4461hUHMSfnso83wOQuRzQuuHW9zuHt59XmQItcaLS8u
	 J0ZPeFpk8oY28tJM/79TvbNjXHXftyQ0r/DFK3CotCbUAxPhQ4cg1hnmbtpYSGcizQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iqABjFrvScxxsoay0sqf57u84Y6DN79reXerZaxVHdk=;
	b=R0MtRRg+oLIAZlMJ2WJfZPOWvBKCgYqwu1nwovzIvfUsEkImwnFPcjo1q37KHSGsumoo
	 OUxe/vPou7F3Whq2Z/IXKNDRLLG8mQbmz9eb4Ed6Zdy/q3MBfkfklUgSe0Ra4IkC/flD0
	 yFsOaMWfOXK+zdfqafeZ+CKxJTqjHX3znyDvPRgMdeC4yGx9ZoW+aDlNZXkdd6UEQXihL
	 lvrhC+j9T6Kasi1Ojvy2awPLCSQRcRLVb95IaX8qXwc4Z3aDsOTzfK3hPU3o4fPHxVuhn
	 thjJQmCNE9buAiqR1AeQIHkxcSu/e0AH/Io17AVD+NmB0niJRKIigwV9UJaRRP/B4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHMDrXK1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0232E606A32D;
	Mon,  7 Dec 2026 23:19:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHMDrXK1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3921F00A25;
	Mon,  7 Dec 2026 23:19:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685561;
	bh=iqABjFrvScxxsoay0sqf57u84Y6DN79reXerZaxVHdk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nHMDrXK1S2m0u4ISqNCiDFT+cEWC9y/3qONjPbZqlGZfFVc2EWG2tCXsUH22WlO9z
	 qRg0TAsecr53BrLtmIbxpmwgf1/+LEd4DnTZTXmUYRva51bqt1Qc5uBcDKKcW7UZla
	 bd5V9s8icr2dYNITQSzVYCejkKlqDqY0O6zDDlYfTKLcM2e+TR+b1iWwG5kGPcYjAZ
	 Sbkystn2GzsZMO7TI4hzWT+1tc1YeUP8I+eS7/2ojtehP0P/giecClDgVsoFCHv8t+
	 Yvy6s5zw0oVcbAxf/jYmYaZxT7tSmVaBdPt4tweMJl7oVnS8dowqI7CMKX5x8kMlhA
	 Eu1MG3h7TFEyA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Stanislav Zaikin <zstaseg@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: (subset) [PATCH v5 0/3] Add Xiaomi 12 Lite 5G (taoyao) battery support
Date: Mon,  7 Dec 2026 17:18:55 -0600
Message-ID: <179668553348.339392.11212682322616496269.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261005164303.1208127-1-zstaseg@gmail.com>
References: <20261005164303.1208127-1-zstaseg@gmail.com>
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
Content-Transfer-Encoding: 8bit


On Mon, 05 Oct 2026 18:43:00 +0200, Stanislav Zaikin wrote:
> Xiaomi 12 Lite 5G (taoyao) has an additional property with ID 12 that
> breaks the parsing in qcom_battmgr. Fix that by introducing separate
> maps for lookups properties in both directions.
> 
> The other approach that I tried is manual shifting properties:
> 
> +	if (battmgr->variant == QCOM_BATTMGR_TAOYAO && prop > BATT_CHG_CTRL_LIM_MAX)
> +		prop++;
> ...
> +		if (battmgr->variant == QCOM_BATTMGR_TAOYAO && property > BATT_CHG_CTRL_LIM_MAX + 1)
> +			property--;
> 
> [...]

Applied, thanks!

[3/3] arm64: dts: qcom: sm7325-xiaomi-taoyao: switch to device-specific pmic-glink compatible
      commit: 348979786e230a783a08e98966b5833f2d291cfc

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
