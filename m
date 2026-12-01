Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796133183;
	b=DNe+hslKeu0V8VU4vjgUoT8sTWyn4OnoIx8a3mrSk/RwlcOvv9ux3K/hLoTCG66b6yph
	 skMvz+cNJz3IhnUidS9/O1UCXL/pVxvUHlKvbNogV9hOxH2KSEGN8/0KElWwo7ZAhK0OA
	 wfPmyvWUHeycVqTwx54e4n9BuCfU8xMawz4cLF2lBo7Z4JWTqx+lOo9k9gg8UM+rPVtt8
	 eTkS07333cPAZNHPscJEgzb/xNHlkmhhMYYzrxtBvaiyH7pRHjbu02N896gyK96ydXM9u
	 3iKaV9pswWACb2ySnV7rNoWeFxXJejFqwuq2iMJu/b6M9CDaEzNbGDIRYb8acP+6gMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796133183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=Xyw0UO7elIUuPVbuYv5cs0xEG8x6Cq6n88KtsjU1jToi6qqZDMaeIfUdJtMRhkDBMA6u
	 PsS9HMpYTJ+jF5wOa97Qc6Un6xvqOIXtYt/tENIsXysGAbWDvVZYV4Z1mCD2VyvvoTsBu
	 3zXwhcmSEW9nAxSBc5e3VT/Jib76CEf7FhtrzfP+d3Z7BGEIy73A314Z2z4J8Hx7awJCU
	 JHOvB0XAsUGrSnSV5NRrRaK5B5gyECwj4JTzyt7GYukFAyqxLuy7oLgCaiRpIPBiflHxl
	 fBf1TXUgOccukJaSaL645shBEman6zhVD8ehLmktBCXByZ3HdZ3eyJ/2XQKdj6v6KQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDD7606A329
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 13:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EDD7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C3chDMFV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386b8f2f671so7021340eec.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 05:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796133181; x=1796737981; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=C3chDMFV/P6jlSXyTabypuBi/bZZKuQsUYsEUOGmThmZ/cIPtI/G2Pz2F3dJTlhf9g
         YQx3qYGA6+Cprgv0ScrZFwKvvNPRAKLlJusSYWxOIqs0nzRydQXyMDKcASOTN3rBSy3t
         O4g7XEPV1gS7B8INx5hS6ZKtyrqlfhwfayykwJaiQibJROJJtwqB7/pCBYCpqW2kZBQn
         Sql3gWbdLKgMlut/MMfDuXSXdimoyL36atU9G5Zuua9jmlKui4d5gxWT9ovZg9lBHX8C
         PpB0chyQludkopU78bt7JccT/MZ9boemMwa2sNKXjpT/pvKnp1X5R73UDdiW+Fhnx2n+
         yOOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796133181; x=1796737981;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=LcV7kA6VZ1ysYqCd3jikHrWowqXpDclM+yEy9HiJd5fWSjCvvrkQS1U2Ww+A3mVVNK
         zbpBbNuJhByuemd7TmY9gCDSpABfKTVALJylEXtI42qDJciMVbJSEXXXqZO7cA8KZzPx
         xtbL4n8j5hEqnxj8eT0pzk5OkEQRZixz4nsDR9JgyWTcTy7ySUmfyRQpbL2jJo2GYQUR
         GUmadLsZDu842eu9JqypoVxvgJ62MGyR3GhZOU4C2e7f21Yjefz+TtO6PHG2CXzmb56+
         WT+4o88lcs8/PfkIeTYzu9PqGZojQ3zwRK+U1XRQfP22CNIyv1zlc/+XoeMPRETL1bKJ
         V7lg==
X-Forwarded-Encrypted: i=1; AL+hErE51YKceqT6G60OmXm5GZKI/3xIabtuxWgjnqcyWvsZnbbQbbf64EQuVoaCiwIti9nSA4ak79+OPQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z89YvvtChf5zfEvRjXWtQovrirbq4Ouf1eYPPmAEvXVgetrMr1P
	LOWYW4Bybgo1sN1cp0buuFuVoCRu0yP/osR6XXbNajWvCEV/Vdl//hmX
X-Gm-Gg: AZFdTZeQmI1LtxCHSuKQqD5F+ppbkyVf86XepF1jBsF1rQskkMqborH/Lmpltj6yZPl
	6Brng8iPdq0AO4yMag6Ns2yaXy4T3pV6S2PQpaXkfDGsAtszbzGxaaJweWeEk9iHm+wYGIFMsOW
	oDT9zrHg31yKUe1Xj/qIGSqvadOEPHHNQlhPFDozVr9ZFDcaRY1nNy2ip9YSAigL6czD+R92ZK3
	hbY9HX0/WF9NoqY946JSElv0yjm6cc8GL0ovomg/RGMZT2AS32Os/f5xlaoCtdzN/z0TACgGkEK
	PEjApagwO+48YBeqLBjkSvhNkWsZkSa2nuUqmDQlRJVfI4KBqQkO1c47fI1veRDBuwzQjiPBJCN
	gOegy1FYQzKjMWpjE97FbD9Rql/5eh41ylMnGO1MTxw5fAJ2IVnM6HPaiggtm38nLowWdoK+MM1
	VeqOJhGjHyb1rTakZfelJl5hW62yPyxyzQgLF5ZDGXOD84UzXnAfVvhIzKuUjQx+prDiKX3hzsv
	yN/fcdc1hsyDLOV7VXd/jcO+286XIt/O9ru9yMmu53M6H2sbr7H/zXHxnTxiD0GlC2YFuzGxoHX
	khAT8jxSGBVdNjSOssN6GAtjudmbxwyjTSUpaB5Gf7gmwnyXph3pQiMzpCd9ihbU49TMnHhxJWf
	tJGP/8Ho=
X-Received: by 2002:a05:7301:6486:b0:378:1191:43ca with SMTP id 5a478bee46e88-3863f1355b2mr30511742eec.18.1796133181302;
        Tue, 01 Dec 2026 05:53:01 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm187307359eec.3.2026.12.01.05.52.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:53:00 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 13:51:43 +0000
Subject: [PATCH v17 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
 cpufreq hardware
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
Message-Id: <20261201-sm7250-v17-7-1477c54422e1@gmail.com>
References: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
In-Reply-To: <20261201-sm7250-v17-0-1477c54422e1@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796133099; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=HKVKfpT/FLB37AazMyR79NVkTIIsf8DO2Vx0OVhRNExc0HVnCb3Yt5xi0iBXf0cEq0rrqIS8z
 weL83F6JitNDIimRM5huLPR4Ffq0NueSsDUdfPqWCsYUz5sOG4SWw+y
X-Developer-Key: i=sreeshankar0910@gmail.com; a=ed25519;
 pk=CGSHduvtn2hwLCNRXRc9s/fh6X8PH/zNdp08zC8hOuQ=

Document the cpufreq hardware on the SM7250 SoC.

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
---
 Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
index 98eb36bff..f8cdb652f 100644
--- a/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
+++ b/Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml
@@ -29,6 +29,7 @@ properties:
               - qcom,sdm845-cpufreq-hw
               - qcom,sm6115-cpufreq-hw
               - qcom,sm6350-cpufreq-hw
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
           - const: qcom,cpufreq-hw
 
@@ -201,6 +202,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,sm7250-cpufreq-hw
               - qcom,sm8150-cpufreq-hw
     then:
       properties:

-- 
2.43.0

