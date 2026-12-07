Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634468;
	b=s1wMLYDX6Y3xhzGxIElbZ2hvO3OroQ/fAPYInRNTrQTfyCiydNABgymxmJskLC46yOqZ
	 IYFZ7MnBBYX+qahwVcx6/e5bdmbrNao8dCDYvTbRiLE6KF5fmaWSEGDDp0vRD3+JVG7wi
	 hSe8P/DHG2rPDcdz1K2kn+yTt/j5CI0GLgqU+OmYRSbJq3v1+iBBtLOtOW1/900qSbwNw
	 HPYrx4/e5LRzyVOrb8JTh3b6QgTbFmm6+pKSm8ElEVWj8ZuNwM3B4qhSbac9znqtIkmxB
	 0KRxBtGCWrjm6tZaDVgBr05+HjPbqhnjMz6K9ESiDLABM3JY+DdK07WJOZQoNtaNnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634468;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CeTLfNU3BIgA8ERHlcNjwTTvn8k1MGD//pQXG+CkmZk=;
	b=ayDGSQWaMdaeqjXjgIoXr5m4FJ4rFYOCzXqRSLZQVD2wW7HGIcFq27hj5yNnYawaaeZg
	 0umVCPZC+plAonOVj8A8ZzKtmtTXnttw123QI2rzYgrbu4p/ecJ/1RXKu5+kJkN8oVzxI
	 K4BHafc5/RjDsfYmHSNmYy3VqfCLV+xCXcg9hkvLzaB2gyu665qB+U88iBC+JovflOdk/
	 pw0UqAHUEytEOfpAlBksY41HbX41eQEErJ2antVFBnGRpK6ZF77+X7J4hBKorHs9co0Bk
	 S8+zSb81copLWFWc5kDyyPXfh3USQpQcLcMlT+DnMSAFFNK5fwWn380eLna9+54pEbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=packett.cool;
	spf=pass smtp.mailfrom=packett.cool;
	dkim=pass header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=WZEDnjyQ;
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985CC606A321
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 09:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985CC606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=packett.cool
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=packett.cool
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=packett.cool header.i=@packett.cool header.a=rsa-sha256 header.s=key1 header.b=WZEDnjyQ
X-Envelope-To: linux-pm@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=uYiRfW969UugaEjhackmLDjtmAwk68qZ6QxMQbBMZGo=;
 c=simple/simple; d=packett.cool;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796634464; v=1; x=1797239264;
 b=WZEDnjyQ5ExyyeNQxXwkcdlb5NXPwqJPogbP+rilkRV48xa+p571bSt2QGDWaVugAFlTUYsP
 XUYQm07l+qo7h5zaxGd4Qkbb6esHFENmgCUozcaEUQj1BTD/I+Edm66PNoiBSonSdAaYhnwrIsZ
 3Tp27GbhEQ1asihrandVN+hAgIZXJpQqq7CarEIQIg7xbKzlyFMgvBqvrPR2Rr5SLIH5kKxNGZa
 kFmHtcodiIXCzqpsx2w2At7T3l3jgHIpWZZZUJJ7JUydZppuwNun5+dcd1EkaIElYmT3NrQVOro
 xuGiERx+4zh19t34HmdLgk9ZKvLO2HHETODuaiwuhSdew==
X-Envelope-To: linux-pm@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8faee4047bb2473b;
	Mon, 07 Dec 2026 09:07:44 +0000
X-Mizu-Trace-ID: 8faee4047bb2473b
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
Subject: [PATCH 0/3] Add BWMON nodes for SM8150/SC8180X
Date: Mon,  7 Dec 2026 06:06:49 -0300
Message-ID: <20261207090656.158494-1-val@packett.cool>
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

Prompted by noticing https://patchwork.kernel.org/series/1233922/ :)

This series adds bwmons for sm8150 and sc8180x, based on downstream
sm8150/sdmshrike tables. Tested with tracepoints on sc8180x.

Couldn't find Windows reference for this, but hey it works..

Thanks,
~val

Val Packett (3):
  dt-bindings: interconnect: qcom,msm8998-bwmon: Document SM8150/SC8180X
    BWMON compatibles
  arm64: dts: qcom: sm8150: Add BWMON nodes
  arm64: dts: qcom: sc8180x: Add BWMON nodes

 .../interconnect/qcom,msm8998-bwmon.yaml      |   4 +
 arch/arm64/boot/dts/qcom/sc8180x.dtsi         | 100 ++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm8150.dtsi          | 100 ++++++++++++++++++
 3 files changed, 204 insertions(+)

-- 
2.56.1

