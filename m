Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223252;
	b=hT/+aMRm0yVu9n2vgMlYLAmKXSP8agKVtyhJftyc7d5kWVjLET7njQck7XrabUR8T8vW
	 gbGuaXQBSMy6HuZPsCyDkhdZbSVqblo+gzS6XZIDifc79nuCYAdrY7hLsnEdQngRZklwm
	 P7PVtN33UHEdn+4e1rbXOR3m4Q5ZTtN1rrbSmLBD0qcHxqlrL9Z82GhPGd413etXoTBwS
	 Sr/j/LXvjPAZ5WeCW8UL08T69UUvy9rAp8hbc3YfLYwD6zW1W4Ux3a6aDtz01/NcsY7XC
	 5KOcS7kOEKoyFPL4bELj0pZL4QL0OWLS+r74hvN4Rqhb93xrtsduAJYN1v59IpXeo4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223252;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eOJqyLzgwFOl/WiRf5CstfBtSV5MfYfp7M0Y6uAA/Mk=;
	b=S+jHxLKd4Ph0n7SA9PwL68WvTOZLDy4Xx80mXupEO2UDQXswRvMg6w/0+S/7RTWknaIt
	 La1Nu2/Q14PHb60OpqSfP/dfXRB6QtUhlZTCznXOZBdCYV9+lAX/7yZ8L2DH7DZ2KQbJ4
	 BV+Y1ytoQn5HxPF7Jdmvw6xb9x+c8SQyubIBMf3maMCKs5qFzSBQpH7z3gpjziVqXu0mc
	 O97dxFwBDeM265Z4AmDJYKz5J1Iv71ZloDv8xkBgi2+EjkLGCjn1v2Ngo8lzBmBbITJU3
	 Rlier/cLwfi5qm1oP9iwm66ThYPhJEz/YKZSmO3VOntcfpK/wSPuViwj5LR7xibZlNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dGi/30A7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C74606A322;
	Wed,  2 Dec 2026 14:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGi/30A7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF3AF1F000C1;
	Wed,  2 Dec 2026 14:54:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223251;
	bh=eOJqyLzgwFOl/WiRf5CstfBtSV5MfYfp7M0Y6uAA/Mk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dGi/30A7GdWeb5Sdb2J2+JUgKCBe2K63RU/eILZyKfrTSYEmo3bYqEX+S2hemH0f+
	 SRYER/79RQsgAqT62vqH+OFEVsmOxduiHQSoGQ4DoQwMFyEGTL3oQ72kLvKq95Y0Z3
	 4qpgjaEFv1FxpmSWu387NHSVvmySCfaGDHWbmZW2KJ2vJtUc54lo7UgADH0+wQQYAP
	 wY7nPJV1DiI0rU5q2rHpQtd/5cwlwRWKzdtCab5NAWca2nlCIKVyQUNx27Uw55C0U+
	 ceMmwdZKB97ELGuSZwcwHjXpA0GNl08CmcqMiRLU/gFCIAJeSIH2yD/EOXGi0F+/z9
	 n/KiVvVbJIOXg==
Date: Wed, 2 Dec 2026 08:54:07 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-pm@vger.kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Richard Acayan <mailingradian@gmail.com>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Robin Snyders <robin@snyders.xyz>, linux-arm-msm@vger.kernel.org,
	Casey Connolly <casey.connolly@linaro.org>,
	phone-devel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>, linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Markus Rathgeb <maggu2810@mailbox.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v3 01/12] regulator: dt-bindings:
 qcom,usb-vbus-regulator: Add pmi8998 and pm660
Message-ID: <179622324686.2468587.10743203837082824254.robh@kernel.org>
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>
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
In-Reply-To: <20261121-pmi8998-vbus-v3-1-91ba2e61a877@ixit.cz>


On Sat, 21 Nov 2026 23:37:55 +0100, David Heidelberg wrote:
> The VBUS register block on the PMI8998 and PM660 PMIC shares the design.
> Define corresponding compatible string, having the
> qcom,pmi8998-vbus-reg as a fallback.
> 
> As a part of the definition properly define existing chips using
> min/max/multipleOf properties.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  .../regulator/qcom,usb-vbus-regulator.yaml         | 56 ++++++++++++++++++++--
>  1 file changed, 52 insertions(+), 4 deletions(-)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

