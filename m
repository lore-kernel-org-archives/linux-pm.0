Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668890;
	b=GjbiI5zma50tinpLttX1GY9BhXBzrvnULtZ3Y3Lm8VnPvzjeyrKty698+zMwDdxFiak/
	 bH7k9YbDXbwUeG1mk+ZH2fRfls0GVWnQ5TAQqimksvzh7P/Rz3362A/oFgfybMuvQIzgv
	 w0JmUT7yhoDP7Ei6PNK9GbdNaMyS5iDf5lzbbqt2oszFDkRs6rkw+f8353OFpuqqBwY3b
	 TjLGd9NU0yinj3Vmo3h3iQCFD4kIJkyE6FYLKNolfsSf1K1aM3iKiFMPqW8XeqlcqJyCO
	 Dsd0sh/2UVM4nILuF1PrlYSzmMbsnj8NfIzVoIjNq1y8XHUAiUxcoJvyTtRhaHeHjEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668890;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bc18gOe9g0Rgfy1BUquuee0FuWHw7tptbhKNlxqU7HQ=;
	b=CdThO6/1AnHJCcKN1JBDT8QXPsgdPlSGkG1qkJpExTBTupxFd8orVM2YfWp3JTiEPdqD
	 p1OeczphqYkeTgHzyhciNz7zOd3mZ5HgI4qV+OJKJWOBY1LnlDht23H+xfTNwhQRfdkqo
	 UdZ/s2kiROekz/Lzyfw1TRG70C9XQGvsXfcUWo3CtaxQGtVHwfPFZwhU9ffrGmQpERnW4
	 Cu7aoXyUtoFfUPBvDhZUykHPbs9sx5nJE0wgpRsNeqx9GFFMXCfE7RJIUq5teT5dbJxAr
	 Dzg2NzHyBpPEUmShk3o9XQeowNXAMdWM643cuybCGEa9v5cNDygXTWVhco5nxqp5k8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=hsuysbPq;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D112606A32F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 18:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D112606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=hsuysbPq
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4VtnWVb7Gzi6ZxCzfEx6ihWa0fd2orAZWepyRRWvAoE=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796668887; v=1; x=1797273687;
 b=hsuysbPqIN5Tvl89gXNKnaR60V6/Qu2QSUWWdk864BW/ZaTC6eCxVLiesHA2Qv54XryREzLn
 kxY+i9DRi0GZ7iNoYwApJB3g0lj0U/cPe+x+MuykAeKnB1rdjTMc8ObZt5+srXDFIhNvEJFaqmI
 Zz+tueEPQVjb+24J1pYPwo8bV1Cr/MpKKLFfcsB5wmNIx0NxVKrvaeiR/3revpbrO5YL4W2ODus
 NPHPBizoZ1sKuOAP25avFElCT0huKE7k2Q9tyZYAJLQE7myXb/1N0UJc2rHPe8vDFu6kWbdhsrf
 RGMNLf5VQlaa7+UNhaLNsSNW2pj2I8YzOCw1toMfDv5gQ==
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6664930b3e359cb5;
	Mon, 07 Dec 2026 18:41:27 +0000
X-Mizu-Trace-ID: 6664930b3e359cb5
X-Migadu-Flow: FLOW_OUT
From: Val Packett <val@packett.cool>
To: 
Cc: Val Packett <val@packett.cool>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v2 0/3] Add BWMON nodes for SM8150/SC8180X
Date: Mon,  7 Dec 2026 15:39:11 -0300
Message-ID: <20261207183918.284220-1-val@packett.cool>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

v2: pick up R-b, sort nodes for sm8150
v1: https://lore.kernel.org/all/20261207090656.158494-1-val@packett.cool/

Thanks,
~val

Val Packett (3):
  dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X
    BWMON compatibles
  arm64: dts: qcom: sm8150: Add BWMON nodes
  arm64: dts: qcom: sc8180x: Add BWMON nodes

 .../interconnect/qcom,msm8998-bwmon.yaml      |   4 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi         | 100 +++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi          | 120 ++++++++++++++++--
 3 files changed, 214 insertions(+), 10 deletions(-)

-- 
2.56.1

