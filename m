Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128769;
	b=oJoRHmlt0rgqlfkCxOsDN2CQlg2XFHjaJfQEfLYD1SXK4a2VoWoyNLQeAF0TGn5vFPFu
	 Hh6H9PcDxRPaGSpNHEGHh2amP25GA76Y4ItXNrjT+bOUHFtL4NC+JQ4wZTlRULUGJibkV
	 lvRKQVmhq9TBDw6crn4PV3WVAGdtfuJOAplkZdcym5PTKNoUqPZ/inCPjdte7viEfn42G
	 aztyyB+Dans1bHaWoB4tmVMI8uLejtnH/ECfxprchYXP/XmbFNapV+XuMiJmuhn9cPy6y
	 0uRjP+qPX6datuLgePnZwVog6KcKGS6myJYqd7Z709xs0VvavnGpUc9it8LWJ77s++w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
	b=4nC0xE36lrL8uBGtfJArGy/KRsF7/ylPdBqNAr15nPihYGqRPwiCZDlDtraU1yzNmEi9
	 FiTi8p/aXIQ5qJDN9cEduGndv9ZnaJABs5RthwJwvazr4BJuCdKkVEHI3IFzODrMHLxBI
	 b1Xt85K7SDhBUiGTmTxWbI7IrIhioZZKlNvok6uAaMuEJ4Td0ekinyioNMVwJ1gutv2nV
	 r68pF/TMjNBlVqwffHDH2OSYaVe5S0sXPooB75VQLtq4NUMoI1Zcs1x/sjJHyPVJo1FzH
	 BJQgJG61QsfaSQB/SUHEj4bqxD2yrptPiHQv2ZOPw/Wd+kcLFn6WNntlFm6Hp1vUodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF057606A32D
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 12:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF057606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zfHHy1Qh
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so2429494c88.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 04:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796128768; x=1796733568; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=zfHHy1Qhuw72uVD1WqEXG1qIu2rMPhetll/BYcOiQm4AgNfd+emUmFuj46ZWL/3v1k
         CimO8NSA0k1dyHmGy/F8flY0L3u/+aNq/Ye29ggNSynFJa6AoWYV7SZllyoDwddzjHCl
         3PQmrRr6cloSt/MUtQ4iDYCF2LjST3nDOVjoUCsjFPcR/ox3okhzhW+FLbbANu2LEaX/
         weTWGMujFoi37vTBgtBzARj7TwbQ/aCIYo3GImU0ZN8+SvnzO1QO8ZURbSOpyelqff6F
         54sLMDAoDjG4QUvwnUIC/NexsbI073oIx5TobK2Az3Z426fYlNr/yQiRZg1j1c4+K6QW
         oldQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128768; x=1796733568;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S0rPbDJDlkerZ4MNM0EC/3GcwzUG+YsiEl+gjmvqeKs=;
        b=iLQEriooCAImoxv7uJcYMw0Qm4z4bBVUWfVGO4JIE8DXwTZfCax6wKfYRB0M+0OW5B
         xFKJb0vYTTSMw4pkUnLc2glgYQ1zOpgP88meDHWShPP2pUfj7Fxwgw7YF2KZx7QdZriH
         Lx7nTHldwEQ/SfEW3KHlquHGvH7lZmfWTs769reKX0ddQtVbqWQ2wl6HENrSAQk/pQ7p
         ymsWPxBziJtaZTOl25qdX12J8iBKzCJvpVMPzg9//K3LQn+J3VU92XGK4si/s4fXYPcG
         jdlGKnW0T0MXPxZ/PRk2JplBdbM4jA6L4Uze0WkcJMwJXYmJq1YLT3fotEEXiDzbKf+g
         3cbQ==
X-Forwarded-Encrypted: i=1; AL+hErGbJnNwkfRM9F6sSOv37kLS/mYUY44pzoH0z8IS8q9FbYeQgztWD62tw9J0hm7P/2sqDvMP/7gvnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+y7NpnFDsMEDpfDOvlVcoa4883zHKBQmH1K5tgk19dFEmSbi5r
	SxBNGGHSFDYcpqX5TV3LUb0UG3+nK38zVqOQ/mBNOnMj2GIsqhY3OWcr
X-Gm-Gg: AZFdTZexUfv9OuN01BS+EyWTjs0fyOfL7Fhz32KJE7OH/WK/vvwWhcmT6VDm++gEwek
	OupvMRrLz92RYpa8zg7DBgfm8WQ7C1A94diGp+d3gTRxKe/OLErLA3EVaRIYs1ZMcksZoXpAOID
	xXD48XhjzJ7y96q95EIq/hzvzqucNKMBaododNh7sdP0lBbIo6x8PL58EWUazku8mHDLlACOTO6
	40AlTZ1xCj8paBG785akbntdwS+Tx+yDZ7jUXt2nKU0JdcoD3Wg5dU/lJ/WonLHp4Myg/kdowxw
	6iV7099EahuQ7BF/NZcjXETcx1lw8VjM7bUUGKWkhlRAwXI6ith0wb8HEVk6C7RZDObsAedlwFi
	gHZVaI+R0/KGn2/NvQgko8LQIQyECV2i8z6HVHkOPqtEXLwKtAhS1YhuI9McajvWXiSm5aS3Rt2
	TWHwPQFBvZQR1G18JmVLJRRcAr++5VwuECBERBGYM7gxoHE1R0RsUJmvXtyb2TFXYFH+3C731P7
	+ZfExgrt/iHJQyHz/SBB/CiVImsuLMTZVqSygMxJ+/xPykQRwK4K9vWaWgY1RIFbHNcRyEtsNas
	0PEMJBzaP7MBxV1Luo3QtPXcdiP5BJIUheg39chfZGQr00oAtjKN0LZCRmZnhP+RCCRYZxfgo8W
	dFpmMxac=
X-Received: by 2002:a05:693c:41cf:20b0:386:dfea:4434 with SMTP id 5a478bee46e88-386dfea468bmr17542953eec.2.1796128767783;
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
Received: from Sobhana.localdomain ([157.51.214.229])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567abb870sm91419865eec.25.2026.12.01.04.39.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:39:27 -0800 (PST)
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Tue, 01 Dec 2026 12:37:59 +0000
Subject: [PATCH v16 7/8] dt-bindings: cpufreq: qcom-hw: Document SM7250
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
Message-Id: <20261201-sm7250-v16-7-ff2a373e16d3@gmail.com>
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
 linux-pm@vger.kernel.org, Sreeshankar K <sreeshankar0910@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796128685; l=1157;
 i=sreeshankar0910@gmail.com; s=20261029; h=from:subject:message-id;
 bh=tYOW7ZwAVWXKL25nNQ4vkjon/atY4Dhfdawj8MhM0Nc=;
 b=iWFxWIsaA3EM9fXJQOb3uX8EcLq9YH6UD9usl3OiPJgGljFOF3vWhbyo5+q9+qtl8h2MdWrKc
 OI9M3jLLj3LAT+s+LxELs69OvwKoFJ++c/+pMi9aYVtJ5PfxNdSYR3r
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

