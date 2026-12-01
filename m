Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128737;
	b=Nwz+gcHtTxZIsHI2W9cDTWhBTXDV/Ig2EBoK5LD1qNrf4IyvtZQ1xG07WApOzoAn68bo
	 Whx5b2Xh5SjpXP62mQu0DAQjZovRtU7W6qyP8D+4t7/jBLfOUGPzoIZ8Hn8u68MApskso
	 PPvU3J9Cwz1U322frM3aLyU8d/0mcTOB5+XLMerJWfW568ssDm61jJRIG3rfYquhVllmn
	 l6UgY29Q7l8iPN+rb1WWzlsGJFGNK1pCA42sjfIPNsVpXbG7dj/EZ4jBaf/sn9x+bRz3F
	 v+CV0K4A6xpx8q50pLE6pv+jsDGgfZMpz+sBf0owFH1bXVPGGIIJbdMcgAhnlf9beRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
	b=M4TkmjbJ/oPt8BRD0AD2fBZ0zhJzw3wwaSkyh5ZaHhUixFNaZxUHsqczBHKxD9r673Yu
	 1q9yIort4TZ7vsvlEAhAbbUNRNCWTa6ls1JYacfs8t0pSZJc0c7z01RT3RIJYVydMoh4t
	 5zmRvx450XMsjdan4gvubUvkapqB/pFozTdOXaIM4RpCu4plWxI1WtJVMVnAyBR4usVyW
	 48dOaQrs3VP+6wnMPOCcp/hbR4N1qy3815oZOWXZnZJ5wNH8rGemZLuIBDwT+LMI0f/BD
	 DecBPslRdy8XBeAftEIn4IGkZM16ZeNXecysns1LM7/mYP/BBKS8onSv7JIgm9tq3xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B3B606A33D
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B3B606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H35hgXox
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-380c28f9e35so12468899eec.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 04:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128736; x=1796733536; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=H35hgXoxoqCyT9zyIXZ2U3ghxSKyWDNFxR48TAbNY3gtu+JxJS4Ow41yjhPvM4PE8V
         Ia81MGGW5tJ7MWueU5mGgHsmkFJqMZZ9l7SlbMrllzCc7Q90TxScjZnmohliMPRtTlVT
         vxLbVJu+crGQQFQl/FM1nvXABGiwt8ENZ3Qnbm3ajIuGGJ1j/JHGK+h/gAvxjpFfWcTM
         ceaH14zuLX+aW2PWqg7ZlSQ3AOnzfoUqmMxKmm0zsW5M9rlGlQA6sI1DL3mVFp59Onia
         JK7Ooe+HLMpE8kUu3yFesKTjaUKyPm2smJpSjepIJMK6wVK+2sz7V3vgxwLnM/r0t4uy
         2nTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128736; x=1796733536;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AZbalvr0RZKV2CHqgY8md5UEm/BcGTfETxormN4SzfQ=;
        b=OXh1YtMoEGT4/oCSg76bcGxX+aOEADKnSre1gfoGeAJKz9OawDh+2KCFozLg4GlW4K
         lxxrOs1zCncMETTW3QBAm9Bn/GrdJjMG+fqyZTkGxm5akfW0KPRyUqt2QS2FdG3i8e4S
         nK9cj4Pr7xSwYyfIzJgpJmge+VLotFaoXUAwAlSJRzs429/FHIeNfo4fD1EwpMdR3jRi
         +ZOqZ2xYkvrFRaI56x1flP0slBnE+fMFXFx/e1mJzN9Gj4q7e03G+RaLP4v45Izpl4Fg
         E8azSAk+70m0XVUulfinowlrYylJ5Pk+QQbRhu49T3Dggz/rJx6kDjPM5FrcJWJWU7Pi
         hqFg==
X-Forwarded-Encrypted: i=1; AL+hErGTR8IbQxraBwnyAAgkQhs7IPNimj01bmZQ7V6XBG1HwoaJC/JCksAktG2eePLSfLsVVqZSh7ec9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/urX/47f1sCncaXwLT/h32qybWm9uhZSlM6rcjx4zE5lgeNCru
	6EzkWLadW+UbyFjIVc+7aI7hh3PhRtsSOT4n3COYVaIm6l7eHv83hsTi
X-Gm-Gg: AZFdTZcI2hY9k8xgZsuc43skjFmmldNJYnZSpHldNqZ+P9SSlDMl4HzG+/1JVrTXO5y
	H2byQJItdkwxo78fRsf78Qs3uYukQckFP0LzPSSQyQn0klvHc8rslFJjAo7g/ciuUR42R7cRZbj
	Ji3qhj5gLLcY40OvLnL4qR1zSW1fB5vpFOxhN9HgIBlKCXT925Ef6ioVzwNyf3ZGMDZas4WeR8t
	lYDgxdPJUOqgMNR5pa/qGkLDgjBTIBQQMh/sM6YwcSev2t2wRNDMUpvlcDsXRAfK54v2Y/PCzDE
	OxKHcYvLHbT88dmAd7G4+aLgi9w36lteWG/X4/HMtzGz1Ev3F8hUQ3zwDNS8EFfwRIyB5ZawHrx
	qp/kLdEF1H46n3B+WyaKJ7kWW3YS9NFWqN4gJbDKT91Sp/a9ynRiEDxtSO004vcFegtGyKhGbvP
	F3CWWQsV09mTUDuCxGkVyyFaNGX9V8X1n2qF0rOB/7OtoH8nrPFgSLNmfbX9opGEYPlyFvKYFfq
	jlGNpHPK1tU70Ex2xWb5+IWwSYFotQisE/87TEG3dCLaFtylZyrf0u4gOHi4MfL6LMdmYaHI/Qi
	NWV8BD5jQfnq8lPnlXiny4NBzjnjablv4Dlndx3ysiJo0PHC4FoduNVY3EFszA/JGvr4G/ymQhO
	jWaV5ueE=
X-Received: by 2002:a05:7300:d589:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-3869ff18213mr33476035eec.4.1796128736444;
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:38:56 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:56 +0000
Subject: [PATCH v16 4/8] dt-bindings: thermal: lmh: Document SM7250 LMh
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
Message-Id: <20261201-sm7250-v16-4-ff2a373e16d3@gmail.com>
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
In-Reply-To: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
 Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=791;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=VBYR2sSJ7gPSfZ1zDIlxykyMXb9GohC2X09rRKZ3wIw=;
 b=iTaxikAA4zrZVKlrv0ckxnUhERlvh8AtEaz767wp+qg1UYRmfqZrK8yaWqgtlzn3S0V6cU0W1
 7O5Zj/b0FkxDba2jNEhL5dlH5B3EVoIMX3JoqoVeGMRenm70JeEyobb
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the LMh compatible for Qualcomm SM7250 SoC.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/thermal/qcom-lmh.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
index ce72347e2..e1d5cb871 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-lmh.yaml
@@ -21,6 +21,7 @@ properties:
       - enum:
           - qcom,sc8180x-lmh
           - qcom,sdm845-lmh
+          - qcom,sm7250-lmh
           - qcom,sm8150-lmh
       - items:
           - const: qcom,sdm670-lmh

-- 
2.43.0

