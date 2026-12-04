Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427421;
	b=D7N53R1sYHM0mZ7UKwxKl3oExDQUPF563MRa4YtxbjDfNW826hKwLJM467YXJfl5lPTc
	 KCh+i7hunmGUW1M4d7HN5lYhpzc8GM1/MVaz4b6ejgrfdg5DMfPikZzsct2JZy1Y92r/E
	 Qb5gDZmXjIOsfQ2s14W72Yb9bB3tvXlTShxfhn3wgMeHEuZ5SPwCu3RXMRubtpGLCv7wA
	 jMZuNVdVcfmI7nUNnCF8k8mFQ98JCjWiZKUE1gI8mfEFzB7ymFcNHBSV7OzxhQO30P2K0
	 vYH08V16VaL1AMCUo/CB7gzMG700xdgreHSpF1TvpCXE12kFVR/mV1cfapzwGlVDshw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mvNQxuGNH/s04+g6EaAfZ0IGFwrCDK6Q4arBqtcf59Y=;
	b=aRkX/sTM1Y7ximBdEzjnmraob54VgQxsK5XGbY3EMVhkWEKF6NBG3hDRUshl269Wzz2h
	 5UlEw9rs3wsHOKraUpAgCAVUfTkeUuLODrtX9ySDZ4T35pYVeYfrDmRIJSz3SxnYQGPE4
	 0e7G1qg5zlT24k5l8j0pUT/ArluJ6tK5wmveffCO7TVZNQMLy+8DxX6PSja1EKq6fLtDE
	 92sV4Bb7EtlvkB5EZCup7xJfnI53gUPnSSzpRlQuhoDyeCrQHPr8FREyyUL3yzywoxDPp
	 ursCOkBGLLPmIC/7WJdHRW7sODbgD3oH2YKGYJUJHrawbb7yzIS/XAq2gHtav+4knOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lxjE5/P1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C803B606A333;
	Fri,  4 Dec 2026 23:37:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lxjE5/P1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4A71F00A1E;
	Fri,  4 Dec 2026 23:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427421;
	bh=mvNQxuGNH/s04+g6EaAfZ0IGFwrCDK6Q4arBqtcf59Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lxjE5/P18wETJ2jTZ+BrueZdgp4VEqL08CO3jBbAwAoL+CGhGWZNhmOw1KTQbTH9/
	 ptqMXKopTxFDW0MhNKqiz58RHWLwbD6+7hCMnhbY8HVin6axh6wiNsCGnehPEcagW2
	 d+S+UJ+dxe0kkpzIhmrPpVsxvGn9I+5a3uhZZWkhm8XNkrlj4JeiUlzakb5+Ij0bBj
	 nItZxXLcWgXNRzr3VP3wVQzvVQ4V4zJPH4PXIflZ7PdehuFPMeUNEGbg0qNQTR0Uf+
	 WdXtjaTQkdb5mP4SsQp5TFzvlujCD6AvOpaWkghUrQTL6Ust8hq4x8O9dEgjWuXbuI
	 U2lVeghcJJwRw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ilia Lin <ilia.lin@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v2 0/2] soc: qcom: socinfo: Drop DT bindings with IDs
Date: Fri,  4 Dec 2026 17:36:19 -0600
Message-ID: <179642739310.1649732.16200048724164511077.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com>
References: <20261123-qcom-socinfo-id-dt-bindings-v2-0-4504c1ce869a@oss.qualcomm.com>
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


On Mon, 23 Nov 2026 23:12:09 +0100, Krzysztof Kozlowski wrote:
> Changes in v2:
> - Fix order of QCOM_ID_IPQ5404 and QCOM_ID_QCS9100
> - Keep QCOM_ID_QRB5165 and QCOM_ID_SM7225, as these are the last ones
>   allowed to use that DT ABI
> - Commit msg fixups
> - Link to v1: https://patch.msgid.link/20261122-qcom-socinfo-id-dt-bindings-v1-0-eeee0ffa25da@oss.qualcomm.com
> 
> [...]

Applied, thanks!

[1/2] soc: qcom: socinfo: Copy new SoC IDs from bindings
      commit: d7875a9f4dbbfc4a37e612ac51c7f9ac5907b10d
[2/2] dt-bindings: qcom: qcom,ids: Remove unneeded ID constants
      commit: 8186173ce76b80dc4f5de1a90993bf08a846b853

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
