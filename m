Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220175;
	b=BrDHrpOHj5bR3mY+KI6SqeMlpBqWDCTuTe/D6jiBs9XcvS9sv5TOjmrpDA9HneXgXiru
	 qrdzwlJDyYgoajh23aTaAn/jZhGYQ3cw1cnk6+kZvZvdTaiCaZtAvaNOIxgFaoGGhcKrT
	 qR24375U8hh4WbiRLgZE61mCeVRa3H2CWR3VHlZL5aUvG1gpSK4X6JykoRz2SJa9/UKYS
	 nW+tsCx+Wu7yBIqHiV9+pvQfOyEMw6R/rUGrM7ufxV2bIbGYc/Fm5IzVGRIvi7G62dPx1
	 uotlfrXxTOyxAUBTbUSMBTDUlyJoMldN4h/io8AviBBkcISKOK/cdkY0dtLDYD2lI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nsb0fnZlDkvSKMkQhlaXk+Sd/6enClWvySf77khP4GU=;
	b=thbG65toJ8VG8rA4eJiY4Mjo/C9JqbuHhnWRANtxxu+F7O9W2OIaC+AOuiFwxfq0cYg4
	 nvT7KvN6/Klck6gozh3AM+b9cMNYhDH46dLAUMY8+ZoOW8/AWIiOMiXjy3eMX/tkupsvf
	 a867ROrI9LLkAVC/PtOj5EHHWwS6GikozDbNyevZaNorpM64ylJFZXsxtUf7e6LoCXuMF
	 3wQS//5ByLrySK+oR2Nyrge62TRYDGP5elxzOer60HX1EhC6NEobDDpkwxKtLCCcx/JXz
	 kJp8yeC+y5If77eN5p49Tt02ydG1MLMW8/b9tFjJXSRvR2FMFaX6FhuiWwT3yLFSkTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f7V/jx+1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCBF606A31D;
	Mon, 14 Dec 2026 03:49:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7V/jx+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7771F01563;
	Mon, 14 Dec 2026 03:49:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220175;
	bh=Nsb0fnZlDkvSKMkQhlaXk+Sd/6enClWvySf77khP4GU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f7V/jx+1oR2Gfyic3qvBQ0LjIOD4KOy4lFstxiq+Yqx+g18CbWQUVHuQyZ7MgwRfB
	 aZznoPiSoZ/3myqgNfkRHxqYOq2quaNuIfQpqd21oIQDOF5rHubTAr8Wmq45E3FJMY
	 8MSLftgHcwsJjokn9VPfo4yPdg5ElYxQBGlIHHu08fZxwkRLYEcHXaGicpeDUq0F7X
	 wMzsgR+vwzk8seqS2CKzGdesWmBwx8+2OKaMNJtmN5JRDn3koEH9oXset8LJK4SAh9
	 28rM/zgBLCQ8JVpl4eS/WWNC2CbQ9QKTb6Qxks5Wk6PulDxP5MOe8a7/LnDUOh6XDo
	 EiZUNc6NpFYRA==
From: Bjorn Andersson <andersson@kernel.org>
To: Taniya Das <taniya.das@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Petr Vorel <pvorel@suse.cz>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v18 0/8] Add initial support for Qualcomm SM7250 SoC
Date: Sun, 13 Dec 2026 21:49:29 -0600
Message-ID: <179722016189.1367844.8269469647512611580.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
References: <20261206-sm7250-v18-0-954befb935bb@gmail.com>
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


On Sun, 06 Dec 2026 05:15:11 +0000, Sreeshankar K wrote:
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
> 
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
> 
> [...]

Applied, thanks!

[6/8] dt-bindings: firmware: qcom,scm: Document SM7250 SCM
      commit: 6a303ed5f5d03d367491956d2c0cc996df75ef0a

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
