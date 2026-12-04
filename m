Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413353;
	b=ILNhhx3j4tAdrktoUyUOZQPSkW+8JCD3ftAhztY1DrgPFG/9EXC3OJuXuenSsupzKPwy
	 9cDF09M32gLiXRC3GnQBwIywkhMmPL77Kzz37w6bfdM5DJ9QuSaPqhPQLZcp215rLNS5S
	 dTD0uYljtAOspZ6+/ZauFV8o1qu4gost3r4hi82vJ9WZWkP7C7y5L96WjS1cBRB4tGkeX
	 nYKhv0Liir1l5jcDyQ6rCtef0D+VVnLL9e29Cx0/m0imoNeIZEtUVVu3izyJIIQXNbfAG
	 CauNl2og7aRu7gT+7jDnjjJpgkOVxgG2Bb+UVq5tqbiZaNiA/pRGGQAuUqQhyBqgfvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j7xxAgadY6gixn+K2N8nlZxdkBVZUuU5xTGsXDEPy5o=;
	b=VIVAajRuarSFnHpm4qThi9cQNk9rtmjWioobWs0DP5I9Uu2iIOy2pBOHTHj/EMo/utn/
	 c51QDJ0BOWeAKid2XWFTb5a/XOtQ/sl23OYT0ui0PRwvjhsDkfHxiOlUM9hkMRIp5RMke
	 bAP12L9rzsq+lJuuhnkEm2qoBctLLcXQDc+XWhvelXbTzLp7XYCC3L6etdC+7uah6GW0w
	 GnPRrGiL1M+J2vm+Ya3QOWlwN83CrMnFFv0gp38WypH2zOKokQPhD2DSChMTc4dF6uuzP
	 uAOn37lZOeNiqBBo7bXoTGRzXTBuypwHlTYDbWkAh2kOMfLadVtblZlDKc+96PGvQfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8gP3jtA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31C5606A6B6;
	Fri,  4 Dec 2026 19:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8gP3jtA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61C711F00A17;
	Fri,  4 Dec 2026 19:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413353;
	bh=j7xxAgadY6gixn+K2N8nlZxdkBVZUuU5xTGsXDEPy5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8gP3jtAHTR5pYE3krJVh/CNMjrOfpvYpP9dzqqK3VZ4Tk3NTzdK2DT+wL+/FW2fN
	 Zvcg0bgWZHn+3E3PpDkqIisNk6roI5yBDCS6PA2DKvKlXnxgQzdT2Wpq6NjiztpQPz
	 OOwYln6DUiCF3nocJs9R9gZnSEZnYPdFmXshwoAogGg7s2+MUkUBnGDK1xqx3YrjND
	 bWXkh+vec1uRlKncOBH4/rIkUiQjm1kEDKSTTo++qEhihw0q4EZH7LYXYH9y9zJJYM
	 ycBZewmiA4cwfRtHJW9ZY4RfeCeN1UvEmwQoj0rdNW0S2bN8bjOhwP+NUyPnB4fLFf
	 +w063NO2pxsCA==
From: Bjorn Andersson <andersson@kernel.org>
To: Casey Connolly <casey.connolly@linaro.org>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Fabricio Akio <fabricioakio@gmail.com>
Cc: Robin Snyders <robin@snyders.xyz>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: Re: (subset) [PATCH 0/4] power: supply: qcom_smbx: report charger state changes
Date: Fri,  4 Dec 2026 13:42:08 -0600
Message-ID: <179641334329.1124094.1272201683424242276.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com>
References: <20261003-qcom-smbx-chg-state-change-v1-0-fffaef446932@gmail.com>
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


On Sat, 03 Oct 2026 16:45:20 -0300, Fabricio Akio wrote:
> qcom_smbx does not handle the charger's chg-state-change interrupt, so
> a charge completing is not notified and consumers can keep a stale
> status. Allow the interrupt in the binding, handle it in the driver,
> and describe it for PM660 and PMI8998.
> 
> Tested on a Motorola Moto X4 (PM660) with the sdm660-mainline 7.2.3
> tree: each charging-state change is notified and the battery status
> follows. The PMI8998 patch is untested on hardware.
> 
> [...]

Applied, thanks!

[3/4] arm64: dts: qcom: pm660: Add the charger state change interrupt
      commit: a44322df1f9a40d42f9f9bd8a5c27e11b76838c8
[4/4] arm64: dts: qcom: pmi8998: Add the charger state change interrupt
      commit: 3e4becd5b74f3078803179a0f14a9296a07a70e6

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
