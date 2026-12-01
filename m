Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160946;
	b=j+t4yyrHxOzlfOCEOQstcmGPxFBYrdeUgyCtBFmPbvXO5aXFCOuEvFrJ+F1lifwiwsNn
	 Mt/PhHx55mCsPpPueedBDO+HUrOsjhc52unJQlWGRX+Uq71c4vmZ6q5PchMjXEOXSjhSm
	 0yrSP0kpPfyOypmuU/AShS98YyVOn1KIYxHN8oH8ZR+70EkXfgQEMkrHzFsb/y6qWwFO/
	 Fg/1ANX0izhjXsy2dLmIMSE28vnk6kS2wRRc6I6qWTYMxMRzOH8HFUDYRN9u69i1CGk6g
	 ikhswoDm+yWMoIYPpSPdc1TW+MwyLC2InJCTS5ba73emnJ7SB7uUJGh7uC/CfDvOd3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
	b=Qo42oNpSFhEcCvdwJZhOOXn/pymmO84kLB7FTq69XaLbMXsnh6z1X00/QRdygOOMLPOa
	 GxdmDCX2DTwnj0Vhksdo4b7qTWKPXcqg2xte5QfMS5NNTNY2NxsaWjN8HQ9lgbhbfA45g
	 0fCEBoO2HR+SJkTrTB7CbDnfjQyIJB+7E5Gn+izshWkUDB7dVcUd0vag3h2Sn6XtQ67d1
	 e3Lae69bb6kkr19rWs407mh4MOUmjxyZGZGF1z2oJsEQbW8e1PswnT0dV+KvbdSuqpo0X
	 tbEP3//dq2MHM1KjqAwubipqVlssHK0r9HWToemgJBjRVfi+deM5ZweCoNwBvGqlvwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78CB0606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78CB0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so11244011f8f.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160945; x=1796765745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=mvfolFPNAuCyR7HBfpFTnR1J6t84qi4JwnLtygoFz7dvNMM6ih86L8LFvPIHmeMO1V
         NEXFyieck2QEPGczo6+ywAGwHXNJUS5eMhXaM9UY8wh6MZ0AdwVoPG5ho2l1lml+AF5W
         p0s0/+y5bnnua/dAtO1uliNlB8VREAdhBzRqt3JaC+HEEN4RBq6+1aBnf5vlz202B9CN
         AJaYnTvp/keaCpBqFBX0NG1NoIj8lVg41NRnW7C10DAiP9xuDgmHSyFEiNzdSrkbQQwa
         BV91xrlIomYMiRRe0NH833Lp26+uAJOpu8ys8Z3gmfLUgZlhA3AVCZJH87UAjTH6YJuE
         RgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160945; x=1796765745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=W1SyB5dIRVY933iLXA6qoukt1gdWViY0lbGCVWKGJ2fcBqRP/ASYHuNA8p7WFEPnQ5
         7YDqYK1tIqrVAOFf0znSVJWxCCbs6zyKBS8NC8qM9iFwkfRqBoR1KZH/9oRdKlhGacIE
         YX4WE3Unvkt0SDXv9fV7UmZNq2rxjWfY6g+y6Ixdaq07Y/Np6NTnWponLWpurlCg8YU0
         24fsVd50z0O1W/9JqC1r3xeVYwE2g58QAzeetBx57n7JW0EdWicHkaKyOJn+vE1ZYS52
         tjqwqfBzmkxfpRDkAfl1Yh4D78tOILTvGZlSgU58EwWde5+mG3zU9q9soj09RxQKae0i
         Ekug==
X-Forwarded-Encrypted: i=1; AL+hErFcn2a23A/ywQtny4bX1QUwA7je9VdsiaaTY8n9ChnfLt5ypCh2KepLQ+LDCHhfk75oiwr8WfyAww==@vger.kernel.org
X-Gm-Message-State: APuU4Z8/hfjoA73sT4Of+UkvnQCRr8FjLzCVfNpXR5hryCh2aHOZZjbx
	RRwxWoRIlWc66naDB8sw9Sz6qc66NsG/uSDx9l6XKeOky9+sWrX847rj
X-Gm-Gg: AZFdTZdsUm1Zooo44qp9Dljfsv38PT8A/tUB2SjvjEAerSSnu7HmHXFL8NjGwp8TabF
	F37e2BdftY6mrPNl4/sPjesEPBU6G23L3vBDQJinHJX8+OmaU++Op79f/6SOH1nHCN4XVdAnMIb
	r+3MPmlW/JQWVuNweU0myWszUxxNJ1kVQphYrYOI9g1NM4gPH1fp79Ajm5cTQ9cacty3OzCiPkA
	Nnqtp5CdTXOsnhP4VTR5ksWoWz5wK1LZMXqeF9qeqXg7PPLn3u7CmRoJByXAS3gmsOUklwRyI6T
	MC2+C/lBYCV8IRxkAfa7FBk1sbyMloAALHAmVNUAdpMReSiaNmd5UyPpCKf1jdZV4w6js3wzoUG
	dzJ2v9onELF9Ife0LbMpriX+g4L/szl88AK+bBFgM2MRtORubXWW9uQoDyLO1MCrT1p/zxHVe6i
	OL2wav7jkEkCV8MwcouqlMpJ1W860o/J9qipJsuW0+TzHitqQvOkskAds9cOZp2iWoxksaVdZCK
	QDvvriB6mRlhI/CwWgcfgbcqUdxrYekRcNhChFNoEWswdcgF3keZy9yjxhBi04u+ppRsvY9zT43
	sat14FZErr+cEFJFgsEzJZmh8ZFPpQS4swSDtVDN0zHLVl/OBf9EZJACO/nT5mec6kjfenC68zq
	uoX980jKLwk38oYJ1D4Jfv486xXxBmwZVKCzRExV3CTt8gfQinaJiBLS4FS726lrO86/L1iEhJF
	DBwI70bmkd0AvBqXmznPM98AEJujhlFPtau/hjJV3T3BKVKcprDO8k/g==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr802113795e9.31.1796160944658;
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 0/7] Add APSS CPRv4 support for IPQ8074
Date: Tue,  1 Dec 2026 22:34:13 +0100
Message-ID: <20261201213534.343361-1-robimarko@gmail.com>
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

Add Core Power Reduction v4 (CPRv4) support for the IPQ8074 APSS and
connect CPU frequency scaling to CPR voltage corners.

The first patches document the controller binding and add a CPRv4 power
domain driver based on the CPR3+ work by AngeloGioacchino Del Regno and
Konrad Dybcio. IPQ8074 support adds the calibration data, AC and HK
speed grade selection, and array power mux control.

The remaining patches attach the CPR domain to qcom-cpufreq-nvmem and
describe the fuse cells, CPU and CPR operating points, and controller
in the IPQ8074 device tree. The HK10 boards include the PMP8074 PMIC
that provides the CPR supply.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  pmdomain: qcom: cpr4: add IPQ8074 APSS support
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC

 .../bindings/power/avs/qcom,cpr4.yaml         |  127 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  219 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   22 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2314 +++++++++++++++++
 7 files changed, 2686 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c

-- 
2.56.1

